Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550346;
	b=ShnHd4T0xhO0MwllCKaV0Z7fYlO4RdvLvxb1mEOrjjxHr/C/qkIULZsuK2Yuw0ML2fwR
	 /g0oQ5d6/PFjw8tcGHkqPXXyGKumInjrBuIVlUL1nVGz5y10TiaTopwTwEo29orfwaEYK
	 /wtzajtys29yfbDVLDSbO0g/pzKE04K1PPSbLeM1lXC0UXKfwVbDHJe3w8B7TL2jXICHz
	 1C1IrmLZtIO5XtluxOtzm6CPfbURCgKdVsKvwgFJn6ZwU6q1WvEadJHzE3oAEJWCYB6v8
	 2XHjOslKUozqo86LKZobUBogk/EDPk11h9swMpRxGoG8KdD+SEOMixrS2/aPKJLLDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
	b=zjcHSUH1HKJZxAui+80PkYCFqvPfwJM7p6naQUqIWQ7MtfD75LlxazlyfYfqudOgN+9m
	 wZ9B1UuqTr7KIRLvyhaoW31MwDJTAaqSS5DzAkyG2zoNI8YwgCn1KQmZFv+MgQd6VbBho
	 3rB4ukJZvs4a5q4qf2aIVS1jkbCmwIxVM+QhxSobfg1dHWqntgQKIC7dmi2h9XDO1kRdU
	 8XCAP52nuyeZlheMCR8wRcpmzMNWGM5qvJnKTYk1s1zGXmFK5uh8iowt4fyN7is0cpUBN
	 729CBGORTgoL62NyLKHjNmZmnqSOmNhyVmCnbbPKnAfebgmUxabH/TqBugdMj3DcNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0eqUtPH;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D16A606A695
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D16A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0eqUtPH
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8642772b78fso981309a34.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550345; x=1798155145; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
        b=X0eqUtPHvqbRgZ+dBaNr9lLPkeIM+2DoiB+sU95UODOzEKnAa1huhc9zhExHlmlqsw
         7v4XrGSkNd0MZgc/llDxqzc9ew9tstNjWsmltD8nDhV2vIHG+B61AEqxRzSt+lgwsHDt
         t+GjujBa4mBj0yVmOYuiHJ0xfkbpUlUSWnKH4Gk60zZVzG4TXCu743Q10d6sA/sYRzL/
         Pm3yw+CTzzx5Ja9YIASBF26Dg1CHJha7ZkyHzd0nZGmwbWuaGN8eWCbwL5oEbANbc618
         /fqQS6/P6alPIBgV97nD3Z8jRX9vTrRDNkDm/OaK55MywEJc3JnaW+68qhmFLxzTd/dH
         aNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550345; x=1798155145;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
        b=crc/1by2JYjKnN4Z11yrAOI9UvCJCVPVPLB7yWiWa9lcGtyVIk3jbkODWaHNliaOv4
         LrcOHGbfXiZVvxJoQ0Waxu9RH6NIJBc9mtgWCix8npN5eLVB6rKUEziEg+9gQK2XPSwD
         abvYx9v9D8Zs/poHDXqHP/vBUWvsiaIVwqlzHSZx8rjq5OtuKstvF9cTu1QwtGQGm13p
         27y4Wrkoz2T+izYFAv3UH9lchoFYI3+CX5v0g2UDm4Sxz8LKk2Xnle7PsSGUak7Anpv5
         RcXAQ2lCVrFt4N3Ugtkti2Keerp5FFA7u5qH9GSEh1LqowHhmnNYyBEozzImhQjClzaa
         RkUg==
X-Forwarded-Encrypted: i=1; AL+hErFKa7arPtXITT37UFSNq9/0M16OpUJ6W+qNB2OHoFOZIOIH+TMNKRi0rYzWOKFe05Nt+zOJ+bXi@vger.kernel.org
X-Gm-Message-State: AB4q+uGVd4fmn12BOt2Y5Z8XGvdivKWR6K97TNjGjAo1YqzR7oupnn9u
	o+yHCGIM4eSClb59swQpvfIzgOm/Qy1O2B+jpIg87D7ByTXVyFwlGnn5QqnW+lZodHLNkxYXh4D
	aHt8edHqy0g==
X-Received: from ilbek16-n1.prod.google.com ([2002:a05:6e02:4f10:10b0:54e:9371:e0d7])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c2b9:b0:582:11e6:f72a
 with SMTP id 5614622812f47-58271b1ec8emr3018601b6e.33.1797550344867; Thu, 17
 Dec 2026 15:32:24 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:32 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 03/36] bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Add is_kfunc_allowed() to bpf_verifier_ops. This lets struct_ops
programs with restrictive locking contexts enforce an explicit kfunc
allowlist. This is needed for bpf_oom_ops running under oom_lock with
page faults disabled.

For sleepable programs, mark dual-mode sleepable kfuncs
(bpf_dynptr_from_file, bpf_arena_alloc_pages, bpf_arena_free_pages)
as KF_SLEEPABLE so they do not slip past verifier ops.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Enforce is_kfunc_allowed() per main entry for multi-entry BPF
  programs (gating bpf_fetch_kfunc_arg_meta() on env->main_cnt == 1,
  checking in check_kfunc_call() for env->main_cnt > 1, and checking
  in valid_for_main() for shared global subprograms).
