Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608910;
	b=cSR+IrVnX2NXtAeMNmXGR1AFFQmRXPrSKoLkSSBZ3RthJrfgsMGqwtFrjbbevGSCGrvf
	 bAPF3zoRpzzwKXBDwRW/KPAMxZKmuhDMYT4yKIjgMmJ9g0/KlzJPQq1W98trH/gawxjfI
	 y4FEuJLf/ETnonAXd2FuL849F4oRImU+QMVcoNNvs+trtn6chcmri1xngUeixkeushVwG
	 rkex7GBcItNAFyPh0CENtZ4flYyFBvKyDzCrPfOem7T7tytBb8+3/I7kcQLgyAC1DlG6Q
	 VTTP7UqEsehJyNZ9a0Bq2ViLpQiPsFzjZxrcjU9BoOqHdmpbvMClns+mZe/QIfidnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zBlf5vNZE0SEM4kdnmnQHncD9v3KHfJ591G9WRiuFJc=;
	b=fXqGrF+/OJ7cYUefyb5a7ewDSAGpBfuI87KOWhzbyntmQphfNnvs/dJdkOFPLzNXFQwF
	 RtxdwkukJe5wfZBV4iyTAgovj4BZDYHte6gHV1gOOjusqRXmVhcZVSZH7AahgPiwhbm3S
	 veg6hqg0ZHnpB30NO97VFmYEtrNw+H65L8aL6wwSY4+1olIydaGfQno9mcuAY/fzFrx8e
	 Y3cVdvShQcMXOmW3ZZ1bkVNPBAeKVIfFvyD6aUMrqP3NWZLyYlYyfHArHc5ALNTEZ4GIk
	 VlXK1NMNAivDikc/E1AaknCiNJbaGDTW2xBNmrMG1mjR9l49NhwV7VDxJDsrIVZD7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bpVUB+nu;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F354C606A6A1;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F354C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bpVUB+nu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=zBlf5vNZE0SEM4kdnmnQHncD9v3KHfJ591G9WRiuFJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bpVUB+nuRoPvM193IkuKD05Urjl1NAMZpn0+4SR+Spg5yuRWe7XAOSN7OU7MqRI79
	 mxtNF89IlF6prACRN0AAq9KIfjkmLt6Lt9KLtvg0HSX78GGgeBRXlSvB9n9Ojfksxb
	 1BKM6ms076+HuWPLkneykz8yssxN7RnK2L1UX7WsNeUtDhZti8SD2LLCXZZTpLr9RL
	 6gJBCzXpwAXL5CJBKGy+Wwt2Uv0vRNwwKnFVP78r8p7c4xBhJDTyJbXWw+0tpW5m9N
	 iEqChm7u6WBLzj2i0G19koNAnqcbOMLaLFwD7cbTik9k8YeAf3e/FhGz0+MdPMHv46
	 q1EpzBxNJ7iuw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x4PkVzj6S;
	Fri, 18 Dec 2026 10:48:21 -0500 (EST)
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
Subject: [PATCH v1 11/17] sched/deadline: Keep the deadline of a departed task
Date: Fri, 18 Dec 2026 10:48:12 -0500
Message-ID: <fc66072aceaae87e9783a19f00b6c5cf56ea5c09.1797608828.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE keeps its bandwidth until its 0-lag
time, so that leaving and coming back gains nothing. Since
commit dbb46475fc1e ("sched/deadline: Reset the deadline and the runtime
with the parameters"), the release at that time also clears its
deadline. A task that comes back then cannot spend the runtime it gave
back. Commit 5582a6d907c9 ("sched/deadline: Release the bandwidth of a
task that leaves the class asleep") extends this release to a task that
leaves asleep.

A constrained task needs its deadline.
Commit df8eac8cafce ("sched/deadline: Throttle a constrained deadline
task activated after the deadline") throttles a task that wakes up
between its deadline and its next period. Without a deadline, it starts
a new period at once. It can then run more than its runtime in one
period. Other deadline tasks could then miss their deadlines.

For example, take a task of 10ms in 20ms every 500ms. Its period
starts at 0ms.
 1. It runs 2ms, then sleeps. Its 0-lag time is 100ms.
 2. At 150ms, another thread makes it SCHED_OTHER, then SCHED_DEADLINE
    again. The 0-lag time has passed, so leaving the class releases its
    bandwidth and clears its deadline.
 3. At 155ms, it wakes up and starts a new period. It can run 12ms
    before 500ms, not 10ms.

Fix this by keeping the deadline of a task when its bandwidth is
released. Its runtime is still reset to 0. In the example,
dl_check_constrained_dl() then throttles the task at 155ms until 500ms.
Commit dbb46475fc1e ("sched/deadline: Reset the deadline and the
runtime with the parameters") counted this throttle as a problem. But a
task that stayed in the class asleep gets the same one.

Keep the deadline of an implicit deadline task too. Otherwise a
constrained task could come back as an implicit task while asleep, then
leave again. That second release would clear the deadline, and a
return as a constrained task would start a new period at once. The
Sashiko AI review found this. Back with an implicit deadline, a
wakeup after the kept deadline starts a new period, as in the class.

Also keep the deadline in two other paths: the test for a boosted task
in switched_from_dl(), and a second release by the inactive timer.

The comment above dl_release_params() lists what the kept deadline
does not cover. Two more limits stay open:
- A task that leaves the class asleep, comes back, and leaves again
  before it runs holds its bandwidth until its kept next period. It
  uses none of it in that time.
- The CPU of the inactive timer handler can stall for about one period
  of the task before the handler takes the rq lock. The handler can
  then release the bandwidth before the 0-lag time. The root domain
  can then admit another task too early. Juri Lelli asked to list it.

A backport needs "sched/deadline: Count the 0-lag time from the next
period" first.

"selftests/sched: Test returns and parameter changes in deadline_bw_test",
at the end of this series, adds two cases which fail without this
patch. reenter_asleep_late_in_gap runs the example.
reenter_yielded_in_gap runs it with a task that calls sched_yield() at
2ms.

Fixes: dbb46475fc1e ("sched/deadline: Reset the deadline and the runtime with the parameters")
Fixes: 5582a6d907c9 ("sched/deadline: Release the bandwidth of a task that leaves the class asleep")
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
---
 kernel/sched/deadline.c | 53 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index e5a2d30fcbe8..21e37675002e 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -369,6 +369,7 @@ static void dl_change_utilization(struct task_struct *p, u64 new_bw)
 
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se);
 static void __dl_clear_params(struct sched_dl_entity *dl_se);
+static void dl_release_params(struct sched_dl_entity *dl_se);
 
 /*
  * Return the time from now to the 0-lag time of @dl_se, or a negative
@@ -543,7 +544,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 				raw_spin_lock(&dl_b->lock);
 				__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(task_cpu(p)));
 				raw_spin_unlock(&dl_b->lock);
-				__dl_clear_params(dl_se);
+				dl_release_params(dl_se);
 			}
 		}
 
@@ -2353,7 +2354,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		raw_spin_lock(&dl_b->lock);
 		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
 		raw_spin_unlock(&dl_b->lock);
-		__dl_clear_params(dl_se);
+		dl_release_params(dl_se);
 
 		goto unlock;
 	}
@@ -3693,13 +3694,20 @@ void dl_clear_root_domain_cpu(int cpu)
 
 static void switched_from_dl(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * A dl_runtime of 0 means the task was boosted into the class. Read
+	 * it before task_non_contending(): a release there clears it too.
+	 */
+	bool boosted = !p->dl.dl_runtime;
+
 	/*
 	 * task_non_contending() can start the "inactive timer" (if the 0-lag
 	 * time is in the future). If the task switches back to dl before
 	 * the "inactive timer" fires, it can continue to consume its current
 	 * runtime using its current deadline. If it stays outside of
 	 * SCHED_DEADLINE until the 0-lag time passes, inactive_task_timer()
-	 * will reset the task parameters.
+	 * will reset the task parameters. The task keeps its deadline: see
+	 * dl_release_params().
 	 */
 	if (task_on_rq_queued(p) && p->dl.dl_runtime)
 		task_non_contending(&p->dl, false);
@@ -3709,7 +3717,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 * Its deadline and runtime are the donor's. Reset them, so that its
 	 * next entry into the class starts a new period.
 	 */
-	if (!p->dl.dl_runtime) {
+	if (boosted) {
 		p->dl.deadline = 0;
 		p->dl.runtime = 0;
 	}
@@ -4174,6 +4182,43 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_bw_oncpu		= 0;
 }
 
+/*
+ * Clear the parameters of a task which left the class or died, once
+ * its bandwidth is released. Keep its deadline, so that coming back
+ * before its next period gives it no new runtime. Back in the class, it
+ * waits for that period:
+ * - before its deadline, it has no runtime left;
+ * - between its deadline and its next period, dl_check_constrained_dl()
+ *   throttles it, as it does a task asleep in the class. Only a
+ *   constrained deadline has this gap.
+ *
+ * A task which left with an implicit deadline keeps it too: it can come
+ * back with a constrained deadline, and the throttle then needs it.
+ *
+ * The kept deadline does not cover everything:
+ * - a task that comes back between its 0-lag time and its deadline
+ *   has no runtime until its next period;
+ * - a boost replaces the kept deadline of a runnable task, and leaves
+ *   it in place for a sleeping one;
+ * - the kept deadline does not age: a task that comes back much later
+ *   with a longer dl_period is throttled until the kept start of its
+ *   period plus that dl_period.
+ */
+static void dl_release_params(struct sched_dl_entity *dl_se)
+{
+	u64 deadline = dl_se->deadline;
+
+	/*
+	 * Released already by task_non_contending(), while
+	 * inactive_task_timer() waited for the rq lock.
+	 */
+	if (!dl_se->dl_runtime)
+		return;
+
+	__dl_clear_params(dl_se);
+	dl_se->deadline = deadline;
+}
+
 void init_dl_entity(struct sched_dl_entity *dl_se)
 {
 	RB_CLEAR_NODE(&dl_se->rb_node);
-- 
2.47.3

