Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259517;
	b=1JdIirsJC1HLLfnp9/4Tf9EvziP6kX/4KSmEEHhM9vi3NwLoGoitG0eg0QOl/4XxjWud
	 xIhui/zVF7yyl7upzMBAGuI0AIvVpve+apdlH02IqZEtCBc7eqOirW986RDTRqZlpka+e
	 S5dCM6Uju9ZgJq/MnEnFgGmViOYydxz5s/4GGAyR4zRmNhwtz6YZXysXm+UI5Gq7lAZRP
	 Kf8I56i5VaR57LEZVgDB9IAvJ5Ql6gQwuX2r2JT2JINPnmjEIy3b1j6+CXLNwA1OOvsFk
	 /DuCVqWSlXdBuu2EyOioyiX5uzGKLr0vaUeHIYf8aBpnsAVZKNYGJJx/oqIB7SS5PSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259517;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWttZajWGcIIj4Fc2wR0+o3uzJ8btxSv9BWcp0KaZII=;
	b=JMtn9IlAiOaHlyR+Zu+aTc1cWy0NyTXBcLqmcHvyJJjxcWZBsBcaOBJGXSEzLXKOgsz1
	 /eNRKCHJI/uTAkn77/TpYP6VYbiPCHFpO6up9aWnXw4+Ra6vNjQ08ACRTf3bs/yMj29ya
	 pE/TkfWhDgyiAizj7O0GVr0KJCX9Q3GLQH+yNCqNsfz7/qX9svaA5sXnIgkPC4i0dLArf
	 ZGLSwFP94AN7ZLa2ekWRpQHmRdd8pjKXjy3Ac6q6WEV8os7sgMhcLW8AXD88gVl6e5LWm
	 RXBsQLEsfOFutqYbW8vHK4kOXRlo0nq3eRn4uHQxRL6SJ6ifmCvHCO2EVTciXC8RIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pQqv8VyT;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A11360A3820;
	Mon, 14 Dec 2026 14:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A11360A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pQqv8VyT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259513;
	bh=PWttZajWGcIIj4Fc2wR0+o3uzJ8btxSv9BWcp0KaZII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pQqv8VyTnmx2gUqQ+qoj6viIrUEW8hZIh7CF5VcpM6crdCvqPjxT05edfn2Bq5VoM
	 sf0rc4qTVarMl25KxNFR4AoEiDHHO9k1Q6grGK41ZdYKBveriwRJhGIhVoZdNTL7oi
	 0cd4vnuQCfWlqmxwlZ2zwJa62SprnpVrCR7cZicAHYpA4sfkxPCBAycjS6hrua0Qyg
	 NYRSVtjQBEs62OXP4ZB69IPl28IjBy5Nh4GI7Znqi443LRgOqHTkJkdsqXeYMgO28i
	 10UlDVuvd8bmPXGqLVXfmjDw92UkQ433BjAChhYuUlnGzdnPLtFkC/aNiolRvM4mnq
	 cygW6R2Ogj8xA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yx4s1PzgcD;
	Mon, 14 Dec 2026 09:45:13 -0500 (EST)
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
Subject: [PATCH v16 15/58] sched/deadline: Record the root domain holding a task's bandwidth
Date: Mon, 14 Dec 2026 09:44:26 -0500
Message-ID: <4e05b077c46f449b7d7cc219e67aa080284b8d94.1797258820.git.mathieu.desnoyers@efficios.com>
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
the destination. set_cpus_allowed_dl() frees it in the root domain of
the task's CPU. But a sleeping task stays on the CPU it last ran on.
That CPU can be in another root domain by then. Since
commit 5dd74441cbf4 ("cgroup/cpuset: Reserve DL bandwidth only for
root-domain moves"), both steps are skipped when that root domain
overlaps the destination.

In this example, the system has CPUs 0-3. P is a partition root with
CPU 3, which is root domain B. CPUs 0-2 are root domain A. T is a task
of the root cgroup.

                                              T's bandwidth in
  admin, task T                               A          B

  T: sched_setattr(SCHED_DEADLINE)            + bw
  T: runs on CPU 0, then sleeps
  admin: echo T > P/cgroup.procs
    cpuset_can_attach() reserves in B                    + bw
    set_cpus_allowed_dl() frees in A          - bw
  admin: echo T > cgroup.procs of the root
    CPU 0 is in A, which overlaps
    the root cpuset: nothing moves
  admin: kill -9 T
    T wakes up in A, exits, frees in A        - bw
                                              ------     ------
  left after T exits                          - bw       + bw

Until T exits, A runs T without counting it, and admits deadline tasks
beyond its capacity. Before 5dd74441cbf4, the move back reserved in A
again, so only B was wrong.

CPU hotplug leaves the bandwidth behind too. An offline CPU joins the
default root domain, and a task asleep on it stays there. Since
commit 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to
decide root domain when hot-unplug"), a rebuild counts it in the root
domain of its cpuset. Before it, the default root domain counted the
task, and refused the offline of its last active CPU with EBUSY. But if
the task leaves SCHED_DEADLINE while it sleeps there, the release takes
the bandwidth from the default root domain. dl_task_offline_migration()
does the same for a throttled task.

In both cases, one root domain keeps a bandwidth that no task uses, and
refuses deadline tasks that would fit. Another loses a bandwidth it
does not count. Its total_bw can then go below 0 and wrap. Until the
next rebuild, it refuses small deadline tasks with EBUSY, and admits
large ones.

Fix this by recording a CPU of the root domain that counts the
bandwidth, in the new field dl_bw_cpu. It replaces dl_departed_cpu.
Each site that counts the bandwidth sets it. Releases, moves and
sched_setattr() use it. The record is a CPU number, because a rebuild
frees the root domains. The rebuild records an active CPU again.

The task's mask cannot give that root domain: during CPU hotplug, it
can have no active CPU. A sugov kthread hit the BUG_ON() of Juri
Lelli's fix (Link: below), which read the mask. Here only a move reads
the new mask, and records an active CPU of it. When the destination
cpuset is one root domain, cpuset_can_attach() made room there.
"cgroup/cpuset: Reserve the bandwidth in the root domain a task moves
to" handles a destination of several root domains.

move_asleep reproduced the cpuset case on v7.4-rc2, and
hotplug_sleeper_switched the hotplug case on tip sched/core. Both are
added to deadline_bw_test later in this series. The report in Closes:
shows the wrap: a 0.5-CPU request was accepted, and a 0.01-CPU request
got EBUSY. dl_task_offline_migration() was found by reading. Juri Lelli
analysed the cpuset case. The Sashiko AI reviews of this series found
the hotplug case.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Fixes: 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to decide root domain when hot-unplug")
Reported-by: Weiheng Qiu <weihengqiuu@gmail.com>
Closes: https://lore.kernel.org/all/14508cb2-805f-41ac-9f6b-bfd7c3d7cb1c@gmail.com/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # 7.0.x and older: 5dd74441cbf4: cgroup/cpuset: Reserve DL bandwidth only for root-domain moves
Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-1-dd761fe005b4@redhat.com/
---
 include/linux/sched.h   |  13 +-
 kernel/sched/deadline.c | 285 ++++++++++++++++++++++++++--------------
 2 files changed, 191 insertions(+), 107 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index d0a6d99d18c9..6ba4a209b70d 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -744,17 +744,20 @@ struct sched_dl_entity {
 	 * time" keeps its bandwidth in its root domain until the inactive
 	 * timer removes it. Meanwhile, @dl_departed_node links the task on
 	 * the list that a rebuild of the root domains' accounting reads.
-	 * @dl_departed_cpu is a CPU of the root domain that counts the
-	 * bandwidth. It stays recorded while priority inheritance boosts the
-	 * task back into the class. It is -1 before the task departs, and
-	 * after the release of its bandwidth.
+	 * Otherwise that node is empty.
+	 *
+	 * @dl_bw_cpu is a CPU of the root domain that counts the bandwidth.
+	 * Each site that counts the bandwidth sets it. Each site that removes
+	 * or moves the bandwidth reads it. It is -1 when no CPU is recorded,
+	 * as after a release. A rebuild that drops the bandwidth leaves it
+	 * set: @dl_bw_gen tells that case.
 	 *
 	 * @dl_bw_gen is the value of the global rebuild counter, dl_bw_gen,
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
 	 */
 	struct list_head		dl_departed_node;
-	int				dl_departed_cpu;
+	int				dl_bw_cpu;
 	unsigned int			dl_bw_gen;
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 137a8509cfe1..0f57169bf514 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -226,8 +226,8 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * finds on the task list. It does not count a task that left the class.
  * It does not find a dead task that was reaped. So dl_departed_list holds
  * these tasks, from their departure to their timer. The rebuild puts
- * their bandwidth back in the root domain of the CPU recorded for each
- * one.
+ * their bandwidth back in the root domain of the CPU recorded with each
+ * task's bandwidth.
  *
  * dl_bw_gen counts the rebuilds of the accounting.
  * dl_clear_root_domains() increments it. Each task records in
@@ -262,11 +262,11 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  *    starts. The walk does not find it, and it was not dead yet when the
  *    list was put back.
  *
- * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu
- * and dl_bw_gen of each task. sched_dl_overflow() also writes
- * dl_se->dl_bw_gen without it, while rebuilds are kept out. Take it with
- * interrupts disabled, under the task's rq lock or pi_lock or in the
- * rebuild, and before any dl_bw lock.
+ * dl_departed_lock protects the list, dl_bw_gen, and the dl_bw_cpu and
+ * dl_bw_gen of each task. sched_dl_overflow() also writes the dl_bw_cpu
+ * and dl_bw_gen of a task without it, while rebuilds are kept out. Take
+ * it with interrupts disabled, under the task's rq lock or pi_lock or in
+ * the rebuild, and before any dl_bw lock.
  */
 static LIST_HEAD(dl_departed_list);
 static DEFINE_RAW_SPINLOCK(dl_departed_lock);
@@ -292,7 +292,7 @@ void dl_bw_rebuild_begin(void)
 	lockdep_assert_cpus_held();
 	guard(raw_spinlock_irqsave)(&dl_departed_lock);
 	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
-		int cpu = dl_se->dl_departed_cpu;
+		int cpu = dl_se->dl_bw_cpu;
 		struct root_domain *rd;
 		unsigned int other;
 
@@ -307,7 +307,7 @@ void dl_bw_rebuild_begin(void)
 		rd = rcu_dereference_root_domain(cpu_rq(cpu)->rd);
 		other = cpumask_any_and(rd->span, cpu_active_mask);
 		if (other < nr_cpu_ids)
-			WRITE_ONCE(dl_se->dl_departed_cpu, other);
+			WRITE_ONCE(dl_se->dl_bw_cpu, other);
 	}
 }
 
