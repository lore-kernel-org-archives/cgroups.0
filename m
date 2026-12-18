Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613424;
	b=GSyu9+Ps+EXh9NX4fWh6IPBhrTkY+7ZZWkYlHbE8Bl55cYUlm96lBSuTOMG3uE9VMCYi
	 LnNIpOm9cat3ew1BMGrDLLbNRJ4RqIYq5zhdVAL2KD2BqC10PGOA/quxZZt7DI5YEVZzp
	 +I3/KM6BMfP4QrW0a8cVYK+8D1iFcguSNLVBKIbcxp1N0qahG0qJlWjL7zADaW8HanSzP
	 Njm7FDU4otp7fQSrTwuV7+pk8cKtwYBExjNYFLT/vucpnqFpUv2vL/7JWnm+JsXnwdTZH
	 sdIF8XYXCPRNVUFLMRzKUAesWzm+TtUUEoI2FvIVkSOx2wO/j+EF8Gh0eXKuhdrlCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qB+oD43lyWt6uMUp1/RIU1JRcNCDcc0ppwm9Zf3QA3s=;
	b=4wtrGBBwYx5bZuUEZwUSlL4ZPyavZIXqa33hWdsxxkUvuz1g/0l5u+5DC/OswfVaB93Q
	 LXCDkAZRp8/L59waNrw7tpq7e0E+T/QoJv2g7tuHMNaA6KDaWDf1LkO0JzHr9PPX/JkMm
	 FYo4YRBHrIvHg3C1OKKUitWN4RUbtCEJL0jPZy4PqisxYzV6q0d1TIjAYyRgStMZ9xhML
	 SRXBFBSrNKQmmVspxYSCxSzbm7gebI/bzgY3vc7sXMv7mDGle2m5zZFUJAo0bIk0s4kWJ
	 qEc5uRsxkwSJVoGbLPcH3D8Q7g8/O7fHqRjyRIVoZP4J7ZUbJYKLhZYY9EiLfMCKS5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nMEwMwLG;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF29606A32E;
	Fri, 18 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF29606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nMEwMwLG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613423;
	bh=qB+oD43lyWt6uMUp1/RIU1JRcNCDcc0ppwm9Zf3QA3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nMEwMwLGj019RIxWh3iiY8IRqTPchlkwVfgOPcSc4t6t0beRLh9C0hFlKBI+ipATd
	 Jvn8R4ZVO3pLuvxQJT89r1ISiZu9Gtcq8qtyaMFkxBsYsM8vA1HQ6kp3YwoNF8r0Ey
	 TQIXne2L0cOJFuE5qapvV7fFxQ6bwuUkSqlI5jK34e70AB+qZYCa7pxrsSlgY2F7Qe
	 PI+Tru+vMK6EeuTfuud+CJx9DdXSCrqIj0o3qiBXrNJEiBn2Sbz8arn13VOI3iVpjs
	 k+sVace3CIM+yk0+7ZXH7LFMvImFliKMSfq99tMJfXvdRGKlqU3HTRS2kD/ogXb6s6
	 uD9km9lDk3m7A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv03tyzj8M;
	Fri, 18 Dec 2026 12:03:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org,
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
Subject: Re: [PATCH v1 04/17] sched/deadline: Lift the throttle of a task boosted while asleep
Date: Fri, 18 Dec 2026 12:03:35 -0500
Message-ID: <20261218170341.1008468-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278146@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <742b0ce5aca4a9b190c066fe972352b7b4a8708e.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278146@kernel.org>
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

> Can clearing dl_se->dl_throttled without clearing dl_se->dl_yielded
> leave a stale dl_yielded flag across the next wakeup?

Yes, by reading. The stale dl_yielded is older than this patch.

On tip, the boosted case gives the same result. The task yields, is
switched to SCHED_OTHER, sleeps and is boosted. dl_task_timer() skips a
boosted task. The task wakes up still boosted, and enqueue_task_dl()
lifts the throttle. Its deadline has passed, so update_dl_entity() calls
replenish_dl_new_period(). dl_yielded stays set. The first
update_curr_dl_se() throttles the task again. replenish_dl_entity() then
zeroes the fresh runtime and moves the deadline by one period of the
donor.

A yield gives up the rest of the current period only. So a new period
should end it, in replenish_dl_new_period() as in
replenish_dl_entity(). This is a candidate for an extra patch in the RFC
series that continues this work. Something like this, on top of this
patch:

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -821,6 +821,12 @@ static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 	dl_se->deadline = rq_clock(rq) + pi_of(dl_se)->dl_deadline;
 	dl_se->runtime = pi_of(dl_se)->dl_runtime;
 
+	/*
+	 * A yield gives up the rest of the current period, so a new period
+	 * ends it, as in replenish_dl_entity().
+	 */
+	dl_se->dl_yielded = 0;
+
 	/*
 	 * If it is a deferred reservation, and the server
 	 * is not handling an starvation case, defer it.

> Does this discard pre-boost CBS runtime overruns when a sleeping task
> is transiently boosted across dl_task_timer()?

Yes. This is the chosen design. As Juri suggested, dl_task_timer() only
lifts the throttle of a boosted task that sleeps. It does not refill the
task. The wakeup starts a new period, and a new period drops a negative
runtime. So the overrun from before the boost is not repaid.

Tip does the same for a task that wakes up still boosted after its
deadline. enqueue_task_dl() lifts the throttle, and update_dl_entity()
starts a new period.

The cost is small. The debt is the negative runtime: how far the task
ran past its budget before the throttle. By reading, that is at most
about one tick of running, less with hrtick. It spans several periods
only when dl_runtime is shorter than a tick.

To repay it, the timer would have to refill the task from its own
parameters while it is boosted. replenish_dl_entity() uses the
parameters of the donor.

> Is dl_se->deadline guaranteed to have passed when dl_task_timer()
> fires?

No, not on rq_clock(). The timer runs on CLOCK_MONOTONIC.
start_dl_timer() maps rq_clock() to that clock once, when it arms the
timer. The two clocks can drift apart, for example under an NTP
frequency adjustment. The timer can then fire before rq_clock() reaches
the deadline. The gap grows with the time from arming to expiry. A
constrained task has the gap between its deadline and its period as
margin. So the comment of this patch, "Its deadline has passed", holds
on the clock of the timer. It does not always hold on rq_clock().

A wakeup in that gap keeps the old deadline and a runtime of 0 or less.
The task is then enqueued with no runtime. It runs until the next update
of its runtime. Tip has the same kind of enqueue:
update_dl_revised_wakeup() can leave a constrained task no runtime at a
wakeup just before its deadline.

A later patch of this work, "sched/deadline: Throttle a task enqueued
with no runtime", throttles such a task at the enqueue. The timer then
refills it at its next period. That path does not set dl_overrun, so it
sends no second SIGXCPU.

Thanks,

Mathieu
