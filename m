Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259525;
	b=qBCFsyPWnt7nmL+Ya2myxd03/ImFxycB4DpLUTJ/q+N9Jal7IQn5FCWNcIMPKfMLBk8d
	 q9fTE+5CP9VPClyWtUZajeuunqXuGiLErwnz8g/qSR6VR4JpbfgWV2sUjaT2Notpf/y3W
	 BU6/cqK5K6o1GKeRL2/KG92J/3xVCG4cocgPMHBZWL/XdtUimNLbqhZ4zpVkUtaVa8Lpe
	 79qYLytr6ulXoM4A6s7XhN3hwTL5Zk2OknJ84ef89iokWinrGvOeAzq7jH/c3cLePn3r/
	 hvEE1VLR2+4ffEq9aC3f9XJOqJ3azdYkxLHU9iMjKtGtWjjtc+K+YUC7fM1Z0GG8OPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259525;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/l7WifV1nbKgyT9Y9/AZdXUDFv8eCALD7r+AsSaeqEA=;
	b=hgQbKeFuO8Ox5xs91Y8uQm+hikSE3SuNAeMhziW3H1/SdOOQLzZoN2mw0PihwOv7YkPu
	 n9bRi4GTs019yV/qmsQB+xlpE7RfjerJN4cnmqKp0wycmEMRdCjMyROY7Y0jzkxeFoJXX
	 t63cb2O25nhGDHNR7Y+cOYXAY6i0FH7Bf89Y44n6F62xZJPM68H7V3pr25E1scD0Iqdf+
	 AtqyNG2ykl9b+oB4TddFtnz1K251GuO/TyY43HGYWSmAVGr9WmVT0UiSF8Aa0X2/3lbTK
	 33dA+sS8B2TLWKt5BOtOLKRxlpOPuuD9HhkXOLPgmq4ftuuWG9S8bw6ZQwqgBFmEM3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tQWUHU1V;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB32606B89F;
	Mon, 14 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB32606B89F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tQWUHU1V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259516;
	bh=/l7WifV1nbKgyT9Y9/AZdXUDFv8eCALD7r+AsSaeqEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tQWUHU1V6oy0xh+bdmYBqzgy60bhnnzZRmpqAm4A7xLRbnCFmEnekFnZ7b/B1/6/b
	 il/0GByM9t3S92vLdgW/mzG8vsJOC38Ndang67F9lXu9NI62AtencW06rQFvqqiQp9
	 +kp0ebM1u+0vEKr7Pu93YAzz4EzsaBqCvo5HNfRJE6QNf016ZVIw2giWWaTDp7d1do
	 DwJ0EA9kWG7kOYW2B+S5cdIghRgI+cnSD9xK+qCWyhVJIBNgrUEiW1YIrjrXV7TKbu
	 HwjaDuq/VXhcOF4xpmFwkSHQJIr0mM5R6p+ZowOnanljor+h9IMYGbI2BgtLJ74Nhf
	 VR8F56M11i6eg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z05bZ2zgcJ;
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
Subject: [PATCH v16 32/58] sched/deadline: Move a task's bandwidth to the root domain it runs in
Date: Mon, 14 Dec 2026 09:44:43 -0500
Message-ID: <4b5bad71690e081c66f05cdcc494cf7f37247ce2.1797258820.git.mathieu.desnoyers@efficios.com>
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

