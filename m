Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259533;
	b=m5QDyod7guwmH0Y8xaaVH6gs9yTkGipgHGlzo/mHjI34KWm4C/Uy/7XiMHbm4tLmNtSQ
	 6t3Q+F0QSebGT1PYd9F47UjdXfo3c01WWOvMSA9p9AFhmqijiGUBqsARErgcCGyna/ztd
	 hBc8NQktCceSb3e6988wCYTPYEiS6nIC5KPklFD/ay7kp9hK7pL/qpH4oargdSnp0fXuP
	 mV3RCXjTfHfOwS8yddUqAuqJoN4obRLiatDoPdQcxeEb2EcrPJzhGwoKbf8LPP8DRlIyk
	 ZLbSxQ6nZKwHdl/cYbzBTHQo947afA4PxQuLxLQhTR1JxYtwXxFVynW19YGGm66dYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J4TBRjgiJtOFsB7HFa5I+0KtnyIXCYX4N23t1XVMmHA=;
	b=dyYB4MWloHkh0CumT+27oYAHuaFBdetkvPtJlOOoVRJJS/MtQ7DdNEcB/t8Pk28s1MHn
	 0JxHJkFKsBzC7Y7T6bjVMa09bMyBTF8XZx/4jbaqCpwGoMEibYRQ+1ET65UF4Bo6H/EGI
	 sH3PIoupWZpDAuU3bo293dVXZAdDj/b/zvIoO2ly7t682OWJKBwro4Nfe1bAtXh+0MPvd
	 PkKibvDEJ/2VNm9lIu5EaCLq1ZjMPj64yu3eCMIHaHb2UJrLbTKx4QQ4iRU+0/rGdDUy6
	 ufqw9rzlnVMX+LlCOfNbzQpCi9CA4nCQfbZv/xryJ1IL9cGuuiaM2gnxCKVJh6syvRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EhEf0Lrg;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B4A6073CA5;
	Mon, 14 Dec 2026 14:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B4A6073CA5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EhEf0Lrg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259519;
	bh=J4TBRjgiJtOFsB7HFa5I+0KtnyIXCYX4N23t1XVMmHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EhEf0LrgARWTAv5axPNxKKU5QSO/ocfkL+dxHsuXYK35qJicIAjHCMm1lVryhnaSH
	 6lqkwsnQdZ/lDvSyDflNqIpLkRy9eJ5uwB5Fn8DJwxQ0pCup8EmKooXMHRcC/SkO9u
	 B5YjRDEhoXRmNoBOCRFWwCODGzaHiySfHgRrkZB4lp4YMnOaCWVvAMyWIaI6rbhZ3x
	 YVjQRCMIHYmimKM7p5RD4qabN5APcsCsMQvVOUltJYUWL9AMut8PVWscf85gzUNBoz
	 5k+M2X1Oei3AhMiySItjWTQsz40BHHi1VTbAFPFtxEfaD5JAkknmwE9As4iGRJ71tg
	 FMRO0Gw3E/OSQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z35D94zfZL;
	Mon, 14 Dec 2026 09:45:19 -0500 (EST)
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
Subject: [PATCH v16 48/58] sched/deadline: Keep the debt of a task across a change of parameters
Date: Mon, 14 Dec 2026 09:44:59 -0500
Message-ID: <bcc94406dc077164822c100a4d806e5d95c39dbc.1797258820.git.mathieu.desnoyers@efficios.com>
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

