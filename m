Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259513;
	b=WQOHiag1LURvKail3TyoQj0+/emWV9+pROcG69WoMU3EEnB3HpBK4slalGnAb7wZBx3y
	 pJrBdi4jYFUOPRD0CJlDDpJ3wtnS4VX914d2XZBq6u8TnU3TW36Ns8VAd37xD8emAJ3ao
	 ShSwzDyzY7Qnf8HWvmlQQm9x9srp1tVb5f2rDyAFImsk06SxUCPW+XcM8BQGd7VY7MLmg
	 X3zzs6rcljE0PuFiEcafMeFNlQ7J8hgBJpeEQkzq/R4wbb7HKF9PSxG5OK2Oe/Knmbezw
	 IJkOIvJv3d8/R7T+q7gvy1lbLJFzUeLKycQZVv4i3K74l96gnuLfqRoXdmt/p7mRGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RYr9Eg6rERZgtOVj5+7IbFvArNT7+WYjujDivBH+vys=;
	b=j+4AlRvZM9dVBD6gs7/1k9CcDCGGWv18L25TGKh3SChmGmta4uUnMws4ofx9I8GjkESZ
	 VcXylrHx8M2t0BLUjuClXmQ/4pGh3rMvbAYKeP4W/eKXD1wopR0jK/ftmSgNl9U0t0BxV
	 /fyzffE4jyYHJsD+fIj6QCXKu0gjsJ1+1j0t2554764b71ghuEmo4UGNfpwuA5/PVclL9
	 vHJn4LRVZFJruKdNYU9pJ1UDGluHSUZVQ8U3BL0ALUjejftfmrpWlUAlP0CMBt340FMVo
	 0yM5aiZobMc6AWS+AGE21+96kNex//H0TF9X76Hf0+7c4WLDvlsX4/GdhhwS7CQwGOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KCqIMRsb;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB68606A680;
	Mon, 14 Dec 2026 14:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB68606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KCqIMRsb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259511;
	bh=RYr9Eg6rERZgtOVj5+7IbFvArNT7+WYjujDivBH+vys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KCqIMRsbU2oqrxlQW0nvcLYqcIfKvSUJcp+DfdihSj4ruj9w7BlVaXIevmRsCJ9SX
	 XkgXLXU6ETWzTQQaqMTe23ELTnMv98RkZMvYVP079BdPTwh44pf7NL4/wu+iG8ue/e
	 jWB+6fJXvLEwVSdrml6yljvce2W1rHkwRSpl8y7rjKkQ64ERx+7R2Z8QxgBkxJqhiS
	 Qy5ws9Qg6dcZQ5K8+wL17talVynPGYRWjw9MwQEP6uevgmqexgXgvDT8PxtYO9PiEC
	 qXwD4bakBYsxsfmF+9bnPA2aGFzIHcWEiGfpKT5OUTPJ+6LDj3z5tCzRAN2pEmARvq
	 fKogjuTLs7PBQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yv3B17zgWM;
	Mon, 14 Dec 2026 09:45:11 -0500 (EST)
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
Subject: [PATCH v16 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Mon, 14 Dec 2026 09:44:14 -0500
Message-ID: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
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

A deadline task can be throttled as it blocks, with an rt_mutex held.
Its replenishment timer is then armed. A deadline waiter can boost the
task while it sleeps.

A boost overrides the throttle. So dl_task_timer() skips a boosted
task: the boost path handles the throttle. rt_mutex_setprio() used to
lift the throttle at the boost, even for a sleeping task.
Commit 6713c3aa7f63 ("sched: Remove superfluous resetting of the
p->dl_throttled flag") removed that. It left it to the enqueue with
ENQUEUE_REPLENISH, which only a queued task gets.

Commit feff2e65efd8 ("sched/deadline: Unthrottle PI boosted threads
while enqueuing") later made enqueue_task_dl() lift the throttle of a
boosted task. This covers a task that wakes up still boosted. But a
boost can also start and end while the task sleeps.

T is a SCHED_DEADLINE task that holds the rt_mutex L. W is a
SCHED_DEADLINE task with an earlier deadline:

  T                                  W                              T's timer

  uses up its runtime, sleeps
    dl_throttled = 1
    start_dl_timer()
                                     pthread_mutex_timedlock(L)
                                       rt_mutex_setprio(T, W)
                                       T sleeps: no enqueue
                                                                    dl_task_timer()
                                                                      T is boosted: returns
                                     times out
                                       rt_mutex_setprio(T, NULL)
  wakes up
    enqueue_dl_entity()
      dl_throttled: waits for the timer

The timer has already fired. T would never run again, not even to die
of SIGKILL. Every later waiter on L would hang too. The Sashiko AI
review found this by reading.

Fix this by returning early in dl_task_timer() only for a boosted task
that is queued. A boosted task that sleeps then takes the existing path
for a throttled task that is not queued: it is replenished.

The handler can wait for the rq lock while the task wakes up boosted,
runs, is throttled again and sleeps. The timer is then armed again. A
refill now would give the task runtime before its next period. So
dl_task_timer() also returns early when the timer is queued again: the
new expiry handles the task.

The timer refills the task from the parameters of its donor. After the
deboost, the task keeps the runtime and the deadline of that refill.
Its wakeup then checks them against its own parameters, as any wakeup
does. A queued boosted task already keeps the values of its donor after
the deboost.

The refill reads the donor. It relies on two earlier commits:
- commit 630bfd48a4a8 ("sched/deadline: Do not replenish a boost from
  cleared parameters"). The refill does not loop on the parameters of
  a donor that left the class.
- "sched/deadline: Hold a reference on the deadline donor of a boosted
  task", earlier in this series. The donor is not freed while the task
  points to it. Until the chain walk reaches the task, the refill can
  use an old donor, as for a queued boosted task.

Fixes: 6713c3aa7f63 ("sched: Remove superfluous resetting of the p->dl_throttled flag")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index e02f117b214f..67dd22e5061b 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	p = dl_task_of(dl_se);
 	rq = task_rq_lock(p, &rf);
 
+	/*
+	 * The timer was armed again while this handler waited for the rq
+	 * lock: the task ran and was throttled again. A refill now would come
+	 * before its next period. Leave the task to the new expiry.
+	 */
+	if (hrtimer_is_queued(timer))
+		goto unlock;
+
 	/*
 	 * The task might have changed its scheduling policy to something
 	 * different than SCHED_DEADLINE (through switched_from_dl()).
@@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	}
 
 	/*
-	 * The task might have been boosted by someone else and might be in the
-	 * boosting/deboosting path, its not throttled.
+	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
+	 * boosted task is enqueued, so a queued task needs nothing here. A
+	 * sleeping task can be boosted and deboosted before it wakes up.
+	 * Nothing would lift its throttle then, so replenish it below.
 	 */
-	if (is_dl_boosted(dl_se))
+	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
 		goto unlock;
 
 	/*
@@ -2638,8 +2648,8 @@ static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags)
 		if (dl_se->dl_throttled) {
 			/*
 			 * The replenish timer needs to be canceled. No
-			 * problem if it fires concurrently: boosted threads
-			 * are ignored in dl_task_timer().
+			 * problem if it fires concurrently: dl_task_timer()
+			 * ignores a boosted task that is queued.
 			 */
 			cancel_replenish_timer(dl_se);
 			dl_se->dl_throttled = 0;
-- 
2.47.3

