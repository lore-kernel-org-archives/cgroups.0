Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613426;
	b=FYtWzI+1kK1O48kqPtd34VlBzRoWECq5fS4Q6D67e57TnkIO2uapb/P1K//j4KffGJxf
	 RgwNl9vI1w2Yga1s+tCHPwamXPnajmrPYzXfY7H9KyvYwXTLHjwXm9ocedF0G+9ieJPKF
	 wYz2wAWY6zrXcYMpxwDDxlyAh7XCiKF6T6TfJGEXbhDmsLusU6bkurHq6VSAu7hM6NneR
	 51LXXd022kxE9QkRJFjm9Dp9cs7M6+FSi4F95Fkvz7qFqHir+7KZliDHjM7z7GrMHNgme
	 3+746xtmkSHPyEQkwH5H2pf9nn4A03fgn3CMP/BbPYhYhBbzRM1a0f5ThP9Yl19O9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5cpeeoWNPRPm+L2qFZOMzaFFp+LSgW23NnMMysxhZ/M=;
	b=Tn8ZndDPpppacNZOwkquHyKDpQsF+yXDfEeP5wv934P4bhCb3qlpwNAvADddokpiHTzE
	 ivgL8BxFEKmhjQ5039hQCzwwKXRkAML5JtS/djH7hHTJJMqdM7bRWSB+fdSG2HmlZOtMj
	 xiQoGjTr4Stj+8SKmdkOZpVMoLIl4sdqh87d0dZwPQh5Y/kmcY57oFY2pW3NLNlSRTRHj
	 oY3DY4lKIHNzML+ogGpAl17BtjHn2v0dnt7dtr/y45kdHWfVuOjkSbLDSX6Pgn7cpZgEt
	 g1NvYCfcMSeAyABneQ2mQWtBFKF713+bgEO5JFRcqHeaQprENR/4VHZNRyHdwiWX3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="a2/iSGEE";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A479606A6AD;
	Fri, 18 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A479606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=a2/iSGEE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613423;
	bh=5cpeeoWNPRPm+L2qFZOMzaFFp+LSgW23NnMMysxhZ/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a2/iSGEESLqfKuSDZHyCm0mqqDW5X44/ISIm3JV5Bv/ldscrSPuNsw6F5LUp2qjSV
	 8NVAudX7i8wOtSMOhgNTJ2mE3yUmgXOsT/yiRiTv+/dMUHaTTrrtHcUUzvsanYddYz
	 KJ3AJaSgoYwn+4Zil0xQm0KDw/BcvDqzee60qGG1k4EOterW7RnA7ZOSAXHHL+Wxfq
	 RWKsnvBOGrx5T3eUyruBKcSBRrtG4HfLo4EQfyksDYcbjDrytUFBGpjdIzj1dAez1X
	 J7sCPtlQm0qGP3VfK2wXj/JcjrwMMoUnV46ZTQq9C+61UI4P6IWy4ma5vr6ngLqwfJ
	 LS/Gtq1uobOew==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv41wYzjF9;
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
Subject: Re: [PATCH v1 11/17] sched/deadline: Keep the deadline of a departed task
Date: Fri, 18 Dec 2026 12:03:38 -0500
Message-ID: <20261218170341.1008468-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278153@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <fc66072aceaae87e9783a19f00b6c5cf56ea5c09.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278153@kernel.org>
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

> Can dl_release_params() here preserve a next-period deadline with
> zero runtime?

Yes. This is known. The comment above dl_release_params() states this
limit: a task that comes back between its 0-lag time and its deadline
has no runtime until its next period. The task waits up to one more
period. It is not throttled at once, though. It runs until the next
tick, and that run raises the overrun signal. See the question below on
a task returning before its kept deadline.

> Does checking only !p->dl.dl_runtime miss PI-boosted tasks whose own
> static parameters have not yet been cleared?

Yes. The release then keeps the deadline that the boost left. The test
of dl_runtime is for a task boosted into the class, with no parameters
of its own. This task has its own parameters. A deadline task deboosted
inside the class also keeps the deadline of its boost. With this patch,
a task deboosted out of the class keeps it the same way.

> Does this unconditionally clear a sleeping task's kept deadline on
> deboost, contradicting the new comment above dl_release_params()?

Yes, by reading. A boost leaves the kept deadline of a sleeping task in
place. The deboost then clears it, since the task has no parameters of
its own. A return before the next period then starts a new period at
once. So this path still has the bug that this patch fixes.

Something like this, on top of this patch:

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 21e37675002e..fb8c720dce3f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3714,10 +3714,13 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 
 	/*
 	 * A task with no parameters of its own was boosted into the class.
-	 * Its deadline and runtime are the donor's. Reset them, so that its
-	 * next entry into the class starts a new period.
+	 * Once refilled, it runs on the deadline and runtime of its donor.
+	 * Reset them, so that its next entry into the class starts a new
+	 * period. A runtime of 0 on a sleeping task means no refill yet: it
+	 * still has the deadline that dl_release_params() kept, or none.
+	 * Keep it.
 	 */
-	if (boosted) {
+	if (boosted && (task_on_rq_queued(p) || p->dl.runtime)) {
 		p->dl.deadline = 0;
 		p->dl.runtime = 0;
 	}

The next version of this series will carry it.

> Does a task returning before its kept deadline actually wait for its
> next period, or does enqueue_dl_entity() let it run with zero
> runtime?

No, by reading. enqueue_dl_entity() lets it run with no runtime until
the next tick. Until then, its deadline is in the future, so it can
delay deadline tasks with a later deadline, by up to one tick. The tick
then throttles it, and it repays the overrun in its next period. The
comment above dl_release_params() says more than the code does here:
"before its deadline, it has no runtime left" holds only from that tick
on.

A later patch of this work throttles such a task at its enqueue:
"sched/deadline: Throttle a task enqueued with no runtime".

> Does leaving a kept future deadline in place on a sleeping task break
> deadline PI when an urgent SCHED_DEADLINE waiter boosts it?

Yes. This is known. The comment above dl_release_params() states this
limit: a boost leaves the kept deadline of a sleeping task in place.
The task runs on the kept deadline until its first refill, which gives
it the donor's deadline. If the task waits on another rt_mutex, its
entry in the waiters of that lock keeps the kept deadline while it
stays blocked.

> Does dl_next_period() actually compute the kept period start plus the
> new dl_period when the task returns with a different dl_deadline?

No, by reading. With this patch, dl_next_period() subtracts the new
dl_deadline from the kept deadline. The comment above
dl_release_params() is right only when dl_deadline does not change. A
return with a longer dl_deadline can start a new period too early. A
return with a shorter one is throttled too long.

Two later patches of this work give the right boundary:

- "sched/deadline: Record the start of the period" keeps the start of
  the period with the deadline.
- "sched/deadline: Keep the debt of a task across a change of
  parameters" makes dl_next_period() return that start plus dl_period.

> Should dl_release_params() cancel a queued dl_timer before clearing
> dl_throttled?

Yes. The stale timer is older than this series. A later patch of this
work cancels it where the parameters are cleared: "sched/deadline:
Cancel the replenishment timer with the parameters".

Thanks,

Mathieu