Commit 332ac17ef5bf ("sched/deadline: Add bandwidth management for
SCHED_DEADLINE tasks") counts the bandwidth of a deadline task in one
root domain. It expects the task to run there.
Commit 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all
levels after offline migration") moves the bandwidth with a throttled
task taken off an offline CPU. Two other moves leave the bandwidth
behind:

 - With isolcpus=domain, a mask can hold housekeeping CPUs and
   isolated CPUs, in two root domains. A CPU offline can move a task
   that is not throttled from one to the other.
 - With admission control off, sched_setaffinity() can move a task to
   another root domain. Earlier in this series, "sched/deadline: Move
   a task's bandwidth only where room was made" left the bandwidth in
   place at a change of mask.

One root domain then runs the task, and another one counts it until
the next rebuild. The first can admit tasks beyond its capacity, and
they would miss deadlines. The other one can refuse tasks that fit.
SCHED_FLAG_RECLAIM tasks reclaim too much or too little.

Fix this by moving the bandwidth when the task arrives in a root
domain that does not count it, at a migration or a wakeup. The mask
can span two root domains, so it does not tell where the task will
run. As at the offline migration, add the bandwidth without a test for
room, since the task runs there.

Move nothing during a rebuild of the sched domains. The root domain
the task moves to is not final: it can be freed, or
dl_clear_root_domains() can reset the count added there. During the
walk of the task list that follows, only the walk counts the tasks it
has not reached yet, so each task has one writer.

Both moves were found by reading, the first by the Sashiko AI reviews
of this series. "selftests/sched: Test the root domain of a task in
deadline_bw_test" adds the test case no_admission_affinity_moves. It
fails before this patch with isolcpus=domain.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |   6 ++
 kernel/sched/deadline.c | 189 +++++++++++++++++++++++++++++++++++-----
 kernel/sched/topology.c |   5 +-
 3 files changed, 175 insertions(+), 25 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index b1ec4f17b14a..5d01df6c93b0 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -756,6 +756,11 @@ struct sched_dl_entity {
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
 	 *
+	 * @dl_bw_skip_gen is the value of dl_bw_gen when the walk of the
+	 * task list after a rebuild left the task out: it had no active CPU
+	 * to run on (see dl_task_rebuild_cpu()). A move of the task then
+	 * counts the bandwidth, even before the walk ends.
+	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
 	 * cpuset_can_attach() sets it, and cpuset_attach_task() moves the
@@ -770,6 +775,7 @@ struct sched_dl_entity {
 	struct list_head		dl_departed_node;
 	int				dl_bw_cpu;
 	unsigned int			dl_bw_gen;
+	unsigned int			dl_bw_skip_gen;
 	int				dl_bw_resv_cpu;
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 2918151becd5..f2b07fad5f02 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -281,23 +281,59 @@ static unsigned int dl_bw_gen;
  * with a task may not be the one that counts its bandwidth.
  * The new root domains count no task yet.
  *
- * Changed under dl_departed_lock.
+ * Changed under dl_departed_lock. dl_task_bw_elsewhere() reads it
+ * without the lock.
  */
 static unsigned int dl_bw_rebuild_seq;
 
+/*
+ * True while dl_rebuild_rd_accounting() walks the task list: from
+ * dl_clear_root_domains() until the walk ends. The root domains are final
+ * by then. A task the walk has not reached yet has a dl_bw_gen that is
+ * not current. Changed under dl_departed_lock. dl_task_bw_elsewhere()
+ * reads it without the lock.
+ */
+static bool dl_bw_walking;
+
 /* Return true while the sched domains are being rebuilt. */
 static inline bool dl_bw_rebuilding(void)
 {
 	return READ_ONCE(dl_bw_rebuild_seq) & 1;
 }
 
+/*
+ * Return true if the bandwidth of @p must not move now. Either the sched
+ * domains are being rebuilt, or the walk of the task list that follows
+ * has not reached @p yet. During the rebuild, the root domain @p moves to
+ * is not final: it can be freed, or dl_clear_root_domains() can reset the
+ * count added there. During the walk, only the walk counts the tasks it
+ * has not reached yet, so each task has one writer. A task that the walk
+ * left out, because it had no active CPU then, can move: nothing else
+ * counts it.
+ *
+ * The answer is exact under dl_departed_lock. Without it, the answer is a
+ * hint: dl_task_move_bw() tests again under the lock.
+ */
+static inline bool dl_bw_move_blocked(struct task_struct *p)
+{
+	if (dl_bw_rebuilding())
+		return true;
+	return READ_ONCE(dl_bw_walking) &&
+	       READ_ONCE(p->dl.dl_bw_gen) != READ_ONCE(dl_bw_gen) &&
+	       READ_ONCE(p->dl.dl_bw_skip_gen) != READ_ONCE(dl_bw_gen);
+}
+
 /* Return true if @cpu is in def_root_domain. */
 static inline bool dl_cpu_in_def(int cpu)
 {
 	return rcu_access_pointer(cpu_rq(cpu)->rd) == &def_root_domain;
 }
 
-/* Record @cpu with @dl_se: the root domain of @cpu counts its bandwidth. */
+/*
+ * Record @cpu with @dl_se: the root domain of @cpu counts its bandwidth.
+ * Call it outside a rebuild of the sched domains, when that root domain
+ * is final.
+ */
 static inline void dl_record_bw_cpu(struct sched_dl_entity *dl_se, int cpu)
 {
 	WRITE_ONCE(dl_se->dl_bw_cpu, cpu);
@@ -344,6 +380,14 @@ void dl_bw_rebuild_begin(void)
 	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
 }
 
+/* End the walk of the task list that dl_clear_root_domains() started. */
+static void dl_bw_walk_end(void)
+{
+	guard(raw_spinlock_irqsave)(&dl_departed_lock);
+	WARN_ON_ONCE(!dl_bw_walking);
+	WRITE_ONCE(dl_bw_walking, false);
+}
+
 /*
  * The number of tasks with a bandwidth: those whose dl_bw is not 0. A
  * special entity and a server are not counted. __setparam_dl() and
@@ -1028,12 +1072,12 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	 * out, no root domain counts it, and the source has nothing to give
 	 * back.
 	 *
-	 * Move nothing while the sched domains are rebuilt: the root domain
-	 * of later_rq is not final. The walk of the task list that follows
-	 * counts @p: see dl_task_rebuild_cpu().
+	 * Move nothing while the sched domains are rebuilt, or before the
+	 * walk that follows has counted @p, as dl_task_move_bw() does. The
+	 * walk counts @p: see dl_task_rebuild_cpu().
 	 */
 	scoped_guard (raw_spinlock, &dl_departed_lock) {
-		if (dl_bw_rebuilding())
+		if (dl_bw_move_blocked(p))
 			break;
 		if (p->dl.dl_bw_gen == dl_bw_gen) {
 			struct rq *src_rq = cpu_rq(dl_task_root_domain_cpu(p));
@@ -3064,11 +3108,84 @@ select_task_rq_dl(struct task_struct *p, int cpu, int flags)
 	return cpu;
 }
 
-static void migrate_task_rq_dl(struct task_struct *p, int new_cpu __maybe_unused)
+/*
+ * Return true if the root domain of @cpu might not count the bandwidth of
+ * @p. Either another root domain counts it, or a rebuild left @p out.
+ * Test without dl_departed_lock, so that a move inside a root domain
+ * does not take this global lock. dl_task_move_bw() tests again under it.
+ *
+ * Return false if @cpu is not active. A migration-disabled task can wake
+ * up on a CPU that goes offline, after that CPU joined the default root
+ * domain. Keep the bandwidth where it is counted. balance_push() moves the
+ * task off that CPU once it enables migration, or its next wakeup does
+ * once the CPU is offline. That migration moves the bandwidth if needed.
+ *
+ * Return false also if @cpu is not in the mask of @p. A task that sleeps
+ * in a migrate_disable() section wakes up on the CPU it slept on. A
+ * cpuset attach can have moved its mask and its bandwidth elsewhere
+ * meanwhile. migrate_enable() then takes the task to its new mask.
+ *
+ * Return false also while a rebuild blocks the move (see
+ * dl_bw_move_blocked()). The rebuild then counts @p.
+ */
+static bool dl_task_bw_elsewhere(struct task_struct *p, int cpu)
+{
+	int bw_cpu = READ_ONCE(p->dl.dl_bw_cpu);
+
+	if (bw_cpu < 0 || !p->dl.dl_bw || !cpu_active(cpu) ||
+	    !cpumask_test_cpu(cpu, &p->cpus_mask) || dl_bw_move_blocked(p))
+		return false;
+	return READ_ONCE(p->dl.dl_bw_gen) != READ_ONCE(dl_bw_gen) ||
+	       rcu_access_pointer(cpu_rq(bw_cpu)->rd) != rcu_access_pointer(cpu_rq(cpu)->rd);
+}
+
+/*
+ * Move the bandwidth of @p to the root domain of @new_cpu. Count it there
+ * also if a rebuild left @p out. Add it even without room, since @p runs
+ * there. The caller holds the rq lock of @p, or its pi_lock for a wakeup.
+ */
+static void dl_task_move_bw(struct task_struct *p, int new_cpu)
+{
+	struct dl_bw *dl_b;
+	int cpu;
+
+	if (dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
+		return;
+
+	guard(raw_spinlock)(&dl_departed_lock);
+	cpu = p->dl.dl_bw_cpu;
+	if (cpu < 0 || dl_bw_move_blocked(p))
+		return;
+	if (p->dl.dl_bw_gen == dl_bw_gen) {
+		if (rcu_access_pointer(cpu_rq(cpu)->rd) == rcu_access_pointer(cpu_rq(new_cpu)->rd))
+			return;
+		dl_b = dl_bw_of(cpu);
+		raw_spin_lock(&dl_b->lock);
+		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
+		raw_spin_unlock(&dl_b->lock);
+	}
+	dl_b = dl_bw_of(new_cpu);
+	raw_spin_lock(&dl_b->lock);
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(new_cpu));
+	raw_spin_unlock(&dl_b->lock);
+	dl_record_bw_cpu(&p->dl, new_cpu);
+	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+}
+
+static void migrate_task_rq_dl(struct task_struct *p, int new_cpu)
 {
 	struct rq_flags rf;
 	struct rq *rq;
 
+	/*
+	 * The new CPU can be in a root domain other than the one that counts
+	 * the bandwidth. A mask can hold CPUs of two root domains, and
+	 * select_fallback_rq() can widen it. Move the bandwidth there, as
+	 * dl_task_offline_migration() does for a throttled task.
+	 */
+	if (unlikely(dl_task_bw_elsewhere(p, new_cpu)))
+		dl_task_move_bw(p, new_cpu);
+
 	if (READ_ONCE(p->__state) != TASK_WAKING)
 		return;
 
@@ -3733,6 +3850,15 @@ static void pull_dl_task(struct rq *this_rq)
  */
 static void task_woken_dl(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * A cpuset attach or a rebuild can move the bandwidth of a sleeping
+	 * task to another root domain. The task stays on its old CPU. A
+	 * later change of the mask can give that CPU back. The task then wakes
+	 * up here with no migration. Move the bandwidth to this root domain.
+	 */
+	if (unlikely(dl_task_bw_elsewhere(p, cpu_of(rq))))
+		dl_task_move_bw(p, cpu_of(rq));
+
 	if (!task_on_cpu(rq, p) &&
 	    !test_tsk_need_resched(rq->curr) &&
 	    p->nr_cpus_allowed > 1 &&
@@ -3805,8 +3931,9 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	 * Move the bandwidth of @p to another root domain only when the
 	 * caller made room for it there: cpuset_attach_task(), through
 	 * set_cpus_allowed_bw_reserved(). Without SCA_DL_BW_RESERVED, the
-	 * bandwidth stays where it is counted until the next rebuild of
-	 * the accounting.
+	 * bandwidth stays where it is counted until the task runs in another
+	 * root domain (migrate_task_rq_dl(), task_woken_dl()), or until the
+	 * next rebuild of the accounting.
 	 *
 	 * cpuset_can_attach() made room for @p in the root domain of
 	 * ctx->dl_bw_cpu, and saved that CPU in dl_bw_resv_cpu. Move the
@@ -3824,12 +3951,14 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 		WRITE_ONCE(p->dl.dl_bw_resv_cpu, -1);
 		/*
 		 * Move nothing if the CPU with the room is no longer active
-		 * or in the new mask, or if its root domain counts @p
-		 * already. The attach holds cpus_read_lock().
+		 * or in the new mask. The attach holds cpus_read_lock().
 		 * sched_setaffinity(), a policy change and a cpuset write
 		 * wait for the attach to end. An execve() does not wait: on
 		 * arm64 it can shrink task_cpu_possible_mask(), and leave
-		 * that CPU out.
+		 * that CPU out. Move nothing either if the root domain of
+		 * that CPU counts @p already. @p may have run there since
+		 * cpuset_can_attach(), and dl_task_move_bw() then moved its
+		 * bandwidth.
 		 *
 		 * A task that a rebuild left out has an old dl_bw_gen, and no
 		 * root domain counts it. Count it even if src_cpu is in the
@@ -4133,11 +4262,13 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		/*
 		 * @p has no active CPU. Leave it out of this rebuild. Its
 		 * dl_bw_gen stays old, so its release removes nothing. A later
-		 * rebuild counts it again. A cpuset attach of @p and its
-		 * offline migration to an active CPU count it too. A departed
-		 * task is not left out: the code below counts it on the CPU
-		 * recorded, if that CPU is active.
+		 * rebuild counts it again. So does the move of the task to an
+		 * active CPU. Mark the task, so that the move does not wait
+		 * for the end of the walk. A departed task is not left out:
+		 * the code below counts it on the CPU recorded, if that CPU
+		 * is active.
 		 */
+		WRITE_ONCE(p->dl.dl_bw_skip_gen, dl_bw_gen);
 		goto unlock;
 	}
 
@@ -4303,8 +4434,10 @@ void dl_rebuild_rd_accounting(void)
 	 * thread. A task gets a bandwidth under the locks this rebuild
 	 * holds, so the count cannot leave 0 meanwhile.
 	 */
-	if (!atomic_read(&dl_nr_bw_tasks))
+	if (!atomic_read(&dl_nr_bw_tasks)) {
+		dl_bw_walk_end();
 		return;
+	}
 
 	read_lock(&tasklist_lock);
 	for_each_process_thread(g, p) {
@@ -4318,6 +4451,7 @@ void dl_rebuild_rd_accounting(void)
 			dl_add_task_root_domain(p);
 	}
 	read_unlock(&tasklist_lock);
+	dl_bw_walk_end();
 }
 
 /*
@@ -4336,10 +4470,15 @@ static void dl_clear_root_domains(void)
 	int cpu;
 
 	guard(raw_spinlock_irqsave)(&dl_departed_lock);
-	dl_bw_gen++;
-	/* The root domains are final. End the rebuild of the sched domains. */
+	/* dl_task_bw_elsewhere() reads it without the lock. */
+	WRITE_ONCE(dl_bw_gen, dl_bw_gen + 1);
+	/*
+	 * The root domains are final. End the rebuild of the sched domains,
+	 * and start the walk of the task list (see dl_bw_move_blocked()).
+	 */
 	WARN_ON_ONCE(!(dl_bw_rebuild_seq & 1));
 	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
+	WRITE_ONCE(dl_bw_walking, true);
 	for_each_possible_cpu(cpu) {
 		if (!dl_bw_visited(cpu, cookie))
 			dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
@@ -4476,11 +4615,13 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	 * boosts it back into the class before its 0-lag time. (A policy
 	 * change takes it off the list in sched_dl_overflow().)
 	 * cancel_inactive_timer() above stopped the release: the task
-	 * releases its bandwidth when it leaves the class again. So take it
-	 * off the list, and keep its recorded CPU. The release removes the
-	 * bandwidth from the root domain of that CPU, even if the task moved
-	 * to another one. A rebuild while it is boosted counts it like any
-	 * deadline task, and records the CPU it picks.
+	 * releases its bandwidth when it leaves the class again.
+	 * So take it off the list, and keep its recorded CPU. The release
+	 * removes the bandwidth from the root domain of that CPU. If the task
+	 * moved to another root domain meanwhile, its next wakeup or migration
+	 * there moves the bandwidth and the record, as for any deadline task. A
+	 * rebuild while it is boosted counts it like any deadline task, and
+	 * records the CPU it picks.
 	 */
 	dl_task_undepart(p);
 
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 82562af14c50..43554860298a 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3430,7 +3430,10 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 		n = ndoms_new;
 	}
 
-	/* dl_clear_root_domains() runs after it, in dl_rebuild_rd_accounting(). */
+	/*
+	 * Mark the start of the rebuild. dl_clear_root_domains(), called
+	 * from dl_rebuild_rd_accounting(), marks its end.
+	 */
 	dl_bw_rebuild_begin();
 
 	/* Destroy deleted domains: */
-- 
2.47.3

