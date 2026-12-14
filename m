Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259515;
	b=goKdZJzf5qDA67noNOzupzmZm+vLloBNWuQ7AvObIN+SbkAIdNirppaILMP+FSyTjyoS
	 154rWy4yVBl6FXTnVbLxnsFtbXTL+K3n3rXFdhCWOQw88iAItDtEo5I0rd1M4IVSdy/D2
	 8//fLEAUvyY5MgtmNpZ9TqmrEd4bQbtGSkplGWF7LWxZ/0kBx5L7PKIipI3AopC0MINWX
	 qNw4bWGngL76bvKhAcj+VIxuBkSjDG33xQvJWN4mvJe84xZ3ivFyH0LsOZHm0oerIwb2F
	 TSmhz7FWIUujnCbAvGbVzZWrIsNT9QwCWD82sF5Qo8OBeeoaCN+2gdd1/htddDrhloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwanzXDRVyYA8Wzmlh9YsWzjXue1Ys0ZMrWUW+EPu90=;
	b=qypNi2k3HfzG4jjBaHYRgb6nCv5XUypvpBQ00lkfTWum9bV6LFK3yrW0UE3kcfi4KN3N
	 Jj6ut/cDwK7YtkcpJgKeBmkGaFuuY6nH+n2rssNaN1wpYlyEtXRak34qa74euIwJNq8ZZ
	 OK9yiJPtqKR7BuVIwcJhEv9N6fhYcdoq7nMbNzG1q6uEcozkuYGiDUuIbbOKlqsx5q6lu
	 Bqb3swwlcihT++Eagn8UWlmW1pbSYpHyk05kVgknOuXreAv3IqG+UdNV8kzuaX15VAUBS
	 qrOzQz1stFzpsXc6jmFmjHLKjd/qq343uFydn63X9DQsR3a1L+NVqL8seECbdsFvx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MI+m3GKZ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB3D60A260A;
	Mon, 14 Dec 2026 14:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB3D60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MI+m3GKZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259512;
	bh=IwanzXDRVyYA8Wzmlh9YsWzjXue1Ys0ZMrWUW+EPu90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MI+m3GKZSp/wtUlKWxQhyTrRSa+xLwJegQZGXTr2sOagjd6j7SAiy8t5Z00mj5pLp
	 8mJFTk7Lj+IaVuiwXJ5bZyd5h0i0BHRskqXNzu41rAN1+ZclH365jpNpKlVdz09Kz/
	 JO7Ct+Z4XqQ+tFkUiLlb34zY/ah2wf27PZVhOar3VG8TdTFr/fvaI364MRDM2et6D0
	 yF42sqA5zS9MvYd+a5awbiX1CYsYQp7IJjddk04j5BknHyW2fn5LUSj/5v3Xdd2+g7
	 Ql9KWjW+AG09ot+v6dj8w78H1FeevilZ//1QCqSoRJ960HyevYF9ywbhlA3nH2b03p
	 FlpK1fy0WRthQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yw3swWzgTj;
	Mon, 14 Dec 2026 09:45:12 -0500 (EST)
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
Subject: [PATCH v16 09/58] sched/deadline: Keep the deadline of a departed constrained task
Date: Mon, 14 Dec 2026 09:44:20 -0500
Message-ID: <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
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
period. Other deadline tasks could then miss their deadlines. An
implicit deadline task loses nothing: a wakeup after its 0-lag time
starts a new period anyway.

For example, take a task of 10ms in 20ms every 500ms. Its period
starts at 0ms.
 1. It runs 2ms, then sleeps. Its 0-lag time is 100ms.
 2. At 150ms, another thread makes it SCHED_OTHER, then SCHED_DEADLINE
    again. The 0-lag time has passed, so leaving the class releases its
    bandwidth and clears its deadline.
 3. At 155ms, it wakes up and starts a new period. It can run 12ms
    before 500ms, not 10ms.