sched_setattr() leaves the period in progress of a deadline task on
its old parameters. Commit 40767b0dc768 ("sched/deadline: Fix deadline
parameter modification handling") chose this. A change that takes
effect at once "would allow one to circumvent the CBS guarantees".
Admission control counts the new bandwidth at once. The comment of
that commit accepts the "temporary overloads" this causes, because
tasks "will never consume more than promised".

Two cases break that promise:
- A task that cuts its runtime keeps the old one until the period
  ends. Meanwhile, admission control can give the released bandwidth
  to another task. A process that passes a large runtime back and
  forth between two tasks repeats this every period. The overload is
  then not temporary.
- The timer of a throttled task stays armed for the old dl_period.
  After a longer dl_period, it refills the task too early.

A task then gets more than its bandwidth, and other deadline tasks can
miss their deadlines. The first case is Example 1 of [1].
params_swap_overload, a test case added later in this series, builds
it on one CPU with 70ms and 1ms every 100ms. Admission control counts
at most 71% of the CPU for the two tasks. On tip sched/core, they take
99%. With the whole series, they get 65%.

Two other fixes fall short:
- The partial fix of [1] rejects a change of parameters. That would
  break sched_setattr(), which is user-space ABI.
- The comment of the commit above planned to release the old bandwidth
  at the 0-lag time. The period in progress still runs on the old
  parameters. In a user-space model of the CBS, another task was still
  late. In that model, sched_setattr() also failed with EBUSY on 32%
  of the changes, at 20% free bandwidth.

Fix this by applying the new parameters to the period in progress. A
task that ran ahead of its old reservation keeps that lead as a debt.
It repays the debt at the new bandwidth, which admission control
already counts:
- An awake task goes on with its runtime left, up to the new
  dl_runtime.
- Its next period starts when the new bandwidth has supplied the debt
  and that runtime. A task with no runtime left waits until then.
- With a new constrained deadline, the job that ran counts as a whole
  job of the new parameters. Otherwise, the old job and the new jobs
  right after it could ask for more in a window than either set of
  parameters allows.
The comment of dl_setattr_place() gives every rule. A boosted task and
a task with no period in progress keep their period. So does a task
that comes back to the class with the same parameters.
sched_setattr() now sets dl_new_params on these tasks, so that their
next enqueue checks their runtime left, as a wakeup does.

dl_next_period() must then count from period_start.
Commit 5ac69d37784b ("sched/deadline: Make sure the replenishment timer
fires in the next period") made the timer fire at the next period.
Nothing recorded the start of the period then. So dl_next_period()
computes it from the deadline, and assumes that the deadline is
dl_deadline after the start. The new rules can give a constrained task
an earlier deadline. Its timer would then refill it early. This was
found by reading. Two older cases break the same assumption:
- sched_setattr() lengthens dl_deadline of a task whose period it
  keeps, such as a boosted task. The Sashiko AI review found this
  case.
- A deboosted task keeps a deadline set from the relative deadline of
  its donor.
So dl_next_period() now returns period_start plus dl_period, and the
timer fires at the next period. The replenishment sets the deadline
from period_start too.

A deboosted task now waits for its own next period. On tip sched/core, a
shorter donor deadline made it refill early. In a reproducer with
dl_deadline = dl_period = 50ms, a donor deadline of 20ms made it resume
30ms early. A longer donor deadline made it refill late. In a second
reproducer, a task that woke up with no runtime after its next period
had begun waited about 200ms more. Now enqueue_dl_entity() starts a new
period at once. Tasks now reach that branch, so it cancels their timer
with cancel_replenish_timer(). Unlike hrtimer_try_to_cancel(), that
drops the task reference of a queued timer.

User-space sees these changes:
- New parameters apply at once. A task in debt waits until the debt is
  repaid. A debt of 8ms at 5ms every 100ms takes 160ms.
- Right after a change, sched_getattr() with
  SCHED_GETATTR_FLAG_DL_DYNAMIC returns the runtime left and the
  deadline under the new parameters. Without the flag, it returns the
  same values as before.
- A task in debt that leaves the class stays counted until the debt is
  repaid. Meanwhile, sched_setattr() can refuse another task with
  EBUSY.

These cases remain:
- A boosted task runs on the reservation of its donor, so it keeps its
  period at the change. Its first enqueue after the deboost checks its
  runtime left, as a wakeup does. As on tip sched/core, that check can
  start a new period at once, and the debt is then lost.
- The old bandwidth is released at the change. This is the temporary
  overload that the comment above accepted. A task admitted into that
  bandwidth could miss a deadline close to the change. A user-space
  simulator of SCHED_DEADLINE found such misses, rarely, with an
  earlier version of these rules.
- With a constrained deadline, a job that already used the new
  dl_runtime ends at the change, even with old runtime left.
- A task that changes its constrained dl_deadline back and forth while
  it waits moves its next period later. Each decrease of dl_deadline
  adds the difference of the two deadlines, and nothing bounds the sum.
  The delay falls on the task, and can fall on tasks that wait on its
  locks.

"selftests/sched: Test parameter changes in deadline_bw_test" lists the
cases that fail without this patch. None needs the change of
dl_next_period(). This patch updates params_switched_asleep: the
bandwidth now stays counted until the debt is repaid. That case comes
from commit 1b3e8ffb2f84 ("selftests/sched: Add a test of
SCHED_DEADLINE bandwidth accounting").

[1] S. Tang, J. H. Anderson, L. Abeni, "On the Defectiveness of
    SCHED_DEADLINE w.r.t. Tardiness and Affinities, and a Partial Fix",
    RTNS 2021, section 3.1, Example 1,
    https://doi.org/10.1145/3453417.3453440

Fixes: 40767b0dc768 ("sched/deadline: Fix deadline parameter modification handling")
Fixes: 5ac69d37784b ("sched/deadline: Make sure the replenishment timer fires in the next period")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h                         |  10 +-
 kernel/sched/deadline.c                       | 348 ++++++++++++++++--
 kernel/sched/syscalls.c                       |  20 +-
 .../sched/deadline/deadline_bw_test.c         |  28 +-
 4 files changed, 363 insertions(+), 43 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 1ca809cb40d6..70e42cbf3e65 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -712,10 +712,12 @@ struct sched_dl_entity {
 	 * @dl_bw: add_rq_bw() and sub_rq_bw() set and clear it, under that
 	 * runqueue's lock. Not for servers, which keep @dl_bw_attached.
 	 *
-	 * @dl_new_params tells that the runtime left still needs the check
-	 * that a wakeup does, after sched_setattr(). The next enqueue does
-	 * that check, or the replenishment of a throttled task. It stays
-	 * set while the task is boosted.
+	 * @dl_new_params tells that the runtime left still needs a check
+	 * against new parameters, as a wakeup does. sched_setattr() sets it
+	 * when it changes the runtime, the deadline or the period, or brings
+	 * the task back into the class. It stays set while the task is
+	 * boosted, or when the task had no period in progress: see
+	 * dl_setattr_period().
 	 */
 	unsigned int			dl_throttled      : 1;
 	unsigned int			dl_yielded        : 1;
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 7ffc18784442..abc449acae50 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1241,6 +1241,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	u64 runtime = READ_ONCE(pi_se->dl_runtime);
 	u64 deadline = READ_ONCE(pi_se->dl_deadline);
 	u64 period = READ_ONCE(pi_se->dl_period);
+	bool new_period = false;
 
 	/*
 	 * A boosted entity runs on the parameters of its donor, the top
@@ -1301,7 +1302,19 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 		dl_se->deadline += period;
 		dl_se->period_start += period;
 		dl_se->runtime += runtime;
+		new_period = true;
 	}
+	/*
+	 * The loop moves the deadline and period_start together. After
+	 * sched_setattr(), deadline - period_start can differ from
+	 * dl_deadline. Set the deadline from period_start for the new
+	 * period. A boosted task runs on the parameters of its donor:
+	 * leave its deadline as the loop moved it. A dl_server needs no
+	 * fix: sched_setattr() does not change its parameters, and
+	 * dl_server_apply_params() resets its period.
+	 */
+	if (new_period && !is_dl_boosted(dl_se) && !dl_server(dl_se))
+		dl_se->deadline = dl_se->period_start + dl_se->dl_deadline;
 
 	/*
 	 * At this point, the deadline really should be "in
@@ -1491,7 +1504,9 @@ static void update_dl_entity(struct sched_dl_entity *dl_se)
 	 * that allows more than dl_runtime. So cap the runtime at dl_runtime
 	 * first. An implicit task is checked against its bandwidth, which
 	 * keeps it within its reservation for any deadline. A boosted task
-	 * runs on the parameters of its donor.
+	 * runs on the parameters of its donor. dl_setattr_period() leaves a
+	 * task boosted at the change as it is: its first enqueue after the
+	 * deboost needs this cap.
 	 */
 	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
 	    dl_se->runtime > (s64)dl_se->dl_runtime)
@@ -1527,9 +1542,15 @@ static void update_dl_entity(struct sched_dl_entity *dl_se)
 	}
 }
 
+/*
+ * Return the start of the next period of @dl_se. Do not work it out
+ * from the deadline. A PI boost sets the deadline from the relative
+ * deadline of the donor, and sched_setattr() can change dl_deadline
+ * during the period.
+ */
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
 {
-	return dl_se->deadline - dl_se->dl_deadline + dl_se->dl_period;
+	return dl_se->period_start + dl_se->dl_period;
 }
 
 /*
@@ -1582,7 +1603,7 @@ static int start_dl_timer(struct sched_dl_entity *dl_se)
 		WARN_ON_ONCE(!dl_se->dl_throttled);
 		act = ns_to_ktime(dl_se->deadline - dl_se->runtime);
 	} else {
-		/* act = deadline - rel-deadline + period */
+		/* act = the start of the next period */
 		act = ns_to_ktime(dl_next_period(dl_se));
 	}
 