@@ -328,67 +328,66 @@ static inline bool dl_se_holds_bw(struct sched_dl_entity *dl_se)
 }
 
 /*
- * Put @p on dl_departed_list with @cpu, a CPU of the root domain that
- * keeps its bandwidth. @p leaves SCHED_DEADLINE, or dies, before its
- * 0-lag time. Do nothing if @p is on the list already. If @p has a
- * recorded CPU, keep it. @p then departed before, and the boost that
- * brought it back into the class now ends. The caller holds the rq lock
- * of @p.
+ * Put @p on dl_departed_list. The root domain of the CPU recorded with @p
+ * keeps the bandwidth of @p. @p leaves SCHED_DEADLINE, or dies, before its
+ * 0-lag time. Do nothing if @p is on the list already, or if no CPU is
+ * recorded: no root domain counts the bandwidth then. The caller holds
+ * the rq lock of @p.
  */
-static void dl_task_depart(struct task_struct *p, int cpu)
+static void dl_task_depart(struct task_struct *p)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
 
 	lockdep_assert_irqs_disabled();
 	guard(raw_spinlock)(&dl_departed_lock);
-	if (!list_empty(&dl_se->dl_departed_node))
+	if (!list_empty(&dl_se->dl_departed_node) || dl_se->dl_bw_cpu < 0)
 		return;
