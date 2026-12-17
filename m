Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550365;
	b=UrWQD05c58zSNQMk8WtBwfCrK8bWd+Ld/R+Zp1SV9yNjIszKZzvQYl2BWgbWvQRoOkcQ
	 H7SFw+nXfwaDdI6fjkqCSBmLJZCweb7odgWpq3Qmhicj0M132rUuXOILGqUJeX5dWsT/4
	 9nfFgDw8T56XC3pTctcXOTVK8A7zbKNT0+EBg2+chqwRkrU+0sMgrg/Mrz/sFCp+Zkv0M
	 BMOsmbLbNQBqHN+OgNVQmc+zTl4pznRaLS1LMayb2F3gqLbsAZwtGy/PXzxxrVKOj/jHp
	 f4kYSi+w9QufpnIdDZ7iYCSxn4Pao0LynwrSLjvZxxmgL3c7THU7nI38rqZXaSvdM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
	b=FDsPOUM1qC0yQMuWOpGg7chmtxVZKlYdf9xcrTNM8yAYSgr26kS6q5XQk9DSzgTl6Ylk
	 AO8+vX9qJFAYUNYJ00rIqx1gLi8cL4SBJnbbWHPmzL0nFVENSXsclTBwH/nn7tYoixEDQ
	 NYxENKErUPZHj3OxGSrqvKZSC4Jzc89fcfzGKE0jiDragbqZmkZ/Nndl15c9jtWeY0MI+
	 yRkM5Pbb12+hA904953HW2WE024vU6Fjfp4w3P4f4uWTB3R5u3tKICHosA3WCIBPwKh7W
	 8ipgqTx3PD2z0KUOSCiSB2kXOk5kkQUpLkh5ckEApPgnwh18GIfqjDn17z3YBoJGTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pCOwAq5T;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAE160A5BD1
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAE160A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pCOwAq5T
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4aaa152fbecso1827835fac.2
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550363; x=1798155163; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
        b=pCOwAq5TQZl3mU5zitVzkouDwoKqZLNHqOvmZRIIiH3js1MLolVvrFo575oY+mgHvI
         HWX4HBCP5tq9Iq7E+wMnIJLPZjORCeUPydLpHFS1i0fhk2ChWx+HSr0auqrn4NfK5xiR
         a19Rhtc7p0gRCZtf6KOOn/p0ZZn0T+t5/+yMtPCBrDUB65eYTD/MPnEgfCXs/7Sv+crf
         KqK2n6R4sK3HnTwSw62J3dSU3LnM/7P/AQVZ++RtlgL5f2XiaLGe2fVpTMMGIpSM0aaW
         ap7Vrr3cp4OB6XMnodqC8fRq0pScQC0vCfCqhoAUv2Q8E9zZr5wPGuR/ccQqIKTeRf/h
         VBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550363; x=1798155163;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
        b=FEYW+pnynfp8EzPxqCd+BZYlWvp2AkAgk0yDOtGk7Ql3QvoVayI7lce41zkuI8J8N9
         eCI/hfwOMMHva1YCvgx6+sXNYE+PzkozWpjAIweLp748wNBrJP46ZvuyzDRgeOgeWABG
         2BK9CjQilvE1XqpgdPTyqDVQtDEbXORypwwilLXL612Ml04xRO3I7zHHgQJvrR0yXms3
         pdrQeTz157KSA3rKyT68sPn3cXywkmpk7yq6ucRRbJU21NK2+yVbpU4kb6B177NZ+Rjd
         opjweHxtivK3F0G26tXhHZw/B+BVB4bdmzhzoBaqVirothY1F45cd6QL+InHvSAxt1WA
         gqcw==
X-Forwarded-Encrypted: i=1; AL+hErG8E55IgtsmYMr+fOFs99SizRHRRzyEOPmcs0xvwSv+tye6advRC8Cb+WWp3R/mCqcwN5RasyHU@vger.kernel.org
X-Gm-Message-State: AB4q+uHiXpxsZaaA5SuXMontU2O1Jx7NDwfndIYAZXhmb6JQOqYdMqsq
	rUReeRLMMfHSq1d8U0v2HcQvbElMW6LlmtLz2KqDrh80U8kKHy03jGM9SfR6NP90PNd6TGDKOO0
	KF8ppTvED6g==
X-Received: from iljp3.prod.google.com ([2002:a05:6e02:1043:b0:54f:e642:a697])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b2c:b0:580:34f2:7f65
 with SMTP id 5614622812f47-582737e9d14mr2570915b6e.51.1797550362702; Thu, 17
 Dec 2026 15:32:42 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:46 -0800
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
Message-ID: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 17/36] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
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

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_out_of_memory() to allow BPF programs to declare an
OOM proactively.

BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
kernel when no killable tasks remain or panic_on_oom is set, skip
sysctl_oom_kill_allocating_task, task_will_free_mem(current), and
oom_cpuset_eligible(), and suppress dump_header() noise.

