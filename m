Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=WE1ZSQL8Lr2HV0VO9ZhWnpc7gZgxvOcTE4XoR9GD9k1+zFpznX0t7gmJjpKfJsA9Zihk
	 t4cJHiAWHqYA7hGby6wAt+xtZwfAwQzP8R/HgmBcjZHr1tl2UNPvsc+wT/Hldsf5eKUVY
	 BBjH3u2vF3SSzsLypcelDY+esWkNlC8btoEU/bdU+ppW+tfhETFTpqQkxhsXhJ3FeXz36
	 PfKH1sMac/I0Y8dedMl/Ib+RsW9Z9rmK/DbtF1pJIeY3iSdDgiTQh5YuJFwjqGbhM4vsp
	 NjqbLaXWR6gH0tO3z3IZ9PH/fnRfeycznchV3NDRDhkzztzNqXno6hHTc87zVaOVEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2QbHsT6CKksljQzUXsWucK+N9bdHrnU+Ug0kB9XXHVc=;
	b=d6HlQft5CaCB1xlxIKzgsd0yr8sctyon4T/gLzav1KPZhxgXnnmzTAgLUF5z80HfvY8g
	 aeitDiF1XXkAbWZNERnpSZ404CLtFYeqrUmhWYkgVX0sMNr63axhaSXvzk2geLbw5T7Rh
	 PQqjAjsKfIVC7lybS5M8Me0ed3oib6z5+hXJWxGA3Pb8+LPug+YvtxQcBV2jPBkZ1azgv
	 xd81ZQ9jcM+zyjjxGWi2NBj0SlUPSWGvxlt5Va8a1B3iCkpKQRIRotW4KbAUrdeevUqye
	 WZZ56SIqnh84r/vUq9tElh4jWPfPV22HCyUBd6/EO1wzfWc+J/jkT+HWxGxCd1ExGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=b6IH7Tl4;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FBB606A6B1;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FBB606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=b6IH7Tl4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008618;
	bh=2QbHsT6CKksljQzUXsWucK+N9bdHrnU+Ug0kB9XXHVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b6IH7Tl46ep1u3zB/PP9IUINV4WUGX34QRO6G8f2RFWg5hFloYemqu1ZeQruy/duy
	 N/zw3lJZmmfDrnYtYVRJDwdgKKq1VKllVqsMhLnFkWIzOnMhBsRaCeOuAf9oLlv3UG
	 lj91hrX/WCGSDP8z46MEp7SnbPa1OvzyfavdcChYyQI6r8vUygoSSCbwyQFQ40Ygaf
	 abDgVIH55cil8K9CYQEYNLPcX9MUcgVIKEtWFi1jp29D507gxP6AA2mrPz+TWskjzG
	 loAPnTL6R/w0taJOpKaC9KXN7hkPTWNW72PGea4hyB9lfQeqTNA2x1XdRkKc25Wxuw
	 GVwWORBAVqs8A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB22lBBzfFc;
	Fri, 11 Dec 2026 12:03:38 -0500 (EST)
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
Subject: [PATCH v15 12/58] sched/deadline: Keep departing bandwidth across a root domain rebuild
Date: Fri, 11 Dec 2026 12:02:47 -0500
Message-ID: <bfe267c12f8644130a6287138c29b3e7729e0bb4.1797008330.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE, or dies, before its 0-lag time
keeps its bandwidth in total_bw until that time. Releasing it earlier
could break the guarantees of the other deadline tasks. Such a task is
called departed below. At the 0-lag time, inactive_task_timer() removes
the bandwidth from the root domain of the task's CPU.

