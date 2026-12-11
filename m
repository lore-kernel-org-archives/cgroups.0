Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008627;
	b=tDxriy5v3g9yzR0taK5vAtsz8uS5tj1wQ+Kc+6WRJ7rxm62q92mnyw6UMgx5Szp08sq2
	 1YRHPqjfW21H+OQKE4tQBMnkZk7J3YJeXeEcwAsxLBzNCwuP+93n+dKrITD0L5IntDDAm
	 uMIFz2ozWvm+CCOI6+yJ7x0/C/Dv19vXrM0PE194QoTiJSYrNxJJjMAQYYzAKAcmsP5dh
	 Gk0UKRVulyvqTryhZiXIWDBlq8iBdKRgALja05edEcPLS8jPpg+IgbX4Xn8526b1pQuyS
	 ukhKAU/LSsLIApCrB8Q7HrCuBBBgSsWDnV4571/XIcH5Nfy7O/0sXKEZzcbXX92yS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008627;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQZqKAP/VBS40Q9GSLZe1ZYA6xypltQMsFHCL6wXlR4=;
	b=lrzTCUradbbLtfG5UVH4O1QT971lcB9sIklD2drrjSQNfi3meyN09DoAH0vtZGxARrJZ
	 dJSSbXUzNPFzC1UYNiSHR1qXOHL7gEki7/t8I6Xi2OMzsdimrRHmFlkLmxaBbOBmvAoW1
	 9mXvNV7s6/jLcGOIYIBJBSgIsldeuKy9GMFaAlCM9cbYSY/8KLNQZpD7wnU8B9ENwj7bT
	 cGwSK6WsubrADeyK9KtdzQEqPlVRc2eSpMJe4cFdPJCrBCCGp5awoJA5szU/3aqqQjgBR
	 v6q2q/9rvWgxdnzgWyKp9YXdrR2Yj5bTByHwvL8ZqnBRV2VFVOP0+shOx+2mvVbvWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fmJmDcaW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CBC60A381F;
	Fri, 11 Dec 2026 17:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CBC60A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fmJmDcaW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008621;
	bh=GQZqKAP/VBS40Q9GSLZe1ZYA6xypltQMsFHCL6wXlR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fmJmDcaWh5mY3Pi/ngmFF50Hs9AmZu4UNycNFF3X2fz0yossFFhVzf7BT9zwbv6Q4
	 zIbKV+dQF1x/8aP61nEBIbopfFH4jDk84UErY5CAANgj4ZZq0N35VSOl3Y36EnJ3nN
	 +LQxRAtvobYOXezqIdEtLLhytTXXLhnpCQh/z938HvrFCDXfgp3jiFnblYvsv4/7E3
	 EA4uXPlv0erywUYjwkUhy+aY1V9IYttLAggpZnZfeeh1V0O9AckyrNUqwzc3shvkm4
	 F0H12PLJP/KhwpNrmqca53iWeszLYZNEkkwVJgG4vpESV0/MsD0mx1zRKoZTXPpKDF
	 i5EL6UbwYR/UQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB53sGbzdLB;
	Fri, 11 Dec 2026 12:03:41 -0500 (EST)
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
Subject: [PATCH v15 28/58] cgroup/cpuset: Reserve the bandwidth in the root domain a task moves to
Date: Fri, 11 Dec 2026 12:03:03 -0500
Message-ID: <9e26024fba22db761acd8f6bfe8167b0abbfaa4e.1797008330.git.mathieu.desnoyers@efficios.com>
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

A cpuset attach reserves the bandwidth of a deadline task in the root
domain of the first active CPU of the destination cpuset. The move
frees the bandwidth in the old root domain if the new mask shares no
CPU with it. This was written for exclusive cpusets, which are one
root domain each. Two setups break it:
- With isolcpus=domain, the root cpuset spans two root domains. The
  task's sched_setaffinity() mask can put it in the one that got no
  reservation.
- The default root domain spans the offline CPUs. So does the mask of
  a move to the root cpuset. A task counted in the default root
  domain, such as one in an isolated partition, then moves no
  bandwidth.

One root domain then runs the task, and another one counts it. The
first one would admit deadline tasks beyond its capacity. The other one
would refuse tasks that fit.