Registered directly on BPF_PROG_TYPE_SYSCALL with a CAP_SYS_ADMIN kfunc
filter (extended to PSI tracepoints later in the series) so CAP_BPF-only
programs cannot SIGKILL arbitrary host tasks and bpf_oom_ops or arbitrary
tracing/LSM hooks cannot deadlock on oom_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged into the unified series and updated commit message for the
  CAP_SYS_ADMIN kfunc filter and dump_header() suppression.

v4 -> v5:
- Restrict bpf_out_of_memory() via a CAP_SYS_ADMIN kfunc filter so
  CAP_BPF-only BPF_PROG_TYPE_SYSCALL programs cannot SIGKILL arbitrary
  host tasks.
- Reject cgroup v1 memcgs with oom_kill_disable set
  (mem_cgroup_oom_kill_disabled()) with -EINVAL.
- Skip task_will_free_mem(current), oom_cpuset_eligible(), and
  dump_header() when is_bpf_declared_oom(oc) is set.

v3 -> v4:
- Registered directly on BPF_PROG_TYPE_SYSCALL instead of
  BPF_PROG_TYPE_UNSPEC.
- Moved BPF_OOM_FLAGS_ALL outside BTF-exported enum bpf_oom_flags.
- Added oc->bpf_declared guard against panic() and
  sysctl_oom_kill_allocating_task, clamped oc->totalpages in
  constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
  dying memcgs, and accounted MEMCG_OOM.

v3: https://lore.kernel.org/all/20260127024421.494929-10-roman.gushchin@linux.dev/
---
 include/linux/memcontrol.h |  16 +++++
 include/linux/oom.h        |  19 ++++++
 mm/oom_kill.c              | 125 +++++++++++++++++++++++++++++++++----
 3 files changed, 148 insertions(+), 12 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index bc30d7baecd7..234da9b472fd 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -545,6 +545,16 @@ static inline bool mem_cgroup_is_root(const struct mem_cgroup *memcg)
 	return (memcg == root_mem_cgroup);
 }
 
+static inline bool
+mem_cgroup_oom_kill_disabled(const struct mem_cgroup *memcg)
+{
+#ifdef CONFIG_MEMCG_V1
+	return READ_ONCE(memcg->oom_kill_disable);
+#else
+	return false;
+#endif
+}
+
 /**
  * mem_cgroup_shrink_is_root - is this a global or root-memcg shrink invocation?
  * @sc: shrink_control describing the current shrinker call
@@ -1143,6 +1153,12 @@ static inline bool mem_cgroup_is_root(const struct mem_cgroup *memcg)
 	return true;
 }
 
+static inline bool
+mem_cgroup_oom_kill_disabled(const struct mem_cgroup *memcg)
+{
+	return false;
+}
+
 static inline bool mem_cgroup_shrink_is_root(const struct shrink_control *sc)
 {
 	return true;
diff --git a/include/linux/oom.h b/include/linux/oom.h
index ca3192c42533..168b64dfb6ad 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -14,6 +14,12 @@ struct notifier_block;
 struct mem_cgroup;
 struct task_struct;
 
+enum bpf_oom_flags {
+	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK = BIT(0),
+};
+
+#define BPF_OOM_FLAGS_ALL	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK
+
 enum oom_constraint {
 	CONSTRAINT_NONE,
 	CONSTRAINT_CPUSET,
@@ -55,6 +61,9 @@ struct oom_control {
 #if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
 	/* Active BPF OOM handler name */
 	const char *bpf_handler_name;
+
+	/* Declared via BPF outside an allocation failure */
+	bool bpf_declared;
 #endif
 };
 
@@ -63,11 +72,21 @@ static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return oc->bpf_handler_name;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return oc->bpf_declared;
+}
 #else
 static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return NULL;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return false;
+}
 #endif
 
 extern struct mutex oom_lock;
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index a3075412a78b..70e6e56bb2fa 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -308,7 +308,8 @@ static int oom_evaluate_task(struct task_struct *task, void *arg)
 		goto next;
 
 	/* p may not have freeable memory in nodemask */
