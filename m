Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=lgxqWCsapzToyH+V23L7QDCu0IzIVE6xCL/xmeYDYV4qD3MTMq6KViSQjsTjyXVFAfOm
	 ipps7dgku/nWnRz8VkC9Ni3zwN8G3RxWG5seqn9TDuJe0R4zWTQe1r1SkZ638PJoc0BQH
	 5gaRWJ9p9Aoliwhujmgc4IR5+mtB3Zv6rlr4H1oYJSbqzvTcBN+4arW1A6snl92raqTuO
	 zBRb/tpXrax51zBuid0XQcpT3wqCGT5uKwU2yjRbUnngpzMqGymrNSbQEwlm057Lclp3W
	 yU+9lAo3QgIRM8WmZ6O50/ZAPciZ9IwAp7QuUKzU6pxhFdL2wkZPJYzK7a/edKLGE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q/sVQad3MYsyBlEbqKwlM4ioLkR1/Mg4cmZt39ylxho=;
	b=xHHgLxldGCBom7LkPwNXvGvaoQsMYCI4S6nYcrbWbk4KHMvzW6VP2xk8scuQhe2aBckd
	 I1HXGGsbax4bSmnXquFm9U1KgzmePx7sQxmpTU5mUXn4YTShEgFWuTUjjjPA97ZRklvj7
	 cmXRyZ/JLRWjuCD2jZhxtupBEjiFM/rXq8r3WIFdnXmavzrqGzWtgUCl65Al+Hv/ka+Xw
	 4GYw8BnOQD5A5ZzuiFT7niJTgbzYSs1W+ryZmmxBiAqMdWZNh1kZ97MDhJ060n/AqbNeB
	 qKuuW66uNUl8uD5Z7Cu71BQZyDXTaujzBIjvp5gU+PqjzH1Q86CsMip5uMDEpkDw8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=g794aDsw;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542BA606A695;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542BA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=g794aDsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008616;
	bh=q/sVQad3MYsyBlEbqKwlM4ioLkR1/Mg4cmZt39ylxho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g794aDswMyeYn3J1Vx0pkTjZBU7uGx+MenR6eSmMtu8X4zU3oKvEWvOYiGvl0zZKv
	 5e9pqm6zCY+ZDvYvjNcFO/k/1o9T2yGMK6hN3kWlPlZ6sdkPupxjIajsGsRF6+kWEi
	 fjQWWa5M6yeUB3j3PL2u8rtI74KJ4LYmC4nN+kJwn/651YT9q5Fd4FPu9uvuFVocYl
	 1Te1dYPPt8sOXbenJbnSln5A1yuNoRGQYZ1N+a8FRnP+HUozxCs1B+z/wJmTdrRfzX
	 2rZxNUYns3ZUmr+RR/m7e7/lkW8J5m7Aps3DjA0FZ5gqvJMWk30eSd+80KSc6TuVsg
	 etzPnn8ferdoQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB05tjnzdRF;
	Fri, 11 Dec 2026 12:03:36 -0500 (EST)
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
Subject: [PATCH v15 05/58] sched/deadline: Count the 0-lag time from the next period
Date: Fri, 11 Dec 2026 12:02:40 -0500
Message-ID: <282861a540d28b63c5ed72281ac1b155fd313a56.1797008330.git.mathieu.desnoyers@efficios.com>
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

Fix this by counting the 0-lag time from the next period, with
dl_next_period(). Update the formula in
Documentation/scheduler/sched-deadline.rst too.

A task with no period yet has a deadline of 0. dl_next_period() then
returns dl_period - dl_deadline, which is above 0 for a constrained
deadline. Right after boot, rq_clock can still be below that value.
Counted from that next period, the 0-lag time would be ahead. Make
dl_time_to_zerolag() return no 0-lag time for such a task.

dl_check_constrained_dl() has the same problem since
commit df8eac8cafce ("sched/deadline: Throttle a constrained deadline
task activated after the deadline"). It sees a deadline of 0 as passed,
and the next period as ahead. So a task that enters the class with a
constrained deadline right after boot would be throttled until rq_clock
reaches dl_period - dl_deadline. Make dl_check_constrained_dl() skip a
deadline of 0 too.

This needs commit 155b9a1bced5 ("sched/deadline: Fix an overflow of the
0-lag time with long periods"), which adds dl_time_to_zerolag().

A task that leaves the class and comes back after its 0-lag time starts
a new period. Commit dbb46475fc1e ("sched/deadline: Reset the deadline
and the runtime with the parameters") does this. So a constrained task
can come back after the early 0-lag time, before its next period. It
then runs again before that next period. Three cases of deadline_bw_test
check this: reenter_runnable_in_gap, reenter_asleep_in_gap and
reenter_pi_blocked_in_gap. "selftests/sched: Test parameter changes in
deadline_bw_test", later in this series, adds them. They fail without
this patch and pass from it on.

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
index 14927ddb0e28..8c4bd99fd30b 100644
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
+	/* A task with no period yet has received nothing: no 0-lag time. */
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
@@ -1474,7 +1482,14 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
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

