Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608910;
	b=x4agGBaxlmVacoy62Gn1K2GQn3b24o5ehoQDgedXlhcUJDNES+PR5UMfEMjiwHhEvhRC
	 OhAeoR0my8xm9V4/nzNZnzu41SwSFPzEU84qVT0W4PHQTcnnpIDK7OiYRDXBFQrzd2o7y
	 5DyOBs40jL3cg2CHryx1RMLBk2PPX+MqG6tM/5RyUMc0JQn+fxG7CTFFvmRSTwvqTkGrY
	 SKX3S6bfvidmR0Ge7uRjItJ+jzJLqRANtUD/1ClzWLxC/GQud7LYMlp7b1QEoigDX/Vkz
	 m5BVBezXLfrf1W60euMtXOsSoF8bUL0dBAoZ6HwM8Fe+kGeJ8Iu0JIBuxJnQcrgH/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QEMvMQ6x+cRbtQstKI4kuBl4VFv0nRymFh1z5jd2re4=;
	b=wW46xt8qwtpDPjKuZZdx84Dy5HFXMr+Pf8JQIjhyRsu6lT5WaqpDPR1rvkjdVzKlUJ+m
	 x6RHWfIMvNhtMGBLi/yEFgcEkbl+gWPJaapf4xA4xlW19tmMPy0V5zN3NQMjmaIceoH0x
	 qFpWawH6zfT253wYU1h+2ZXLEyZnW53Bn1Zf1XIaWR1PLPsewTNmOrcM0HhbsReHzQc5s
	 /KEozS4NHwPtNwU4+ylL01XEpJqEPgkmSwqItZGV7u7NhQ10IdMNQlBWLwEoSb8+rA9lj
	 SZjZPqjeiSspobUyhYxrf0dUwQTxElki7Q9xo2sdkOlr1pvtCT9z7mKdF7FPEHxf1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VSU8phXg;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D992060A260C;
	Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D992060A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VSU8phXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=QEMvMQ6x+cRbtQstKI4kuBl4VFv0nRymFh1z5jd2re4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VSU8phXgPLeZ+NAwJM3ZFbnDY8a0pwFlbOmguzVMD56c89lH/FWTDi43CRDqajXfb
	 YLoyyG6tR0sG4WPwULTVHlYtIsHj3aTPsqWe5TIQjfEoNWdiT63u237wDx2Rk2wfbe
	 iOdPVqAdCQrY23iTopB+pKLqJB4fbseX0+bLVXi/rBBBFNnMn7BFyCyWkZ6r6i1fys
	 kHdlvJ7LKXsfam9Ve5TqCxkY7M+xX8qxPeIC78SFpmvO3VNVSgZim6rVWAgWbS/9vE
	 vfHoo38p6vggMv9nT1L9iBPV1uTvDIHs4D0r+FXcEgVW3VF/yrrtvQi6kcGnQUfFjI
	 xI302/pkm/1Ng==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9w6PdczhKl;
	Fri, 18 Dec 2026 10:48:20 -0500 (EST)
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
Subject: [PATCH v1 07/17] sched/deadline: Count the 0-lag time from the next period
Date: Fri, 18 Dec 2026 10:48:08 -0500
Message-ID: <326a44ca56fbc0c5d3b15fad5783102468fbd983.1797608828.git.mathieu.desnoyers@efficios.com>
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