-	if (!is_memcg_oom(oc) && !oom_cpuset_eligible(task, oc))
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    !oom_cpuset_eligible(task, oc))
 		goto next;
 
 	/*
@@ -1026,7 +1027,8 @@ static void oom_kill_process(struct oom_control *oc, const char *message)
 	task_unlock(victim);
 
 	if (__ratelimit(&oom_rs)) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		dump_oom_victim(oc, victim);
 	}
 
@@ -1067,8 +1069,8 @@ static void check_panic_on_oom(struct oom_control *oc)
 		if (oc->constraint != CONSTRAINT_NONE)
 			return;
 	}
-	/* Do not panic for oom kills triggered by sysrq */
-	if (is_sysrq_oom(oc))
+	/* Do not panic for oom kills triggered by sysrq or BPF */
+	if (is_sysrq_oom(oc) || is_bpf_declared_oom(oc))
 		return;
 	dump_header(oc);
 	panic("Out of memory: %s panic_on_oom is enabled\n",
@@ -1105,7 +1107,7 @@ bool out_of_memory(struct oom_control *oc)
 	if (oom_killer_disabled)
 		return false;
 
-	if (!is_memcg_oom(oc)) {
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc)) {
 		blocking_notifier_call_chain(&oom_notify_list, 0, &freed);
 		if (freed > 0 && !is_sysrq_oom(oc))
 			/* Got some memory back in the last second. */
@@ -1117,7 +1119,7 @@ bool out_of_memory(struct oom_control *oc)
 	 * select it.  The goal is to allow it to allocate so that it may
 	 * quickly exit and free its memory.
 	 */
-	if (task_will_free_mem(current)) {
+	if (!is_bpf_declared_oom(oc) && task_will_free_mem(current)) {
 		mark_oom_victim(current);
 		queue_oom_reaper(current);
 		return true;
@@ -1140,7 +1142,8 @@ bool out_of_memory(struct oom_control *oc)
 		oc->nodemask = NULL;
 	check_panic_on_oom(oc);
 
-	if (!is_memcg_oom(oc) && sysctl_oom_kill_allocating_task &&
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    sysctl_oom_kill_allocating_task &&
 	    current->mm && !oom_unkillable_task(current) &&
 	    oom_cpuset_eligible(current, oc) &&
 	    current->signal->oom_score_adj != OOM_SCORE_ADJ_MIN) {
@@ -1160,14 +1163,16 @@ bool out_of_memory(struct oom_control *oc)
 	select_bad_process(oc);
 	/* Found nothing?!?! */
 	if (!oc->chosen) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		pr_warn("Out of memory and no killable processes...\n");
 		/*
 		 * If we got here due to an actual allocation at the
 		 * system level, we cannot survive this and will enter
 		 * an endless loop in the allocator. Bail out now.
 		 */
-		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc))
+		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
+		    !is_bpf_declared_oom(oc))
 			panic("System is deadlocked on memory\n");
 	}
 	if (oc->chosen && oc->chosen != (void *)-1UL)
@@ -1331,6 +1336,71 @@ __bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
 	return 0;
 }
 
+/**
+ * bpf_out_of_memory() - Declare an OOM condition and invoke OOM handling
+ * @memcg__nullable: target memory cgroup, or NULL for system-wide OOM
+ * @order: allocation page order (0..MAX_PAGE_ORDER), passed through to
+ *         bpf_oom_ops handlers as a memory-reclaim size hint
+ * @flags: bitmask of &enum bpf_oom_flags
+ *
+ * Synchronizes on oom_lock: waits (interruptible by fatal signals) when
+ * BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK is set, or returns -EBUSY immediately if
+ * oom_lock is contended. Root @memcg__nullable is normalized to NULL
+ * (system-wide OOM); dying memory cgroups are rejected with -EINVAL.
+ *
+ * Return: 1 if forward progress was made, 0 if not, or a negative errno on
+ * failure.
+ */
+__bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
+				  int order, u64 flags)
+{
+	struct oom_control oc = {
+		.gfp_mask = GFP_KERNEL,
+		.order = order,
+		.memcg = memcg__nullable,
+		.bpf_declared = true,
+	};
+	int ret;
+
+	if (flags & ~BPF_OOM_FLAGS_ALL)
+		return -EINVAL;
+
+	/*
+	 * Keep order so callers can signal a higher-order memory need to
+	 * reactive bpf_oom_ops handlers (or exercise high-order OOM policies).
+	 */
+	if (oc.order < 0 || oc.order > MAX_PAGE_ORDER)
+		return -EINVAL;
+
+	/*
+	 * is_memcg_oom() tests oc.memcg != NULL, so normalize root to NULL to
+	 * run system-wide OOM handling and avoid recording MEMCG_OOM or
+	 * consulting mem_cgroup_get_max() on the root cgroup.
+	 */
+	if (oc.memcg && mem_cgroup_is_root(oc.memcg))
+		oc.memcg = NULL;
+
+	if (oc.memcg && (memcg_is_dying(oc.memcg) ||
+			 mem_cgroup_oom_kill_disabled(oc.memcg)))
+		return -EINVAL;
+
+	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
+		ret = mutex_lock_killable(&oom_lock);
+		if (ret)
+			return ret;
+	} else if (!mutex_trylock(&oom_lock)) {
+		return -EBUSY;
+	}
+
+	if (oc.memcg)
+		memcg_memory_event(oc.memcg, MEMCG_OOM);
+
+	ret = out_of_memory(&oc);
+
+	mutex_unlock(&oom_lock);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_oom_kfuncs)
@@ -1358,16 +1428,47 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
 	.filter		= bpf_oom_kfunc_filter,
 };
 
+BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_declare_oom_kfuncs)
+
+static int bpf_declare_oom_syscall_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_declare_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
+static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+	.filter		= bpf_declare_oom_syscall_filter,
+};
+
 static int __init bpf_oom_init(void)
 {
 	int err;
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
 					&bpf_oom_kfunc_set);
-	if (err)
-		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+	if (err) {
+		pr_warn("error while registering struct_ops bpf oom kfuncs: %d\n", err);
+		return err;
+	}
 
-	return err;
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_declare_oom_syscall_kfunc_set);
+	if (err) {
+		pr_warn("error while registering syscall bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+
+	return 0;
 }
 late_initcall(bpf_oom_init);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