An example of the first setup. The machine has CPUs 0-4. It boots
with isolcpus=domain,1,2. P is a partition root with CPU 4. T is a
single-threaded process in the root cpuset.

                                       total_bw of the root domain of
  admin, task T                        CPUs 0, 3   CPUs 1, 2   CPU 4 (P)

  sched_setaffinity(T, CPUs 1-2)
  echo T > cgroup.procs of P
  sched_setattr(T, SCHED_DEADLINE)                             + bw
  echo T > cgroup.procs of the root
    cpuset_can_attach()
      reserves on CPU 0                + bw
    __set_cpus_allowed_ptr()
      keeps T's affinity: CPUs 1-2
      set_cpus_allowed_dl()
        frees where recorded, CPU 4                            - bw
        records CPU 1
  T runs on CPU 1
  T exits
    releases where recorded, CPU 1                 - bw
                                       ---------   ---------   ---------
  left after T exits                   + bw        - bw        0

After T exits, total_bw of CPUs 1 and 2 wraps below 0. Until the next
rebuild, that root domain refuses small deadline tasks with EBUSY, and
admits large ones.

Fix this by choosing in cpuset_can_attach() one active CPU per task,
within the mask the task will get. The attach reserves room in the
root domain of that CPU. The move takes the task and its bandwidth
there. "sched: Make sched_setaffinity() wait for a cpuset attach" keeps
that CPU in the mask until the move. As Juri Lelli suggested, a task
with no CPU chosen moves no bandwidth. So it cannot use the room made
for another task.

By reading, an arm64 execve() of a 32-bit program can still drop that
CPU from the mask. "sched/deadline: Move a task's bandwidth to the root
domain it runs in" then moves the bandwidth.

A move into a cpuset still fails with EBUSY when the bandwidth does
not fit. The check now uses the root domains where the tasks will run.

Both setups were reproduced. "selftests/sched: Test cpuset moves in
deadline_bw_test" and "selftests/sched: Test the root domain of a task
in deadline_bw_test" add the test cases.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h           |   2 +-
 include/linux/sched/deadline.h  |   9 --
 kernel/cgroup/cpuset-internal.h |  12 --
 kernel/cgroup/cpuset.c          | 220 +++++++++++++++++++-------------
 kernel/sched/core.c             |  30 ++++-
 kernel/sched/deadline.c         |  88 ++++++-------
 kernel/sched/sched.h            |   2 +
 kernel/sched/syscalls.c         |   4 +
 8 files changed, 204 insertions(+), 163 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7c272135176a..39c36fff489f 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1978,7 +1978,7 @@ extern void __set_cpus_allowed_force(struct task_struct *p, const struct cpumask
 extern int set_cpus_allowed_ptr(struct task_struct *p, const struct cpumask *new_mask);
 extern int set_cpus_allowed_bw_reserved(struct task_struct *p,
 					const struct cpumask *new_mask,
-					u64 *moved);
+					int cpu, u64 *moved);
 extern int dup_user_cpus_ptr(struct task_struct *dst, struct task_struct *src, int node);
 extern void release_user_cpus_ptr(struct task_struct *p);
 extern int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask);
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 25fc04707f3f..7d41fa188121 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -47,15 +47,6 @@ extern void dl_accounting_lock(void);
 extern void dl_accounting_unlock(void);
 extern void lockdep_assert_dl_accounting_held(void);
 #endif
-/*
- * Return whether moving DL task @p to @new_mask requires moving DL
- * bandwidth accounting between root domains. This helper is specific to
- * DL bandwidth move accounting semantics and is shared by
- * cpuset_can_attach() and set_cpus_allowed_dl() so both paths use the
- * same source root-domain test.
- */
-extern bool dl_task_needs_bw_move(struct task_struct *p,
-				  const struct cpumask *new_mask);
 /*
  * Return the CPU that a move of DL task @p to @new_mask should store in
  * p->dl.dl_bw_cpu, and save it in p->dl.dl_bw_resv_cpu. Return -1 if no
diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index a15e6b77d764..a83443dfb788 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -166,18 +166,6 @@ struct cpuset {
 	 */
 	bool remote_partition_updating;
 
