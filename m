Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008635;
	b=EEj1ol0N7VSElESSigroruSz+NT7DWdxwFaxzqiS5cJUlB3ffUkW+L/G3e9GmoRpaehD
	 QbGgcUCzdkh5J3HyKTkTSGge6yLNN4lW0061XQybQ3UmH0yAS5UM0C7XtXqAjFf0wzMsl
	 FZDKVvU7p/xT5r+tE30qvbAA+qylnfQMwm2oHf3ZfZgSAYstE4wdp5HFhlFVD50Vol+/s
	 LMLgeGTfF8pOPjLY/aePYIkykQnCuc2vp0dQJu/n8pQHkIIvMRiXxxaiY4qtEh9VF/CYg
	 tykED7hvD2/P1udAOqyQroiT7Y8EXmifDEWs/i7rWygkNyCNMcTcGBP269+q+yXomUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQH0LD8hXYNyh1EScQXhz7IVmeJMEhuMxwP3tbsoOZA=;
	b=IlFGNMmxqHF2Bh3dWDchM2NMLgd4L8jliYgxRcQO3q3UPwND/b+29AvguTdDgwp1LMoO
	 /RpJvsu8nmlOq1AOSFodYY6gKO/u8AAfIGb0d2VzSJB1G3AH7Uw6vyBdLgR9q8ngNQin6
	 UvO4YW28lnmVlH7qq+F2vlTsD8qf6oqLsT8lfkb20OdHCd2i9A5SHHywTTkd5ZIffB7Ke
	 sCPXqjAaHSN2u+b+CzIsTaaZ52AQ8gMtSL+VqfzY25YqMsweNknoEenrKeih9zBOHM7nz
	 Yxutb5bSYs1GdL9LVoJM0sHn97mJ/36o7zLIsNmt5CkgCg2+lxxLlPpIS30oHB4UbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="Zn/65rda";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21F7606E813;
	Fri, 11 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21F7606E813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Zn/65rda
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008625;
	bh=zQH0LD8hXYNyh1EScQXhz7IVmeJMEhuMxwP3tbsoOZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Zn/65rdaWXC7MZOtHaP78LUtys3qq5hK/3+//JB9rRdKETcCOnzwML7xgPUgZ2pp6
	 VvS1BYskQT/2ieRKWabWxWVa6KKlVfzdMmR5JZudSLS2EbPPpQYWI3cJG8qJioJzOE
	 Fwpvu1g/RMVwUW2FCENoo/xYrmupdYgJmrj/qwK9ZWsB68qBUkwtzdqCtXVbYbZMbB
	 l0epLH1iM2Uo1oivAY7tLDvYTDfbz49dDK0rkEkktGf2+hFqm0SbML95pu4L/WA35k
	 TPccCMJrXkX17C2enSuI8a+e6JS1xkdoEW30CCR/FwtgEKL2WX11Uj6XOkRgQyT26R
	 UEpK8Gz5Ksd6g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB86jJhzfLR;
	Fri, 11 Dec 2026 12:03:44 -0500 (EST)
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
Subject: [PATCH v15 45/58] sched/deadline: Throttle a task enqueued with no runtime
Date: Fri, 11 Dec 2026 12:03:20 -0500
Message-ID: <206c296305a9d677675ec9bb8fb0b8f0b5cc967c.1797008330.git.mathieu.desnoyers@efficios.com>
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

A constrained task that wakes up before its deadline gets the revised
wakeup rule, update_dl_revised_wakeup(). It cuts the runtime left to
what the density of the task allows until the deadline. The rule comes
from commit 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule
for suspending constrained dl tasks"). A task that wakes up after its
deadline is throttled until its next period instead.

A wakeup just before the deadline gets neither outcome. With less than
dl_deadline / dl_runtime nanoseconds left, the rule gives a runtime of
0, and nothing throttles the task. For a runtime of 2us and a deadline
of 1s, that is about the last 500us. The deadline can also come from a
PI donor. A task that wakes up boosted after its deadline gets the
relative deadline of its donor, and keeps it after the deboost. Its
next wakeup just before that deadline then gets a runtime of 0.

The task is then queued with no runtime. It runs until the next update
of its runtime, at the latest the next tick or hrtick. A task whose
runtime ends between two ticks overruns too, but only after it used
the runtime that admission control granted. This task got none. It
takes that time from tasks with later deadlines, which could then miss
them. The task repays the overrun from its next jobs. A reproducer
ran on tip sched/core with HZ=1000. Each of its 148 such wakeups of a
deboosted task was queued with no runtime. The task overran by 48us in
the median, and by up to 101us. An update of its runtime came before
the tick and ended the overrun.

Fix this by throttling a task queued with no runtime, at the enqueue,
as the tick does. The timer then refills it at dl_next_period(). With
a deadline from the donor, that time is off by the difference of the
two relative deadlines, as it is at the tick. "sched/deadline: Keep
the debt of a task across a change of parameters" makes
dl_next_period() count from the start of the period.

Fixes: 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule for suspending constrained dl tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 0a34a552b8ce..f26494ca7ffc 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2962,6 +2962,22 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		setup_new_dl_entity(dl_se);
 	}
 
+	/*
+	 * A task can be enqueued with no runtime left before its deadline,
+	 * for example when update_dl_revised_wakeup() leaves it none at a
+	 * wakeup just before that deadline. It would run until the next
+	 * tick. Throttle it now, as update_curr_dl_se() would.
+	 */
+	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
+	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
+	    !dl_se->dl_throttled && dl_se->runtime <= 0) {
+		struct rq *rq = rq_of_dl_se(dl_se);
+
+		dl_se->dl_throttled = 1;
+		if (task_current_donor(rq, dl_task_of(dl_se)))
+			resched_curr(rq);
+	}
+
 	/*
 	 * If the reservation is still throttled, e.g., it got replenished but is a
 	 * deferred task and still got to wait, don't enqueue.
-- 
2.47.3

