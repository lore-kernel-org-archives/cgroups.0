Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259519;
	b=3EYTfuaEjpo08ABahudzPbUT7ZpCchWuMxxXQo6SkGsYUg37SCuTn54vWhExFswXgd8k
	 UwlRyte9KaI4YMpksvaOy82Vt8iY+GneVc2GhqbBDCkXC3F4gEgNFiXj+7p2KUQ68VLor
	 +Otdg3iCmlWMr2i9fWelRwvcu7Uqy7l5laPYvQMzqvGnVqpENKiPN3kl4taEqpns1MIbx
	 HaXKejZZrBilMDwU9LdmPsPzqqOb+yR/Qq6XjgkfR1xq553JlqfOj0pp7wZBQB6eZtyTY
	 smBjsBOiKLtRC5ImxRMWaPQfAOJ1M24dHw28y0UTkODOnWpnsRQXnBjTvgmtRGeQ+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259519;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3H4DlfJVrq9zudrIKdKUvPQr56+fa0IZcHQ0OBhzGM=;
	b=Wm44pKcG1JlSB6HntSiDLEH7VAFwkmT0c21bbbP5i4wnXGBZU3FJwLNo8QQOZT5UdTpx
	 sHH6Kpaw62TDvMpA5L16q0cxmEST3E6KGmwPOp8Bz8Z4o4wNt/jSyNphWbCIQh3SXDwhK
	 e7HoNufS6tpN+9bdDn/mFe19LJ3XHSnBBo/Mo93fXTLGgx8BLXUuMNSelCkBI8oWJDjms
	 xBgRBCe46MU6Wz5Ln7waNMeW/lGS2HjpRkZ5m5rct4RS576Av90B2v291Hzp9TR7BoRUa
	 fYAMGhwHonDz6VrabFkIgy88u5ervrBwoVO9gRvVw7vHAhDc6k7nvaeYadyWVg2KFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YAYxF70J;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0E9606BB9A;
	Mon, 14 Dec 2026 14:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0E9606BB9A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YAYxF70J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259514;
	bh=g3H4DlfJVrq9zudrIKdKUvPQr56+fa0IZcHQ0OBhzGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YAYxF70J98cD40/t8jMlls3SRgg//uMV2gJtii7buh41vMMwUxVwWNwb+zQbO9YWA
	 EitVj5CstnuZIRTAbM+gPGQlmrRKPPXldPuphh+hX6+qUcbiYnGXo6Ys5Z1x9HDku0
	 5rOcTDwWxORodmEG85OUdWa5FCtD8j7r0v0n0ACLP7EDStEYcKIwgUaos/XfwFtYrz
	 eGoSth2wOk0gmcpY5Erl66oXsoUT17K92xjtVfxG0w1czwc1BnqySTlBpjwIXv//In
	 bc/wSbaB8HCYMoOV7WUdlJfWcejwFwVx8qRezWIxeK3Ov02ia0jXzelHU08bSdID1w
	 /5PXCgL2/HURw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yy5QQyzffy;
	Mon, 14 Dec 2026 09:45:14 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v16 21/58] sched/deadline: Move a task's bandwidth only where room was made