@@ -1723,8 +1744,9 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 
 	/*
 	 * The timer was armed again while this handler waited for the rq
-	 * lock: the task ran and was throttled again. A refill now would come
-	 * before its next period. Leave the task to the new expiry.
+	 * lock. Either the task ran and was throttled again, or
+	 * sched_setattr() moved its next period. A refill now would come
+	 * before that period. Leave the task to the new expiry.
 	 */
 	if (hrtimer_is_queued(timer))
 		goto unlock;
@@ -1756,7 +1778,9 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 
 	/*
 	 * Spurious timer due to start_dl_timer() race; or we already received
-	 * a replenishment from rt_mutex_setprio().
+	 * a replenishment from rt_mutex_setprio(). sched_setattr() can also
+	 * lift the throttle while this handler waits for the rq lock: see
+	 * dl_setattr_period().
 	 */
 	if (!dl_se->dl_throttled)
 		goto unlock;
@@ -2982,12 +3006,15 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		 */
 		if (new_params && !is_dl_boosted(dl_se))
 			update_dl_entity(dl_se);
-	} else if (((flags & ENQUEUE_CLASS) || new_params) &&
-		   !is_dl_boosted(dl_se)) {
+	} else if (new_params && !is_dl_boosted(dl_se)) {
 		/*
-		 * The task enters the class while it is runnable, or it has
-		 * dl_new_params set. Its runtime left may come from older
-		 * parameters. Check it as a wakeup does.
+		 * The runtime left may come from older parameters. Check it
+		 * as a wakeup does. A task that enters the class while it is
+		 * runnable has the flag set. __setparam_dl() clears it when
+		 * dl_setattr_period() fits the period to the new parameters.
+		 * The check here would round the fitted runtime and
+		 * deadline. It could then find an overflow and start a new
+		 * period, which drops the debt.
 		 */
 		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
@@ -2997,10 +3024,10 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	}
 
 	/*
-	 * A task can be enqueued with no runtime left before its deadline,
-	 * for example when update_dl_revised_wakeup() leaves it none at a
-	 * wakeup just before that deadline. It would run until the next
-	 * tick. Throttle it now, as update_curr_dl_se() would.
+	 * A task can be enqueued with no runtime left before its deadline:
+	 * woken or requeued after sched_setattr() left it none, or deboosted.
+	 * It would run until the next tick. Throttle it now, until its next
+	 * period, as update_curr_dl_se() would.
 	 */
 	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
 	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
