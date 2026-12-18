Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614209;
	b=F1s4sOoebXglCX/3krOvZ4myX9IYj3o+BVZk5ULSVr06Pg2WnzfiSiviIVy050Xd8DiZ
	 FOWbawAKDOo0UQWZPudiIA2VQwRquyAFTDaKQ3gC+OBsFvWNzXPBQZ+WhZgu2VUGx5ab/
	 uN3kUMZEE7EulodmCewxSHyfcIcxqR09FKiUGq1VEpiBbLtSeuPEA0VUFOWi5ccwCVLXp
	 2kmyoddHzdVcud0LdH4cgiVsZ8/YQRBqV3ulIBYA8dQJZEKeWJ/jUIF8He/itN8P3Sghh
	 54nwvCU7Y47DC80NKfN/sMA7bVHVi+aSClrPmSUeeRtwrWceW1MwuY52l8YxW8yUhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ze9I6l5DUBbbG3s6WWHawpv7pY6qYR1UaWi8WlEE4MY=;
	b=mz+mEMcn7PXldD91kGHc22KBvKLgrhTYqGmQKxTnWfOUweti7/pFsMGtt4udI5kxNrqj
	 hzLxvEUe8DtswkKenOJDlqIkRTSb82h/KJLRyqcPJD9UqyLUvGxNFgMYy5Az7DaX2uK8g
	 8DZgTKOIrCakIznk6l9m3HbHlydvGHaCqyquIqhF3898iYVh8JupIU2ctEQZENtR18w1h
	 6ZNsQTj6B3Uplem5P48jLoMZEkMjkhbJkh9DLBQFFoE6aqtzIwoSAz+N1GA0IOEgQ5o3m
	 i8J8gCJetp8jxTsLHRxhWQ0AMbMWbuTl9CDQp0nxSoFlZ/Ur6fQ1wm/wQYgZFo9Llxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VijHB+t6;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFCB606A689;
	Fri, 18 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFCB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VijHB+t6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=ze9I6l5DUBbbG3s6WWHawpv7pY6qYR1UaWi8WlEE4MY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VijHB+t6tyXzdhM98OtdCe+ow44MQPgluKQ4R9TeC4ahei6E0Y1b/Rskljocl2qQp
	 +tNuSyr0dIdTNlQdC21rYg5q3InDOoYVO164UDaCyMJW8wDvCW2hzN+n+3XnVsaOu6
	 Qdpd8inpRpJAdQJy8IOtkvPWuiW0ithj9Leo816+ztJEVrBrJxNWngx03xrTL5LaTI
	 kjU1lAF77Kp5gYgBXXcSBCXdClrks1Ry8GgX1gaiWJBSy433o8AmBAnMhCUHy9ML76
	 xmG+9RXB/0kbrxhCA/FKCw1+MpyHEKmlZrvlgC/Ru4GKFU3ZwpqXPmgNxXIKFw0k6w
	 hGeZ9VtLaI01w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7y2BXbzhZV;
	Fri, 18 Dec 2026 12:16:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v17 05/51] sched/deadline: Rebuild the root domains' accounting from the task list
Date: Fri, 18 Dec 2026 12:15:57 -0500
Message-ID: <820fc9072093184de6d0fadc63cf7cb06174a5cf.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