-	if (dl_se->dl_departed_cpu < 0)
-		dl_se->dl_departed_cpu = cpu;
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
 
 /*
- * Take @p off dl_departed_list when priority inheritance boosts it back
- * into the deadline class. Keep the CPU recorded: its root domain still
- * counts the bandwidth, wherever @p runs now. The caller holds the rq
- * lock of @p.
+ * Take @p off dl_departed_list, if it is on it. @p comes back to the
+ * deadline class. It keeps the CPU recorded with its bandwidth, and
+ * releases that bandwidth when it leaves the class again. The caller holds
+ * the rq lock of @p.
  */
 static void dl_task_undepart(struct task_struct *p)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
 
 	lockdep_assert_irqs_disabled();
+	if (list_empty(&dl_se->dl_departed_node))
+		return;
 	guard(raw_spinlock)(&dl_departed_lock);
 	list_del_init(&dl_se->dl_departed_node);
 }
 
 /*
  * Remove the bandwidth of @p from the root domain that counts it. That is
- * the root domain of the CPU recorded for @p, or else of @cpu.
- * Clear the record. Take @p off dl_departed_list. Remove nothing if a
+ * the root domain of the CPU recorded with @p. Clear the record. Take @p
+ * off dl_departed_list. Remove nothing if no CPU is recorded, or if a
  * rebuild dropped the bandwidth since it was counted. Then record the
- * current dl_bw_gen in @p, so that a rebuild in progress does not count it
- * again. The caller holds the rq lock of @p.
+ * current dl_bw_gen in @p, so that a rebuild in progress does not count
+ * it again. The caller holds the rq lock of @p.
  */