- Tighten commit message and comment wording.

v4 -> v5:
- Split is_kfunc_allowed() out of "mm, bpf: introduce BPF OOM struct
  ops" and tag dual-mode sleepable kfuncs with KF_SLEEPABLE.
---
 include/linux/bpf.h   |  3 +++
 kernel/bpf/verifier.c | 60 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 58 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 5778967a8758..903f7bbbc9b7 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1256,6 +1256,9 @@ struct bpf_verifier_ops {
 	int (*btf_struct_access)(struct bpf_verifier_log *log,
 				 const struct bpf_reg_state *reg,
 				 int off, int size);
+	bool (*is_kfunc_allowed)(const struct bpf_prog *prog,
+				 const struct btf *btf, u32 kfunc_id,
+				 u32 kfunc_flags);
 };
 
 struct bpf_prog_offload_ops {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 81ad79307b77..76a2328469b5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -16079,6 +16079,35 @@ static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
 	}
 }
 
+static bool is_kfunc_dual_mode_sleepable(const struct btf *btf, u32 kfunc_id)
+{
+	if (btf_is_module(btf))
+		return false;
+
+	return kfunc_id == special_kfunc_list[KF_bpf_dynptr_from_file] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_alloc_pages] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_free_pages];
+}
+
+static bool ops_kfunc_is_allowed(struct bpf_verifier_env *env,
+				 struct btf *btf, u32 kfunc_id, u32 flags)
+{
+	if (!env->ops->is_kfunc_allowed)
+		return true;
+
+	/*
+	 * Dual-mode kfuncs omit KF_SLEEPABLE because they may run in
+	 * non-sleepable programs, but can sleep in sleepable context;
+	 * tag them here so kfunc allowlists are not bypassed.
+	 */
+	if ((env->prog->sleepable ||
+	     (env->cur_state && in_sleepable(env))) &&
+	    is_kfunc_dual_mode_sleepable(btf, kfunc_id))
+		flags |= KF_SLEEPABLE;
+
+	return env->ops->is_kfunc_allowed(env->prog, btf, kfunc_id, flags);
+}
+
 int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 			     s32 func_id,
 			     s16 offset,
@@ -16100,7 +16129,9 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 
 	/* The analyses of the code are for all main progs. check_kfunc_call() asks for each. */
 	if (!kfunc.flags ||
-	    (env->main_cnt == 1 && !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog)))
+	    (env->main_cnt == 1 &&
+	     (!btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog) ||
+	      !ops_kfunc_is_allowed(env, kfunc.btf, kfunc.id, *kfunc.flags))))
 		return -EACCES;
 
 	meta->kfunc_flags = *kfunc.flags;
@@ -16649,7 +16680,9 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	}
 
 	err = bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta);
-	if (!err && env->main_cnt > 1 && !btf_kfunc_is_allowed(meta.btf, meta.func_id, env->prog))
+	if (!err && env->main_cnt > 1 &&
+	    (!btf_kfunc_is_allowed(meta.btf, meta.func_id, env->prog) ||
+	     !ops_kfunc_is_allowed(env, meta.btf, meta.func_id, meta.kfunc_flags)))
 		err = -EACCES;
 	if (err == -EACCES && meta.func_name) {
 		verbose(env, "calling kernel function %s is not allowed\n", meta.func_name);
@@ -25657,9 +25690,26 @@ static bool valid_for_main(struct bpf_verifier_env *env, int idx)
 	/* the value is the result of the main prog */
 	if (env->has_throw && (bpf_is_throw_kfunc(insn) || bpf_is_unwind_exit(insn)))
 		return false;
-	if (bpf_pseudo_kfunc_call(insn))
-		return btf_kfunc_is_allowed(find_kfunc_desc_btf_cached(env, insn->off), insn->imm,
-					    env->prog);
+	if (bpf_pseudo_kfunc_call(insn)) {
+		struct btf *btf = find_kfunc_desc_btf_cached(env, insn->off);
+
+		if (IS_ERR_OR_NULL(btf) ||
+		    !btf_kfunc_is_allowed(btf, insn->imm, env->prog))
+			return false;
+		if (env->ops->is_kfunc_allowed) {
+			u32 *flags;
+
+			/* Re-check dual-mode kfuncs with full sleepable state. */
+			if (is_kfunc_dual_mode_sleepable(btf, insn->imm))
+				return false;
+			flags = btf_kfunc_flags(btf, insn->imm, env->prog);
+			if (!flags ||
+			    !env->ops->is_kfunc_allowed(env->prog, btf,
+							insn->imm, *flags))
+				return false;
+		}
+		return true;
+	}
 	if (bpf_helper_call(insn))
 		return !bpf_get_helper_proto(env, insn->imm, &fn) &&
 		       fn == env->ops->get_func_proto(insn->imm, env->prog) &&
-- 
2.98.0.rc1.299.g237ac43ce3-goog