With cpusets, the rebuild trusts a count of deadline tasks per cpuset.
An attach can leave that count wrong. The rebuild skips a cpuset whose
nr_deadline_tasks is 0. Commit 6c24849f5515 ("sched/cpuset: Keep track
of SCHED_DEADLINE task in cpusets") added this count.
Commit c0f78fd5edcf ("cgroup/cpuset: Iterate only if DEADLINE tasks
are present") added the skip, so that suspend and resume do not walk all
tasks. An attach moves the count from the old cpuset to the new one. It
does not hold cpuset_mutex throughout, so a sched_setattr() can run in
its middle.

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
  either. The dl_bw_gen test that dl_add_task_root_domain() already
  has skips it.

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

The new root domains count no task bandwidth until the rebuild ends. So
no admission of a task may run meanwhile. With cpusets, cpuset_mutex
keeps admissions out. Without cpusets, a new dl_accounting_mutex does
it.

__sched_setscheduler() refuses any change to an exited task in the
class. Its comment gave the reason: switched_from_dl() would decrement
nr_deadline_tasks a second time. This patch removes that count. The
refusal is kept: sched_setattr() on an exited task in the class returns
ESRCH as before.

Later patches of this series add cases to deadline_bw_test that test
this:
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
 include/linux/sched/deadline.h  |  19 ++-
 kernel/cgroup/cgroup.c          |   3 -
 kernel/cgroup/cpuset-internal.h |   6 +-
 kernel/cgroup/cpuset.c          |  79 ++----------
 kernel/sched/deadline.c         | 208 ++++++++++++++++++++++++--------
 kernel/sched/syscalls.c         |  43 ++++---
 kernel/sched/topology.c         |  16 ++-
 8 files changed, 215 insertions(+), 168 deletions(-)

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
index ede91344743a..1069e2c31320 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -216,15 +216,19 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
 }
 
 /*
- * dl_departed_list holds the departed tasks: the tasks that left
- * SCHED_DEADLINE, or died, before their 0-lag time. Such a task keeps its
- * bandwidth in total_bw until that time, when the inactive timer removes it.
- * Meanwhile the task may run anywhere, under another policy. The timer holds
- * a reference to it. A rebuild of the root domains' accounting
- * (dl_clear_root_domains() and dl_add_task_root_domain()) does not find the
- * task among the deadline tasks of the cpusets. So the rebuild reads this
- * list, and puts the bandwidth of each task back in the root domain of the
- * CPU recorded for it.
+ * A task that leaves SCHED_DEADLINE, or dies, before its 0-lag time keeps
+ * its bandwidth in total_bw until that time. Then the inactive timer
+ * removes it. Meanwhile the task may run anywhere, under another policy.
+ * The timer holds a reference to it.
+ *
+ * dl_departed_list holds these tasks, from their departure to their
+ * timer, so that a rebuild of the root domains' accounting keeps their
+ * bandwidth. The rebuild (dl_clear_root_domains() and
+ * dl_add_task_root_domain()) counts the tasks in SCHED_DEADLINE that it
+ * finds on the task list. It does not count a task that left the class.
+ * It does not find a dead task that was reaped. So it puts the bandwidth
+ * of each task on the list back in the root domain of the CPU recorded
+ * for it.
  *
  * dl_bw_gen counts the rebuilds of the accounting. dl_clear_root_domains()
  * increments it. Each task records in dl_se->dl_bw_gen the value of
@@ -232,13 +236,13 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * rebuild, a release removes the bandwidth only if the value is equal.
  * During a rebuild, the value of a task means:
  *
- *  - Equal: the bandwidth is counted already, or it was released since the
- *    clear. The cpuset walk skips the task.
- *  - One less: the clear wiped the bandwidth. The clear puts back a task that
- *    was on the list. The walk counts a task in the class, and a dead task
- *    that joined the list after the clear.
- *  - Older: an earlier rebuild dropped the bandwidth. A departed task stays
- *    out. A task in the class is counted again.
+ *  - Equal: the bandwidth is counted already, or it was released since
+ *    the clear. The walk skips the task.
+ *  - One less: the clear wiped the bandwidth. The clear puts back a task
+ *    that was on the list. The walk counts a task in the class, and a dead
+ *    task that joined the list after the clear.
+ *  - Older: an earlier rebuild dropped the bandwidth. A departed task
+ *    stays out. A task in the class is counted again.
  *
  * Only equality is compared, so a wrap of the counter is harmless: a stale
  * value would need 2^32 rebuilds to compare equal again.
@@ -249,20 +253,21 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * domain.
  *
  *  - The root domain has no active CPU left.
- *  - The task leaves the class while the sched domains are rebuilt, for
- *    example at the end of a boost. If it leaves after the clear, the cpuset
- *    walk finds it out of the class. If it leaves before the clear, and its
- *    recorded CPU is not active, the clear drops it. dl_bw_rebuild_begin()
- *    ran before the task joined the list, so it recorded no active CPU for it.
- *  - The task exits while the rebuild runs, or started to exit before. The
- *    cpuset walk skips an exiting task once all the threads of its process
- *    exit. The task joins the list only at its last schedule, after the clear.
+ *  - The task leaves the class while the sched domains are rebuilt,
+ *    for example at the end of a boost. If it leaves after the clear,
+ *    the walk finds it out of the class. If it leaves before the clear,
+ *    and its recorded CPU is not active, the clear drops it:
+ *    dl_bw_rebuild_begin() ran before the task joined the list, so it
+ *    recorded no active CPU for it.
+ *  - The task dies while the rebuild runs, and is reaped before the walk
+ *    starts. The walk does not find it, and it was not dead yet when the
+ *    list was put back.
  *
- * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu and
- * dl_bw_gen of each task. sched_dl_overflow() also writes dl_se->dl_bw_gen
- * without it, while rebuilds are kept out. Take it with interrupts disabled,
- * under the task's rq lock or pi_lock or in the rebuild, and before any
- * dl_bw lock.
+ * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu
+ * and dl_bw_gen of each task. sched_dl_overflow() also writes
+ * dl_se->dl_bw_gen without it, while rebuilds are kept out. Take it with
+ * interrupts disabled, under the task's rq lock or pi_lock or in the
+ * rebuild, and before any dl_bw lock.
  */
 static LIST_HEAD(dl_departed_list);
 static DEFINE_RAW_SPINLOCK(dl_departed_lock);
@@ -306,6 +311,22 @@ void dl_bw_rebuild_begin(void)
 	}
 }
 