Fix this by keeping the deadline of a constrained task when its
bandwidth is released. Its runtime is still reset to 0. In the example,
dl_check_constrained_dl() then throttles the task at 155ms until 500ms.
Commit dbb46475fc1e ("sched/deadline: Reset the deadline and the
runtime with the parameters") counted this throttle as a problem. But a
task that stayed in the class asleep gets the same one.

Also keep the deadline in two other paths: the test for a boosted task
in switched_from_dl(), and a second release by the inactive timer.

These limits stay open:
- A constrained task that leaves the class with much runtime left can
  reach its 0-lag time before its deadline. If it comes back in
  between, it has no runtime until its next period.
- A boost while a departed task is runnable replaces its kept
  deadline. A return before its next period then starts a new period.
- By reading, a boost while a departed task sleeps leaves its kept
  deadline in place. If the task wakes up before that deadline, it is
  queued with it, and with no runtime. It starts a new period from the
  parameters of its donor only after it has run once. Until then it
  waits behind tasks with an earlier deadline, and its donor waits for
  the lock.
- The kept deadline does not age. A task that comes back much later,
  with a longer dl_period, still has the kept start of its period.
  dl_check_constrained_dl() then throttles it until that start plus
  the new dl_period. The old period may have ended long before.
- The CPU of the inactive timer handler can stall for about one period
  of the task before the handler takes the rq lock. The handler can
  then release the bandwidth before the 0-lag time. The root domain
  can then admit another task too early. Juri Lelli asked to list it.

A backport needs "sched/deadline: Count the 0-lag time from the next
period" first.

"selftests/sched: Test parameter changes in deadline_bw_test", later
in this series, adds two cases which fail without this patch.
reenter_asleep_late_in_gap runs the example. reenter_yielded_in_gap
runs it with a task that calls sched_yield() at 2ms.

Fixes: dbb46475fc1e ("sched/deadline: Reset the deadline and the runtime with the parameters")
Fixes: 5582a6d907c9 ("sched/deadline: Release the bandwidth of a task that leaves the class asleep")
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
---
 kernel/sched/deadline.c | 46 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c698afb57ea5..86e26c3ccb15 100644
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
 
@@ -2347,7 +2348,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		raw_spin_lock(&dl_b->lock);
 		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
 		raw_spin_unlock(&dl_b->lock);
-		__dl_clear_params(dl_se);
+		dl_release_params(dl_se);
 
 		goto unlock;
 	}
@@ -3685,13 +3686,20 @@ void dl_clear_root_domain_cpu(int cpu)
 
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
+	 * will reset the task parameters. A constrained task keeps its
+	 * deadline: see dl_release_params().
 	 */
 	if (task_on_rq_queued(p) && p->dl.dl_runtime)
 		task_non_contending(&p->dl, false);
@@ -3701,7 +3709,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 * Its deadline and runtime are the donor's. Reset them, so that its
 	 * next entry into the class starts a new period.
 	 */
-	if (!p->dl.dl_runtime) {
+	if (boosted) {
 		p->dl.deadline = 0;
 		p->dl.runtime = 0;
 	}
@@ -4166,6 +4174,36 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_bw_oncpu		= 0;
 }
 
+/*
+ * Clear the parameters of a task which left the class, once its
+ * bandwidth is released. A task with a constrained deadline keeps its
+ * deadline, so that coming back before its next period gives it no new
+ * runtime. Back in the class, it waits for that period:
+ * - between its deadline and its next period, dl_check_constrained_dl()
+ *   throttles it, as it does a task asleep in the class;
+ * - before its deadline, it has no runtime left.
+ *
+ * An implicit deadline task keeps nothing. A task which stays in the
+ * class also starts a new period when it wakes up after its 0-lag time.
+ */
+static void dl_release_params(struct sched_dl_entity *dl_se)
+{
+	u64 deadline = dl_se->deadline;
+	bool constrained = !dl_is_implicit(dl_se);
+
+	/*
+	 * Released already: inactive_task_timer() waited for the rq lock
+	 * while the task left the class. dl_deadline and dl_period are then
+	 * 0, so the task would look implicit, and lose its deadline.
+	 */
+	if (!dl_se->dl_runtime)
+		return;
+
+	__dl_clear_params(dl_se);
+	if (constrained)
+		dl_se->deadline = deadline;
+}
+
 void init_dl_entity(struct sched_dl_entity *dl_se)
 {
 	RB_CLEAR_NODE(&dl_se->rb_node);
-- 
2.47.3