-	/* Number of SCHED_DEADLINE tasks the attach in progress moves here. */
-	int nr_migrate_dl_tasks;
-	/* DL bandwidth that needs destination reservation for this attach. */
-	u64 sum_migrate_dl_bw;
-	/* The part of sum_migrate_dl_bw that the attach moved. */
-	u64 sum_moved_dl_bw;
-	/*
-	 * CPU used for temporary DL bandwidth allocation during attach;
-	 * -1 if no DL bandwidth was allocated in the current attach.
-	 */
-	int dl_bw_cpu;
-
 	/* Invalid partition error code, not lock protected */
 	enum prs_errcode prs_err;
 
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 32df5768fb34..2aa388b593f0 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -272,7 +272,6 @@ struct cpuset top_cpuset = {
 	.flags = BIT(CS_CPU_EXCLUSIVE) |
 		 BIT(CS_MEM_EXCLUSIVE) | BIT(CS_SCHED_LOAD_BALANCE),
 	.partition_root_state = PRS_ROOT,
-	.dl_bw_cpu = -1,
 };
 
 /**
@@ -357,7 +356,6 @@ static struct {
 	struct cpuset *old_cs;	/* Source cpuset */
 	nodemask_t nodemask_to;
 } attach_ctx;
-static LLIST_HEAD(src_cs_head);
 static LLIST_HEAD(dst_cs_head);
 
 /*
@@ -505,28 +503,24 @@ static inline bool partition_is_populated(struct cpuset *cs,
 }
 
 /*
- * Return in pmask the portion of a task's cpusets's cpus_allowed that
- * are online and are capable of running the task.  If none are found,
- * walk up the cpuset hierarchy until we find one that does have some
- * appropriate cpus.
+ * Return in @pmask the CPUs of @cs->effective_cpus that are active and
+ * can run @tsk. If none are found, walk up the cpuset hierarchy until
+ * we find a cpuset that has some.
  *
  * One way or another, we guarantee to return some non-empty subset
  * of cpu_active_mask.
  *
  * Call with callback_lock or cpuset_mutex held.
  */
