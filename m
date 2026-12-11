Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=xV5rnEvNQt+jeIe91sa3HEGVXzxrLEdnOjExe3dNOSPud8ihz3wwQE5JOQLUwVP4xHeF
	 GBTetnU7I0oyXIPmCZoU7q6syk3hp83bDxgiRLJodzoj/3ljSRKa7LlDdU2TSayMRHt2A
	 hB/JscPKK1eDWslPf/N/11L/RbawvrpE8+6qEsotLg1fUc5pNeGEtB9Fx8EHKENtH2SYg
	 2C8q0H0dXFUNrNHaHBRsFX3E1PkppihCN6JQTXLXtAb36xetVwkhF55NKkJB70r8ZypUe
	 YIe9rRTKRaRWDKZKvSjz+V14kVg3qpAvu5oX6YwLx3KpB73kfF0RUPn/J4HoGQKzV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H0q7+zraKB9uDJqTPdgZHZFEbIwXEsB/XQS/he7FPBI=;
	b=NMdhfXu8LLFQ2eunrSekE5yaVNdOzsHqVjGF00irkN7J5s1CYTsCzqCELBolwLyJDm5L
	 sIcGO80XEccz7FUtZL0/rIMcOpVHyg3MGKtIFpT+x/NNu8NG0YFH9LqUZdRrrZuh8A0LG
	 VxJDBdZyYFvdAl9NiX5eyvYLyeMWsA0UWF0KQC26cDlsS5K/2ShSzoXO0e+pb/wMNa4Uu
	 HrI++BTV8kjkvc8PE4y2ISauVIKi50jPwEQBJiX4DADSQR6YvgVPMwualb5hHK65LU/C7
	 cuwUVcza1HFPE4qJSPQwjIybaoKy6y8OA7HgNS3Z5KT4tKT1vJdYHPUHL/bO5PtpShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cq23qFt9;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD9960A2611;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD9960A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cq23qFt9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008618;
	bh=H0q7+zraKB9uDJqTPdgZHZFEbIwXEsB/XQS/he7FPBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cq23qFt9H3qybx6FtMP8BdByV6F1WcOs3oGgq1iuc3wiPTGUSw0+o+aL0medJv20R
	 9FlDztu5y8FmyiTa4Zo0fcjzDHmQa51Lv2g4F4bdDvulKkKKEf1lg5u+Xcw5iGQjyL
	 heGK6bT5tF4ebW5OYdbguv58KqiXl8p4TJBvK6QVcvNZVt+dUUZhWoNBAPRDwckezi
	 mdt/EOlE/7SihpgCVoB8wq8mQNXYwgoGqr3J/RKUA1Gal5i084cinxHfYy6aByqBOA
	 XCftQSbacgIEtX2EiWFgwzBbDYSDuSJLGpkEjmALQYMPH9HbuIjdLa6cSEKDsbnT6J
	 k9I0AgIlAVSBQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB24NsfzdRJ;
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
Subject: [PATCH v15 13/58] sched/deadline: Rebuild the root domains' accounting from the task list
Date: Fri, 11 Dec 2026 12:02:48 -0500
Message-ID: <8802eca667585c11cd2472d6ecee03942bf7363e.1797008330.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the root domains, as on CPU hotplug, clears their deadline
accounting. dl_rebuild_rd_accounting() then adds back the deadline tasks
of each cpuset. Commit f9a25f776d78 ("cpusets: Rebuild root domain
deadline accounting information") built this rebuild as a walk of the
cpusets. So without CONFIG_CPUSETS, it is a stub. The first hotplug then
drops the bandwidth of every deadline task. Until these tasks leave, the
root domain would admit tasks beyond its capacity. When they leave,
their releases wrap total_bw around. In testing in a guest of 8 CPUs,
the root domain then admitted no deadline task.

With cpusets, the rebuild skips a cpuset whose nr_deadline_tasks is 0.
Commit 6c24849f5515 ("sched/cpuset: Keep track of SCHED_DEADLINE task in
cpusets") added this count. Commit c0f78fd5edcf ("cgroup/cpuset: Iterate
only if DEADLINE tasks are present") added the skip, so that suspend and
resume do not walk all tasks. An attach moves the count from the old
cpuset to the new one. It does not hold cpuset_mutex throughout, so a
sched_setattr() can run in its middle.

In this diagram, cpuset A holds two deadline tasks, T and U. Its
nr_deadline_tasks is 2. One process moves T to cpuset B. Another
process switches T to SCHED_OTHER:

  move of T to B                       sched_setattr(T, SCHED_OTHER)

  cpuset_can_attach()
    A->nr_migrate_dl_tasks = -1
    B->nr_migrate_dl_tasks = 1
    cpuset_mutex released
                                       switched_from_dl(T)
                                         A->nr_deadline_tasks: 2 -> 1
  css_set_move_task(T): T now in B
  cpuset_attach()
    A->nr_deadline_tasks: 1 -> 0
    B->nr_deadline_tasks: 0 -> 1

Every rebuild would then skip A, and drop the bandwidth of U. The root
domain would then admit tasks beyond its capacity. This race was found
by reading. It was not reproduced.

Fix both by walking the task list, with or without cpusets. The walk
finds every deadline task, so this patch removes nr_deadline_tasks and
the code that updates it. The task list also holds exited tasks until
they are reaped. The walk leaves out two kinds of them:
- an exited task whose bandwidth was released. Its dl_bw is 0.
- an exited task whose bandwidth an earlier rebuild dropped, for
  example because its root domain had no active CPU left. It can still
  be on dl_departed_list. dl_clear_root_domains() does not put it back,
  and its release removes nothing. So the walk must not count it
  either.

The walk needs a skip too, as the cpuset walk had. A suspend or a
resume runs one rebuild for each CPU, and each would walk every thread.
So keep one count for the whole system, dl_nr_bw_tasks: the number of
tasks whose dl_bw is not 0. Unlike the count of a cpuset, it does not
change when a task moves. __setparam_dl() and __dl_clear_params()
update it when they change the dl_bw of a task. With a count of 0, the
rebuild does not walk the task list, as Juri Lelli suggested. Like the
rebuild, the count leaves out the schedutil threads (SCHED_FLAG_SUGOV).
They are deadline tasks with a fake bandwidth. Counting them would make
every system that uses schedutil walk the task list at each rebuild.

Once a task holds a bandwidth, the count does not help: every rebuild
walks every thread. In testing, a 64-vCPU guest held 10000 threads and
no deadline task. A rebuild took up to 1.2 ms without the count, and
0.03 ms with it. Per task, the walk costs less than the cpuset walk. It
takes the pi_lock of deadline tasks only. The cpuset walk took it for
every task of the cpusets it walked.

The walk holds tasklist_lock for reading. So fork and exit wait, and
without PREEMPT_RT, preemption is off for the whole walk. The cpuset
walk could be preempted between two tasks. An RCU walk could be too,
but tasks could then join or leave the list during the walk. It would
need a mark on each task to tell which ones it counted. dl_bw_gen
could be that mark. But the lock is simpler to review. A later patch
also relies on the lock: "sched/deadline: Keep a reaped deadline task
in a rebuild". There, release_task() holds the lock for writing. So no
walk runs while it takes a task off the list.

The new root domains count no bandwidth until the rebuild ends. So no
admission of a task may run meanwhile. With cpusets, cpuset_mutex keeps
admissions out. Without cpusets, a new dl_accounting_mutex does it.

__sched_setscheduler() refuses a change of policy of an exited task in
the class. Its comment gave the reason: switched_from_dl() would
decrement nr_deadline_tasks a second time. This patch removes that
count. The refusal is kept: sched_setattr() on an exited task returns
ESRCH as before.

deadline_bw_test, later in this series, tests this:
- Without cpusets, hotplug_sleepers and hotplug_departed fail before
  this patch. They pass with it. hotplug_server_refused also fails
  without this patch.
- hotplug_sleeper_switched also needs "sched/deadline: Record the root
  domain holding a task's bandwidth".
- death_zombie_hotplug needs cpusets. It checks that a zombie, which
  the walk now finds, stays counted once across CPU hotplugs. It passes
  before this patch too: it guards the new walk.

The Sashiko AI reviews of this series found the attach bug and the two
kinds of exited tasks.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Fixes: 6c24849f5515 ("sched/cpuset: Keep track of SCHED_DEADLINE task in cpusets")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/cpuset.h          |   9 --
 include/linux/sched/deadline.h  |  19 +++-
 kernel/cgroup/cgroup.c          |   3 -
 kernel/cgroup/cpuset-internal.h |   6 +-
 kernel/cgroup/cpuset.c          |  79 ++-------------
 kernel/sched/deadline.c         | 168 +++++++++++++++++++++++++-------
 kernel/sched/syscalls.c         |  43 ++++----
 kernel/sched/topology.c         |  17 ++--
 8 files changed, 192 insertions(+), 152 deletions(-)

diff --git a/include/linux/cpuset.h b/include/linux/cpuset.h
index 914983387e95..db1cc2fc0324 100644
--- a/include/linux/cpuset.h
+++ b/include/linux/cpuset.h
@@ -72,8 +72,6 @@ extern int cpuset_init(void);
 extern void cpuset_init_smp(void);
 extern void cpuset_force_rebuild(void);
 extern void cpuset_update_active_cpus(void);
-extern void inc_dl_tasks_cs(struct task_struct *task);
-extern void dec_dl_tasks_cs(struct task_struct *task);
 extern void cpuset_lock(void);
 extern void cpuset_unlock(void);
 extern void lockdep_assert_cpuset_lock_held(void);
@@ -129,7 +127,6 @@ static inline int cpuset_do_page_mem_spread(void)
 
 extern bool current_cpuset_is_being_rebound(void);
 
-extern void dl_rebuild_rd_accounting(void);
 extern void rebuild_sched_domains(void);
 
 extern void cpuset_print_current_mems_allowed(void);
@@ -194,8 +191,6 @@ static inline void cpuset_update_active_cpus(void)
 	partition_sched_domains(1, NULL, NULL);
 }
 
-static inline void inc_dl_tasks_cs(struct task_struct *task) { }
-static inline void dec_dl_tasks_cs(struct task_struct *task) { }
 static inline void cpuset_lock(void) { }
 static inline void cpuset_unlock(void) { }
 static inline void lockdep_assert_cpuset_lock_held(void) { }
@@ -273,10 +268,6 @@ static inline bool current_cpuset_is_being_rebound(void)
 	return false;
 }
 
