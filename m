Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008624;
	b=E8BEfApe4+eK4d2DCAL1S6yiA5dTOlCODRRLgkm6y0Dg6bgPR88iywt/RUh6sZjo0tE5
	 K5WFGDYoY5P/AH/knGJeJmvkY9UQMhY8A+KAOlbpBm8E/NvT8w8LXVu5R9kDlNuFTKFPW
	 BDBkidUpYu1i17kcoJf35AX3fjJNOV/4pj5zGh5cTc/F/DM7/W/W2Nj1rWQwJDFD7T5tK
	 PYwrZAYXA82nqpDpxEHuU5cemXeQAj66USu8CwjEvzED3rA4QsZB0bggzVgpyqJBUu5in
	 cWcgWNz7vkZymgSXPg59m1xMLcM/Jl015jQdYF2v5IbsDIYHaWKjBv2WVnu6JIDrEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008624;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RYr9Eg6rERZgtOVj5+7IbFvArNT7+WYjujDivBH+vys=;
	b=zMH0etwaWwe5+S9JjFo7JrpRiEWeMnHJhTHC632OXldKthRFiDh2azCR0uAaxJP+OV8R
	 YWoDEiYr2rqDkSwpi2nGtwDTJHlkx/jaqVROUUa2qXIBfbNqwfkrABlHkzbogriU14gwe
	 BMHadA0/lM2WgzmuJUqAIXx3hXVrq82HF4hRrU+Pm8Zm6Ffw15sBJZ2aoFh3H3v6S5vyx
	 t8NAe5ko2igpdFXLp71yTjKm8T2wm/zoMXLu6/OV0ftSpKoqkSm3UMbXpY/jvDv/GWwMg
	 GphkbFtTe0R72jq8F9ltZWhXZy3I2WxFQkyZDkULQr5VSVRtELt6R/uxk1MqpNEBlew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="OHbax/CU";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D826A606A32E;
	Fri, 11 Dec 2026 17:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D826A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=OHbax/CU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008616;
	bh=RYr9Eg6rERZgtOVj5+7IbFvArNT7+WYjujDivBH+vys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OHbax/CU7aLXs8Tw3m/1kf+leLovDi09CRv90QfR/E+jeIUIEHSzdxxn8AvH65iVc
	 nt809P5rzYR44XirVWY7qb3EWt0tqYX46CtYhpnjJAuNPpz31QH4E1yOjFGTSR7Sis
	 K6KXY1htpQFJLPsL59+R812AhuxJxU5zmlcDRay0IxvTNh+pOiHdAub7091xiyBaS/
	 VaBurMIyQQyZ6Vsw+OiMAXYEqPJY1uKb6a+amRVg+hEkYs7f/fKg8I8D5P4lQABkxz
	 htsr6DI2CPL+HRq/fbRaSAdSzYkiPTe5fTwk+DONBYHlFvXk/OMi7kofLGQ/qMgPFy
	 Nc00uOKIIh8TQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB02gzJzfLN;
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
Subject: [PATCH v15 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Fri, 11 Dec 2026 12:02:38 -0500
Message-ID: <7dc9934e315c844659d5e53c301795679248670b.1797008330.git.mathieu.desnoyers@efficios.com>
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