-static void dl_task_release_bw(struct task_struct *p, int cpu)
+static void dl_task_release_bw(struct task_struct *p)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
 	struct dl_bw *dl_b;
+	int cpu;
 
 	lockdep_assert_irqs_disabled();
 	guard(raw_spinlock)(&dl_departed_lock);
-	if (dl_se->dl_departed_cpu >= 0) {
-		cpu = dl_se->dl_departed_cpu;
-		WRITE_ONCE(dl_se->dl_departed_cpu, -1);
+	if (!list_empty(&dl_se->dl_departed_node))
 		list_del_init(&dl_se->dl_departed_node);
-	}
-	if (dl_se->dl_bw_gen == dl_bw_gen) {
+	cpu = dl_se->dl_bw_cpu;
+	if (cpu >= 0 && dl_se->dl_bw_gen == dl_bw_gen) {
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
 		__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
 		raw_spin_unlock(&dl_b->lock);
 	}
+	WRITE_ONCE(dl_se->dl_bw_cpu, -1);
 	WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
 }
 
@@ -553,6 +552,7 @@ static void dl_change_utilization(struct task_struct *p, u64 new_bw)
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se);
 static void __dl_clear_params(struct sched_dl_entity *dl_se);
 static void dl_release_params(struct sched_dl_entity *dl_se);
+static unsigned int dl_task_root_domain_cpu(struct task_struct *p);
 
 /*
  * Return the time from now to the 0-lag time of @dl_se, or a negative
@@ -722,7 +722,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 			if (!dl_task || READ_ONCE(p->__state) == TASK_DEAD) {
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
-				dl_task_release_bw(p, task_cpu(p));
+				dl_task_release_bw(p);
 				dl_release_params(dl_se);
 			}
 		}
@@ -736,12 +736,13 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 
 		get_task_struct(p);
 		/*
-		 * A dying task keeps its bandwidth in the root domain of the
-		 * CPU it runs on. Record that CPU. switched_from_dl() records
-		 * a task that leaves SCHED_DEADLINE.
+		 * A dying task keeps its bandwidth until its 0-lag time. Put
+		 * it on the departed list. The CPU recorded with its bandwidth
+		 * tells the root domain that counts it. switched_from_dl() does
+		 * the same for a task that leaves SCHED_DEADLINE.
 		 */
 		if (READ_ONCE(p->__state) == TASK_DEAD)
-			dl_task_depart(p, task_cpu(p));
+			dl_task_depart(p);
 	}
 
 	hrtimer_start(timer, ns_to_ktime(zerolag_time), HRTIMER_MODE_REL_HARD);
@@ -985,20 +986,32 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	}
 
 	/*
-	 * And we finally need to fix up root_domain(s) bandwidth accounting,
-	 * since p is still hanging out in the old (now moved to default) root
-	 * domain.
+	 * And we finally need to fix up root_domain(s) bandwidth accounting.
+	 * The bandwidth of @p is counted in the root domain of the CPU
+	 * recorded with it. That can differ from the root domain of @rq. An
+	 * offline CPU joins the default root domain. @p may also have moved
+	 * to another cpuset while it was not running. If a rebuild dropped
+	 * the bandwidth, there is nothing to move: the next rebuild counts
+	 * it.
 	 */