Date: Mon, 14 Dec 2026 09:44:32 -0500
Message-ID: <8ba252d36441b74a1d990bd155c54ee97fdd4e91.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 7f51412a415d ("sched/deadline: Fix bandwidth check/update when
migrating tasks between exclusive cpusets") moves the bandwidth of a
deadline task at a cpuset attach. cpuset_can_attach() reserves it in
the destination root domain. set_cpus_allowed_dl() then frees it in the
source. As its changelog says, exclusive cpusets were then the only
way to restrict the affinity of a deadline task.

But set_cpus_allowed_dl() frees the bandwidth at any change of affinity
that leaves its root domain. The other changes make no room. Two of
these changes:
 - sched_setaffinity() with admission control off, in a cpuset that
   spans two root domains. With isolcpus=domain, the root cpuset does.
 - kthreads_online_cpu(), for a per-node kthread such as kswapd that an
   administrator made a deadline task. It moves the kthread to the
   first CPU of its node to come online, before that CPU is active.

The bandwidth is then added nowhere. The root domain where the task
runs would admit deadline tasks beyond its capacity. Its
SCHED_FLAG_RECLAIM tasks would reclaim too much. The release of the
task can remove the bandwidth there too. If its total_bw underflows,
turning admission control on fails with EBUSY instead. With cpusets,
each wrong count lasts until the next rebuild of the root domains. In
the kthread case, the CPU's activation rebuilds them, so the window is
the CPU online. In the other case, it lasts until a cpuset change, a
hotplug or a write of sched_rt_runtime_us. The kthread case was
reproduced on tip sched/core, with the hotplug held at
CPUHP_AP_KTHREADS_ONLINE. The other case was found by reading.

Fix this by moving the bandwidth only at a cpuset attach, which sets
SCA_DL_BW_RESERVED. Other changes only set a mask. It can span several
root domains, and a sleeping task gets its CPU at its next wakeup. So
the mask does not say where the task will run. The bandwidth stays
where it is counted, and its release removes it there.

Until the next rebuild, the task can then run in a root domain that
does not count it. "sched/deadline: Move a task's bandwidth to the root
domain it runs in", later in this series, fixes that. A backport needs
it too.

The release now warns about a bandwidth with no recorded CPU. Only an
attach to a mask with no active CPU still leaves that state. By
reading, an arm64 execve() can lead to it. "cgroup/cpuset: Reserve the
bandwidth in the root domain a task moves to" replaces that code later
in this series.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  2 ++
 kernel/cgroup/cpuset.c  | 14 +++++++++++++-
 kernel/sched/core.c     | 25 ++++++++++++++++++++++++-
 kernel/sched/deadline.c | 13 ++++++++-----
 kernel/sched/sched.h    |  2 ++
 5 files changed, 49 insertions(+), 7 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 6ba4a209b70d..cd511b555b04 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1970,6 +1970,8 @@ extern void __set_cpus_allowed_force(struct task_struct *p, const struct cpumask
  * Return: zero if successful, or a negative error code
  */
 extern int set_cpus_allowed_ptr(struct task_struct *p, const struct cpumask *new_mask);
+extern int set_cpus_allowed_bw_reserved(struct task_struct *p,
+					const struct cpumask *new_mask);
 extern int dup_user_cpus_ptr(struct task_struct *dst, struct task_struct *src, int node);
 extern void release_user_cpus_ptr(struct task_struct *p);
 extern int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask);
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fb2f78da9962..850ccca3a44d 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3256,6 +3256,7 @@ static cpumask_var_t cpus_attach;
 
 static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 {
+	bool reserved = false;
 	struct mm_struct *mm;
 
 	lockdep_assert_cpuset_lock_held();
@@ -3265,11 +3266,22 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	else
 		cpumask_andnot(cpus_attach, task_cpu_possible_mask(task),
 			       subpartitions_cpus);
+	/*
+	 * cpuset_can_attach() counted the deadline tasks that need a
+	 * bandwidth move, and cpuset_reserve_dl_bw() made room for them.
+	 * Run the same test here. Flag the move of such a task, so that
+	 * its bandwidth moves with it.
+	 */
+	if (dl_task(task) && dl_task_needs_bw_move(task, cs->effective_cpus))
+		reserved = true;
 	/*
 	 * can_attach beforehand should guarantee that this doesn't
 	 * fail.  TODO: have a better way to handle failure here
 	 */
-	WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
+	if (reserved)
+		WARN_ON_ONCE(set_cpus_allowed_bw_reserved(task, cpus_attach));
+	else
+		WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
 
 	if (cpuset_v2() && !attach_ctx.mems_updated)
 		return;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index fb3232adcb24..94c22fc40ad2 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3220,7 +3220,14 @@ static int __set_cpus_allowed_ptr_locked(struct task_struct *p,
 	}
 
 	if (!(ctx->flags & SCA_MIGRATE_ENABLE)) {
-		if (cpumask_equal(&p->cpus_mask, ctx->new_mask)) {
+		/*
+		 * @p can have this mask already, from sched_setaffinity()
+		 * without admission control. A move with SCA_DL_BW_RESERVED
+		 * must still reach set_cpus_allowed_dl(). Else both the
+		 * source and the destination count the bandwidth.
+		 */
+		if (cpumask_equal(&p->cpus_mask, ctx->new_mask) &&
+		    !(ctx->flags & SCA_DL_BW_RESERVED)) {
 			if (ctx->flags & SCA_USER)
 				swap(p->user_cpus_ptr, ctx->user_mask);
 			goto out;
@@ -3293,6 +3300,22 @@ int set_cpus_allowed_ptr(struct task_struct *p, const struct cpumask *new_mask)
 }
 EXPORT_SYMBOL_GPL(set_cpus_allowed_ptr);
 
+/*
+ * Set the affinity of @p to @new_mask, as set_cpus_allowed_ptr() does.
+ * Also move the deadline bandwidth of @p to the root domain of
+ * @new_mask. The caller must have made room for it there. Return 0 on
+ * success, or a negative error code.
+ */
+int set_cpus_allowed_bw_reserved(struct task_struct *p, const struct cpumask *new_mask)
+{
+	struct affinity_context ac = {
+		.new_mask  = new_mask,
+		.flags     = SCA_DL_BW_RESERVED,
+	};
+
+	return __set_cpus_allowed_ptr(p, &ac);
+}
+
 /*
  * Change a given task's CPU affinity to the intersection of its current
  * affinity mask and @subset_mask, writing the resulting mask to @new_mask.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index fea152ed7e5c..969b4c3ffb9f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -381,6 +381,7 @@ static void dl_task_release_bw(struct task_struct *p)
 	if (!list_empty(&dl_se->dl_departed_node))
 		list_del_init(&dl_se->dl_departed_node);
 	cpu = dl_se->dl_bw_cpu;
+	WARN_ON_ONCE(dl_se->dl_bw && cpu < 0);
 	if (cpu >= 0 && dl_se->dl_bw_gen == dl_bw_gen) {
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
@@ -3753,12 +3754,14 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	WARN_ON_ONCE(!dl_task(p));
 
 	/*
-	 * Migrating a SCHED_DEADLINE task between exclusive
-	 * cpusets (different root_domains) entails a bandwidth
-	 * update. We already made space for us in the destination
-	 * domain (see cpuset_can_attach()).
+	 * Move the bandwidth of @p to another root domain only when the
+	 * caller made room for it there: cpuset_attach_task(), through
+	 * set_cpus_allowed_bw_reserved(). Without SCA_DL_BW_RESERVED, the
+	 * bandwidth stays where it is counted until the next rebuild of
+	 * the accounting.
 	 */
-	if (dl_task_needs_bw_move(p, ctx->new_mask)) {
+	if ((ctx->flags & SCA_DL_BW_RESERVED) &&
+	    dl_task_needs_bw_move(p, ctx->new_mask)) {
 		unsigned int src_cpu = dl_task_root_domain_cpu(p);
 		struct dl_bw *src_dl_b = &rcu_dereference_root_domain(cpu_rq(src_cpu)->rd)->dl_bw;
 		unsigned int cpu;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index fab407b1a523..c492de6ccc3c 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3102,6 +3102,8 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 #define SCA_MIGRATE_ENABLE	0x04
 #define SCA_USER		0x08
 #define SCA_DL_CHECK		0x10
+/* The caller made room for the deadline bandwidth in the new root domain. */
+#define SCA_DL_BW_RESERVED	0x20
 
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
-- 
2.47.3