A deadline task that blocks keeps counting in running_bw until its
0-lag time. Commit 209a0cbda7a0 ("sched/deadline: Improve the tracking
of active utilization") added this for GRUB. A task that leaves the
class or exits also keeps its bandwidth in total_bw until then.
Commit 387e31300b57 ("sched/deadline: Fix the update of the
total -deadline utilization") added that.

The 0-lag time is when the task, served at its bandwidth since the
start of its period, has received the runtime it used. That is:

  next period - runtime * dl_period / dl_runtime

Here runtime is the runtime left. GRUB [1] has the same formula (rule 5
of section 4.1), with the deadline in place of the next period. In
GRUB, the deadline is always the end of the period (rules 1 and 3). For
a constrained deadline, rule R6 of [2] puts the end of the period at
deadline - dl_deadline + dl_period. This is what dl_next_period()
returns.

dl_time_to_zerolag() uses the deadline in place of the next period. The
two are the same only for an implicit deadline. A constrained deadline
comes dl_period - dl_deadline before the next period. So the 0-lag time
comes that much too early.

For example, take a task with a runtime of 10ms, a deadline of 20ms and
a period of 500ms. It runs 2ms into its period, then sleeps with 8ms
left. dl_time_to_zerolag() puts its 0-lag time at
20 - 8 * 500 / 10 = -380ms, before the task even blocked. Counted from
the next period, it is 500 - 400 = 100ms.

This would affect a constrained task:
- When it blocks, GRUB reclaiming would give its bandwidth to
  SCHED_FLAG_RECLAIM tasks too early. Schedutil could lower the CPU
  frequency too early. Deadline tasks could then miss their deadlines.
- When it exits or leaves the class, admission control could admit
  other tasks into a temporary overload.
This was found by reading.

The early 0-lag time also lets a constrained task get more than its
bandwidth. The task can leave the class after the early 0-lag time and
come back before its next period. It then starts a new period at once.
Two commits made this possible:
- Commit dbb46475fc1e ("sched/deadline: Reset the deadline and the
  runtime with the parameters") resets the deadline when the parameters
  are cleared at the 0-lag time.
- Commit 5582a6d907c9 ("sched/deadline: Release the bandwidth of a task
  that leaves the class asleep") clears them for a task that leaves the
  class asleep too.
Three cases of deadline_bw_test check this: reenter_runnable_in_gap,
reenter_asleep_in_gap and reenter_pi_blocked_in_gap. "selftests/sched:
Test returns and parameter changes in deadline_bw_test", at the end of
this series, adds them. They fail without this patch and pass from it
on.

Fix this by counting the 0-lag time from the next period, with
dl_next_period(). Update the formula in
Documentation/scheduler/sched-deadline.rst too.

Skip a task with no period yet in two places. Such a task has a
deadline of 0. dl_next_period() then returns dl_period - dl_deadline,
which is above 0 for a constrained deadline. Right after boot, rq_clock
can still be below that value.
- dl_time_to_zerolag() returns no 0-lag time for such a task. Counted
  from that next period, the 0-lag time would be ahead.
- dl_check_constrained_dl() does not throttle such a task. It would see
  the deadline of 0 as passed, and the next period as ahead. A task that
  enters the class with a constrained deadline right after boot would
  then be throttled until rq_clock reaches dl_period - dl_deadline. This
  dates from commit df8eac8cafce ("sched/deadline: Throttle a
  constrained deadline task activated after the deadline").

This needs commit 155b9a1bced5 ("sched/deadline: Fix an overflow of the
0-lag time with long periods"), which adds dl_time_to_zerolag().

[1] L. Abeni, G. Lipari, A. Parri, Y. Sun, "Parallel and sequential
    reclaiming in multicore real-time global scheduling", arXiv
    1512.01984, 2016, https://arxiv.org/abs/1512.01984
[2] D. Casini, L. Abeni, A. Biondi, T. Cucinotta, G. Buttazzo,
    "Constant Bandwidth Servers with Constrained Deadlines", RTNS 2017,
    https://retis.santannapisa.it/~a.biondi/papers/CBS_CD_RTNS17.pdf

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Fixes: df8eac8cafce ("sched/deadline: Throttle a constrained deadline task activated after the deadline")
Fixes: dbb46475fc1e ("sched/deadline: Reset the deadline and the runtime with the parameters")
Fixes: 5582a6d907c9 ("sched/deadline: Release the bandwidth of a task that leaves the class asleep")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 Documentation/scheduler/sched-deadline.rst | 12 ++++---
 kernel/sched/deadline.c                    | 39 +++++++++++++++-------
 2 files changed, 34 insertions(+), 17 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/scheduler/sched-deadline.rst
index 9019b66f6a5b..3529b667c07f 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -171,12 +171,14 @@ Deadline Task Scheduling
       The 0-lag time for a task entering the ActiveNonContending state is
       computed as::
 
-                        (runtime * dl_period)
-             deadline - ---------------------
-                             dl_runtime
+                           (runtime * dl_period)
+             next period - ---------------------
+                                dl_runtime
 
-      where runtime is the remaining runtime, while dl_runtime and dl_period
-      are the reservation parameters.
+      where runtime is the remaining runtime, next period is the start of
+      the task's next period, and dl_runtime and dl_period are the
+      reservation parameters. When dl_deadline equals dl_period, the next
+      period starts at the deadline.
 
   (b) If the task wakes up before the inactive timer fires, the task re-enters
       the ActiveContending state and the "inactive timer" is canceled.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 7ce01ccb0a09..ddee79ada47e 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -367,20 +367,24 @@ static void dl_change_utilization(struct task_struct *p, u64 new_bw)
 	dl_rq_change_utilization(task_rq(p), &p->dl, new_bw);
 }
 
+static inline u64 dl_next_period(struct sched_dl_entity *dl_se);
 static void __dl_clear_params(struct sched_dl_entity *dl_se);
 
 /*
  * Return the time from now to the 0-lag time of @dl_se, or a negative
  * value if the 0-lag time has passed.
  *
- * The 0-lag time is when a task running at its reserved bandwidth would
- * use up the runtime it has left:
+ * The 0-lag time is when the task, served at its reserved bandwidth
+ * since the start of its period, has received the runtime it used. From
+ * there to the next period, the bandwidth gives exactly the runtime left:
  *
- *   0-lag = deadline - runtime * dl_period / dl_runtime
+ *   0-lag = next period - runtime * dl_period / dl_runtime
  *
  * Example: 30ms every 100ms, blocking 10ms into its period with 20ms
- * left. 0-lag = 100 - 20 * 100 / 30 = 33ms. From there to the deadline,
- * 30% of the CPU is exactly the 20ms left.
+ * left. 0-lag = 100 - 20 * 100 / 30 = 33ms.
+ *
+ * Do not count from the deadline. A constrained deadline comes before
+ * the next period, so the 0-lag time would come too early.
  *
  * The product can overflow 64 bits, so mul_u64_u64_div_u64() multiplies
  * on 128 bits. Its quotient must still fit: on x86-64 it traps
@@ -392,12 +396,16 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se);
  */
 static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
 {
-	/* Time to the deadline. Negative if the deadline has passed. */
-	s64 left = dl_se->deadline - rq_clock(rq);
+	/* Time to the next period. Negative if it has started. */
+	s64 left = dl_next_period(dl_se) - rq_clock(rq);
+
+	/* A task with no period yet has used no runtime: no 0-lag time. */
+	if (!dl_se->deadline)
+		return -1;
 
 	if (dl_se->runtime < 0) {
 		/*
-		 * Overrun: the 0-lag time is after the deadline, by the time
+		 * Overrun: the 0-lag time is after the next period, by the time
 		 * needed to pay the overrun back at the reserved bandwidth.
 		 */
 		u64 overrun = -dl_se->runtime;
@@ -418,8 +426,8 @@ static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
 	}
 
 	/*
-	 * Runtime left: the 0-lag time is before the deadline. It has
-	 * passed if the deadline has.
+	 * Runtime left: the 0-lag time is before the next period. It has
+	 * passed if the next period has started.
 	 */
 	if (left < 0)
 		return -1;
@@ -427,7 +435,7 @@ static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
 	/*
 	 * runtime * dl_period / dl_runtime > left: the 0-lag time has
 	 * passed. The runtime left is more than the bandwidth gives until
-	 * the deadline, as a wakeup would find with dl_entity_overflow().
+	 * the next period.
 	 */
 	if (dl_se->runtime > mul_u64_u64_div_u64(left, dl_se->dl_runtime,
 						 dl_se->dl_period)) {
@@ -1478,7 +1486,14 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
 {
 	struct rq *rq = rq_of_dl_se(dl_se);
 
-	if (dl_time_before(dl_se->deadline, rq_clock(rq)) &&
+	/*
+	 * A deadline of 0 means the task has no period yet: this enqueue
+	 * starts one. Skip it, or the check below would see a deadline in
+	 * the past. While rq_clock is still below dl_period - dl_deadline
+	 * (right after boot), it would then throttle the task until a next
+	 * period computed from that 0.
+	 */
+	if (dl_se->deadline && dl_time_before(dl_se->deadline, rq_clock(rq)) &&
 	    dl_time_before(rq_clock(rq), dl_next_period(dl_se))) {
 		if (unlikely(is_dl_boosted(dl_se) || !start_dl_timer(dl_se)))
 			return;
-- 
2.47.3