+/*
+ * The number of tasks with a bandwidth: those whose dl_bw is not 0.
+ * With a count of 0, a rebuild of the accounting has no task to count,
+ * and does not walk the task list. A special entity and a server are
+ * not counted. __setparam_dl() and __dl_clear_params() update the count
+ * when they change the dl_bw of a task.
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
@@ -3797,8 +3818,11 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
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
@@ -3807,7 +3831,14 @@ void dl_add_task_root_domain(struct task_struct *p)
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
@@ -3900,7 +3931,7 @@ static u64 dl_server_read_bw(int cpu)
 	return dl_bw;
 }
 
-void dl_clear_root_domain(struct root_domain *rd)
+static void dl_clear_root_domain(struct root_domain *rd)
 {
 	int i;
 
@@ -3922,15 +3953,83 @@ void dl_clear_root_domain(struct root_domain *rd)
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
@@ -4006,12 +4105,6 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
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
@@ -4082,12 +4175,6 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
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
@@ -4377,10 +4464,12 @@ int sched_dl_overflow(struct task_struct *p, int policy,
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
@@ -4400,12 +4489,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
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
 
@@ -4497,11 +4592,14 @@ bool __checkparam_dl(const struct sched_attr *attr)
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
@@ -4560,6 +4658,12 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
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
index c679f315d6f7..1ffa7b9b2976 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -555,7 +555,7 @@ int __sched_setscheduler(struct task_struct *p,
 	int reset_on_fork;
 	int queue_flags = DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	struct rq *rq;
-	bool cpuset_locked = false;
+	bool dl_locked = false;
 
 	/* The pi code expects interrupts enabled */
 	BUG_ON(pi && in_interrupt());
@@ -607,13 +607,15 @@ int __sched_setscheduler(struct task_struct *p,
 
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
@@ -641,10 +643,8 @@ int __sched_setscheduler(struct task_struct *p,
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
@@ -707,15 +707,16 @@ int __sched_setscheduler(struct task_struct *p,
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
@@ -723,11 +724,11 @@ int __sched_setscheduler(struct task_struct *p,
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
@@ -826,8 +827,10 @@ int __sched_setscheduler(struct task_struct *p,
 		put_task_struct(old_donor);
 
 	if (pi) {
-		if (cpuset_locked)
+		if (dl_locked) {
+			dl_accounting_unlock();
 			cpuset_unlock();
+		}
 		rt_mutex_adjust_pi(p);
 	}
 
@@ -839,8 +842,10 @@ int __sched_setscheduler(struct task_struct *p,
 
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
index 653096f92d8b..cc5fcbb0b5b5 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3431,13 +3431,10 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 	}
 
 	/*
-	 * Before CPUs leave their root domains, record an active CPU for
-	 * each departed deadline task whose recorded CPU is inactive.
-	 * dl_rebuild_rd_accounting() below uses it. Without cpusets, that
-	 * function does nothing.
+	 * dl_clear_root_domains() runs after it, in
+	 * dl_rebuild_rd_accounting().
 	 */
-	if (IS_ENABLED(CONFIG_CPUSETS))
-		dl_bw_rebuild_begin();
+	dl_bw_rebuild_begin();
 
 	/* Destroy deleted domains: */
 	for (i = 0; i < ndoms_cur; i++) {
@@ -3539,7 +3536,14 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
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

