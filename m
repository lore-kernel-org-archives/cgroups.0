Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008627;
	b=S+ZmUzvDenPMuIPhBwkFxktORcles1wBOmPjWsUOofxjPpjTp/GH54m4GPBrUPzw4aFT
	 7YaEUc+FPtG5D8r9wHR6prb6OxavutFiiqLHV1oKqlaYhYzWyd7yVMus72B6NWtj5pLMW
	 tSrVCjggLRjxNMl2+m6JgaN2gkLkSx1Sjjse6ZEAPFm1B7XcMGG7wd5R5htzFjV+qhkfk
	 CZjTSK2qNZjGpE9Pp2JLLdm4bmxeW9gfQqLP+RxHvrxM2MhN8tuNXHVvkIB1AI64p2nus
	 o470s9AoqU6s6Z4FmXSM+a/kLWxhAmzEqzh7OgkdP99HWk+1G18dTI53MKhWpzu3r0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008627;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8+6U/1w915DBBSzpeOVdog9Hhs7ekDZYSSFDe353i18=;
	b=cGZIw5arVdontKTV/7TYt1mcu61W6ae9xTCFDB25LiND9fasASI/b23U6CqPMGcMYwhQ
	 3EMv7wfzJ3HDSp5L6dp7aSP+hICCy5lDhk3ggCa0tb7bxbwAwM9F5L2Cq/92zHbjwsGa2
	 P1+5RDHCtqm8B/gxwsl9BsP9MAjqW0xsrDFtrRpE81ZZf2NoDWnlfKvN1hhNyXtWcVqP+
	 H/ZHe6daUot4/izzbYG07Y0TmT/CagQsQTZiJRnNqaKn1518rFiIeo1Cj0oOe8wI/U/RM
	 26qRILQgQMimewvX2mpYe/F6OqaaPbxTikBFvIhGhwGxUWkBIIJ+2y7dX31Ke/WGGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="GZmp/eKb";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB79E60A2633;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB79E60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GZmp/eKb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008620;
	bh=8+6U/1w915DBBSzpeOVdog9Hhs7ekDZYSSFDe353i18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GZmp/eKbzb4iFyXJK3YOtGMfQ/zeKC+sgHmUSo57aEBefADS0GGfALToI2+eup4di
	 wmlSsk73NPacmxKIMU0ij/jl6jAKWVHkgvDVINpQ03RX5B0EOmHp9W9B155o8nz2i7
	 jeJfCk63hh2FoTGcF1VWIjV8OiBKKLJ80j43WGvJWrBUSjwxT8rqtpHJ8EoBLo6TqY
	 872Qdtw8O7B26yYuK++Hpry+PWtqgsn0bNJ4rMSq8K1M+XGqJ00n542ujwmdgTngUR
	 1vunpzAz98sqzexY9LLJfs7Pa1UvMf4TpbeQ6Hhy7jdtmXRngd6JnEjlmLzrRuGJ82
	 0+tW8Vhh5shbQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB41RtmzfJV;
	Fri, 11 Dec 2026 12:03:40 -0500 (EST)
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
Subject: [PATCH v15 21/58] sched/deadline: Move a task's bandwidth only where room was made
Date: Fri, 11 Dec 2026 12:02:56 -0500
Message-ID: <78f2f051581fa475346bcd5b37b244863ddf7fc9.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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
index d285a12db42c..9ac52fe5d86e 100644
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
index 0fb0d7c105d7..73403cbb656e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3101,6 +3101,8 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 #define SCA_MIGRATE_ENABLE	0x04
 #define SCA_USER		0x08
 #define SCA_DL_CHECK		0x10
+/* The caller made room for the deadline bandwidth in the new root domain. */
+#define SCA_DL_BW_RESERVED	0x20
 
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
-- 
2.47.3