-static inline void dl_rebuild_rd_accounting(void)
-{
-}
-
 static inline void rebuild_sched_domains(void)
 {
 	guard(cpus_read_lock)();
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index f88800f7139f..fb0f51b29f9f 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -31,9 +31,22 @@ static inline bool dl_time_before(u64 a, u64 b)
 
 struct root_domain;
 extern void dl_bw_rebuild_begin(void);
-extern void dl_add_task_root_domain(struct task_struct *p);
-extern void dl_clear_root_domain(struct root_domain *rd);
-extern void dl_clear_root_domains(void);
+extern void dl_rebuild_rd_accounting(void);
+/*
+ * Keep a rebuild of the root domains' accounting and an admission of
+ * bandwidth from running at the same time. With cpusets, cpuset_mutex
+ * does it, since every rebuild comes from the cpuset code. Without
+ * cpusets, dl_accounting_lock() takes a mutex of its own.
+ */
+#ifdef CONFIG_CPUSETS
+static inline void dl_accounting_lock(void) { }
+static inline void dl_accounting_unlock(void) { }
+static inline void lockdep_assert_dl_accounting_held(void) { }
+#else
+extern void dl_accounting_lock(void);
+extern void dl_accounting_unlock(void);
+extern void lockdep_assert_dl_accounting_held(void);
+#endif
 /*
  * Return whether moving DL task @p to @new_mask requires moving DL
  * bandwidth accounting between root domains. This helper is specific to
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e9625c92c3b9..9f1d19e6881b 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -7244,9 +7244,6 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 	if (thread_group_leader(tsk) && atomic_read(&tsk->signal->live))
 		list_add_tail(&tsk->cg_list, &cset->dying_tasks);
 
-	if (dl_task(tsk))
-		dec_dl_tasks_cs(tsk);
-
 	WARN_ON_ONCE(cgroup_task_frozen(tsk));
 	if (unlikely(!(tsk->flags & PF_KTHREAD) &&
 		     test_bit(CGRP_FREEZE, &task_dfl_cgroup(tsk)->flags)))
diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 1ba94ffaff9d..bf847953c78d 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -166,11 +166,7 @@ struct cpuset {
 	 */
 	bool remote_partition_updating;
 
-	/*
-	 * number of SCHED_DEADLINE tasks attached to this cpuset, so that we
-	 * know when to rebuild associated root domain bandwidth information.
-	 */
-	atomic_t nr_deadline_tasks;
+	/* Number of SCHED_DEADLINE tasks the attach in progress moves here. */
 	int nr_migrate_dl_tasks;
 	/* DL bandwidth that needs destination reservation for this attach. */
 	u64 sum_migrate_dl_bw;
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index f063b6f8c32a..fb2f78da9962 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -225,20 +225,6 @@ struct tmpmasks {
 	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
 };
 
-void inc_dl_tasks_cs(struct task_struct *p)
-{
-	struct cpuset *cs = task_cs(p);
-
-	atomic_inc(&cs->nr_deadline_tasks);
-}
-
-void dec_dl_tasks_cs(struct task_struct *p)
-{
-	struct cpuset *cs = task_cs(p);
-
-	atomic_dec(&cs->nr_deadline_tasks);
-}
-
 static inline bool is_partition_valid(const struct cpuset *cs)
 {
 	return cs->partition_root_state > 0;
@@ -965,54 +951,6 @@ static int generate_sched_domains(cpumask_var_t **domains,
 	return ndoms;
 }
 
-static void dl_update_tasks_root_domain(struct cpuset *cs)
-{
-	struct css_task_iter it;
-	struct task_struct *task;
-
-	if (atomic_read(&cs->nr_deadline_tasks) == 0)
-		return;
-
-	css_task_iter_start(&cs->css, 0, &it);
-
-	while ((task = css_task_iter_next(&it)))
-		dl_add_task_root_domain(task);
-
-	css_task_iter_end(&it);
-}
-
-void dl_rebuild_rd_accounting(void)
-{
-	struct cpuset *cs = NULL;
-	struct cgroup_subsys_state *pos_css;
-
-	lockdep_assert_cpuset_lock_held();
-	lockdep_assert_cpus_held();
-	lockdep_assert_held(&sched_domains_mutex);
-
-	dl_clear_root_domains();
-
-	rcu_read_lock();
-
-	cpuset_for_each_descendant_pre(cs, pos_css, &top_cpuset) {
-
-		if (cpumask_empty(cs->effective_cpus)) {
-			pos_css = css_rightmost_descendant(pos_css);
-			continue;
-		}
-
-		css_get(&cs->css);
-
-		rcu_read_unlock();
-
-		dl_update_tasks_root_domain(cs);
-
-		rcu_read_lock();
-		css_put(&cs->css);
-	}
-	rcu_read_unlock();
-}
-
 /*
  * Rebuild scheduler domains.
  *
@@ -3163,8 +3101,9 @@ static int cpuset_reserve_dl_bw(void)
 }
 
 /*
- * Clear and optionally apply (@cancel is false) the attach related data in the
- * source or destination cpuset.
+ * Clear the attach related data in the source or destination cpuset. On a
+ * cancel (@cancel is true), free the bandwidth that cpuset_reserve_dl_bw()
+ * reserved.
  */
 static void clear_attach_data(struct llist_head *head, bool cancel)
 {
@@ -3174,9 +3113,7 @@ static void clear_attach_data(struct llist_head *head, bool cancel)
 	llist_for_each_entry_safe(cs, next, lnode, attach_node) {
 		init_llist_node(&cs->attach_node);
 		if (cs->nr_migrate_dl_tasks) {
-			if (!cancel)
-				atomic_add(cs->nr_migrate_dl_tasks, &cs->nr_deadline_tasks);
-			else if (cs->dl_bw_cpu >= 0) /* && cancel */
+			if (cancel && cs->dl_bw_cpu >= 0)
 				dl_bw_free(cs->dl_bw_cpu, cs->sum_migrate_dl_bw);
 			cs->nr_migrate_dl_tasks = 0;
 			cs->sum_migrate_dl_bw = 0;
@@ -3260,12 +3197,12 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 
 		if (dl_task(task)) {
 			/*
-			 * Count all migrating DL tasks for cpuset task accounting.
-			 * Only tasks that need a root-domain bandwidth move
-			 * contribute to sum_migrate_dl_bw.
+			 * Count all migrating DL tasks, so that
+			 * clear_attach_data() clears the deadline data of
+			 * this cpuset. Only tasks that need a root-domain
+			 * bandwidth move contribute to sum_migrate_dl_bw.
 			 */
 			cs->nr_migrate_dl_tasks++;
-			oldcs->nr_migrate_dl_tasks--;
 			if (dl_task_needs_bw_move(task, cs->effective_cpus))
 				cs->sum_migrate_dl_bw += task->dl.dl_bw;
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 5805a30492b4..16176f80c45a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -222,10 +222,12 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * The timer holds a reference to it.
  *
  * A rebuild of the root domains' accounting (dl_clear_root_domains() and
- * dl_add_task_root_domain()) does not find such a task among the deadline
- * tasks of the cpusets. So dl_departed_list holds these tasks, from their
- * departure to their timer. The rebuild puts their bandwidth back in the
- * root domain of the CPU recorded for each one.
+ * dl_add_task_root_domain()) counts the tasks in SCHED_DEADLINE that it
+ * finds on the task list. It does not count a task that left the class.
+ * It does not find a dead task that was reaped. So dl_departed_list holds
+ * these tasks, from their departure to their timer. The rebuild puts
+ * their bandwidth back in the root domain of the CPU recorded for each
+ * one.
  *
  * dl_bw_gen counts the rebuilds of the accounting.
  * dl_clear_root_domains() increments it. Each task records in
@@ -235,7 +237,7 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * compare equal again. During a rebuild, the value of a task means:
  *
  *  - Equal: the bandwidth is counted already, or it was released since
- *    the clear. The cpuset walk skips the task.
+ *    the clear. The walk skips the task.
  *  - One less: the clear wiped the bandwidth. The clear puts back a
  *    departed task, and the walk counts a task in the class.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
@@ -252,14 +254,13 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  *  - The root domain has no active CPU left.
  *  - The task leaves the class while the sched domains are rebuilt,
  *    for example at the end of a boost. If it leaves after the clear,
- *    the cpuset walk finds it out of the class. If it leaves before
- *    the clear, on a CPU that is not active, the clear drops it:
+ *    the walk finds it out of the class. If it leaves before the clear,
+ *    on a CPU that is not active, the clear drops it:
  *    dl_bw_rebuild_begin() ran before the task joined the list, so it
  *    recorded no active CPU for it.
- *  - The task exits while the rebuild runs, or started to exit before.
- *    The cpuset walk skips an exiting task once all the threads of its
- *    process exit. The task joins the list only at its last schedule,
- *    after the clear.
+ *  - The task dies while the rebuild runs, and is reaped before the walk
+ *    starts. The walk does not find it, and it was not dead yet when the
+ *    list was put back.
  *
  * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu
  * and dl_bw_gen of each task. sched_dl_overflow() also writes
@@ -310,6 +311,22 @@ void dl_bw_rebuild_begin(void)
 	}
 }
 
+/*
+ * The number of tasks with a bandwidth: those whose dl_bw is not 0. A
+ * special entity and a server are not counted. __setparam_dl() and
+ * __dl_clear_params() update the count when they change the dl_bw of a
+ * task. With a count of 0, a rebuild of the accounting has no task to
+ * count, and does not walk the task list.
+ */
+static atomic_t dl_nr_bw_tasks;
+
+/* Return true if @dl_se is a task that holds a bandwidth. */
+static inline bool dl_se_holds_bw(struct sched_dl_entity *dl_se)
+{
+	return dl_se->dl_bw && !dl_se->dl_server &&
+	       !(dl_se->flags & SCHED_FLAG_SUGOV);
+}
+
 /*
  * Put @p on dl_departed_list with @cpu, a CPU of the root domain that
  * keeps its bandwidth. @p leaves SCHED_DEADLINE, or dies, before its
@@ -3765,8 +3782,11 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
 	cpuset_cpus_allowed_locked(p, cpus);
 }
 
-/* The caller should hold cpuset_mutex */
-void dl_add_task_root_domain(struct task_struct *p)
+/*
+ * Add the bandwidth of deadline task @p to its root domain. The caller is
+ * dl_rebuild_rd_accounting(), under the locks it asserts.
+ */
+static void dl_add_task_root_domain(struct task_struct *p)
 {
 	struct rq_flags rf;
 	struct rq *rq;
@@ -3775,7 +3795,14 @@ void dl_add_task_root_domain(struct task_struct *p)
 	struct cpumask *msk;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
-	if (!dl_task(p) || dl_entity_is_special(&p->dl)) {
+	/*
+	 * Count nothing for a special entity, or for a task with no
+	 * bandwidth. The walk of the task list also finds exited tasks. An
+	 * exited task has a dl_bw of 0 once its bandwidth is released and
+	 * its parameters are cleared.
+	 */
+	if (!dl_task(p) || dl_entity_is_special(&p->dl) ||
+	    !READ_ONCE(p->dl.dl_bw)) {
 		raw_spin_unlock_irqrestore(&p->pi_lock, rf.flags);
 		return;
 	}
@@ -3867,7 +3894,7 @@ static u64 dl_server_read_bw(int cpu)
 	return dl_bw;
 }
 
-void dl_clear_root_domain(struct root_domain *rd)
+static void dl_clear_root_domain(struct root_domain *rd)
 {
 	int i;
 
@@ -3889,15 +3916,83 @@ void dl_clear_root_domain(struct root_domain *rd)
 		dl_server_add_bw(rd, i);
 }
 
+#ifndef CONFIG_CPUSETS
+/*
+ * Without cpusets, this mutex takes the place of cpuset_mutex (see
+ * dl_accounting_lock() in <linux/sched/deadline.h>).
+ * __sched_setscheduler() takes it for a change into, out of or within
+ * SCHED_DEADLINE, except when normalize_rt_tasks() is the caller.
+ * partition_sched_domains() holds it across the attachment of the new
+ * root domains and the rebuild.
+ */
+static DEFINE_MUTEX(dl_accounting_mutex);
+
+void dl_accounting_lock(void)
+{
+	mutex_lock(&dl_accounting_mutex);
+}
+
+void dl_accounting_unlock(void)
+{
+	mutex_unlock(&dl_accounting_mutex);
+}
+
+void lockdep_assert_dl_accounting_held(void)
+{
+	lockdep_assert_held(&dl_accounting_mutex);
+}
+#endif /* !CONFIG_CPUSETS */
+
+static void dl_clear_root_domains(void);
+
+/*
+ * Rebuild the root domains' accounting. Clear it, then walk all tasks and
+ * count each deadline task again. The caller holds the locks that this
+ * function asserts.
+ */
+void dl_rebuild_rd_accounting(void)
+{
+	struct task_struct *g, *p;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&sched_domains_mutex);
+	lockdep_assert_cpuset_lock_held();
+	lockdep_assert_dl_accounting_held();
+
+	dl_clear_root_domains();
+
+	/*
+	 * Skip the walk when no task holds a bandwidth. A suspend or a
+	 * resume runs a rebuild for each CPU, and each walk visits every
+	 * thread. A task gets a bandwidth under the locks this rebuild
+	 * holds, so the count cannot leave 0 meanwhile.
+	 */
+	if (!atomic_read(&dl_nr_bw_tasks))
+		return;
+
+	read_lock(&tasklist_lock);
+	for_each_process_thread(g, p) {
+		/*
+		 * Test the class without the task's pi_lock, and take it only
+		 * for a deadline task. A task enters the class under the locks
+		 * this rebuild holds, or by a boost. A boost brings no
+		 * bandwidth of its own to count.
+		 */
+		if (dl_task(p))
+			dl_add_task_root_domain(p);
+	}
+	read_unlock(&tasklist_lock);
+}
+
 /*
  * Clear every root domain before a rebuild of their accounting, and count
  * the rebuild in dl_bw_gen. Put back the bandwidth of their servers. Put
- * back the bandwidth of the tasks on dl_departed_list, which no cpuset
- * holds as deadline tasks. Put each in the root domain of the CPU
- * recorded for it, or drop it if that CPU is not active.
- * dl_add_task_root_domain() then adds the deadline tasks of the cpusets.
+ * back the bandwidth of the tasks on dl_departed_list, which the walk of
+ * the task list can miss. Put each in the root domain of the CPU recorded
+ * for it, or drop it if that CPU is not active.
+ * dl_add_task_root_domain() then adds the deadline tasks.
  */
-void dl_clear_root_domains(void)
+static void dl_clear_root_domains(void)
 {
 	struct sched_dl_entity *dl_se;
 	u64 cookie = ++dl_cookie;
@@ -3973,12 +4068,6 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 		p->dl.runtime = 0;
 	}
 
-	/*
-	 * In case a task is setscheduled out from SCHED_DEADLINE we need to
-	 * keep track of that on its cpuset (for correct bandwidth tracking).
-	 */
-	dec_dl_tasks_cs(p);
-
 	if (!task_on_rq_queued(p)) {
 		/*
 		 * Inactive timer is armed. However, p is leaving DEADLINE and
@@ -4050,12 +4139,6 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	if (!list_empty(&p->dl.dl_departed_node))
 		dl_task_undepart(p);
 
-	/*
-	 * In case a task is setscheduled to SCHED_DEADLINE we need to keep
-	 * track of that on its cpuset (for correct bandwidth tracking).
-	 */
-	inc_dl_tasks_cs(p);
-
 	/* If p is not queued we will update its parameters at next wakeup. */
 	if (!task_on_rq_queued(p)) {
 		add_rq_bw(&p->dl, &rq->dl);
@@ -4345,10 +4428,12 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 * A task that comes back before its 0-lag time can still have the
 	 * bandwidth it left with in another root domain. The new bandwidth
 	 * replaces it, so remove the old one there (dl_task_release_bw()).
-	 * No rebuild can run meanwhile: the caller holds cpuset_mutex.
+	 * No rebuild can run meanwhile: the caller holds cpuset_mutex, or
+	 * dl_accounting_mutex without cpusets.
 	 */
 	if (!err && dl_policy(policy) && !task_has_dl_policy(p)) {
 		lockdep_assert_cpuset_lock_held();
+		lockdep_assert_dl_accounting_held();
 		if (p->dl.dl_departed_cpu >= 0)
 			dl_task_release_bw(p, -1);
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
@@ -4368,12 +4453,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
+	bool held;
 
+	held = dl_se_holds_bw(dl_se);
 	dl_se->dl_runtime = attr->sched_runtime;
 	dl_se->dl_deadline = attr->sched_deadline;
 	dl_se->dl_period = attr->sched_period ?: dl_se->dl_deadline;
 	dl_se->flags = attr->sched_flags & SCHED_DL_FLAGS;
 	dl_se->dl_bw = to_ratio(dl_se->dl_period, dl_se->dl_runtime);
+	if (dl_se_holds_bw(dl_se) && !held)
+		atomic_inc(&dl_nr_bw_tasks);
+	else if (!dl_se_holds_bw(dl_se) && held)
+		atomic_dec(&dl_nr_bw_tasks);
 	dl_se->dl_density = to_ratio(dl_se->dl_deadline, dl_se->dl_runtime);
 }
 
@@ -4465,11 +4556,14 @@ bool __checkparam_dl(const struct sched_attr *attr)
  */
 static void __dl_clear_params(struct sched_dl_entity *dl_se)
 {
+	if (dl_se_holds_bw(dl_se))
+		WARN_ON_ONCE(atomic_dec_return(&dl_nr_bw_tasks) < 0);
+
 	dl_se->dl_runtime		= 0;
 	dl_se->dl_deadline		= 0;
 	dl_se->dl_period		= 0;
 	dl_se->flags			= 0;
-	dl_se->dl_bw			= 0;
+	WRITE_ONCE(dl_se->dl_bw, 0);
 	dl_se->dl_density		= 0;
 
 	dl_se->deadline			= 0;
@@ -4521,6 +4615,12 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	RB_CLEAR_NODE(&dl_se->rb_node);
 	init_dl_task_timer(dl_se);
 	init_dl_inactive_task_timer(dl_se);
+	/*
+	 * A new task has a copy of the entity of its parent. That copy
+	 * holds no bandwidth, and dl_nr_bw_tasks does not count it. Clear
+	 * dl_bw first, so that __dl_clear_params() leaves the count alone.
+	 */
+	dl_se->dl_bw = 0;
 	__dl_clear_params(dl_se);
 #ifdef CONFIG_RT_MUTEXES
 	/* A new task has a copy of its parent's pi_se, without a reference. */
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0c896ec5d652..c56c2b8fe41c 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -532,7 +532,7 @@ int __sched_setscheduler(struct task_struct *p,
 	int reset_on_fork;
 	int queue_flags = DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	struct rq *rq;
-	bool cpuset_locked = false;
+	bool dl_locked = false;
 
 	/* The pi code expects interrupts enabled */
 	BUG_ON(pi && in_interrupt());
@@ -584,13 +584,15 @@ int __sched_setscheduler(struct task_struct *p,
 
 	/*
 	 * SCHED_DEADLINE bandwidth accounting relies on stable cpusets
-	 * information. Do not take cpuset_mutex when pi is unset: the
-	 * caller is normalize_rt_tasks(), which holds tasklist_lock and
-	 * cannot sleep.
+	 * information. An admission must also not run during a rebuild of
+	 * the accounting. Take cpuset_mutex, or dl_accounting_mutex without
+	 * cpusets. Do not take them when pi is unset: the caller is
+	 * normalize_rt_tasks(), which holds tasklist_lock and cannot sleep.
 	 */
 	if (pi && (dl_policy(policy) || dl_policy(p->policy))) {
-		cpuset_locked = true;
+		dl_locked = true;
 		cpuset_lock();
+		dl_accounting_lock();
 	}
 
 	/*
@@ -618,10 +620,8 @@ int __sched_setscheduler(struct task_struct *p,
 	/*
 	 * Reject SCHED_DEADLINE on exited tasks. A zombie will never be
 	 * scheduled again, so sched_dl_overflow() would charge total_bw
-	 * that nothing will ever release. And reject a change of policy of
-	 * one in the class: cgroup_task_dead() took it off the count of
-	 * deadline tasks of its cpuset, which switched_from_dl() would
-	 * decrement a second time.
+	 * that nothing will ever release. A change of policy of one in the
+	 * class is rejected too.
 	 */
 	if ((dl_policy(policy) || dl_task(p)) && p->exit_state) {
 		retval = -ESRCH;
@@ -683,15 +683,16 @@ int __sched_setscheduler(struct task_struct *p,
 	 * The caller gave no policy (SETPARAM_POLICY): the request was
 	 * derived from an unlocked read of p->policy above. If the task
 	 * changed policy since, re-derive the request from scratch, and
-	 * release cpuset_mutex: the re-derived request re-decides whether
-	 * it is needed.
+	 * release the locks: the re-derived request re-decides whether
+	 * they are needed.
 	 */
 	if (unlikely(oldpolicy != -1 && oldpolicy != p->policy)) {
 		policy = oldpolicy = -1;
 		task_rq_unlock(rq, p, &rf);
-		if (cpuset_locked) {
+		if (dl_locked) {
+			dl_accounting_unlock();
 			cpuset_unlock();
-			cpuset_locked = false;
+			dl_locked = false;
 		}
 		goto recheck;
 	}
@@ -699,11 +700,11 @@ int __sched_setscheduler(struct task_struct *p,
 	/*
 	 * The caller gave an explicit policy, so the request needs no
 	 * re-derivation (oldpolicy is -1 above). But the decision to
-	 * take cpuset_mutex used the same unlocked read: the task
-	 * entered SCHED_DEADLINE since, and the change below would take
-	 * it out of the class. Retry to take the mutex.
+	 * take the locks used the same unlocked read: the task entered
+	 * SCHED_DEADLINE since, and the change below would take it out of
+	 * the class. Retry to take the locks.
 	 */
-	if (unlikely(pi && !cpuset_locked && task_has_dl_policy(p))) {
+	if (unlikely(pi && !dl_locked && task_has_dl_policy(p))) {
 		task_rq_unlock(rq, p, &rf);
 		goto recheck;
 	}
@@ -802,8 +803,10 @@ int __sched_setscheduler(struct task_struct *p,
 		put_task_struct(old_donor);
 
 	if (pi) {
-		if (cpuset_locked)
+		if (dl_locked) {
+			dl_accounting_unlock();
 			cpuset_unlock();
+		}
 		rt_mutex_adjust_pi(p);
 	}
 
@@ -815,8 +818,10 @@ int __sched_setscheduler(struct task_struct *p,
 
 unlock:
 	task_rq_unlock(rq, p, &rf);
-	if (cpuset_locked)
+	if (dl_locked) {
+		dl_accounting_unlock();
 		cpuset_unlock();
+	}
 	return retval;
 }
 
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 653096f92d8b..82562af14c50 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3430,14 +3430,8 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 		n = ndoms_new;
 	}
 
-	/*
-	 * Before CPUs leave their root domains, record an active CPU for
-	 * each departed deadline task whose recorded CPU is inactive.
-	 * dl_rebuild_rd_accounting() below uses it. Without cpusets, that
-	 * function does nothing.
-	 */
-	if (IS_ENABLED(CONFIG_CPUSETS))
-		dl_bw_rebuild_begin();
+	/* dl_clear_root_domains() runs after it, in dl_rebuild_rd_accounting(). */
+	dl_bw_rebuild_begin();
 
 	/* Destroy deleted domains: */
 	for (i = 0; i < ndoms_cur; i++) {
@@ -3539,7 +3533,14 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 void partition_sched_domains(int ndoms_new, cpumask_var_t doms_new[],
 			     struct sched_domain_attr *dattr_new)
 {
+	/*
+	 * The root domains attached here count no task's bandwidth until
+	 * dl_rebuild_rd_accounting() at the end. Keep admissions out
+	 * meanwhile (see dl_accounting_lock()).
+	 */
+	dl_accounting_lock();
 	sched_domains_mutex_lock();
 	partition_sched_domains_locked(ndoms_new, doms_new, dattr_new);
 	sched_domains_mutex_unlock();
+	dl_accounting_unlock();
 }
-- 
2.47.3

