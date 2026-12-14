Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259524;
	b=XQ+YRjYoxKo6wyDOHLAADHZibqLy/ugGe/HzZXdfq8MVn4ulQ5nuaCS1P0uB8HeQZTsN
	 TyFGJ4vhx9ospywN2xbN2aqE4brUVNZPGLITakwbEG48oD9NS4uMU1Bf0d/6uzT0C1Tsr
	 a0rYMFWPEndH1/H20NDqYxErx1o/DttCpDh5DZz7+Yx8yW5Z/0LNgXjIEbr1S3ttfl1i3
	 X+i1kTl59SGlnD4zG0EkXdsWJjvNfW/vDtRws5+1U+XnEkKyrntYlQ5cJjQ236W+auFN4
	 sjIrnFAX5Uau1lhe2ARM9kunNZmZjQnKwVWeV9wpilUnnQ5WJip8CNz9YHY2fSLctWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259524;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DAZwmw++zVpR1oV+mx0H6Ukov8U12oNfc0S5x0xIaSI=;
	b=rXhBGLjqd8o+Ak2Cn8Esfb3QZ3E+RATXVhK9MM8rGhRGMmWApMGrWgTSDPMjx1JIOR92
	 5NFP7bcJV0zCyGaJlfjSVPUY0vZ+NW4KZJ0erb2jZpa24lwafMtGgv+baL32BXJXK9uxl
	 AVqMO1lTGprfYy4jNAgfUsa4/vkyei4LgL1j3sjOcD9edoZVa0mbzxdpkwDvOkANmlmAa
	 w4OQgsOA//8Zbr8+t8LHdK3/QTLzeuuhvud71ueltHWK1tBV4HlYglpoV2fHZza8ivT85
	 2+lPyKSxKuB/+0eZUIdWc7OvshArP+pyPjNK4vqDOtEXulBWpwFL4E8elZ2ZLmY7jzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Hp8yzx8i;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B20E606B893;
	Mon, 14 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B20E606B893
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Hp8yzx8i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259516;
	bh=DAZwmw++zVpR1oV+mx0H6Ukov8U12oNfc0S5x0xIaSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Hp8yzx8iAnu7Hc288rWSon0P2h45MbueKCoGxEYmbHrwezUxE307Lbap8JCliLSl4
	 JWTX1XlK49+r97Xdc7G2Bz5mCsM4eSn7Xbsts4TCyE0nyEbkDunebE+/J+a9lIrFxc
	 9S5/P5uzrNjyI/xHLtL7yWjDy7vcrZNVBmjoYE5A+eI6eKbWxC3+b3Kgos6vGuWd33
	 Snzgs+MVgkjJ1xz7Rucp/1oMgcoQX8Y64y38X1Iz7OJJr17A3tmiv/hjOTEtV6jwlF
	 J0U/NTJF4VZTrGwZYjozzKXMJ6beTjsOHehXGWHOQ15apzUQczYYoPju0EEjgfQRno
	 U2eJ05Lnfqp6Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z04D6BzfZG;
	Mon, 14 Dec 2026 09:45:16 -0500 (EST)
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
Subject: [PATCH v16 31/58] sched/deadline: Count a task in the root domain it runs in at a rebuild
Date: Mon, 14 Dec 2026 09:44:42 -0500
Message-ID: <d4636aa30b772dec56ae4487b959fe5ad94920b8.1797258820.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the sched domains counts each deadline task again. A
sleeping task can still be on an offline CPU. So
commit 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to
decide root domain when hot-unplug") counts a task on the first active
CPU of its cpuset. It assumes that this CPU is in the root domain of
the task. It also assumes that there is one: a root domain that counts
a deadline task keeps its last CPU. It calls BUG_ON() if not.

The Sashiko AI reviews of this series found three cases where this
fails:

 - With isolcpus=domain, the root cpuset also holds the isolated CPUs.
   A task on housekeeping CPUs is counted in the default root domain
   if the first active CPU of its cpuset is isolated.
 - Without admission control, an offline migration can move a
   throttled task out of its mask, to another root domain.
 - Without admission control, sched_setaffinity() can confine a task
   to isolated CPUs. The default root domain does not count it, so
   these CPUs can all go offline. The rebuild would then hit its
   BUG_ON().