@@ -3027,9 +3054,19 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	 * Also cancel earlier timers, since letting those run is pointless.
 	 */
 	if (dl_se->dl_throttled) {
-		hrtimer_try_to_cancel(&dl_se->dl_timer);
+		cancel_replenish_timer(dl_se);
 		dl_se->dl_defer_armed = 0;
 		dl_se->dl_throttled = 0;
+		/*
+		 * The timer was not started: the next period of the task has
+		 * begun already. With no runtime, start a new period now, as a
+		 * wakeup after the next period would.
+		 */
+		if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
+		    dl_se->dl_runtime && dl_se->runtime <= 0) {
+			dl_se->dl_yielded = 0;
+			replenish_dl_new_period(dl_se, rq_of_dl_se(dl_se));
+		}
 	}
 
 	__enqueue_dl_entity(dl_se);
@@ -5219,12 +5256,245 @@ static inline bool dl_task_pi_blocked(struct task_struct *p)
 #endif
 }
 
+/*
+ * Return @a * @b / @c rounded up, capped at @cap. With a raised
+ * sched_deadline_period_max_us, a runtime times a ratio of period to
+ * runtime can exceed 64 bits. mul_u64_u64_div_u64() then traps on
+ * x86-64, so compare with @cap first.
+ */
+static u64 dl_mul_div_cap(u64 a, u64 b, u64 c, u64 cap)
+{
+	if (b > c && a > mul_u64_u64_div_u64(cap, c, b))
+		return cap;
+	return min(mul_u64_u64_div_u64_roundup(a, b, c), cap);
+}
+
+/* The longest wait that sched_setattr() sets, far longer than any period. */
+#define DL_SETATTR_WAIT_MAX	(1ULL << 62)
+
+/*
+ * Fit a period of @dl_se to its new parameters. sched_setattr() changed
+ * them from @old_runtime, @old_deadline and @old_period. At @now,
+ * *@start, *@deadline and *@runtime describe the period in progress
+ * under the old parameters. On return, they describe a period under the
+ * new ones. Return true if the task must wait for that period, with no
+ * runtime.
+ *
+ * These terms are used below:
+ *  - The release of the job is *@deadline - @old_deadline.
+ *  - The 0-lag time is when the task, served at its old bandwidth since
+ *    *@start, would have received the runtime it used.
+ *  - The debt is the runtime that the old bandwidth gives from @now to
+ *    a 0-lag time ahead. A task with a debt ran ahead of its
+ *    reservation.
+ *  - The repayment is when the new bandwidth, from @now, has supplied
+ *    the debt and the runtime that the job keeps.
+ *
+ * Keep the debt across the change. Admission control already counts the
+ * new bandwidth, so repay the debt at that bandwidth. Otherwise, a change
+ * could give the task a new period at once, ahead of the tasks it was
+ * admitted with.
+ *
+ * If @run, the task goes on in its current job, with the runtime left
+ * capped at dl_runtime. The next period starts at the repayment. With a
+ * new implicit deadline, the job ends there too.
+ *
+ * A constrained deadline, old or new, adds these rules:
+ *  - A job past its old deadline, or past its release plus dl_deadline,
+ *    keeps no runtime.
+ *  - A job keeps no more than the runtime left of a job of the new
+ *    parameters.
+ *  - Two releases are at least dl_period apart.
+ *
+ * A new constrained deadline adds these rules:
+ *  - The job keeps no more runtime than the new density allows before
+ *    its release plus dl_deadline.
+ *  - A job that keeps runtime ends at max(release + dl_deadline,
+ *    min(repayment, old deadline)). Any other job ends at its old
+ *    deadline.
+ *  - A job that ran counts as a whole job of the new parameters. So the
+ *    next period starts no earlier than the end of the job - dl_deadline
+ *    + dl_period. Otherwise, an old job followed closely by new jobs
+ *    could put more demand in a window than either set of parameters
+ *    does.
+ *
+ * Without a job to go on with, the task waits for its next period with no
+ * runtime, or starts it now if it is due. A task @asleep with a new
+ * constrained deadline does not wait: its wakeup starts its next period,
+ * or throttles it until then. Throttling it while it sleeps could waste
+ * a period. Its timer could start a period that ends before the wakeup.
+ * The wakeup would then throttle it until the period after.
+ */
+static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
+			     u64 *start, u64 *deadline, s64 *runtime,
+			     u64 old_runtime, u64 old_deadline, u64 old_period,
+			     bool run, bool asleep)
+{
+	u64 dl_runtime = dl_se->dl_runtime;
+	u64 dl_deadline = dl_se->dl_deadline;
+	u64 dl_period = dl_se->dl_period;
+	bool constrained = dl_deadline < dl_period || old_deadline < old_period;
+	u64 release = *deadline - old_deadline;
+	u64 zerolag = *start + old_period;
+	u64 debt = 0, keep = 0, used = 0, next = now, end = *deadline;
+
+	/*
+	 * Round against the task, here and below: up for a debt or a
+	 * wait, down for a runtime. A boost can leave more runtime than
+	 * old_runtime. Capping it there still gives no debt, and keeps
+	 * the quotient within 64 bits.
+	 */
+	if (*runtime > 0)
+		zerolag -= mul_u64_u64_div_u64(min_t(u64, *runtime, old_runtime),
+					       old_period, old_runtime);
+	else
+		zerolag += dl_mul_div_cap(-*runtime, old_period, old_runtime,
+					  DL_SETATTR_WAIT_MAX);
+	if (dl_time_before(now, zerolag))
+		debt = mul_u64_u64_div_u64_roundup(zerolag - now, old_runtime, old_period);
+
+	if (*runtime < (s64)old_runtime)
+		used = old_runtime - max_t(s64, *runtime, 0);
+
+	if (run && *runtime > 0) {
+		if (!constrained) {
+			keep = min_t(u64, *runtime, dl_runtime);
+		} else if (dl_time_before(now, *deadline) &&
+			   dl_time_before(now, release + dl_deadline)) {
+			if (used < dl_runtime)
+				keep = min_t(u64, *runtime, dl_runtime - used);
+			if (dl_deadline < dl_period)
+				keep = min(keep, mul_u64_u64_div_u64(release + dl_deadline - now,
+								     dl_runtime, dl_deadline));
+		}
+	}
+
+	next += dl_mul_div_cap(debt + keep, dl_period, dl_runtime, DL_SETATTR_WAIT_MAX);
+	if (dl_deadline < dl_period && keep) {
+		if (dl_time_before(next, end))
+			end = next;
+		if (dl_time_before(end, release + dl_deadline))
+			end = release + dl_deadline;
+	}
+	if (constrained && dl_time_before(next, release + dl_period))
+		next = release + dl_period;
+	/* A job that ran counts as a whole job: see above. */
+	if (dl_deadline < dl_period && (keep || used) &&
+	    dl_time_before(next, end - dl_deadline + dl_period))
+		next = end - dl_deadline + dl_period;
+	/*
+	 * The steps above can move next later at each change. Cap the wait,
+	 * so that repeated changes cannot make the timer of the task wrap.
+	 */
+	if (dl_time_before(now + DL_SETATTR_WAIT_MAX, next)) {
+		next = now + DL_SETATTR_WAIT_MAX;
+		if (dl_time_before(next, end))
+			end = next;
+	}
+
+	if (keep) {
+		*runtime = keep;
+		*start = next - dl_period;
+		*deadline = dl_deadline < dl_period ? end : next;
+		return false;
+	}
+	*runtime = 0;
+	if (asleep && dl_deadline < dl_period) {
+		if (dl_time_before(next, now))
+			next = now;
+		*start = next - dl_period;
+		*deadline = *start + dl_deadline;
+		return false;
+	}
+	if (!dl_time_before(now, next)) {
+		*start = now;
+		*deadline = now + dl_deadline;
+		*runtime = dl_runtime;
+		return false;
+	}
+	*start = next - dl_period;
+	*deadline = *start + dl_deadline;
+	return true;
+}
+
+/*
+ * Fit the period in progress of @dl_se to its new parameters, by the
+ * rules of dl_setattr_place(). @old_runtime, @old_deadline and
+ * @old_period are the parameters before sched_setattr() changed them.
+ * A task that must wait for its next period is throttled until then.
+ *
+ * Treat a task blocked on an rt_mutex as awake. The chain walk copies
+ * its deadline into its waiter node before any wakeup, so that deadline
+ * must be right at once.
+ *
+ * A boosted task runs on the reservation of its donor. Leave its period
+ * as it is.
+ *
+ * Return true if the runtime left still needs the check that a wakeup
+ * does. This is the case for a task with no period in progress: its
+ * next enqueue checks it. It is also the case for a boosted task: its
+ * first enqueue after the deboost checks it. Return false for any
+ * other task: it is now in a period of the new parameters. A wakeup
+ * check would round its runtime and deadline to about a microsecond. It
+ * could then find an overflow and start a new period, which would drop
+ * the debt.
+ *
+ * The caller holds the rq lock and the pi_lock of the task, and has
+ * updated the rq clock. The task is not on its dl_rq: every caller runs
+ * inside a change of the task, which dequeues it first.
+ */
+static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_runtime,
+			      u64 old_deadline, u64 old_period)
+{
+	struct task_struct *p = dl_task_of(dl_se);
+	struct rq *rq = task_rq(p);
+	u64 now = rq_clock(rq);
+	bool asleep = !task_on_rq_queued(p) && !dl_task_pi_blocked(p);
+
+	if (!dl_se->deadline || !dl_se->dl_runtime || !old_runtime || !old_period)
+		return true;
+
+	if (is_dl_boosted(dl_se))
+		return true;
+
+	/*
+	 * start_dl_timer() does not move a queued timer: cancel it first. If
+	 * its handler is already running, the cancel fails. The handler then
+	 * waits for the rq lock. It finds the task no longer throttled, or
+	 * the timer queued again below, and returns.
+	 */
+	cancel_replenish_timer(dl_se);
+	/* A yield gave up the rest of the old period only. */
+	dl_se->dl_yielded = 0;
+	if (!dl_setattr_place(dl_se, now, &dl_se->period_start, &dl_se->deadline,
+			      &dl_se->runtime, old_runtime, old_deadline,
+			      old_period, !dl_se->dl_throttled && !asleep, asleep)) {
+		dl_se->dl_throttled = 0;
+		return false;
+	}
+
+	/*
+	 * The next period is ahead, so the timer can be armed. The task
+	 * stays off the dl_rq when the change enqueues it again. If it is
+	 * running, reschedule, as a throttle in update_curr_dl_se() does.
+	 */
+	trace_sched_dl_throttle_tp(dl_se, cpu_of(rq), dl_get_type(dl_se, rq));
+	dl_se->dl_throttled = 1;
+	if (WARN_ON_ONCE(!start_dl_timer(dl_se)))
+		replenish_dl_entity(dl_se);
+	if (task_current_donor(rq, p))
+		resched_curr(rq);
+	return false;
+}
+
 #ifdef CONFIG_RT_MUTEXES
 /*
  * If @p waits on an rt_mutex and has dl_new_params set, check its
  * runtime left now, as a wakeup does. __sched_setscheduler() calls
  * rt_mutex_adjust_pi() next. It copies the deadline of @p into its
- * waiter.
+ * waiter. dl_setattr_period() has already fitted a blocked task with a
+ * period in progress. This function covers a task that had none, or
+ * that came back to the class with the same parameters.
  *
  * Leave the flag set for a task that is boosted, throttled, or in its
  * constrained gap. Its first enqueue after the deboost, its
@@ -5250,18 +5520,26 @@ void dl_check_blocked_params(struct task_struct *p)
 #endif /* CONFIG_RT_MUTEXES */
 
 /*
- * This function initializes the sched_dl_entity of a newly becoming
- * SCHED_DEADLINE task.
- *
- * Only the static values are considered here, the actual runtime and the
- * absolute deadline will be properly calculated when the task is enqueued
- * for the first time with its new policy.
+ * Set the deadline parameters of @p from @attr. A task new to the class
+ * gets its runtime and its absolute deadline at its first enqueue with
+ * its new policy. For a task with a period in progress, fit that period
+ * to the new parameters with dl_setattr_period().
  */
 void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
