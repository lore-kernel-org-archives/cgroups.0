Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608907;
	b=JTpm8MLRdA4U3u1MifwrNAV0t6KCN5EPaIB3OoGHiCeZiATwHvW4tdWnOsrlR0qw4TjM
	 StZ7KQE1bUC4ksyi5QWlMqw6rurpZQ2TwSV6i1LFHTAN9GvoOHO6mVOYsYCjTuqMWDcgd
	 iW9FgMBXJEkaQnKSHq9EFnQGFsRbgbzlvkHJbM3VV5/GCTWx+WRGRr96zuVELiVfKhZwL
	 h3NYv0SrUfeAzsR30NQVlYgfWx2VFF/8KPK5PVU8Na0b53ZIB8DAWnho4lHIGXGORMm8l
	 Q4Se/QU92UZy97D4zZKzyswGXEQvwcP+Ea0O4sbnEm0cHMB0mVGYaIfoBWURjQ7oVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608907;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X9/W9lJYlYCZ59kSLhGLH6I8rFFG5zOEkWgRWHYm18c=;
	b=Qub3Lw6MOoh39EafNt410T1BMJEhDObohCq0bg0yNiS6mKDo0McQ0oh7Op7yRWOLfhpt
	 GLl3grhXCI+50dwT0eyLjJwqVseuWfgC2ipYHjkAWRFQR4wiTxI+gocWRFIhG8LD+cmkh
	 oP7Z4e1K/20D5fcJDg4HxAbMwd6Q5sfHUcNVKmvsp9cUlfCDbcpe3Lp5iYnt5kuUXGDi/
	 IrvcZtBdLRtzC9vj+5fnm7gHH2U8MCLwkN0Qsg/ToZDor5E8TtGSa9nNqO278+UWlAsFd
	 stHRjI48LZBtDa+lwxvtLb1O6u3ePz3TQj+ev9RsiAM6M5TCftyOwfKeCtZ7fZ72+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vlKgK9gR;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906B1606A690;
	Fri, 18 Dec 2026 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906B1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vlKgK9gR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608900;
	bh=X9/W9lJYlYCZ59kSLhGLH6I8rFFG5zOEkWgRWHYm18c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vlKgK9gRKtVH7/saaSKTGmbs2g+3mBQKuoRMHn+S/KBhvgass8NAeplejLtztNyiO
	 SScnFjniZmkbFqixnDARK6ocGzE6adU2ysyTM3QecAOqFb6gSDH+g/9yHDV853nDD2
	 LtCq/CyBPm//liRAufXN4p/rYcAdyRQOtv1wEcxdFCHhsu7Y2ivXsXOSxnNyN4mk4W
	 Pwo9Y2q/QgJyBsUsD5n/Od00l9LuYbRaGUUlI84hhT7ayzG47YAPfczZ2xBlNE35KI
	 GBJ8httjQo4XQO6hyAAjgOTMO7JBzO4mAb2KF3E/7BofBUmBWWbgRiJiluAmNSQ0nH
	 xwguYtqPMhLJA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9w2YwtzjBS;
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
Subject: [PATCH v1 04/17] sched/deadline: Lift the throttle of a task boosted while asleep
Date: Fri, 18 Dec 2026 10:48:05 -0500
Message-ID: <742b0ce5aca4a9b190c066fe972352b7b4a8708e.1797608828.git.mathieu.desnoyers@efficios.com>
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

Fix this in dl_task_timer(): for a boosted task that sleeps, lift the
throttle, as enqueue_task_dl() does for a queued one. The timer fires
at the start of the next period of the task, so its deadline has
passed. Its wakeup then starts a new period: from the parameters of its
donor if it is still boosted, from its own otherwise. The timer does
not refill the task from the parameters of its donor.

A reproducer of the diagram ran in a VM with one CPU. On tip, T never
ran again, in 8 runs of 8. With this patch, T ran on time in every run.

Fixes: 6713c3aa7f63 ("sched: Remove superfluous resetting of the p->dl_throttled flag")
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index e02f117b214f..17256b5c431a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1363,11 +1363,17 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	}
 
 	/*
-	 * The task might have been boosted by someone else and might be in the
-	 * boosting/deboosting path, its not throttled.
+	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
+	 * boosted task is enqueued, so a queued task needs nothing here. Lift
+	 * it for a sleeping task: it can be boosted and deboosted before it
+	 * wakes up, and nothing else would lift it then. Its deadline has
+	 * passed, so its wakeup starts a new period.
 	 */
-	if (is_dl_boosted(dl_se))
+	if (is_dl_boosted(dl_se)) {
+		if (!task_on_rq_queued(p))
+			dl_se->dl_throttled = 0;
 		goto unlock;
+	}
 
 	/*
 	 * Spurious timer due to start_dl_timer() race; or we already received
@@ -2638,8 +2644,8 @@ static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags)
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