-	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
-	raw_spin_lock(&dl_b->lock);
-	__dl_sub(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
-	raw_spin_unlock(&dl_b->lock);
+	scoped_guard (raw_spinlock, &dl_departed_lock) {
+		if (p->dl.dl_bw_gen == dl_bw_gen) {
+			struct rq *src_rq = cpu_rq(dl_task_root_domain_cpu(p));
 
-	dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
-	raw_spin_lock(&dl_b->lock);
-	__dl_add(dl_b, p->dl.dl_bw,
-		 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
-	raw_spin_unlock(&dl_b->lock);
+			dl_b = &rcu_dereference_root_domain(src_rq->rd)->dl_bw;
+			raw_spin_lock(&dl_b->lock);
+			__dl_sub(dl_b, p->dl.dl_bw,
+				 cpumask_weight(rcu_dereference_root_domain(src_rq->rd)->span));
+			raw_spin_unlock(&dl_b->lock);
+
+			dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
+			raw_spin_lock(&dl_b->lock);
+			__dl_add(dl_b, p->dl.dl_bw,
+				 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
+			raw_spin_unlock(&dl_b->lock);
+		}
+		p->dl.dl_bw_cpu = later_rq->cpu;
+	}
 
 	set_task_cpu(p, later_rq->cpu);
 	double_unlock_balance(later_rq, rq);
@@ -2532,7 +2545,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 			dl_se->dl_non_contending = 0;
 		}
 
-		dl_task_release_bw(p, task_cpu(p));
+		dl_task_release_bw(p);
 		dl_release_params(dl_se);
 
 		goto unlock;
@@ -3684,14 +3697,43 @@ static void task_woken_dl(struct rq *rq, struct task_struct *p)
 	}
 }
 