+	u64 period = attr->sched_period ?: attr->sched_deadline;
+	u64 old_runtime = dl_se->dl_runtime;
+	u64 old_deadline = dl_se->dl_deadline;
+	u64 old_period = dl_se->dl_period;
+	bool pending = dl_se->dl_new_params;
 	bool held;
 
+	if (attr->sched_runtime != dl_se->dl_runtime ||
+	    attr->sched_deadline != dl_se->dl_deadline ||
+	    period != dl_se->dl_period)
+		dl_se->dl_new_params = 1;
+
 	held = dl_se_holds_bw(dl_se);
 	dl_se->dl_runtime = attr->sched_runtime;
 	dl_se->dl_deadline = attr->sched_deadline;
@@ -5273,6 +5551,30 @@ void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 	else if (!dl_se_holds_bw(dl_se) && held)
 		atomic_dec(&dl_nr_bw_tasks);
 	dl_se->dl_density = to_ratio(dl_se->dl_deadline, dl_se->dl_runtime);
+	/*
+	 * Fit the period in progress to the new parameters. Then clear
+	 * dl_new_params if the runtime left needs no check. Keep it if it
+	 * was set before this change: that check is still due.
+	 */
+	if (dl_se->dl_new_params &&
+	    !dl_setattr_period(dl_se, old_runtime, old_deadline, old_period) &&
+	    !pending)
+		dl_se->dl_new_params = 0;
+
+	/*
+	 * The inactive timer of a task asleep in the class is armed for the
+	 * 0-lag time of its old period. dl_change_utilization() cancels it
+	 * when dl_bw changes. sched_dl_overflow() does not call it when dl_bw
+	 * stays the same. Arm the timer again from the period set above. If
+	 * its handler is already running, it releases the bandwidth.
+	 */
+	if (dl_prio(p->prio) && !is_dl_boosted(dl_se) &&
+	    dl_se->dl_non_contending &&
+	    hrtimer_try_to_cancel(&dl_se->inactive_timer) == 1) {
+		dl_se->dl_non_contending = 0;
+		put_task_struct(p);
+		task_non_contending(dl_se, true);
+	}
 }
 
 void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags)
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index c2b945b6ae03..4925a7fb3bff 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -230,15 +230,31 @@ static void __setscheduler_params(struct task_struct *p,
 		const struct sched_attr *attr)
 {
 	int policy = attr->sched_policy;
+	bool enters_dl;
 
 	if (policy == SETPARAM_POLICY)
 		policy = p->policy;
 
+	enters_dl = dl_policy(policy) && !dl_policy(p->policy);
 	p->policy = policy;
 
-	if (dl_policy(policy))
+	if (dl_policy(policy)) {
+		u64 period = attr->sched_period ?: attr->sched_deadline;
+		bool same = attr->sched_runtime == p->dl.dl_runtime &&
+			    attr->sched_deadline == p->dl.dl_deadline &&
+			    period == p->dl.dl_period;
+
 		__setparam_dl(p, attr);
-	else if (fair_policy(policy))
+		/*
+		 * A task that comes back to the class before its 0-lag time
+		 * still has its old runtime and deadline. With new parameters,
+		 * __setparam_dl() has fitted its period to them. With the same
+		 * ones, set dl_new_params, so that the runtime left is checked
+		 * as at a wakeup.
+		 */
+		if (enters_dl && same)
+			p->dl.dl_new_params = 1;
+	} else if (fair_policy(policy))
 		__setparam_fair(p, attr);
 
 	/* rt-policy tasks do not have a timerslack */
diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 3173baabb272..1fbb8546f1c5 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -1196,17 +1196,17 @@ static long long bw_of(uint64_t runtime, uint64_t period)
 }
 
 /*
- * A deadline task of 20ms every 100ms runs 10ms of a new period, then
- * sleeps. The main thread changes its parameters, then switches it to
- * SCHED_OTHER. task_non_contending() computes its 0-lag time from the
- * 10ms left and the new parameters. The root domain keeps the new
- * bandwidth in its total_bw until then.
- *  - Changed to 5ms every 100ms, the 10ms left overflow the new
- *    parameters. The 0-lag time has passed. The bandwidth must be
- *    released at once. The old parameters would keep it about 40ms more.
- *  - Changed to 50ms every 100ms, the 10ms left fit. The 0-lag time is
- *    20ms before the deadline, about 70ms ahead. The bandwidth must still
- *    be counted right after the switch, and released after the deadline.
+ * A deadline task of 20ms every 100ms runs 10ms at the start of a new
+ * period, then sleeps. In those 10ms, its bandwidth gave it 2ms: it ran
+ * 8ms ahead. The main thread changes its parameters, then switches it
+ * to SCHED_OTHER. The change keeps the 8ms as a debt, repaid at the new
+ * bandwidth. The inactive timer releases the bandwidth once the debt
+ * is repaid. Until then, the root domain counts the new bandwidth in its
+ * total_bw:
+ *  - changed to 5ms every 100ms, for about 160ms;
+ *  - changed to 50ms every 100ms, for about 16ms.
+ * The bandwidth must be counted right after the switch, and released
+ * within 300ms.
  */
 static int params_switched_asleep(void)
 {
@@ -1231,16 +1231,16 @@ static int params_switched_asleep(void)
 			ret = KSFT_FAIL;
 		} else {
 			bw = total_bw_of(cpu);
-			want = base + (i ? bw_of(rt[i] * NSEC_PER_MSEC, PERIOD) : 0);
+			want = base + bw_of(rt[i] * NSEC_PER_MSEC, PERIOD);
 			if (bw != want) {
 				ksft_print_msg("%llums every 100ms: total_bw %lld after the switch, %lld expected\n",
 					       (unsigned long long)rt[i], bw, want);
 				ret = KSFT_FAIL;
 			}
-			sleep_ns(PERIOD);	/* past the deadline */
+			sleep_ns(3 * PERIOD);	/* past the 0-lag time */
 			bw = total_bw_of(cpu);
 			if (ret == KSFT_PASS && bw != base) {
-				ksft_print_msg("%llums every 100ms: total_bw %lld after the deadline, %lld expected\n",
+				ksft_print_msg("%llums every 100ms: total_bw %lld after the 0-lag time, %lld expected\n",
 					       (unsigned long long)rt[i], bw, base);
 				ret = KSFT_FAIL;
 			}
-- 
2.47.3

