Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147075;
	b=FZDsm6AJkS4mvjVyvZYK4rrGge+ummN4V12qggBxP/zAYA8NI+FspHig+8xD5IS2H+IH
	 TXxNUpwQ/qab8/luHK6xOWbq9xwgxSZVdQ9uH5xAOt7wXLnqnoArVGxofk6GcK0hHaXQT
	 M3m9BTuKTJYK1Q66Qkvn+eYIM7IxUYM7lejS1xpDq6GyBseVGJcfetn7NmKNs3tSZsn6Y
	 HpjdOBwMzyYx/kpmir9wfcrjZt0ngTQdAy+qscjl1iPjQ2laB/FeMmuKABrh+1xTPoiOe
	 AEqNbP6GH1aI2VAZwYUK5WoePfvFTGn2dwk65XzuZh5DAtWkKuNLHvWJ8lDs3C3LxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147075;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BlItISFMpM6oCLe/GgDd1su9442V6QpJvPEzZQnTX9o=;
	b=cqYhX7Tuw19x5tfxO0WBCsLy9ALNIAUK1DRNt9iiKdqF3RWpmJjsLpLXPlpsL4r7nf6L
	 sQt6jSUgEUVcwuaSCTD57MhArs2IKrDH7Zm25VsLR+I77Av/+xR48bloL1F4ew5eIb1IP
	 pWagaq0l6y70Gj0uXxPbnOwGAepndlwHDbSICHiA9FtKr70umNJgUABeMtJQyMoHQQGWZ
	 IjvzhjqFE1bGwlfjhhmQEOrM4Z5WGTJziZntJI5CWe1ijUg9Rm420zus+csJB+iHcU12S
	 osb7P0z3GwljB+raHmN+o4EwyD0lXHWYqXIFYkSdns61LBbtQzG9DTOH6yH2pVZvzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bfls9svq;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AED606A32A;
	Tue,  1 Dec 2026 17:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AED606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bfls9svq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796147073;
	bh=BlItISFMpM6oCLe/GgDd1su9442V6QpJvPEzZQnTX9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bfls9svqpt/2HAIcq+wrLoa7Gps3+KLo+xjcePUTHpvkQPrmcxVlBIg4C/yKPf91m
	 FVuwE5CO4tsLuqyHmjIh4yjH4EOh1sC1Z9SEDwcS6vqcVOsIzpWZU5C+jxEtTh/IH7
	 6pj+tah2W/k/z6DbNcQIe9hqqBd/cREVmIk6QZGRISNz5141qIcfKPBaDIPXioulf1
	 V+qlIIIOuVeyfGrC85uj2LFi5P/J0nLdv/D6idFXbFjBaB5AhduYx15mQ84yE+/Ep9
	 g0BwNv6/pBM8g9oNB/ezsqEGuavLftXga4TM+lJX5B7NEdkwX97IEb3Jak0wmOlr93
	 sU6JcW86/Tdcg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf7Ys4CXKzYX9;
	Tue, 01 Dec 2026 12:44:33 -0500 (EST)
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
Subject: [PATCH v13 02/36] sched/deadline: Replenish a throttled task boosted while asleep
Date: Tue,  1 Dec 2026 12:43:56 -0500
Message-ID: <6185d19dee4c142ebaf1294cb1718ee5e6bd6bc6.1796146461.git.mathieu.desnoyers@efficios.com>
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

A deadline task can be throttled as it blocks, with an rt_mutex held.
Its replenishment timer is then armed. A deadline waiter can boost the
task while it sleeps.

Commit feff2e65efd8 ("sched/deadline: Unthrottle PI boosted threads
while enqueuing") lets a boost override the throttle. enqueue_task_dl()
lifts the throttle of a boosted task, and dl_task_timer() ignores a
boosted task. This covers a task that is enqueued while boosted. But a
boost of a sleeping task does not enqueue it.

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
of SIGKILL. Every later waiter on L would hang too. This was found by
reading.

Fix this by returning early in dl_task_timer() only for a boosted task
that is queued. A boosted task that sleeps then takes the existing path
for a throttled task that is not queued: it is replenished.

The timer refills the task from the parameters of its donor. After the
deboost, the task keeps the runtime and the deadline of that refill.
Its wakeup then checks them against its own parameters, as any wakeup
does. On v7.4-rc2, a queued boosted task also keeps the values of its
donor after the deboost. The priority inheritance series gives the
task its own values back.

The refill relies on two earlier patches:
- "sched/deadline: Hold a reference on the deadline donor of a boosted
  task" is earlier in this series. It keeps the donor from being freed
  while the task points to it. A chain walk that has not reached the
  task yet leaves it on an old donor. The refill then uses the
  parameters of that old donor, as for a queued boosted task.
- "sched/deadline: Do not replenish a boost from cleared parameters" is
  in the first series. It keeps the refill from looping on the
  parameters of a donor that left the class.

The Sashiko AI review of this series found this.

Fixes: feff2e65efd8 ("sched/deadline: Unthrottle PI boosted threads while enqueuing")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ac96885796bd..e137eb7efa1f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1364,10 +1364,13 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	}
 
 	/*
-	 * The task might have been boosted by someone else and might be in the
-	 * boosting/deboosting path, its not throttled.
+	 * A boost overrides the throttle. enqueue_task_dl() lifts it when the
+	 * boost enqueues the task, or when the task wakes up boosted. So a
+	 * queued task needs nothing here. A boost of a sleeping task does not
+	 * enqueue it, and it can end before the wakeup. Nothing would lift the
+	 * throttle then. So let a sleeping task reach the !queued case below.
 	 */
-	if (is_dl_boosted(dl_se))
+	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
 		goto unlock;
 
 	/*
-- 
2.47.3

