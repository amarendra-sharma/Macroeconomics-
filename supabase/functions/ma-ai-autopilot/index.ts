// Scheduled Asha autopilot for Macroeconomics. Called only by pg_cron (pg_net) with a secret kept in the database; code pinned to a public commit.
// With the self-study store override (platform key owner from ma_platform_setting.ai_key_owner; comped enrollments).
import { createClient } from "npm:@supabase/supabase-js@2";
import { LIMITS } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/config.ts";
import { hashUser, makeSampledLogger } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/log.ts";
import { routedProvider } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/provider.ts";
import { Admission, BreakerSet, ControlCache, TtlCache } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/resilience.ts";
import { MaSupabaseStore } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/ma-store.ts";
import { SupabaseContent } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/content.ts";
import { runAutopilot } from "https://raw.githubusercontent.com/amarendra-sharma/International-Trade/4a995c985eee4d4a04d66e4637d71072b786642d/ai-instructor/server/it-ai-instructor/autopilot.ts";

// Self-study override (MacroNations): platform-paid courses bill the account named in <p>_platform_setting.ai_key_owner when it has a
// saved key (else the first administrator with one), and comped enrollments count as enrolled.
// deno-lint-ignore no-explicit-any
function withSelfStudy<T extends new (...a: any[]) => any>(Base: T, prefix: string) {
  return class extends Base {
    async platformKeyOwner(): Promise<string | null> {
      const ps = await this.db.from(prefix + "platform_setting").select("ai_key_owner").order("id", { ascending: true }).limit(1);
      const named = !ps.error && ps.data && ps.data[0] ? (ps.data[0] as { ai_key_owner: string | null }).ai_key_owner : null;
      if (named) {
        const k = await this.db.from("it_ai_keys").select("owner_id").eq("owner_id", named).limit(1);
        if (!k.error && k.data && k.data.length) return named;
      }
      return await super.platformKeyOwner();
    }
    // deno-lint-ignore no-explicit-any
    async getCourseAccess(userId: string, courseId: string, now: Date): Promise<any> {
      const a = await super.getCourseAccess(userId, courseId, now);
      if (a.allowed || a.reason !== "not_enrolled") return a;
      const enr = await this.one(this.db.from(prefix + "enrollment").select("status").eq("course_id", courseId).eq("user_id", userId).maybeSingle());
      if (!enr || enr.status !== "comped") return a;
      const c = await this.one(this.db.from(prefix + "course").select("is_active,access_starts,access_ends").eq("id", courseId).maybeSingle());
      if (!c || !c.is_active) return { ...a, reason: "inactive" };
      const today = now.toISOString().slice(0, 10);
      if ((c.access_starts && today < c.access_starts) || (c.access_ends && today > c.access_ends)) return { ...a, reason: "expired" };
      const { reason: _r, ...rest } = a;
      return { ...rest, allowed: true };
    }
  };
}

const admin = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, { auth: { persistSession: false } });
const salt = Deno.env.get("AI_INSTRUCTOR_LOG_SALT") ?? "";
const store = new (withSelfStudy(MaSupabaseStore, "ma_"))(admin);
// deno-lint-ignore no-explicit-any
const deps: any = {
  subject: "macroeconomics", store, control: new ControlCache(() => store.getControl(), "normal"), breakers: new BreakerSet(),
  admissionWaitMs: LIMITS.admissionWaitMs, accessCache: new TtlCache(LIMITS.accessCacheTtlMs), assessCache: new TtlCache(LIMITS.assessmentCacheTtlMs),
  provider: routedProvider, extraHosts: [], content: new SupabaseContent(admin, "ma_ai_"),
  log: makeSampledLogger((l: string) => console.log(l), { infoSampleRate: LIMITS.logInfoSampleRate, perSecond: LIMITS.logPerSecondPerInstance, burst: 20 }),
  gate: new Admission(LIMITS.isolateMaxConcurrentTurns, LIMITS.admissionQueueMax),
  kek: Deno.env.get("AI_INSTRUCTOR_KEK") ?? "", platformKeyOwner: Deno.env.get("AI_INSTRUCTOR_PLATFORM_KEY_OWNER") || undefined, userHash: (id: string) => hashUser(id, salt),
};
Deno.serve(async (req: Request) => {
  const given = req.headers.get("x-autopilot-secret") ?? "";
  const { data: ok } = await admin.rpc("ma_ai_autopilot_check", { p: given });
  if (ok !== true) return new Response("forbidden", { status: 403 });
  const rep = await runAutopilot(deps).catch((e: Error) => ({ error: String(e?.message ?? e).slice(0, 120) }));
  return new Response(JSON.stringify(rep), { headers: { "content-type": "application/json" } });
});
