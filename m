Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147084;
	b=XCpsAaKzqGphGnFpW3E6uhy2J1+Yksth8oBClv9VuWi27tRbpzGycqkc3DY1R2AKWtM9
	 J8zEPkfEeQOKcKqlwI3etvqH5TbdvnD7d4IlbNKeU+u60YXGWX/tr0D4YDjyMTQ2D+EJ8
	 eSHsjAJ1ntx28sTXTFcImHz9iV3EXu6pX9y6J6CqTi2qWyjciFKQ47Hz7Hwl+65bR3Gp3
	 VZjzanM2EKKHHQxLRYZ7+/qIFUKnhCzEXa7Ky0XKON915nS778Ja33p7JLmrMEZUNPlTU
	 6e9JADAB2Y7r17K1QSUEgWJJP+OTmlmoHXuITC47k6xpd2tHpU8dTglPoYdpgTj3g7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147084;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=isxmgPnW9+vH6o5JE4IjKonmT97SGcWwvLFYqnx2Omw=;
	b=vP5hBEe7ssVlJFZ8Ks1jAzbEByAO0HemlrwNzw9ULT8rkDtk0YT3mwupv/UVPwIAlyZ6
	 kHOhjac5UnUXxLUm5e4NIoFCLZxm7VpOMBBBTulrVsT3uPDoJX8LE0k0UIqJR6lVygtgh
	 n/z1gY1lgMWzWJkcEWEjYemfhtudhBnU+uSdq4aBygmvNQFX+DeaawCR+U9SRq82BzGoC
	 Gl2UGp5b9IjhvwSltLJPa6zx0fTVK9pDsjAgQKJlb9Z2Thh9WVrI2h0O0gAzyimZ/1fU2
	 ApoU1TW2S5ftawyKPW0FVdDvtsyaDap+YDjdO/kGsIvGV3oXN3khRXnF4wYAy7ixqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Dhq4Kob5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F0860A6F62;
	Tue,  1 Dec 2026 17:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F0860A6F62
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Dhq4Kob5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796147079;
	bh=isxmgPnW9+vH6o5JE4IjKonmT97SGcWwvLFYqnx2Omw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Dhq4Kob5sF7+pFZYEDaPr5Zw0onOy7Mp/Aobn0hpFkKoe2f7RT8tu6BtedjsjWUGn
	 f/DG86ghrf7Jw4SEPQJmsjUYWP5c+tPY42FcdtesCFsIqm7Bkh3hQcC/y2Ex+Qj0qo
	 v7sJo+DYGa5MTpU8lWtrktUVXaBMMyl3zkrtb5DBJp5K591ttYSutO36P1OIw5eFnC
	 vZJeuMHRsERkWNu03JRAL1krxw2o1xnH6UzEzAWnRxuyFijPZvDDZpYsCoKcbYmLSr
	 xC9QiyAsmKbxO4ki47d8vVkTtuAYBdFdLewZcmreHxU+Klx0ltk00IfHTt6Fp8HEt2
	 TwS3JJb/wcyVg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf7Yz0DW8zYk5;
	Tue, 01 Dec 2026 12:44:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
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
	brauner@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v13 32/36] sched/deadline: Count again a departed task that a boost brings back
Date: Tue,  1 Dec 2026 12:44:26 -0500
Message-ID: <3d7f00e9dbb04f7337da5c038b3e32be017b98f6.1796146461.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE before its 0-lag time is a departed
task. Its root domain keeps its bandwidth until then, and the task waits
on dl_departed_list. A rebuild of the root domains' accounting puts this
bandwidth back in the root domain of the CPU recorded with it. If that
CPU is no longer active, the rebuild drops the bandwidth. A CPU that
goes offline is in the default root domain by then, so the root domain
that counted the task cannot be found. dl_bw_gen then keeps the release
of the task from removing anything.

But priority inheritance can bring such a task back into the class.
Here a partition root has CPUs X and Y:

 1. A deadline task T holds an rt_mutex, and sleeps on X. X is the CPU
    recorded with its bandwidth.
 2. sched_setattr() makes T a SCHED_OTHER task, before its 0-lag time.
    T goes on the departed list.
 3. T wakes up on Y, then sleeps there. The record stays X.
 4. X goes offline. The rebuild that follows drops the bandwidth of T.
 5. A deadline task blocks on the rt_mutex. It boosts T back into the
    class, before the 0-lag time of T.

switched_to_dl() takes T off the departed list. this_bw of Y counts T
again, but no root domain counts it in total_bw. Until the deboost,
sched_setattr() can admit tasks beyond the capacity of the root domain.

Fix this in dl_task_undepart(). If a rebuild dropped the bandwidth,
count it again in the root domain of the CPU of the task. A migration
does the same for a task that a rebuild left out (dl_task_move_bw()).

dl_task_undepart() leaves the task to the walk of the task list after
a rebuild, if the walk has not reached it yet (dl_bw_move_blocked()).
But the walk counts only the tasks in the class, so it can pass a
departed task. The walk marks in dl_bw_skip_gen the tasks it leaves
out, and dl_bw_move_blocked() lets them through. Mark in the same way
the departed tasks that dl_clear_root_domains() and dl_task_depart()
leave out.

