Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550386;
	b=LfOnUoDPPsLYB3h+wOHtBeg68bnJnXXFMn7r+9YQlfUQ0vkYifsy4TqmDA0Z8PMDdXsh
	 PscKGIJASLCsZulYqz78pUWCEyOZUXsG0p4aU/O5r/AUqMkCWCxl7H94nnKXgnFhU7GOQ
	 SNKCnQEMGbD7qcJG4MPsRA7fdcquNm+SOjWKoOOVOiDVeVIEvGHH56IiDFcwUTRSusXeD
	 mbrZ7u8r+Z5DRbp7az/7Tkapv1s62BaRxXoqwQjQJ8hInz24VLo4qs28S3V2poSv72vF3
	 KMwZvf2iZiB4kOpOjKQuVo2rQFvGCCVPotFHeIYfGM5ctzO03I/JrM4XsFpk7aK4MYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
	b=RK9RywBZ0NizxhBQZPqx/ner+Gaw6OvicrkbAHpkGvUE44XHnQPm74Gf2xl+NseytW9q
	 HwFg4h2bMAgZlTAmXBDI54dUPFqCDMdUuRuTDAvMvNMJoIhTOrJQnjvzlkkf9EXKt36qJ
	 wvUq4YTLBM00vplmEqZHAnhrOgWQr5V3XNZhhmbquVlcMOYz2QFhpRyFTyCtDTbkEs2uH
	 kM9bIBWfP1zGpyOPX7NwAHHagukWmZfqXyByrSXSOUC+vQxE+m3j/fP6PIWb4vObQY7so
	 hBcuP5Envb/xkU2aB5KhNClsHmb4hUJ21JyK9crvFce7Bii75awptz4Y0MOpUNil4XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WE9SWsLi;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF770607688D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF770607688D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WE9SWsLi
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4566537e644so1560887fac.0
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550385; x=1798155185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
        b=WE9SWsLieGdfqIefFfOtwlSCsRgJyrhqu7tRDQKwHzNSvsZI1lrTiWYRfhvDZRJxhZ
         iOtbveEG8N5c2MjPrAIQgf/N1xsfW9smWEdPCOQySUAIWXlGc28+ShcjiYZqZJKu7UVW
         fo/fQQ27vsJx3U9Gp3hAM0OG4MT3sTccOufC3xjgVG6/g3HwX68HGRP25aGSRxs3wzPm
         36zCC+OzK7RA8sCzt0uZGszaounQ319gExjmm4yr+f3+h4Q+f2kKLAJiNoo48st1ZVLk
         Ntpk7dxkEkgEYMybBVkmH0JQbPnmV2uHqwow1iOdSKKp2gilkV+EgTIXZDA0ryrevWFL
         eX+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550385; x=1798155185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
        b=CXAgG+0wHLp5TElvNPqTFL5av1rttpaspLUJKQPEow4NrIpojNShaRUUlHNAR+ujPM
         hBiCZGdEhic99rmHx0PqG8p92QkEvQTwox//RVVpcIS8HM5by5qLwYNCKkZCKruxQpHe
         XWtLCaU3ua9eQfxuCeoXBwFMifQN2i1fzFN0sOZuGQmJvCzUmkZ2TRvZL1HFC9caIQSI
         ecp3B4YBagvNoet6+cLFtIpv6BhMxd5Oi4AKlLG4Rzq3Y5/gWP9zBicEL4uj7n/W43XS
         WHPqB+iVsGEeqzeKCGzTbrKDNvmmDN/IJhbExaZSgLLbQBmdD7ODBc3/98KlTv1K/vi/
         5iHA==
X-Forwarded-Encrypted: i=1; AL+hErGuXwFyduQpM02vaFS7LMONAHUcJg8dj6SLCYLd9krnHwXcxmWkf3ycy3EmRI4FS06HQ73O1tuJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEr8/rSi+jBFrMjG0NtXZDYoYzNsKS2ufYllRQjLnbkzZxINikX
	TJBuzBf9gJ0eRjnYhQTW4a4CikmjskcbyG+ROhMkBqGlgNLVwa9BaIBjMflUXxyMWvneGUwZVwo
	VDvyqGsPZZw==