That choice comes from task_dead_dl(). It released the bandwidth of a
dying task at once: "Since we are TASK_DEAD we won't slip out of the
domain!". Commit 387e31300b57 ("sched/deadline: Fix the update of the
total -deadline utilization") moved the release to the timer, also for
a task that leaves SCHED_DEADLINE. Such a task keeps running and can
move. The root domains can also change before the timer fires. The
bandwidth can then lose its root domain in three ways:

 - CPU hotplug or a cpuset partition change rebuilds the accounting.
   Since commit f9a25f776d78 ("cpusets: Rebuild root domain deadline
   accounting information"), the rebuild counts the deadline tasks of
   the cpusets. A departed task is not among them. The rebuild drops the
   bandwidth, and the timer then removes it once more.
 - The task moves to another root domain. The timer removes the
   bandwidth from that one, which never had it.
 - sched_setattr() brings the task back. Its admission removes the old
   bandwidth from the root domain the task is in now. A priority
   inheritance boost cancels the timer, and then a sched_setattr()
   during the boost removes nothing. The old bandwidth leaks.

A root domain that loses bandwidth admits deadline tasks beyond its
capacity, and they can miss their deadlines. In testing on v7.3, a
one-CPU partition root admitted two tasks of 600ms every second. If
its total_bw wraps below 0, it refuses small requests and admits large
ones. A root domain that keeps extra bandwidth refuses tasks that would
fit. Both last until the next rebuild.

Fix this by keeping each departed task on dl_departed_list until its
0-lag time, with a CPU of the root domain that counts its bandwidth. A
rebuild puts the bandwidth back there, and the release removes it from
there. The record is a CPU because a rebuild frees the root domains.
The CPU still leads to the root domain that replaces the old one. If
it goes offline, the rebuild first records another active CPU of that
root domain. A counter of rebuilds, dl_bw_gen, keeps a release from
removing a bandwidth that a rebuild dropped.

dl_departed_lock is global, because a rebuild frees the root domains.
Wakeups and migrations within a root domain do not take it. The timer
takes it in hard interrupt context, so it is held with interrupts off.
A rebuild holds it across the whole clear of the root domains, so that
a release never sees a clear half done. Interrupts then stay off while
the clear walks every possible CPU and every departed task.

These limits remain:
 - The comment above dl_departed_list lists three cases where a
   rebuild still drops the bandwidth. Later patches of this series
   close all but one: a root domain with no active CPU left. The
   offline of such a last CPU is refused. By reading, one window is
   left. After that check, sched_setattr() can make a task on that CPU
   a deadline task. The task can then depart before the rebuild.
 - A task that comes back in another root domain is counted in both,
   until sched_setattr() removes the old bandwidth after the admission.
   By reading, an admission which does not hold cpuset_mutex can see
   this window. After the later patches of this series, only a CPU
   offline and a sched_rt sysctl write do.
 - A cpuset write can put the recorded CPU in a new partition root.
   The rebuild then counts the bandwidth there without a test for
   room, until the 0-lag time. Over capacity, extra_bw of these CPUs
   wraps below 0, and a SCHED_FLAG_RECLAIM task can reclaim too much.

These two patches, later in this series, add the test cases that
cover it:
 - "selftests/sched: Test SCHED_DEADLINE bandwidth across a root
   domain rebuild";
 - "selftests/sched: Test the root domain rebuild in deadline_bw_test".

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")
Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h          |  18 ++
 include/linux/sched/deadline.h |   7 +-
 kernel/cgroup/cpuset.c         |  12 +-
 kernel/sched/deadline.c        | 375 +++++++++++++++++++++++++++++----
 kernel/sched/topology.c        |   9 +
 5 files changed, 370 insertions(+), 51 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..d0a6d99d18c9 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -739,6 +739,24 @@ struct sched_dl_entity {
 	 */
 	struct hrtimer			inactive_timer;
 
+	/*
+	 * A task that leaves SCHED_DEADLINE, or dies, before its "0-lag
+	 * time" keeps its bandwidth in its root domain until the inactive
+	 * timer removes it. Meanwhile, @dl_departed_node links the task on
+	 * the list that a rebuild of the root domains' accounting reads.
+	 * @dl_departed_cpu is a CPU of the root domain that counts the
+	 * bandwidth. It stays recorded while priority inheritance boosts the
+	 * task back into the class. It is -1 before the task departs, and
+	 * after the release of its bandwidth.
+	 *
+	 * @dl_bw_gen is the value of the global rebuild counter, dl_bw_gen,
+	 * when the bandwidth was last counted or released. If a rebuild
+	 * dropped the bandwidth since, there is nothing to remove.
+	 */
+	struct list_head		dl_departed_node;
+	int				dl_departed_cpu;
+	unsigned int			dl_bw_gen;
+
 	/*
 	 * Bits for DL-server functionality. Also see the comment near
 	 * dl_server_update().
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index b3b9d8b93940..f88800f7139f 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -30,10 +30,10 @@ static inline bool dl_time_before(u64 a, u64 b)
 }
 
 struct root_domain;
+extern void dl_bw_rebuild_begin(void);
 extern void dl_add_task_root_domain(struct task_struct *p);
 extern void dl_clear_root_domain(struct root_domain *rd);
-extern void dl_clear_root_domain_cpu(int cpu);
-extern void dl_clear_def_root_domain(u64 cookie);
+extern void dl_clear_root_domains(void);
 /*
  * Return whether moving DL task @p to @new_mask requires moving DL
  * bandwidth accounting between root domains. This helper is specific to
@@ -46,9 +46,6 @@ extern bool dl_task_needs_bw_move(struct task_struct *p,
 
 extern bool dl_task_clear_overrun(struct task_struct *p);
 
-extern u64 dl_cookie;
-extern bool dl_bw_visited(int cpu, u64 cookie);
-
 static inline bool dl_server(struct sched_dl_entity *dl_se)
 {
 	return dl_se->dl_server;
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 7529eea70003..f063b6f8c32a 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -985,23 +985,15 @@ void dl_rebuild_rd_accounting(void)
 {
 	struct cpuset *cs = NULL;
 	struct cgroup_subsys_state *pos_css;
-	int cpu;
-	u64 cookie = ++dl_cookie;
 
 	lockdep_assert_cpuset_lock_held();
 	lockdep_assert_cpus_held();
 	lockdep_assert_held(&sched_domains_mutex);
 
+	dl_clear_root_domains();
+
 	rcu_read_lock();
 
-	for_each_possible_cpu(cpu) {
-		if (dl_bw_visited(cpu, cookie))
-			continue;
-
-		dl_clear_root_domain_cpu(cpu);
-	}
-	dl_clear_def_root_domain(cookie);
-
 	cpuset_for_each_descendant_pre(cs, pos_css, &top_cpuset) {
 
 		if (cpumask_empty(cs->effective_cpus)) {
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index be113278fdb7..5805a30492b4 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -155,7 +155,13 @@ static inline unsigned long dl_bw_capacity(int i)
 	}
 }
 
-bool dl_bw_visited(int cpu, u64 cookie)
+/*
+ * Used for dl_bw check and update, used under sched_rt_handler()::mutex and
+ * sched_domains_mutex.
+ */
+static u64 dl_cookie;
+
+static bool dl_bw_visited(int cpu, u64 cookie)
 {
 	struct root_domain *rd = rcu_dereference_root_domain(cpu_rq(cpu)->rd);
 
@@ -209,6 +215,166 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
 	       cap_scale(dl_b->bw, cap) < dl_b->total_bw - old_bw + new_bw;
 }
 
+/*
+ * A task that leaves SCHED_DEADLINE, or dies, before its 0-lag time keeps
+ * its bandwidth in total_bw until that time. Then the inactive timer
+ * removes it. Meanwhile the task may run anywhere, under another policy.
+ * The timer holds a reference to it.
+ *
+ * A rebuild of the root domains' accounting (dl_clear_root_domains() and
+ * dl_add_task_root_domain()) does not find such a task among the deadline
+ * tasks of the cpusets. So dl_departed_list holds these tasks, from their
+ * departure to their timer. The rebuild puts their bandwidth back in the
+ * root domain of the CPU recorded for each one.
+ *
+ * dl_bw_gen counts the rebuilds of the accounting.
+ * dl_clear_root_domains() increments it. Each task records in
+ * dl_se->dl_bw_gen the value of dl_bw_gen when its bandwidth was last
+ * counted or released. Only equality is compared, so a wrap of the
+ * counter is harmless: a stale value would need 2^32 rebuilds to
+ * compare equal again. During a rebuild, the value of a task means:
+ *
+ *  - Equal: the bandwidth is counted already, or it was released since
+ *    the clear. The cpuset walk skips the task.
+ *  - One less: the clear wiped the bandwidth. The clear puts back a
+ *    departed task, and the walk counts a task in the class.
+ *  - Older: an earlier rebuild dropped the bandwidth. A departed task
+ *    stays out. A task in the class is counted again.
+ *
+ * Outside a rebuild, a release removes the bandwidth only if the value is
+ * equal.
+ *
+ * The CPU recorded can go offline. Before the rebuild,
+ * dl_bw_rebuild_begin() then records another active CPU of the same root
+ * domain. A rebuild still drops the bandwidth in three cases. No root
+ * domain then counts it until the 0-lag time.
+ *
+ *  - The root domain has no active CPU left.
+ *  - The task leaves the class while the sched domains are rebuilt,
+ *    for example at the end of a boost. If it leaves after the clear,
+ *    the cpuset walk finds it out of the class. If it leaves before
+ *    the clear, on a CPU that is not active, the clear drops it:
+ *    dl_bw_rebuild_begin() ran before the task joined the list, so it
+ *    recorded no active CPU for it.
+ *  - The task exits while the rebuild runs, or started to exit before.
+ *    The cpuset walk skips an exiting task once all the threads of its
+ *    process exit. The task joins the list only at its last schedule,
+ *    after the clear.
+ *
+ * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu
+ * and dl_bw_gen of each task. sched_dl_overflow() also writes
+ * dl_se->dl_bw_gen without it, while rebuilds are kept out. Take it with
+ * interrupts disabled, under the task's rq lock or pi_lock or in the
+ * rebuild, and before any dl_bw lock.
+ */
+static LIST_HEAD(dl_departed_list);
+static DEFINE_RAW_SPINLOCK(dl_departed_lock);
+static unsigned int dl_bw_gen;
+
+/*
+ * Prepare a rebuild of the sched domains. Call it before the first CPU
+ * leaves its root domain.
+ *
+ * The CPU recorded with a departed task can be going offline. Its
+ * runqueue still points to the root domain that counts the bandwidth.
+ * The rebuild then moves that CPU to def_root_domain, and
+ * dl_clear_root_domains() could not find the root domain from it. So
+ * record another active CPU of that root domain now. If it has none
+ * left, the clear drops the bandwidth.
+ */
+void dl_bw_rebuild_begin(void)
+{
+	struct sched_dl_entity *dl_se;
+
+	lockdep_assert_held(&sched_domains_mutex);
+	/* cpu_active_mask must not change until dl_clear_root_domains(). */
+	lockdep_assert_cpus_held();
+	guard(raw_spinlock_irqsave)(&dl_departed_lock);
+	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
+		int cpu = dl_se->dl_departed_cpu;
+		struct root_domain *rd;
+		unsigned int other;
+
+		/*
+		 * Handle only a bandwidth counted now, whose dl_bw_gen is
+		 * current. No rebuild ran since it was counted, so the runqueue
+		 * of the CPU recorded still points to the root domain that
+		 * counts it.
+		 */
+		if (cpu < 0 || cpu_active(cpu) || dl_se->dl_bw_gen != dl_bw_gen)
+			continue;
+		rd = rcu_dereference_root_domain(cpu_rq(cpu)->rd);
+		other = cpumask_any_and(rd->span, cpu_active_mask);
+		if (other < nr_cpu_ids)
+			WRITE_ONCE(dl_se->dl_departed_cpu, other);
+	}
+}
+
+/*
+ * Put @p on dl_departed_list with @cpu, a CPU of the root domain that
+ * keeps its bandwidth. @p leaves SCHED_DEADLINE, or dies, before its
+ * 0-lag time. Do nothing if @p is on the list already. If @p has a
+ * recorded CPU, keep it. @p then departed before, and the boost that
+ * brought it back into the class now ends. The caller holds the rq lock
+ * of @p.
+ */
+static void dl_task_depart(struct task_struct *p, int cpu)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+
+	lockdep_assert_irqs_disabled();
+	guard(raw_spinlock)(&dl_departed_lock);
+	if (!list_empty(&dl_se->dl_departed_node))
+		return;
+	if (dl_se->dl_departed_cpu < 0)
+		dl_se->dl_departed_cpu = cpu;
+	list_add(&dl_se->dl_departed_node, &dl_departed_list);
+}
+
+/*
+ * Take @p off dl_departed_list when priority inheritance boosts it back
+ * into the deadline class. Keep the CPU recorded: its root domain still
+ * counts the bandwidth, wherever @p runs now. The caller holds the rq
+ * lock of @p.
+ */
+static void dl_task_undepart(struct task_struct *p)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+
+	lockdep_assert_irqs_disabled();
+	guard(raw_spinlock)(&dl_departed_lock);
+	list_del_init(&dl_se->dl_departed_node);
+}
+
+/*
+ * Remove the bandwidth of @p from the root domain that counts it. That is
+ * the root domain of the CPU recorded for @p, or else of @cpu.
+ * Clear the record. Take @p off dl_departed_list. Remove nothing if a
+ * rebuild dropped the bandwidth since it was counted. Then record the
+ * current dl_bw_gen in @p, so that a rebuild in progress does not count it
+ * again. The caller holds the rq lock of @p.
+ */
+static void dl_task_release_bw(struct task_struct *p, int cpu)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+	struct dl_bw *dl_b;
+
+	lockdep_assert_irqs_disabled();
+	guard(raw_spinlock)(&dl_departed_lock);
+	if (dl_se->dl_departed_cpu >= 0) {
+		cpu = dl_se->dl_departed_cpu;
+		WRITE_ONCE(dl_se->dl_departed_cpu, -1);
+		list_del_init(&dl_se->dl_departed_node);
+	}
+	if (dl_se->dl_bw_gen == dl_bw_gen) {
+		dl_b = dl_bw_of(cpu);
+		raw_spin_lock(&dl_b->lock);
+		__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
+		raw_spin_unlock(&dl_b->lock);
+	}
+	WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
+}
+
 static inline
 void __add_running_bw(u64 dl_bw, struct dl_rq *dl_rq)
 {
@@ -537,13 +703,9 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 				sub_running_bw(dl_se, dl_rq);
 
 			if (!dl_task || READ_ONCE(p->__state) == TASK_DEAD) {
-				struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
-
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
-				raw_spin_lock(&dl_b->lock);
-				__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(task_cpu(p)));
-				raw_spin_unlock(&dl_b->lock);
+				dl_task_release_bw(p, task_cpu(p));
 				dl_release_params(dl_se);
 			}
 		}