In the first two cases, the root domain that runs the task does not
count it. It can admit deadline tasks beyond its capacity, and they
would miss deadlines. The root domain that counts the task can refuse
tasks that fit. The counts stay wrong after admission control is
turned on again.

Fix this by counting a task on an active CPU of its mask. After an
offline migration out of its mask, count it where it is queued. Leave
out a task with no active CPU, until a later rebuild, its offline
migration or a cpuset attach counts it.

With isolcpus=domain, a mask can span the default root domain and
another one. A rebuild adds the bandwidth with no test for room. So it
keeps the task in the one that counted it, which the new dl_bw_def
records. The CPU recorded cannot tell: it can change root domain
during a rebuild.

Two limits remain, both found by reading:

 - A task that a wakeup or a migration moves between these two root
   domains during a rebuild stays counted in the old one, until its
   next move or rebuild.
 - On cgroup v1 with sched_load_balance off, a mask can span more than
   two root domains. dl_bw_def cannot tell them apart, so a rebuild can
   count the task in one that did not admit it.

With CPUs 0 and 1 isolated by isolcpus=domain, rebuild_waking_keeps
and hotplug_server_refused fail before this patch and pass with it.
"selftests/sched: Test the root domain of a task in deadline_bw_test"
adds these test cases.

Fixes: 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to decide root domain when hot-unplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |   8 ++
 kernel/sched/deadline.c | 216 ++++++++++++++++++++++++++++++++++------
 2 files changed, 193 insertions(+), 31 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 39c36fff489f..b1ec4f17b14a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -760,6 +760,12 @@ struct sched_dl_entity {
 	 * in progress reserved room for the bandwidth, or -1.
 	 * cpuset_can_attach() sets it, and cpuset_attach_task() moves the
 	 * bandwidth there.
+	 *
+	 * @dl_bw_def is true if def_root_domain counted the bandwidth when
+	 * @dl_bw_cpu was recorded. A rebuild changes the root domains, and
+	 * the CPU recorded can go offline. A rebuild then keeps the
+	 * bandwidth on that side, in def_root_domain or not, if the task has
+	 * an active CPU there.
 	 */
 	struct list_head		dl_departed_node;
 	int				dl_bw_cpu;
@@ -783,6 +789,8 @@ struct sched_dl_entity {
 	 */
 	struct sched_dl_entity *pi_se;
 #endif
+	/* See @dl_bw_def in the comment above @dl_bw_cpu. */
+	bool				dl_bw_def;
 };
 
 #ifdef CONFIG_UCLAMP_TASK
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ff10b17b34a4..2918151becd5 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -273,8 +273,40 @@ static DEFINE_RAW_SPINLOCK(dl_departed_lock);
 static unsigned int dl_bw_gen;
 
 /*
- * Prepare a rebuild of the sched domains. Call it before the first CPU
- * leaves its root domain.
+ * Odd while the sched domains are being rebuilt: from before the first
+ * CPU leaves its root domain until dl_clear_root_domains(). Meanwhile the
+ * CPUs change root domains one by one. A housekeeping CPU can be in
+ * def_root_domain for a while. That root domain also holds the CPUs
+ * isolated by isolcpus="domain". So the root domain of the CPU recorded
+ * with a task may not be the one that counts its bandwidth.
+ * The new root domains count no task yet.
+ *
+ * Changed under dl_departed_lock.
+ */
+static unsigned int dl_bw_rebuild_seq;
+
+/* Return true while the sched domains are being rebuilt. */
+static inline bool dl_bw_rebuilding(void)
+{
+	return READ_ONCE(dl_bw_rebuild_seq) & 1;
+}
+
+/* Return true if @cpu is in def_root_domain. */
+static inline bool dl_cpu_in_def(int cpu)
+{
+	return rcu_access_pointer(cpu_rq(cpu)->rd) == &def_root_domain;
+}
+
+/* Record @cpu with @dl_se: the root domain of @cpu counts its bandwidth. */
+static inline void dl_record_bw_cpu(struct sched_dl_entity *dl_se, int cpu)
+{
+	WRITE_ONCE(dl_se->dl_bw_cpu, cpu);
+	WRITE_ONCE(dl_se->dl_bw_def, dl_cpu_in_def(cpu));
+}
+
+/*
+ * Mark the start of a rebuild of the sched domains. Call it before the
+ * first CPU leaves its root domain. dl_clear_root_domains() marks its end.
  *
  * The CPU recorded with a departed task can be going offline. Its
  * runqueue still points to the root domain that counts the bandwidth.
@@ -307,8 +339,9 @@ void dl_bw_rebuild_begin(void)
 		rd = rcu_dereference_root_domain(cpu_rq(cpu)->rd);
 		other = cpumask_any_and(rd->span, cpu_active_mask);
 		if (other < nr_cpu_ids)
-			WRITE_ONCE(dl_se->dl_bw_cpu, other);
+			dl_record_bw_cpu(dl_se, other);
 	}
+	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
 }
 
 /*
@@ -991,11 +1024,17 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	 * The bandwidth of @p is counted in the root domain of the CPU
 	 * recorded with it. That can differ from the root domain of @rq. An
 	 * offline CPU joins the default root domain. @p may also have moved
-	 * to another cpuset while it was not running. If a rebuild dropped
-	 * the bandwidth, there is nothing to move: the next rebuild counts
-	 * it.
+	 * to another cpuset while it was not running. If a rebuild left @p
+	 * out, no root domain counts it, and the source has nothing to give
+	 * back.
+	 *
+	 * Move nothing while the sched domains are rebuilt: the root domain
+	 * of later_rq is not final. The walk of the task list that follows
+	 * counts @p: see dl_task_rebuild_cpu().
 	 */
 	scoped_guard (raw_spinlock, &dl_departed_lock) {
+		if (dl_bw_rebuilding())
+			break;
 		if (p->dl.dl_bw_gen == dl_bw_gen) {
 			struct rq *src_rq = cpu_rq(dl_task_root_domain_cpu(p));
 
@@ -1004,14 +1043,20 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			__dl_sub(dl_b, p->dl.dl_bw,
 				 cpumask_weight(rcu_dereference_root_domain(src_rq->rd)->span));
 			raw_spin_unlock(&dl_b->lock);
-
-			dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
-			raw_spin_lock(&dl_b->lock);
-			__dl_add(dl_b, p->dl.dl_bw,
-				 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
-			raw_spin_unlock(&dl_b->lock);
 		}
-		p->dl.dl_bw_cpu = later_rq->cpu;
+		/*
+		 * Count the bandwidth in the root domain the task moves to,
+		 * also for a task that a rebuild left out. A rebuild that
+		 * reaches the task after this finds its dl_bw_gen current,
+		 * and leaves it alone.
+		 */
+		dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
+		raw_spin_lock(&dl_b->lock);
+		__dl_add(dl_b, p->dl.dl_bw,
+			 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
+		raw_spin_unlock(&dl_b->lock);
+		dl_record_bw_cpu(&p->dl, later_rq->cpu);
+		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 	}
 
 	set_task_cpu(p, later_rq->cpu);
@@ -3785,12 +3830,18 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 		 * wait for the attach to end. An execve() does not wait: on
 		 * arm64 it can shrink task_cpu_possible_mask(), and leave
 		 * that CPU out.
+		 *
+		 * A task that a rebuild left out has an old dl_bw_gen, and no
+		 * root domain counts it. Count it even if src_cpu is in the
+		 * root domain of ctx->dl_bw_cpu. The caller holds
+		 * cpuset_mutex: dl_bw_gen is stable.
 		 */
 		if (p->dl.dl_bw && !dl_entity_is_special(&p->dl) &&
 		    cpu_active(ctx->dl_bw_cpu) &&
 		    cpumask_test_cpu(ctx->dl_bw_cpu, ctx->new_mask) &&
-		    rcu_access_pointer(cpu_rq(src_cpu)->rd) !=
-		    rcu_access_pointer(cpu_rq(ctx->dl_bw_cpu)->rd)) {
+		    (p->dl.dl_bw_gen != dl_bw_gen ||
+		     rcu_access_pointer(cpu_rq(src_cpu)->rd) !=
+		     rcu_access_pointer(cpu_rq(ctx->dl_bw_cpu)->rd))) {
 			/*
 			 * We now free resources of the root_domain we are
 			 * migrating off. In the worst case, sched_setattr()
@@ -3807,7 +3858,7 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 			}
 
 			/* Record the CPU the caller made room on. */
-			WRITE_ONCE(p->dl.dl_bw_cpu, ctx->dl_bw_cpu);
+			dl_record_bw_cpu(&p->dl, ctx->dl_bw_cpu);
 			WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 			ctx->dl_bw_moved = p->dl.dl_bw;
 		}
@@ -3842,9 +3893,16 @@ static int __dl_task_bw_move_cpu(struct task_struct *p,
 	 * of a move to the top cpuset both hold the offline CPUs. For a
 	 * task counted in the default root domain, they would always
 	 * intersect.
+	 *
+	 * A task that a rebuild left out has an old dl_bw_gen. No root
+	 * domain counts it, but the root domain of the CPU recorded with it
+	 * can still hold CPUs of @new_mask. Do not return -1 for such a
+	 * task: pick a CPU below, where the attach reserves room. The
+	 * caller holds cpuset_mutex: dl_bw_gen is stable.
 	 */
 	cpu = dl_task_root_domain_cpu(p);
-	if (cpumask_intersects_and(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask,
+	if (p->dl.dl_bw_gen == dl_bw_gen &&
+	    cpumask_intersects_and(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask,
 				   cpu_active_mask))
 		return -1;
 	/*
@@ -3930,9 +3988,9 @@ void __init init_sched_dl_class(void)
 }
 
 /*
- * This function always returns a non-empty bitmap in @cpus. This is because
- * if a root domain has reserved bandwidth for DL tasks, the DL bandwidth
- * check will prevent CPU hotplug from deactivating all CPUs in that domain.
+ * Put in @cpus the CPUs of the cpuset of @p. If the mask of @p holds only
+ * CPUs isolated at boot, put the active isolated CPUs instead. @cpus is
+ * then empty if all the CPUs isolated at boot are offline.
  */
 static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cpus)
 {
@@ -3956,13 +4014,94 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
 	}
 
 	/*
-	 * If a root domain holds a DL task, it must have active CPUs. So
-	 * active CPUs can always be found by walking up the task's cpuset
-	 * hierarchy up to the partition root.
+	 * Take the CPUs of the task's cpuset. If none of them is active,
+	 * take those of the closest ancestor that has one, up to the top
+	 * cpuset. @cpus then holds an active CPU. But that ancestor can be
+	 * outside the partition of @p, so its CPUs can be in another root
+	 * domain.
 	 */
 	cpuset_cpus_allowed_locked(p, cpus);
 }
 
+/*
+ * Return a CPU of the root domain where a rebuild of the accounting should
+ * count the bandwidth of @p, or nr_cpu_ids if there is none.
+ *
+ * First, take the CPU @p is queued on if that CPU is active, and is the
+ * CPU recorded or out of the mask of @p. Without admission control,
+ * dl_task_offline_migration() can put a throttled task and its bandwidth
+ * on any active CPU. The task runs there until it blocks. Inside a
+ * rebuild, that move leaves the record on the CPU that went offline.
+ * Do not take that CPU for a task blocked on a mutex. Proxy execution can
+ * queue such a task on the CPU of the mutex owner, out of its mask. Its
+ * bandwidth does not move there.
+ *
+ * Else trust the mask of @p: a change of the cpusets sets the mask of
+ * each task before its rebuild. The candidates are the active CPUs of the
+ * mask. If there are none, they are the active CPUs that
+ * dl_get_task_effective_cpus() returns. Take the CPU recorded only if it
+ * is a candidate. A partition root can have taken it since it was
+ * recorded.
+ *
+ * A mask can hold CPUs of two root domains: housekeeping CPUs and CPUs
+ * isolated by isolcpus="domain". A rebuild adds the bandwidth with no
+ * test for room. So keep it on the side that dl_bw_def records: in
+ * def_root_domain or not. The root domain of the CPU recorded cannot tell
+ * the side: the root domains are new, and that CPU can be offline. The
+ * CPUs isolated at boot cannot tell it either: a CPU of an isolated
+ * partition is in def_root_domain too. Take the first of these candidates
+ * that is on that side now:
+ *  - the CPU @p is on;
+ *  - the CPU recorded;
+ *  - any candidate.
+ *
+ * With no candidate on that side, or no CPU recorded, take the CPU @p is
+ * on if it is a candidate. Else take the first candidate, a housekeeping
+ * one if there is one. A task on isolated CPUs that all went offline can
+ * have no candidate at all.
+ */
+static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
+{
+	struct cpumask *msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
+	/*
+	 * Read the record once. The caller holds only the pi_lock. Under the
+	 * rq lock of @p, the release of a task that died or left the class
+	 * clears the record. It runs at the last schedule of a dead task, or
+	 * later in the inactive timer.
+	 */
+	int recorded = READ_ONCE(p->dl.dl_bw_cpu);
+	unsigned int cpu;
+
+	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
+	cpu = task_cpu(p);
+	if (cpu_active(cpu) && task_on_rq_queued(p) && !task_is_blocked(p) &&
+	    (cpu == recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
+		return cpu;
+	if (cpumask_empty(msk)) {
+		dl_get_task_effective_cpus(p, msk);
+		cpumask_and(msk, msk, cpu_active_mask);
+	}
+	if (recorded >= 0) {
+		bool def = READ_ONCE(p->dl.dl_bw_def);
+		unsigned int same;
+
+		if (cpumask_test_cpu(cpu, msk) && dl_cpu_in_def(cpu) == def)
+			return cpu;
+		if (cpumask_test_cpu(recorded, msk) && dl_cpu_in_def(recorded) == def)
+			return recorded;
+		for_each_cpu(same, msk) {
+			if (dl_cpu_in_def(same) == def)
+				return same;
+		}
+	}
+	if (cpumask_test_cpu(cpu, msk))
+		return cpu;
+	cpu = cpumask_first_and(msk, housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	if (cpu < nr_cpu_ids)
+		return cpu;
+	return cpumask_first(msk);
+}
+
 /*
  * Add the bandwidth of deadline task @p to its root domain. The caller is
  * dl_rebuild_rd_accounting(), under the locks it asserts.
@@ -3973,7 +4112,6 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	struct rq *rq;
 	struct dl_bw *dl_b;
 	unsigned int cpu;
-	struct cpumask *msk;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
 	/*
@@ -3989,12 +4127,20 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		return;
 	}
 
-	msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
-	dl_get_task_effective_cpus(p, msk);
-	cpu = cpumask_first_and(cpu_active_mask, msk);
-	BUG_ON(cpu >= nr_cpu_ids);
-
+	cpu = dl_task_rebuild_cpu(p);
 	raw_spin_lock(&dl_departed_lock);
+	if (cpu >= nr_cpu_ids && list_empty(&p->dl.dl_departed_node)) {
+		/*
+		 * @p has no active CPU. Leave it out of this rebuild. Its
+		 * dl_bw_gen stays old, so its release removes nothing. A later
+		 * rebuild counts it again. A cpuset attach of @p and its
+		 * offline migration to an active CPU count it too. A departed
+		 * task is not left out: the code below counts it on the CPU
+		 * recorded, if that CPU is active.
+		 */
+		goto unlock;
+	}
+
 	/*
 	 * Skip a task whose dl_bw_gen is current: its bandwidth is counted
 	 * already, or released. This is the case of:
@@ -4045,7 +4191,7 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	raw_spin_lock(&dl_b->lock);
 	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
 	raw_spin_unlock(&dl_b->lock);
-	p->dl.dl_bw_cpu = cpu;
+	dl_record_bw_cpu(&p->dl, cpu);
 	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 unlock:
 	raw_spin_unlock(&dl_departed_lock);
@@ -4191,6 +4337,9 @@ static void dl_clear_root_domains(void)
 
 	guard(raw_spinlock_irqsave)(&dl_departed_lock);
 	dl_bw_gen++;
+	/* The root domains are final. End the rebuild of the sched domains. */
+	WARN_ON_ONCE(!(dl_bw_rebuild_seq & 1));
+	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
 	for_each_possible_cpu(cpu) {
 		if (!dl_bw_visited(cpu, cookie))
 			dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
@@ -4224,6 +4373,11 @@ static void dl_clear_root_domains(void)
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
 		raw_spin_unlock(&dl_b->lock);
+		/*
+		 * The rebuild of the sched domains can have moved the CPU
+		 * in or out of def_root_domain. Record dl_bw_def again.
+		 */
+		dl_record_bw_cpu(dl_se, cpu);
 		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
 	}
 }
@@ -4652,7 +4806,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 			if (p->dl.dl_bw_cpu >= 0)
 				dl_task_release_bw(p);
 		}
-		p->dl.dl_bw_cpu = cpu;
+		dl_record_bw_cpu(&p->dl, cpu);
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
 	}
 
-- 
2.47.3