X-Received: from ilben20-n1.prod.google.com ([2002:a05:6e02:5114:10b0:550:20ce:9237])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c23c:b0:572:ab7c:3928
 with SMTP id 5614622812f47-582730c9349mr3304423b6e.38.1797550384333; Thu, 17
 Dec 2026 15:33:04 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:03 -0800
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
Message-ID: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 34/36] mm, bpf: introduce bpf_mem_cgroup_raise_max()
 kfunc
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

Allow bpf_oom_ops handlers and proactive SYSCALL/PSI programs to resolve
memory cgroup pressure by increasing a non-root cgroup's memory.max
limit via bpf_mem_cgroup_raise_max(memcg, max_bytes).

This kfunc is kept in the series (per Michal Hocko's v3 suggestion) as a
building block for custom BPF OOM policies, though it is not yet
integrated into any of the built-in BPF OOMd policies.

Only strictly higher limits are permitted so updating memory.max never
triggers synchronous reclaim or recursive OOMs while oom_lock is held.
On cgroup v2 the update uses try_cmpxchg(); on cgroup v1,
memcg1_raise_max() uses mutex_trylock(&memcg_max_mutex) (returning
-EBUSY on contention to avoid inverting with cpu_hotplug_lock under
oom_lock), enforces memory.max <= memsw.max, and wakes waiters via
memcg1_oom_recover().

The kfunc is registered with KF_SLEEPABLE (avoiding softirq deadlocks
on cgwb_domain.lock, interrupt-context mutex_trylock() on cgroup v1,
and PREEMPT_RT sleeping spinlocks) and allowlisted in
bpf_oom_sleepable_kfuncs for BPF_PROG_TYPE_SYSCALL, bpf_oom_ops
(BPF_PROG_TYPE_STRUCT_OPS), and tp_btf/psi_avgs_work_tp
(BPF_PROG_TYPE_TRACING, via sleepable bpf_wq/bpf_task_work callbacks),
each gated by a filter requiring CAP_SYS_ADMIN.

When invoked from handle_out_of_memory() returning > 0,
try_charge_memcg() immediately retries against the expanded limit and
succeeds without terminating any task.

Suggested-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Moved after the PSI policy patches and noted the kfunc is not yet
  integrated into any built-in BPF OOMd policy.
- Pulled the tp_btf/psi_avgs_work_tp registration hunk verbatim from
  "mm, bpf: allow calling bpf_out_of_memory() from a PSI tracepoint" so
  reordering preserves bisectability.
- Marked bpf_mem_cgroup_raise_max KF_SLEEPABLE and allowlisted it in
  bpf_oom_sleepable_kfuncs.

v4 -> v5:
- Restricted bpf_mem_cgroup_raise_max to BPF_PROG_TYPE_SYSCALL,
  bpf_oom_ops, and tp_btf/psi_avgs_work_tp with CAP_SYS_ADMIN filters
  (instead of BPF_PROG_TYPE_UNSPEC).
- Use mutex_trylock(&memcg_max_mutex) in memcg1_raise_max() (returning
  -EBUSY on contention) to avoid a lock ordering inversion with
  cpu_hotplug_lock under oom_lock.
---
 include/linux/memcontrol.h |   7 ++
 mm/bpf_memcontrol.c        | 128 ++++++++++++++++++++++++++++++++++++-
 mm/bpf_oom.c               |   1 +
 mm/memcontrol-v1.c         |  17 +++++
 mm/memcontrol-v1.h         |   6 ++
 mm/memcontrol.c            |  38 +++++++++++
 6 files changed, 196 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 234da9b472fd..8e6fa4e5bec3 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1012,6 +1012,7 @@ void mod_memcg_lruvec_state(struct lruvec *lruvec,
 			    enum node_stat_item idx, int val);
 
 void mem_cgroup_flush_stats(struct mem_cgroup *memcg);
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg);
 
 void mod_lruvec_kmem_state(void *p, enum node_stat_item idx, int val);
@@ -1549,6 +1550,12 @@ static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
 	return true;
 }
 