@@ -552,8 +714,18 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 	}
 
 	dl_se->dl_non_contending = 1;
-	if (!dl_server(dl_se))
-		get_task_struct(dl_task_of(dl_se));
+	if (!dl_server(dl_se)) {
+		struct task_struct *p = dl_task_of(dl_se);
+
+		get_task_struct(p);
+		/*
+		 * A dying task keeps its bandwidth in the root domain of the
+		 * CPU it runs on. Record that CPU. switched_from_dl() records
+		 * a task that leaves SCHED_DEADLINE.
+		 */
+		if (READ_ONCE(p->__state) == TASK_DEAD)
+			dl_task_depart(p, task_cpu(p));
+	}
 
 	hrtimer_start(timer, ns_to_ktime(zerolag_time), HRTIMER_MODE_REL_HARD);
 }
@@ -2337,17 +2509,13 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		goto unlock;
 
 	if (!dl_task(p) || READ_ONCE(p->__state) == TASK_DEAD) {
-		struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
-
 		if (READ_ONCE(p->__state) == TASK_DEAD && dl_se->dl_non_contending) {
 			sub_running_bw(&p->dl, dl_rq_of_se(&p->dl));
 			sub_rq_bw(&p->dl, dl_rq_of_se(&p->dl));
 			dl_se->dl_non_contending = 0;
 		}
 
-		raw_spin_lock(&dl_b->lock);
-		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
-		raw_spin_unlock(&dl_b->lock);
+		dl_task_release_bw(p, task_cpu(p));
 		dl_release_params(dl_se);
 
 		goto unlock;
@@ -3616,12 +3784,54 @@ void dl_add_task_root_domain(struct task_struct *p)
 	dl_get_task_effective_cpus(p, msk);
 	cpu = cpumask_first_and(cpu_active_mask, msk);
 	BUG_ON(cpu >= nr_cpu_ids);
+
+	raw_spin_lock(&dl_departed_lock);
+	/*
+	 * Skip a task whose dl_bw_gen is current: its bandwidth is counted
+	 * already, or released. This is the case of:
+	 *  - a dead task on the departed list: dl_clear_root_domains()
+	 *    counted it;
+	 *  - a departed task that priority inheritance boosted back into
+	 *    the class after the clear: the clear counted it too;
+	 *  - a task that died after the clear, whose bandwidth
+	 *    dl_task_release_bw() released.
+	 */
+	if (p->dl.dl_bw_gen == dl_bw_gen)
+		goto unlock;
+	if (!list_empty(&p->dl.dl_departed_node)) {
+		/*
+		 * A dead task that is not reaped yet can still be on the
+		 * departed list. If an earlier rebuild dropped its bandwidth
+		 * (its dl_bw_gen is older), dl_clear_root_domains() did not
+		 * put it back, and its release removes nothing. Skip it here
+		 * too. Else the clear wiped the bandwidth: the task died after
+		 * the clear, or its CPU is not active. Count it in the root
+		 * domain of the CPU recorded, if that CPU is active.
+		 */
+		if (p->dl.dl_bw_gen != dl_bw_gen - 1)
+			goto unlock;
+		cpu = p->dl.dl_departed_cpu;
+		if (!cpu_active(cpu))
+			goto unlock;
+	}
 	rq = cpu_rq(cpu);
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
 
 	raw_spin_lock(&dl_b->lock);
 	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
 	raw_spin_unlock(&dl_b->lock);
+	/*
+	 * A task that priority inheritance boosted back into the class is
+	 * off the list, and keeps its record. The clear wiped its bandwidth
+	 * from the root domain of that record. Point the record at the CPU
+	 * counted here: the release after the deboost takes the bandwidth
+	 * from there.
+	 */
+	if (p->dl.dl_departed_cpu >= 0)
+		WRITE_ONCE(p->dl.dl_departed_cpu, cpu);
+	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+unlock:
+	raw_spin_unlock(&dl_departed_lock);
 	raw_spin_unlock_irqrestore(&p->pi_lock, rf.flags);
 }
 