+/*
+ * Return a CPU of the root domain that counts the bandwidth of @p: the
+ * CPU recorded with it. Without a record, no root domain counts that
+ * bandwidth: return the CPU @p is on. Read the record once:
+ * cpuset_can_attach() calls this through dl_task_needs_bw_move() without
+ * the rq lock of @p.
+ */
+static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
+{
+	int cpu = READ_ONCE(p->dl.dl_bw_cpu);
+
+	if (cpu < 0)
+		return task_cpu(p);
+	return cpu;
+}
+
+/*
+ * Return a CPU of the root domain that admits new parameters for @p, in
+ * sched_dl_overflow(). It is the CPU recorded with the bandwidth of a
+ * deadline task, if that bandwidth is counted and not 0. Else it is the
+ * CPU @p is on. The caller holds the rq lock of @p. It also holds
+ * cpuset_mutex, or dl_accounting_mutex without cpusets. So no rebuild
+ * writes the record meanwhile.
+ */
+static unsigned int dl_task_admit_cpu(struct task_struct *p)
+{
+	if (task_has_dl_policy(p) && p->dl.dl_bw && p->dl.dl_bw_cpu >= 0 &&
+	    p->dl.dl_bw_gen == dl_bw_gen)
+		return p->dl.dl_bw_cpu;
+	return task_cpu(p);
+}
+
 static void set_cpus_allowed_dl(struct task_struct *p,
 				struct affinity_context *ctx)
 {
-	struct rq *rq;
-
 	WARN_ON_ONCE(!dl_task(p));
 
-	rq = task_rq(p);
 	/*
 	 * Migrating a SCHED_DEADLINE task between exclusive
 	 * cpusets (different root_domains) entails a bandwidth
@@ -3699,17 +3741,32 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	 * domain (see cpuset_can_attach()).
 	 */
 	if (dl_task_needs_bw_move(p, ctx->new_mask)) {
-		struct dl_bw *src_dl_b;
+		unsigned int src_cpu = dl_task_root_domain_cpu(p);
+		struct dl_bw *src_dl_b = &rcu_dereference_root_domain(cpu_rq(src_cpu)->rd)->dl_bw;
+		unsigned int cpu;
 
-		src_dl_b = dl_bw_of(cpu_of(rq));
 		/*
 		 * We now free resources of the root_domain we are migrating
 		 * off. In the worst case, sched_setattr() may temporary fail
-		 * until we complete the update.
+		 * until we complete the update. A rebuild that dropped the
+		 * bandwidth of @p leaves nothing to free. dl_departed_lock
+		 * keeps a rebuild from changing dl_bw_gen meanwhile.
 		 */
-		raw_spin_lock(&src_dl_b->lock);
-		__dl_sub(src_dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
-		raw_spin_unlock(&src_dl_b->lock);
+		guard(raw_spinlock)(&dl_departed_lock);
+		if (p->dl.dl_bw_gen == dl_bw_gen) {
+			raw_spin_lock(&src_dl_b->lock);
+			__dl_sub(src_dl_b, p->dl.dl_bw, dl_bw_cpus(src_cpu));
+			raw_spin_unlock(&src_dl_b->lock);
+		}
+
+		/*
+		 * Record an active CPU of the new mask. When the destination
+		 * cpuset is one root domain, cpuset_can_attach() made room
+		 * there.
+		 */
+		cpu = cpumask_any_and(ctx->new_mask, cpu_active_mask);
+		p->dl.dl_bw_cpu = cpu < nr_cpu_ids ? (int)cpu : -1;
+		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 	}
 
 	set_cpus_allowed_common(p, ctx);
@@ -3718,15 +3775,20 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 bool dl_task_needs_bw_move(struct task_struct *p,
 			   const struct cpumask *new_mask)
 {
+	unsigned int cpu;
+
 	/*
 	 * No root domain counts the bandwidth of a special entity:
 	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
+	 * A task boosted into the class with no bandwidth of its own has
+	 * nothing to move.
 	 */
-	if (dl_entity_is_special(&p->dl))
+	if (!dl_task(p) || dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
 		return false;
 
+	cpu = dl_task_root_domain_cpu(p);
 	guard(rcu)();
-	return !cpumask_intersects(rcu_dereference_root_domain(task_rq(p)->rd)->span, new_mask);
+	return !cpumask_intersects(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask);
 }
 
 /* Assumes rq->lock is held */
@@ -3806,7 +3868,8 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	 * Count nothing for a special entity, or for a task with no
 	 * bandwidth. The walk of the task list also finds exited tasks. An
 	 * exited task has a dl_bw of 0 once its bandwidth is released and
-	 * its parameters are cleared.
+	 * its parameters are cleared. A task boosted into the class with no
+	 * bandwidth of its own also has a dl_bw of 0. It gets no record.
 	 */
 	if (!dl_task(p) || dl_entity_is_special(&p->dl) ||
 	    !READ_ONCE(p->dl.dl_bw)) {
@@ -3833,6 +3896,8 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	if (p->dl.dl_bw_gen == dl_bw_gen)
 		goto unlock;
 	if (!list_empty(&p->dl.dl_departed_node)) {
+		int recorded = p->dl.dl_bw_cpu;
+
 		/*
 		 * A dead task that is not reaped yet can still be on the
 		 * departed list. If an earlier rebuild dropped its bandwidth
@@ -3844,9 +3909,9 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		 */
 		if (p->dl.dl_bw_gen != dl_bw_gen - 1)
 			goto unlock;
-		cpu = p->dl.dl_departed_cpu;
-		if (!cpu_active(cpu))
+		if (recorded < 0 || !cpu_active(recorded))
 			goto unlock;
+		cpu = recorded;
 	}
 	rq = cpu_rq(cpu);
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
@@ -3854,15 +3919,7 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	raw_spin_lock(&dl_b->lock);
 	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
 	raw_spin_unlock(&dl_b->lock);
-	/*
-	 * A task that priority inheritance boosted back into the class is
-	 * off the list, and keeps its record. The clear wiped its bandwidth
-	 * from the root domain of that record. Point the record at the CPU
-	 * counted here: the release after the deboost takes the bandwidth
-	 * from there.
-	 */
-	if (p->dl.dl_departed_cpu >= 0)
-		WRITE_ONCE(p->dl.dl_departed_cpu, cpu);
+	p->dl.dl_bw_cpu = cpu;
 	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 unlock:
 	raw_spin_unlock(&dl_departed_lock);
@@ -4020,7 +4077,7 @@ static void dl_clear_root_domains(void)
 	if (def_root_domain.visit_cookie != cookie)
 		dl_clear_root_domain(&def_root_domain);
 	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
-		cpu = dl_se->dl_departed_cpu;
+		cpu = dl_se->dl_bw_cpu;
 		/*
 		 * Skip bandwidth that an earlier rebuild dropped. It is not
 		 * counted now, and its release removes nothing
@@ -4035,7 +4092,7 @@ static void dl_clear_root_domains(void)
 		 * release then removes nothing. A later rebuild counts the
 		 * bandwidth again only if it finds the task in the class.
 		 */
-		if (!cpu_active(cpu))
+		if (cpu < 0 || !cpu_active(cpu))
 			continue;
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
@@ -4103,8 +4160,9 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 * For the same reason, the timer cannot take the task's bandwidth
 	 * from the root domain of the CPU the task is on by then. And a
 	 * rebuild of the root domains meanwhile would not find the task
-	 * among the deadline tasks. So record a CPU of the root domain that
-	 * keeps the bandwidth until the timer removes it (dl_task_depart()).
+	 * among the deadline tasks. So put the task on the departed list
+	 * until the timer removes the bandwidth (dl_task_depart()). The CPU
+	 * recorded with the bandwidth tells the root domain that keeps it.
 	 * dl_non_contending tells that the timer is armed and its handler
 	 * has not run: the handler clears it under the rq lock, which is
 	 * held here. hrtimer_active() cannot tell this. It stays true until
@@ -4112,7 +4170,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 */
 	if (p->dl.dl_non_contending) {
 		p->dl.dl_non_contending = 0;
-		dl_task_depart(p, task_cpu(p));
+		dl_task_depart(p);
 	}
 
 	/*
@@ -4141,10 +4199,10 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	 * releases its bandwidth when it leaves the class again. So take it
 	 * off the list, and keep its recorded CPU. The release removes the
 	 * bandwidth from the root domain of that CPU, even if the task moved
-	 * to another one.
+	 * to another one. A rebuild while it is boosted counts it like any
+	 * deadline task, and records the CPU it picks.
 	 */
-	if (!list_empty(&p->dl.dl_departed_node))
-		dl_task_undepart(p);
+	dl_task_undepart(p);
 
 	/* If p is not queued we will update its parameters at next wakeup. */
 	if (!task_on_rq_queued(p)) {
@@ -4352,11 +4410,12 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	u64 runtime = attr->sched_runtime;
 	u64 new_bw = dl_policy(policy) ? to_ratio(period, runtime) : 0;
 	u64 old_bw;
-	int cpus, err = -1, cpu = task_cpu(p);
-	struct dl_bw *dl_b = dl_bw_of(cpu);
+	int cpus, err = -1, cpu;
+	struct dl_bw *dl_b;
 	bool enter = dl_policy(policy) && !task_has_dl_policy(p);
 	bool departed;
 	unsigned long cap;
+	bool counted;
 
 	if (attr->sched_flags & SCHED_FLAG_SUGOV)
 		return 0;
@@ -4365,20 +4424,33 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	if (new_bw == p->dl.dl_bw && task_has_dl_policy(p))
 		return 0;
 
+	/*
+	 * counted tells that @p is a deadline task now, and that the root
+	 * domain of the CPU recorded with it counts its bandwidth. It is
+	 * false when no CPU is recorded, or when a rebuild dropped that
+	 * bandwidth. A task that enters the class is handled below. The new
+	 * bandwidth goes to the root domain of the CPU that dl_task_admit_cpu()
+	 * returns. That is the recorded CPU when a bandwidth is counted there.
+	 */
+	counted = task_has_dl_policy(p) && p->dl.dl_bw_cpu >= 0 &&
+		  p->dl.dl_bw_gen == dl_bw_gen;
+	cpu = dl_task_admit_cpu(p);
+	dl_b = dl_bw_of(cpu);
+
 	/*
 	 * Either if a task, enters, leave, or stays -deadline but changes
 	 * its parameters, we may need to update accordingly the total
 	 * allocated bandwidth of the container.
 	 */
 	/*
-	 * dl_departed_cpu >= 0 tells that the task left with a bandwidth
-	 * that may still be counted. dl_bw_gen tells whether a rebuild
-	 * dropped it. Take dl_departed_lock: the swap below takes the task
-	 * off dl_departed_list. dl_departed_cpu cannot change here. The
-	 * caller holds the rq lock and the pi_lock of @p. It also holds
-	 * cpuset_mutex, which keeps rebuilds out.
+	 * For a task that enters the class, dl_bw_cpu >= 0 tells that an old
+	 * bandwidth may still be counted. dl_bw_gen tells whether a rebuild
+	 * dropped it. Take dl_departed_lock: the swap below clears dl_bw_cpu
+	 * and takes the task off dl_departed_list. dl_bw_cpu cannot change
+	 * here: the caller holds the rq lock and the pi_lock of @p, and keeps
+	 * rebuilds out.
 	 */
-	departed = enter && p->dl.dl_departed_cpu >= 0;
+	departed = enter && p->dl.dl_bw_cpu >= 0;
 	if (departed)
 		raw_spin_lock(&dl_departed_lock);
 	raw_spin_lock(&dl_b->lock);
@@ -4393,21 +4465,22 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 * Else dl_task_release_bw() below removes the old one where it is.
 	 */
 	old_bw = 0;
-	if (enter && p->dl.dl_departed_cpu >= 0 &&
+	if (enter && p->dl.dl_bw_cpu >= 0 &&
 	    p->dl.dl_bw_gen == dl_bw_gen &&
-	    dl_bw_of(p->dl.dl_departed_cpu) == dl_b)
+	    dl_bw_of(p->dl.dl_bw_cpu) == dl_b)
 		old_bw = p->dl.dl_bw;
 
 	if (enter && !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
 		if (old_bw) {
 			__dl_sub(dl_b, old_bw, cpus);
-			WRITE_ONCE(p->dl.dl_departed_cpu, -1);
+			WRITE_ONCE(p->dl.dl_bw_cpu, -1);
 			list_del_init(&p->dl.dl_departed_node);
 		}
 		__dl_add(dl_b, new_bw, cpus);
 		err = 0;
 	} else if (dl_policy(policy) && task_has_dl_policy(p) &&
-		   !__dl_overflow(dl_b, cap, p->dl.dl_bw, new_bw)) {
+		   !__dl_overflow(dl_b, cap, counted ? p->dl.dl_bw : 0,
+				  new_bw)) {
 		/*
 		 * XXX this is slightly incorrect: when the task
 		 * utilization decreases, we should delay the total
@@ -4415,7 +4488,8 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 		 * But this would require to set the task's "inactive
 		 * timer" when the task is not inactive.
 		 */
-		__dl_sub(dl_b, p->dl.dl_bw, cpus);
+		if (counted)
+			__dl_sub(dl_b, p->dl.dl_bw, cpus);
 		__dl_add(dl_b, new_bw, cpus);
 		dl_change_utilization(p, new_bw);
 		err = 0;
@@ -4438,11 +4512,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 * No rebuild can run meanwhile: the caller holds cpuset_mutex, or
 	 * dl_accounting_mutex without cpusets.
 	 */
-	if (!err && dl_policy(policy) && !task_has_dl_policy(p)) {
-		lockdep_assert_cpuset_lock_held();
-		lockdep_assert_dl_accounting_held();
-		if (p->dl.dl_departed_cpu >= 0)
-			dl_task_release_bw(p, -1);
+	if (!err && dl_policy(policy)) {
+		if (!task_has_dl_policy(p)) {
+			lockdep_assert_cpuset_lock_held();
+			lockdep_assert_dl_accounting_held();
+			/*
+			 * The task is on the departed list, or a boost took
+			 * it off the list (switched_to_dl()).
+			 */
+			if (p->dl.dl_bw_cpu >= 0)
+				dl_task_release_bw(p);
+		}
+		p->dl.dl_bw_cpu = cpu;
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 	}
 
@@ -4633,8 +4714,8 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	/* A new task has a copy of its parent's pi_se, without a reference. */
 	dl_se->pi_se = dl_se;
 #endif
+	WRITE_ONCE(dl_se->dl_bw_cpu, -1);
 	INIT_LIST_HEAD(&dl_se->dl_departed_node);
-	WRITE_ONCE(dl_se->dl_departed_cpu, -1);
 }
 
 /*
-- 
2.47.3