-static void guarantee_active_cpus(struct task_struct *tsk,
+static void guarantee_active_cpus(struct cpuset *cs, struct task_struct *tsk,
 				  struct cpumask *pmask)
 {
 	const struct cpumask *possible_mask = task_cpu_possible_mask(tsk);
-	struct cpuset *cs;
 
 	if (WARN_ON(!cpumask_and(pmask, possible_mask, cpu_active_mask)))
 		cpumask_copy(pmask, cpu_active_mask);
 
 	rcu_read_lock();
-	cs = task_cs(tsk);
-
 	while (!cpumask_intersects(cs->effective_cpus, pmask)) {
 		cs = parent_cs(cs);
 		if (unlikely(!cs)) {
@@ -648,7 +642,6 @@ struct cpuset *dup_or_alloc_cpuset(struct cpuset *cs)
 	if (!trial)
 		return NULL;
 
-	trial->dl_bw_cpu = -1;
 	init_llist_node(&trial->attach_node);
 
 	/* Setup cpumask pointer array */
@@ -3082,9 +3075,6 @@ static int cpuset_can_attach_check(struct cpuset *cs, struct cpuset *oldcs,
 	if (!oldcs)
 		return 0;
 
-	if (!llist_on_list(&oldcs->attach_node))
-		llist_add(&oldcs->attach_node, &src_cs_head);
-
 	if (!llist_on_list(&cs->attach_node))
 		llist_add(&cs->attach_node, &dst_cs_head);
 
@@ -3116,61 +3106,87 @@ static int cpuset_can_attach_check(struct cpuset *cs, struct cpuset *oldcs,
 	return 0;
 }
 
+/*
+ * The deadline bandwidth that the attach in progress reserves, per CPU
+ * whose root domain gets it. cpuset_can_attach() adds the bandwidth of
+ * each task to the CPU that dl_task_bw_reserve_cpu() saved with it.
+ * cpuset_reserve_dl_bw() then reserves each sum. cpuset_attach_task()
+ * counts what it moves, and cpuset_attach() gives back the rest.
+ * dl_attach_cpus holds the CPUs with a sum. cgroup_mutex lets one
+ * attach run at a time, and
+ * cpuset_mutex protects these.
+ */
+struct cpuset_dl_bw {
+	u64	sum;
+	u64	moved;		/* the part of sum moved */
+	bool	reserved;	/* dl_bw_alloc() took sum */
+};
+
+static DEFINE_PER_CPU(struct cpuset_dl_bw, cpuset_dl_bw);
+static cpumask_var_t dl_attach_cpus;
+
 static int cpuset_reserve_dl_bw(void)
 {
-	struct cpuset *cs;
 	int cpu, ret;
 
-	llist_for_each_entry(cs, dst_cs_head.first, attach_node) {
-		if (!cs->sum_migrate_dl_bw)
-			continue;
+	for_each_cpu(cpu, dl_attach_cpus) {
+		struct cpuset_dl_bw *b = per_cpu_ptr(&cpuset_dl_bw, cpu);
 
-		cpu = cpumask_any_and(cpu_active_mask, cs->effective_cpus);
-		if (unlikely(cpu >= nr_cpu_ids))
-			return -EINVAL;
-
-		ret = dl_bw_alloc(cpu, cs->sum_migrate_dl_bw);
+		ret = dl_bw_alloc(cpu, b->sum);
 		if (ret)
 			return ret;
-
-		cs->dl_bw_cpu = cpu;
+		b->reserved = true;
 	}
 	return 0;
 }
 
 /*
- * Clear the attach related data in the source or destination cpuset.
- * Free the part of the reservation that the attach did not move: all of
- * it if @cancel is true.
+ * Give back the bandwidth the attach reserved and did not move. If the
+ * attach is cancelled, that is all of the reservation. Otherwise, it is
+ * what no move used, such as the part for a task that left
+ * SCHED_DEADLINE. That task released its own bandwidth when it left the
+ * class, in the root domain that counted it.
  */
-static void clear_attach_data(struct llist_head *head, bool cancel)
+static void cpuset_free_dl_bw(void)
+{
+	int cpu;
+
+	for_each_cpu(cpu, dl_attach_cpus) {
+		struct cpuset_dl_bw *b = per_cpu_ptr(&cpuset_dl_bw, cpu);
+
+		if (b->reserved && b->sum != b->moved)
+			dl_bw_free(cpu, b->sum - b->moved);
+		*b = (struct cpuset_dl_bw){ };
+	}
+	cpumask_clear(dl_attach_cpus);
+}
+
+/* Empty @head, the list of the destination cpusets. */
+static void clear_attach_data(struct llist_head *head)
 {
 	struct cpuset *cs, *next;
 	struct llist_node *lnode = __llist_del_all(head);
 
-	llist_for_each_entry_safe(cs, next, lnode, attach_node) {
+	llist_for_each_entry_safe(cs, next, lnode, attach_node)
 		init_llist_node(&cs->attach_node);
-		if (cs->nr_migrate_dl_tasks) {
-			/*
-			 * A task that left SCHED_DEADLINE before the attach
-			 * moved it used no part of the reservation. Free that
-			 * part here. The task releases its bandwidth in the
-			 * source root domain, as any task that leaves the
-			 * class does.
-			 */
-			if (cs->dl_bw_cpu >= 0) {
-				u64 bw = cancel ? cs->sum_migrate_dl_bw :
-					 cs->sum_migrate_dl_bw - cs->sum_moved_dl_bw;
+}
 
-				if (bw)
-					dl_bw_free(cs->dl_bw_cpu, bw);
-			}
-			cs->nr_migrate_dl_tasks = 0;
-			cs->sum_migrate_dl_bw = 0;
-			cs->sum_moved_dl_bw = 0;
-			cs->dl_bw_cpu = -1;
-		}
-	}
+/*
+ * Protected by cpuset_mutex. cpus_attach is used by cpuset_can_attach() and
+ * cpuset_attach_task(), but we can't allocate it dynamically there. Define
+ * it global and allocate from cpuset_init().
+ */
+static cpumask_var_t cpus_attach;
+
+/* Set @mask to the CPUs that an attach to @cs gives @task. */
+static void cpuset_attach_cpus(struct cpuset *cs, struct task_struct *task,
+			       struct cpumask *mask)
+{
+	if (cs != &top_cpuset)
+		guarantee_active_cpus(cs, task, mask);
+	else
+		cpumask_andnot(mask, task_cpu_possible_mask(task),
+			       subpartitions_cpus);
 }
 
 /* Called by cgroups to determine if a cpuset is usable; cpuset_mutex held */
@@ -3180,7 +3196,7 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 	struct cpuset *cs, *oldcs;
 	struct task_struct *task;
 	bool setsched_check;
-	int ret;
+	int cpu, ret;
 
 	cs = oldcs = NULL;
 	mutex_lock(&cpuset_mutex);
@@ -3246,16 +3262,20 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 				goto out_unlock;
 		}
 
-		if (dl_task(task)) {
-			/*
-			 * Count all migrating DL tasks, so that
-			 * clear_attach_data() clears the deadline data of
-			 * this cpuset. Only tasks that need a root-domain
-			 * bandwidth move contribute to sum_migrate_dl_bw.
-			 */
-			cs->nr_migrate_dl_tasks++;
-			if (dl_task_needs_bw_move(task, cs->effective_cpus))
-				cs->sum_migrate_dl_bw += task->dl.dl_bw;
+		if (!dl_task(task))
+			continue;
+		/*
+		 * Sum the bandwidth of the deadline tasks that move to another
+		 * root domain, per CPU that the move records. That CPU depends
+		 * on the CPUs the task gets. A cpuset can span more than one
+		 * root domain, and the affinity of a task can keep it in any
+		 * of them.
+		 */
+		cpuset_attach_cpus(cs, task, cpus_attach);
+		cpu = dl_task_bw_reserve_cpu(task, cpus_attach);
+		if (cpu >= 0) {
+			per_cpu_ptr(&cpuset_dl_bw, cpu)->sum += task->dl.dl_bw;
+			cpumask_set_cpu(cpu, dl_attach_cpus);
 		}
 	}
 
@@ -3279,8 +3299,10 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 
 out_unlock:
 	if (ret) {
-		clear_attach_data(&src_cs_head, true);
-		clear_attach_data(&dst_cs_head, true);
+		clear_attach_data(&dst_cs_head);
+		cpuset_free_dl_bw();
+		cgroup_taskset_for_each(task, css, tset)
+			dl_task_bw_unreserve(task);
 	} else {
 		attach_ctx.in_progress++;
 	}
@@ -3291,51 +3313,58 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 
 static void cpuset_cancel_attach(struct cgroup_taskset *tset)
 {
+	struct cgroup_subsys_state *css;
+	struct task_struct *task;
+
 	mutex_lock(&cpuset_mutex);
 	dec_attach_in_progress_locked();
-	clear_attach_data(&src_cs_head, true);
-	clear_attach_data(&dst_cs_head, true);
+	clear_attach_data(&dst_cs_head);
+	cpuset_free_dl_bw();
+	cgroup_taskset_for_each(task, css, tset)
+		dl_task_bw_unreserve(task);
 	mutex_unlock(&cpuset_mutex);
 }
 
-/*
- * Protected by cpuset_mutex. cpus_attach is used only by cpuset_attach_task()
- * but we can't allocate it dynamically there.  Define it global and
- * allocate from cpuset_init().
- */
-static cpumask_var_t cpus_attach;
-
 static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 {
-	bool reserved = false;
+	struct cpuset_dl_bw *b = NULL;
 	struct mm_struct *mm;
+	int cpu = -1;
 
 	lockdep_assert_cpuset_lock_held();
 
-	if (cs != &top_cpuset)
-		guarantee_active_cpus(task, cpus_attach);
-	else
-		cpumask_andnot(cpus_attach, task_cpu_possible_mask(task),
-			       subpartitions_cpus);
+	cpuset_attach_cpus(cs, task, cpus_attach);
 	/*
-	 * cpuset_can_attach() counted the deadline tasks that need a
-	 * bandwidth move, and cpuset_reserve_dl_bw() made room for them.
-	 * Run the same test here. Flag the move of such a task, so that
-	 * its bandwidth moves with it.
+	 * For each deadline task whose bandwidth changes root domain,
+	 * cpuset_can_attach() made room on a CPU, and saved that CPU in
+	 * dl_bw_resv_cpu. Flag the move with that CPU, so that the
+	 * bandwidth goes there. Do not choose again: the choice prefers the
+	 * CPU the task is on, which may have changed since.
+	 *
+	 * A task with no CPU saved needs no move, or was not a deadline
+	 * task in cpuset_can_attach(). Its move is not flagged, so that it
+	 * cannot use the room made for another task. Its bandwidth stays
+	 * where it is counted.
 	 */
-	if (dl_task(task) && dl_task_needs_bw_move(task, cs->effective_cpus))
-		reserved = true;
+	cpu = dl_task_bw_reserved_cpu(task);
+	if (cpu >= 0)
+		b = per_cpu_ptr(&cpuset_dl_bw, cpu);
 	/*
 	 * can_attach beforehand should guarantee that this doesn't
 	 * fail.  TODO: have a better way to handle failure here
 	 */
-	if (reserved) {
+	if (b) {
 		u64 moved;
 
 		/* @task may have left SCHED_DEADLINE: count only what moved. */
 		WARN_ON_ONCE(set_cpus_allowed_bw_reserved(task, cpus_attach,
-							  &moved));
-		cs->sum_moved_dl_bw += moved;
+							  cpu, &moved));
+		b->moved += moved;
+		/*
+		 * set_cpus_allowed_dl() cleared dl_bw_resv_cpu, unless the task
+		 * left SCHED_DEADLINE. Clear it then too.
+		 */
+		dl_task_bw_unreserve(task);
 	} else {
 		WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
 	}
@@ -3409,6 +3438,16 @@ static void cpuset_attach(struct cgroup_taskset *tset)
 	if (cpuset_v2() && !attach_ctx.cpus_updated && !attach_ctx.mems_updated) {
 		llist_for_each_entry(cs, dst_cs_head.first, attach_node)
 			cs->old_mems_allowed = attach_ctx.nodemask_to;
+		/*
+		 * No mask changes, so no bandwidth moves. Forget the CPU that
+		 * cpuset_can_attach() saved with a deadline task, as
+		 * cpuset_attach_task() does. A later cpuset_can_attach()
+		 * saves a CPU only for the deadline tasks it sees. A task it
+		 * did not see could then keep a stale CPU, and take the room
+		 * made for another task.
+		 */
+		cgroup_taskset_for_each(task, css, tset)
+			dl_task_bw_unreserve(task);
 		goto out;
 	}
 
@@ -3419,8 +3458,8 @@ static void cpuset_attach(struct cgroup_taskset *tset)
 		schedule_flush_migrate_mm();
 	cs->old_mems_allowed = attach_ctx.nodemask_to;
 out:
-	clear_attach_data(&src_cs_head, false);
-	clear_attach_data(&dst_cs_head, false);
+	clear_attach_data(&dst_cs_head);
+	cpuset_free_dl_bw();
 	dec_attach_in_progress_locked();
 
 	mutex_unlock(&cpuset_mutex);
@@ -3929,6 +3968,7 @@ int __init cpuset_init(void)
 	cpuset1_init(&top_cpuset);
 
 	BUG_ON(!alloc_cpumask_var(&cpus_attach, GFP_KERNEL));
+	BUG_ON(!zalloc_cpumask_var(&dl_attach_cpus, GFP_KERNEL));
 
 	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT))
 		cpumask_andnot(isolated_cpus, cpu_possible_mask,
@@ -4227,7 +4267,7 @@ static void __cpuset_cpus_allowed_locked(struct task_struct *tsk, struct cpumask
 
 	cs = task_cs(tsk);
 	if (cs != &top_cpuset)
-		guarantee_active_cpus(tsk, pmask);
+		guarantee_active_cpus(cs, tsk, pmask);
 	/*
 	 * Tasks in the top cpuset won't get update to their cpumasks
 	 * when a hotplug online/offline event happens. So we include all
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index bcbfdefb5e1f..387234aea604 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3264,6 +3264,23 @@ static int __set_cpus_allowed_ptr_locked(struct task_struct *p,
 		goto out;
 	}
 
+	/*
+	 * The caller made room for the deadline bandwidth of @p in the root
+	 * domain of ctx->dl_bw_cpu. The new mask can span more than one root
+	 * domain: keep @p in that one. Also make dest_cpu the wakeup CPU of a
+	 * sleeping @p. Else select_fallback_rq() could pick a CPU of another
+	 * root domain.
+	 */
+	if ((ctx->flags & SCA_DL_BW_RESERVED) &&
+	    cpumask_test_cpu(ctx->dl_bw_cpu, cpu_valid_mask) &&
+	    cpumask_test_cpu(ctx->dl_bw_cpu, ctx->new_mask)) {
+		if (!cpumask_test_cpu(dest_cpu,
+			rcu_dereference_root_domain(cpu_rq(ctx->dl_bw_cpu)->rd)->span))
+			dest_cpu = ctx->dl_bw_cpu;
+		if (!task_on_rq_queued(p))
+			p->wake_cpu = dest_cpu;
+	}
+
 	do_set_cpus_allowed(p, ctx);
 
 	return affine_move_task(rq, p, rf, dest_cpu, ctx->flags);
@@ -3314,16 +3331,19 @@ EXPORT_SYMBOL_GPL(set_cpus_allowed_ptr);
 
 /*
  * Set the affinity of @p to @new_mask, as set_cpus_allowed_ptr() does.
- * Also move the deadline bandwidth of @p to the root domain of
- * @new_mask. The caller must have made room for it there. Set @moved
- * to the bandwidth moved, 0 if none. Return 0 on success, or a negative
- * error code.
+ * The caller made room for the deadline bandwidth of @p in the root
+ * domain of @cpu. If @cpu is the CPU that dl_task_bw_reserve_cpu() saved
+ * with @p, also move the bandwidth there with @p. Set @moved to the
+ * bandwidth moved, 0 if none. Return 0 on success, or a negative error
+ * code.
  */
 int set_cpus_allowed_bw_reserved(struct task_struct *p,
-				 const struct cpumask *new_mask, u64 *moved)
+				 const struct cpumask *new_mask, int cpu,
+				 u64 *moved)
 {
 	struct affinity_context ac = {
 		.new_mask  = new_mask,
+		.dl_bw_cpu = cpu,
 		.flags     = SCA_DL_BW_RESERVED,
 	};
 	int ret;
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c560ecfbc0ac..0072ebac357f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3701,9 +3701,8 @@ static void task_woken_dl(struct rq *rq, struct task_struct *p)
 /*
  * Return a CPU of the root domain that counts the bandwidth of @p: the
  * CPU recorded with it. Without a record, no root domain counts that
- * bandwidth: return the CPU @p is on. Read the record once:
- * cpuset_can_attach() calls this through dl_task_needs_bw_move() without
- * the rq lock of @p.
+ * bandwidth: return the CPU @p is on. Read the record once: a rebuild of
+ * the accounting writes it without the rq lock of @p.
  */
 static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
 {
@@ -3761,62 +3760,59 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	 * bandwidth stays where it is counted until the next rebuild of
 	 * the accounting.
 	 *
-	 * Report in @ctx the bandwidth moved. cpuset_attach_task() tested
-	 * dl_task() without the rq lock, so it counts only what this reports.
+	 * cpuset_can_attach() made room for @p in the root domain of
+	 * ctx->dl_bw_cpu, and saved that CPU in dl_bw_resv_cpu. Move the
+	 * bandwidth there. __set_cpus_allowed_ptr_locked() puts @p in that
+	 * root domain.
+	 *
+	 * Report in @ctx the bandwidth moved. The caller gives back the room
+	 * that no move used.
 	 */
 	if ((ctx->flags & SCA_DL_BW_RESERVED) &&
-	    dl_task_needs_bw_move(p, ctx->new_mask)) {
+	    p->dl.dl_bw_resv_cpu == ctx->dl_bw_cpu) {
 		unsigned int src_cpu = dl_task_root_domain_cpu(p);
 		struct dl_bw *src_dl_b = &rcu_dereference_root_domain(cpu_rq(src_cpu)->rd)->dl_bw;
-		unsigned int cpu;
 
+		WRITE_ONCE(p->dl.dl_bw_resv_cpu, -1);
 		/*
-		 * We now free resources of the root_domain we are migrating
-		 * off. In the worst case, sched_setattr() may temporary fail
-		 * until we complete the update. A rebuild that dropped the
-		 * bandwidth of @p leaves nothing to free. dl_departed_lock
-		 * keeps a rebuild from changing dl_bw_gen meanwhile.
+		 * Move nothing if the CPU with the room is no longer active
+		 * or in the new mask, or if its root domain counts @p
+		 * already. The attach holds cpus_read_lock().
+		 * sched_setaffinity(), a policy change and a cpuset write
+		 * wait for the attach to end. An execve() does not wait: on
+		 * arm64 it can shrink task_cpu_possible_mask(), and leave
+		 * that CPU out.
 		 */
-		guard(raw_spinlock)(&dl_departed_lock);
-		if (p->dl.dl_bw_gen == dl_bw_gen) {
-			raw_spin_lock(&src_dl_b->lock);
-			__dl_sub(src_dl_b, p->dl.dl_bw, dl_bw_cpus(src_cpu));
-			raw_spin_unlock(&src_dl_b->lock);
+		if (p->dl.dl_bw && !dl_entity_is_special(&p->dl) &&
+		    cpu_active(ctx->dl_bw_cpu) &&
+		    cpumask_test_cpu(ctx->dl_bw_cpu, ctx->new_mask) &&
+		    rcu_access_pointer(cpu_rq(src_cpu)->rd) !=
+		    rcu_access_pointer(cpu_rq(ctx->dl_bw_cpu)->rd)) {
+			/*
+			 * We now free resources of the root_domain we are
+			 * migrating off. In the worst case, sched_setattr()
+			 * may temporary fail until we complete the update. A
+			 * rebuild that dropped the bandwidth of @p leaves
+			 * nothing to free. dl_departed_lock keeps a rebuild
+			 * from changing dl_bw_gen meanwhile.
+			 */
+			guard(raw_spinlock)(&dl_departed_lock);
+			if (p->dl.dl_bw_gen == dl_bw_gen) {
+				raw_spin_lock(&src_dl_b->lock);
+				__dl_sub(src_dl_b, p->dl.dl_bw, dl_bw_cpus(src_cpu));
+				raw_spin_unlock(&src_dl_b->lock);
+			}
+
+			/* Record the CPU the caller made room on. */
+			WRITE_ONCE(p->dl.dl_bw_cpu, ctx->dl_bw_cpu);
+			WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+			ctx->dl_bw_moved = p->dl.dl_bw;
 		}
-
-		/*
-		 * Record an active CPU of the new mask. When the destination
-		 * cpuset is one root domain, cpuset_can_attach() made room
-		 * there.
-		 */
-		cpu = cpumask_any_and(ctx->new_mask, cpu_active_mask);
-		p->dl.dl_bw_cpu = cpu < nr_cpu_ids ? (int)cpu : -1;
-		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
-		ctx->dl_bw_moved = p->dl.dl_bw;
 	}
 
 	set_cpus_allowed_common(p, ctx);
 }
 
-bool dl_task_needs_bw_move(struct task_struct *p,
-			   const struct cpumask *new_mask)
-{
-	unsigned int cpu;
-
-	/*
-	 * No root domain counts the bandwidth of a special entity:
-	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
-	 * A task boosted into the class with no bandwidth of its own has
-	 * nothing to move.
-	 */
-	if (!dl_task(p) || dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
-		return false;
-
-	cpu = dl_task_root_domain_cpu(p);
-	guard(rcu)();
-	return !cpumask_intersects(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask);
-}
-
 /*
  * Return the CPU that a move of @p to the CPUs of @new_mask should record
  * with its bandwidth. That is the CPU @p is on, if @p can stay there. Else
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 0c6bf1023d37..72c745d0e5f3 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2808,6 +2808,8 @@ struct affinity_context {
 	struct cpumask		*user_mask;
 	/* Out: the deadline bandwidth moved to the new root domain. */
 	u64			dl_bw_moved;
+	/* In, with SCA_DL_BW_RESERVED: the CPU the caller made room on. */
+	int			dl_bw_cpu;
 	unsigned int		flags;
 };
 
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index b0f1ad25ae3d..00d7c0b1ec70 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1384,6 +1384,10 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 	 * of a deadline task, as a policy change does. The wait is for any
 	 * attach, not only one of @p, so a fatal signal ends it.
 	 *
+	 * cpuset_can_attach() picks the CPU of the reservation within the
+	 * affinity of the task, and cpuset_attach_task() moves the bandwidth
+	 * there. So the affinity must not change in between.
+	 *
 	 * Also keep a rebuild of the root domains out, as an admission does.
 	 * dl_task_check_affinity() reads the span of a root domain, which a
 	 * rebuild changes one CPU at a time. cpuset_mutex keeps a rebuild
-- 
2.47.3