+static inline int mem_cgroup_raise_max(struct mem_cgroup *memcg,
+				       unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int mem_cgroup_init(void) { return 0; }
 #endif /* CONFIG_MEMCG */
 
diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
index d8f579c28560..4e3f13cbf0a2 100644
--- a/mm/bpf_memcontrol.c
+++ b/mm/bpf_memcontrol.c
@@ -206,6 +206,29 @@ __bpf_kfunc long bpf_proactive_reclaim(struct mem_cgroup *memcg,
 	return nr_reclaimed * PAGE_SIZE;
 }
 
+/**
+ * bpf_mem_cgroup_raise_max() - Increase a memory cgroup's memory.max limit
+ * @memcg: target non-root memory cgroup
+ * @max_bytes: new limit in bytes (truncated to PAGE_SIZE; clamped to
+ *             PAGE_COUNTER_MAX, which represents unlimited/"max" -- callers
+ *             may pass U64_MAX)
+ *
+ * Allows a BPF OOM policy (or proactive program) to resolve a memcg OOM
+ * non-destructively by raising memory.max instead of terminating a task.
+ * Only strictly higher limits are accepted so no reclaim is needed while
+ * holding oom_lock. On cgroup v1, enforces memory.max <= memsw.max.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_mem_cgroup_raise_max(struct mem_cgroup *memcg,
+					 u64 max_bytes)
+{
+	unsigned long max_pages = min_t(u64, max_bytes >> PAGE_SHIFT,
+					PAGE_COUNTER_MAX);
+
+	return mem_cgroup_raise_max(memcg, max_pages);
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_memcontrol_kfuncs)
@@ -225,6 +248,10 @@ BTF_KFUNCS_START(bpf_memcontrol_reclaim_kfuncs)
 BTF_ID_FLAGS(func, bpf_proactive_reclaim, KF_SLEEPABLE)
 BTF_KFUNCS_END(bpf_memcontrol_reclaim_kfuncs)
 
+BTF_KFUNCS_START(bpf_memcontrol_raise_max_kfuncs)
+BTF_ID_FLAGS(func, bpf_mem_cgroup_raise_max, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_memcontrol_raise_max_kfuncs)
+
 static const struct btf_kfunc_id_set bpf_memcontrol_kfunc_set = {
 	.owner          = THIS_MODULE,
 	.set            = &bpf_memcontrol_kfuncs,
@@ -235,6 +262,80 @@ static const struct btf_kfunc_id_set bpf_memcontrol_reclaim_kfunc_set = {
 	.set            = &bpf_memcontrol_reclaim_kfuncs,
 };
 
+static int bpf_memcg_raise_max_syscall_filter(const struct bpf_prog *prog,
+					      u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_syscall_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_syscall_filter,
+};
+
+#ifdef CONFIG_CGROUP_BPF
+BTF_ID_LIST_SINGLE(bpf_memcg_oom_ops_ids, struct, bpf_oom_ops)
+
+static int bpf_memcg_raise_max_ops_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS &&
+	    bpf_memcg_oom_ops_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_memcg_oom_ops_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_ops_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_ops_filter,
+};
+#endif /* CONFIG_CGROUP_BPF */
+
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+BTF_ID_LIST_SINGLE(bpf_memcg_psi_tp_ids, typedef, btf_trace_psi_avgs_work_tp)
+
+static int bpf_memcg_raise_max_tp_filter(const struct bpf_prog *prog,
+					 u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (prog->type == BPF_PROG_TYPE_TRACING &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP &&
+	    !prog->aux->dst_prog &&
+	    bpf_memcg_psi_tp_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_memcg_psi_tp_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_tp_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_tp_filter,
+};
+#endif /* CONFIG_PSI && CONFIG_BPF_EVENTS */
+
 static int __init bpf_memcontrol_init(void)
 {
 	int err;
@@ -248,8 +349,33 @@ static int __init bpf_memcontrol_init(void)
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
 					&bpf_memcontrol_reclaim_kfunc_set);
-	if (err)
+	if (err) {
 		pr_warn("error registering bpf reclaim kfuncs: %d\n", err);
+		return err;
+	}
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_memcontrol_raise_max_syscall_set);
+	if (err) {
+		pr_warn("error registering bpf raise_max syscall kfuncs: %d\n", err);
+		return err;
+	}
+
+#ifdef CONFIG_CGROUP_BPF
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
+					&bpf_memcontrol_raise_max_ops_set);
+	if (err) {
+		pr_warn("error registering bpf raise_max struct_ops kfuncs: %d\n", err);
+		return err;
+	}
+#endif
+
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING,
+					&bpf_memcontrol_raise_max_tp_set);
+	if (err)
+		pr_warn("error registering bpf raise_max tracing kfuncs: %d\n", err);
+#endif
 
 	return err;
 }
diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
index 5ae6c10caef8..8c8b5cc3b19b 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -129,6 +129,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
 BTF_ID(func, bpf_oom_kill_process)
+BTF_ID(func, bpf_mem_cgroup_raise_max)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..f56542e47c57 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1418,6 +1418,23 @@ void vmpressure_unregister_event(struct mem_cgroup *memcg,
 
 static DEFINE_MUTEX(memcg_max_mutex);
 
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	int ret = 0;
+
+	if (!mutex_trylock(&memcg_max_mutex))
+		return -EBUSY;
+	if (max_pages <= memcg->memory.max || max_pages > memcg->memsw.max)
+		ret = -EINVAL;
+	else
+		WRITE_ONCE(memcg->memory.max, max_pages);
+	mutex_unlock(&memcg_max_mutex);
+
+	if (!ret)
+		memcg1_oom_recover(memcg);
+	return ret;
+}
+
 static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 				 unsigned long max, bool memsw)
 {
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..3c22f124a5dc 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -63,6 +63,7 @@ enum res_type {
 bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked);
 void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked);
 void memcg1_oom_recover(struct mem_cgroup *memcg);
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 
 void memcg1_commit_charge(struct folio *folio, struct mem_cgroup *memcg);
 void memcg1_uncharge_batch(struct mem_cgroup *memcg, unsigned long pgpgout,
@@ -106,6 +107,11 @@ static inline bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
 }
 static inline void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked) {}
 static inline void memcg1_oom_recover(struct mem_cgroup *memcg) {}
+static inline int memcg1_raise_max(struct mem_cgroup *memcg,
+				   unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void memcg1_commit_charge(struct folio *folio,
 					struct mem_cgroup *memcg) {}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..ecbf5368ea93 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5032,6 +5032,44 @@ static int memory_max_show(struct seq_file *m, void *v)
 		READ_ONCE(mem_cgroup_from_seq(m)->memory.max));
 }
 
+/**
+ * mem_cgroup_raise_max() - Increase a memory cgroup's hard limit
+ * @memcg: target non-root memory cgroup
+ * @max_pages: new limit in pages (must exceed current memory.max)
+ *
+ * Safe to call from OOM handler context while oom_lock is held: only
+ * increases are permitted, so no stock draining or reclaim is required.
+ * On cgroup v1, enforces the memory.max <= memsw.max invariant under
+ * memcg_max_mutex.
+ *
+ * Return: 0 on success, or -EINVAL if @memcg is root/dying or @max_pages
+ * does not satisfy limit bounds.
+ */
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	unsigned long old;
+
+	if (!memcg || mem_cgroup_is_root(memcg) || memcg_is_dying(memcg))
+		return -EINVAL;
+
+	max_pages = min_t(unsigned long, max_pages, PAGE_COUNTER_MAX);
+	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		int ret = memcg1_raise_max(memcg, max_pages);
+
+		if (ret)
+			return ret;
+	} else {
+		old = READ_ONCE(memcg->memory.max);
+		do {
+			if (max_pages <= old)
+				return -EINVAL;
+		} while (!try_cmpxchg(&memcg->memory.max, &old, max_pages));
+	}
+
+	memcg_wb_domain_size_changed(memcg);
+	return 0;
+}
+
 static ssize_t memory_max_write(struct kernfs_open_file *of,
 				char *buf, size_t nbytes, loff_t off)
 {
-- 
2.98.0.rc1.299.g237ac43ce3-goog