@@ -3679,20 +3889,58 @@ void dl_clear_root_domain(struct root_domain *rd)
 		dl_server_add_bw(rd, i);
 }
 
-void dl_clear_root_domain_cpu(int cpu)
-{
-	dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
-}
-
 /*
- * Clear def_root_domain if the rebuild with @cookie found no CPU in it.
- * The rebuild attaches CPUs to it for a while, and rq_attach_root()
- * leaves the bandwidth of their servers there.
+ * Clear every root domain before a rebuild of their accounting, and count
+ * the rebuild in dl_bw_gen. Put back the bandwidth of their servers. Put
+ * back the bandwidth of the tasks on dl_departed_list, which no cpuset
+ * holds as deadline tasks. Put each in the root domain of the CPU
+ * recorded for it, or drop it if that CPU is not active.
+ * dl_add_task_root_domain() then adds the deadline tasks of the cpusets.
  */
-void dl_clear_def_root_domain(u64 cookie)
+void dl_clear_root_domains(void)
 {
+	struct sched_dl_entity *dl_se;
+	u64 cookie = ++dl_cookie;
+	struct dl_bw *dl_b;
+	int cpu;
+
+	guard(raw_spinlock_irqsave)(&dl_departed_lock);
+	dl_bw_gen++;
+	for_each_possible_cpu(cpu) {
+		if (!dl_bw_visited(cpu, cookie))
+			dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
+	}
+	/*
+	 * Clear def_root_domain if this rebuild found no CPU in it. The
+	 * rebuild attaches CPUs to it for a while, and rq_attach_root()
+	 * leaves the bandwidth of their servers there.
+	 */
 	if (def_root_domain.visit_cookie != cookie)
 		dl_clear_root_domain(&def_root_domain);
+	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
+		cpu = dl_se->dl_departed_cpu;
+		/*
+		 * Skip bandwidth that an earlier rebuild dropped. It is not
+		 * counted now, and its release removes nothing
+		 * (dl_task_release_bw()).
+		 */
+		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
+			continue;
+		/*
+		 * Drop the bandwidth of a task whose CPU is inactive.
+		 * dl_bw_rebuild_begin() recorded another CPU if the root
+		 * domain that counted the task had an active one left. The
+		 * release then removes nothing. A later rebuild counts the
+		 * bandwidth again only if it finds the task in the class.
+		 */
+		if (!cpu_active(cpu))
+			continue;
+		dl_b = dl_bw_of(cpu);
+		raw_spin_lock(&dl_b->lock);
+		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
+		raw_spin_unlock(&dl_b->lock);
+		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
+	}
 }
 
 static void switched_from_dl(struct rq *rq, struct task_struct *p)
