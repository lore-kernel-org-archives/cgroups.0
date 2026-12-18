Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613425;
	b=irdoaSHzCSaVubSSsuVoLCtZxUl0hmxyNLErJ32KI47e7S7xaAuZ0UjZyTU99nN0PY96
	 cvZe2Yzli+V7OgAwJCkSWibXL+KeEvl5CSlS5CHlwtvE9MOqWlMd17SQedRl9WDII5/+y
	 6QlEjPivenK9YHpbEBV/D58itUjW477pUAc3IzNHfXeIQXvypaxj5Y2lww0XspAcqYZCR
	 82rP501k2KUig/4oOGllUUblCoRcoNNKoa0z7p6t59aG/jZJUe+vvag40RUxPS5ZY0CUX
	 vvB12wjiuxDm5s9w9T7pwxM5wzW2oZrYYe7zQ7mQr/oTuOLylZqXsY2fI4yzCuiEAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2XudeMuraVi/ZpxTGWwpcc4OcLp74ON+5QxRPuUIh9s=;
	b=mIGTfmfQERhkaWci0rOew7HJc3SUkb5XfkerJaI8dunqdGVWf/61TWfwFTic8ojpyKM8
	 UDlc5MCSFXWG3RqxX1JGtlx7LvQWyapMBWvxlAIAHS4Zc2TpaxfdKDIqNEpjt1wYWRN8H
	 yo0l+Ga5+V1xjx3esBz2GearqZsR4uuLIzWZdfZ76t9V/7eUu1g5uWSZOIj3st52HzzUr
	 7iN+yDyNrfxQhtfdIIcoOIPPUDAvu0czS9qNlrfVHsHht4XzWzkOQy4GWVJs9ShtsTU0D
	 la9WPWFTHNl4fVrCCItE5y4pT78MiNylOk0ZLnl1gVo+AmdYxRKI4yuiClqgLM1aYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hskmRMwy;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23243606A336;
	Fri, 18 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23243606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hskmRMwy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613423;
	bh=2XudeMuraVi/ZpxTGWwpcc4OcLp74ON+5QxRPuUIh9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hskmRMwyrokE50KWPIsPR3u59baCAaeTjThKlrxZ+cUCmelfndwDDckDem3Iygzzr
	 cz8yvCWiz1I3E0MLlaojnUgXitMjEua3MwExXYRi7hrKwXqS1GipUej3AU0Lg7ZYBl
	 xGqoqMKbq6oREao+k8A2Rgq4QfCbbfhEMQe1DX5RDPL71sypDOFPJwSyb3PNriEVav
	 DA2RgStpil0aAK8JCGsRwQfddM8KSNOLzQlp0zkWyAKhQ7pnRewp3zfGMDK9r5+hgc
	 hwXg5a6RcErtzj6Cee4Uj35hE5P23t0S3Rnab6YZravphd7OqDhxVo2K5b45rk/a7t
	 7UsPieb3wAuTA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv1NCMzhZP;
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
Subject: Re: [PATCH v1 05/17] sched/deadline: Do not refill a task whose timer was armed again
Date: Fri, 18 Dec 2026 12:03:36 -0500
Message-ID: <20261218170341.1008468-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278130@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <ba3172bdd5f8cedbe0dfa9a674bb650b1db5972f.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278130@kernel.org>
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

> Can a task still be replenished before its next period if it goes
> through two PI-boost and throttle cycles while dl_task_timer() waits
> for the rq lock?

Yes, by reading. The case is older than this patch. Without this patch,
the first handler refills the task as soon as it gets the rq lock,
which is earlier still. This patch fixes the case with one throttle
while the handler waits. The case with two throttles stays.

This case needs two boost and throttle cycles of the task while the
first handler waits for the rq lock. Each throttle needs the task to use up its
runtime. So the handler must stall for a long time, for example when
its vCPU is preempted.

The suggested change to start_dl_timer() has a race. start_dl_timer()
reads hrtimer_is_queued() without the hrtimer base lock. The timer can
expire right after that read. Its handler then waits for the rq lock,
and hrtimer_start() queues the timer again with no new task reference.
The two handlers then drop two references for one taken. That would
free the task_struct too early: a use after free.

The handler can instead check that the next period of the task has
come. If not, it arms the timer for that period. This is a candidate for
an extra patch in the RFC series that continues this work. Something
like this, on top of this patch. It does not replace the check of this
patch, which also covers the branch for a task that left the class:

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 7a9deb9a755d..4046bded7e40 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1393,6 +1393,18 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	sched_clock_tick();
 	update_rq_clock(rq);
 
+	/*
+	 * Refill the task only once its next period has come. The timer
+	 * can fire before that. A boost lifts the throttle without a
+	 * refill. While a handler waits for the rq lock, the task can be
+	 * boosted and throttled again two times. The second throttle finds
+	 * the timer still queued, and start_dl_timer() does not move a
+	 * queued timer. So arm the timer for the next period. If that time
+	 * has passed, start_dl_timer() returns 0 and the refill goes ahead.
+	 */
+	if (start_dl_timer(dl_se))
+		goto unlock;
+
 	/*
 	 * If the throttle happened during sched-out; like:
 	 *

Thanks,

Mathieu