This was found by reading the code. pi_departed_offline_boost, a test
case that a later patch of this series adds, shows it. Without this
fix, it failed in 33 of 33 runs. With it, it passed in 25 of 25.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  8 ++++----
 kernel/sched/deadline.c | 44 ++++++++++++++++++++++++++++++-----------
 2 files changed, 37 insertions(+), 15 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4d2bf4de524d..17aa9a97c1ef 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -771,10 +771,10 @@ struct sched_dl_entity {
 	 * @dl_bw_gen is the value of dl_bw_gen when the bandwidth was last
 	 * counted. If a rebuild dropped it since, there is nothing to remove.
 	 *
-	 * @dl_bw_skip_gen is the value of dl_bw_gen when the walk of the
-	 * task list after a rebuild left the task out: no CPU of it was
-	 * active. A move of the task then counts the bandwidth, even before
-	 * the walk ends.
+	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
+	 * accounting left the task out. Before the walk of the task list
+	 * ends, a move of the task can then count the bandwidth. So can a
+	 * boost of a departed task back into the class.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ef97b07c0aa2..d84a459e7a64 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -247,7 +247,7 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  *    it back.
  *  - Older: an earlier rebuild dropped it. A task on the departed list
  *    stays out, and its release removes nothing. A task that is in the
- *    class is counted again.
+ *    class, or that a boost brings back into it, is counted again.
  *
  * Only equalities are compared, so the wrap of the counter is
  * harmless.
@@ -303,8 +303,8 @@ static inline bool dl_bw_rebuilding(void)
  * Return true if the bandwidth of @p must not move now. Either the sched
  * domains are rebuilt, or the walk of the task list that follows has not
  * reached @p yet. The walk then counts @p. A move must not count it
- * first. A task the walk left out, with no active CPU, can move: no one
- * else counts it.
+ * first. A task that the rebuild left out can move, or come back into
+ * the class by a boost. No one else counts it. dl_bw_skip_gen marks it.
  *
  * The answer is exact under dl_departed_lock. Without it, the answer is a
  * hint: dl_task_move_bw() tests again under the lock.
@@ -436,16 +436,25 @@ static void dl_task_depart(struct task_struct *p)
 			cpu = cpumask_first_and(cpu_active_mask, &p->cpus_mask);
 		if (cpu < nr_cpu_ids)
 			dl_task_count_bw(p, cpu);
+		else
+			WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
 
 /*
  * Take @p off dl_departed_list. @p comes back to the deadline class, and
- * its bandwidth is that of a deadline task again. The caller holds the rq
- * lock of @p.
+ * its bandwidth is that of a deadline task again. @cpu is the CPU of @p.
+ * The caller holds the rq lock of @p.
+ *
+ * A rebuild may have dropped the bandwidth while @p was departed. No
+ * root domain counts it then, but this_bw of @cpu does again once @p is
+ * back. Count it in the root domain of @cpu, as a move of @p would. If
+ * the walk of the task list after a rebuild has not reached @p yet,
+ * leave @p to the walk. If @cpu is not active, leave @p to its move to
+ * an active CPU.
  */
-static void dl_task_undepart(struct task_struct *p)
+static void dl_task_undepart(struct task_struct *p, int cpu)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
 
@@ -454,6 +463,9 @@ static void dl_task_undepart(struct task_struct *p)
 		return;
 	guard(raw_spinlock)(&dl_departed_lock);
 	list_del_init(&dl_se->dl_departed_node);
+	if (dl_se->dl_bw_gen != dl_bw_gen && !dl_bw_move_blocked(p) &&
+	    cpu_active(cpu))
+		dl_task_count_bw(p, cpu);
 }
 
 /*
@@ -4787,21 +4799,30 @@ void dl_clear_root_domains(void)
 		 * (dl_task_release_bw()).
 		 */
 		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
-			continue;
+			goto left_out;
 		/*
 		 * Drop the bandwidth of a task whose CPU is inactive. A CPU
 		 * that goes offline is in the default root domain by then.
 		 * The root domain that counted the task cannot be found
 		 * from the recorded number. The release then removes
-		 * nothing, and no later rebuild restores it.
+		 * nothing. A boost of the task back into the class counts
+		 * it again (dl_task_undepart()).
 		 */
 		if (cpu < 0 || !cpu_active(cpu))
-			continue;
+			goto left_out;
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
 		raw_spin_unlock(&dl_b->lock);
 		dl_se->dl_bw_gen = dl_bw_gen;
+		continue;
+left_out:
+		/*
+		 * The walk counts only the tasks in the class. It can pass
+		 * this task before a boost brings it back. Mark the task, so
+		 * that dl_bw_move_blocked() lets the boost count it at once.
+		 */
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 }
 
@@ -4900,9 +4921,10 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	 * meanwhile, its next wakeup or migration there first moves the
 	 * bandwidth and the record, as for any deadline task. A rebuild while
 	 * it is boosted counts it like any deadline task, and records the CPU
-	 * it picks.
+	 * it picks. If a rebuild dropped the bandwidth meanwhile, count it
+	 * again where the task is.
 	 */
-	dl_task_undepart(p);
+	dl_task_undepart(p, cpu_of(rq));
 
 	/* If p is not queued we will update its parameters at next wakeup. */
 	if (!task_on_rq_queued(p)) {
-- 
2.47.3