@@ -3755,9 +4003,21 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 * We cannot use inactive_task_timer() to invoke sub_running_bw()
 	 * at the 0-lag time, because the task could have been migrated
 	 * while SCHED_OTHER in the meanwhile.
+	 *
+	 * For the same reason, the timer cannot take the task's bandwidth
+	 * from the root domain of the CPU the task is on by then. And a
+	 * rebuild of the root domains meanwhile would not find the task
+	 * among the deadline tasks. So record a CPU of the root domain that
+	 * keeps the bandwidth until the timer removes it (dl_task_depart()).
+	 * dl_non_contending tells that the timer is armed and its handler
+	 * has not run: the handler clears it under the rq lock, which is
+	 * held here. hrtimer_active() cannot tell this. It stays true until
+	 * the handler returns, after the handler has done its work.
 	 */
-	if (p->dl.dl_non_contending)
+	if (p->dl.dl_non_contending) {
 		p->dl.dl_non_contending = 0;
+		dl_task_depart(p, task_cpu(p));
+	}
 
 	/*
 	 * Since this might be the only -deadline task on the rq,
@@ -3777,6 +4037,18 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 static void switched_to_dl(struct rq *rq, struct task_struct *p)
 {
 	cancel_inactive_timer(&p->dl);
+	/*
+	 * A task on the departed list gets here when priority inheritance
+	 * boosts it back into the class before its 0-lag time. (A policy
+	 * change takes it off the list in sched_dl_overflow().)
+	 * cancel_inactive_timer() above stopped the release: the task
+	 * releases its bandwidth when it leaves the class again. So take it
+	 * off the list, and keep its recorded CPU. The release removes the
+	 * bandwidth from the root domain of that CPU, even if the task moved
+	 * to another one.
+	 */
+	if (!list_empty(&p->dl.dl_departed_node))
+		dl_task_undepart(p);
 
 	/*
 	 * In case a task is setscheduled to SCHED_DEADLINE we need to keep
@@ -3891,12 +4163,6 @@ DEFINE_SCHED_CLASS(dl) = {
 #endif
 };
 
-/*
- * Used for dl_bw check and update, used under sched_rt_handler()::mutex and
- * sched_domains_mutex.
- */
-u64 dl_cookie;
-
 int sched_dl_global_validate(void)
 {
 	u64 runtime = global_rt_runtime();
@@ -3998,6 +4264,8 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	u64 old_bw;
 	int cpus, err = -1, cpu = task_cpu(p);
 	struct dl_bw *dl_b = dl_bw_of(cpu);
+	bool enter = dl_policy(policy) && !task_has_dl_policy(p);
+	bool departed;
 	unsigned long cap;
 
 	if (attr->sched_flags & SCHED_FLAG_SUGOV)
@@ -4012,22 +4280,40 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 * its parameters, we may need to update accordingly the total
 	 * allocated bandwidth of the container.
 	 */
+	/*
+	 * dl_departed_cpu >= 0 tells that the task left with a bandwidth
+	 * that may still be counted. dl_bw_gen tells whether a rebuild
+	 * dropped it. Take dl_departed_lock: the swap below takes the task
+	 * off dl_departed_list. dl_departed_cpu cannot change here. The
+	 * caller holds the rq lock and the pi_lock of @p. It also holds
+	 * cpuset_mutex, which keeps rebuilds out.
+	 */
+	departed = enter && p->dl.dl_departed_cpu >= 0;
+	if (departed)
+		raw_spin_lock(&dl_departed_lock);
 	raw_spin_lock(&dl_b->lock);
 	cpus = dl_bw_cpus(cpu);
 	cap = dl_bw_capacity(cpu);
 
 	/*
 	 * A task that comes back before its 0-lag time still holds the
-	 * bandwidth it left with. The new bandwidth replaces it, so leave
-	 * the old one out of the check, as for a task that stays in the
-	 * class.
+	 * bandwidth it left with. The new bandwidth replaces the old one. If
+	 * this root domain holds the old one, check the new one without it,
+	 * and swap them in this lock section, as for a task in the class.
+	 * Else dl_task_release_bw() below removes the old one where it is.
 	 */
-	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
+	old_bw = 0;
+	if (enter && p->dl.dl_departed_cpu >= 0 &&
+	    p->dl.dl_bw_gen == dl_bw_gen &&
+	    dl_bw_of(p->dl.dl_departed_cpu) == dl_b)
+		old_bw = p->dl.dl_bw;
 
-	if (dl_policy(policy) && !task_has_dl_policy(p) &&
-	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
-		if (old_bw)
+	if (enter && !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
+		if (old_bw) {
 			__dl_sub(dl_b, old_bw, cpus);
+			WRITE_ONCE(p->dl.dl_departed_cpu, -1);
+			list_del_init(&p->dl.dl_departed_node);
+		}
 		__dl_add(dl_b, new_bw, cpus);
 		err = 0;
 	} else if (dl_policy(policy) && task_has_dl_policy(p) &&
@@ -4052,6 +4338,21 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 		err = 0;
 	}
 	raw_spin_unlock(&dl_b->lock);
+	if (departed)
+		raw_spin_unlock(&dl_departed_lock);
+
+	/*
+	 * A task that comes back before its 0-lag time can still have the
+	 * bandwidth it left with in another root domain. The new bandwidth
+	 * replaces it, so remove the old one there (dl_task_release_bw()).
+	 * No rebuild can run meanwhile: the caller holds cpuset_mutex.
+	 */
+	if (!err && dl_policy(policy) && !task_has_dl_policy(p)) {
+		lockdep_assert_cpuset_lock_held();
+		if (p->dl.dl_departed_cpu >= 0)
+			dl_task_release_bw(p, -1);
+		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+	}
 
 	return err;
 }
@@ -4225,6 +4526,8 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	/* A new task has a copy of its parent's pi_se, without a reference. */
 	dl_se->pi_se = dl_se;
 #endif
+	INIT_LIST_HEAD(&dl_se->dl_departed_node);
+	WRITE_ONCE(dl_se->dl_departed_cpu, -1);
 }
 
 /*
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 6b9f8292f641..653096f92d8b 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3430,6 +3430,15 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 		n = ndoms_new;
 	}
 
+	/*
+	 * Before CPUs leave their root domains, record an active CPU for
+	 * each departed deadline task whose recorded CPU is inactive.
+	 * dl_rebuild_rd_accounting() below uses it. Without cpusets, that
+	 * function does nothing.
+	 */
+	if (IS_ENABLED(CONFIG_CPUSETS))
+		dl_bw_rebuild_begin();
+
 	/* Destroy deleted domains: */
 	for (i = 0; i < ndoms_cur; i++) {
 		for (j = 0; j < n && !new_topology; j++) {
-- 
2.47.3

