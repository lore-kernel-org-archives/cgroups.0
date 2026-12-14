Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259531;
	b=k9KYZ9MZ/+d4TNgD2ujFmaVYwh9cjhn0IME//xoGgtk7Yr9YpEriLudgiAKYjmBmN03T
	 fEDm4GaOiWSTbUC7TOuGquCYmvmVsGvR7aeKfN6hC70iU8B9OUQMRGaQRdeaqTQSj2iv6
	 rMo7HKr2qnJ+XqQrgYwPVfyrWdLw3hM+A+j/9NuqvTOYlT0RQObPiSFtWCttbalZMibHO
	 OocfxsDEwAisAI9AIrcgc2/6nkxU8g7/sVG2UlhE5dDgZWWFeTj80VszGF8XmsHsrEulC
	 YGB3KMnPBkyw06DkS4doPCJGvc/DvYAvNYH/jdwjaJGo1cQ0lSBMxXPpa21Gi98we7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Br7vy9LjyRrm7BY2eBaBJxCB0J4EA9UO9o3JmG7rde4=;
	b=iFiarP+Rf0Dl887l2aDOPUMigPK+mLvsYgezVCcIZKpAzaJwD210aj/EwKkSRimInxui
	 r48WwIG16+MsxClkw9rr5fVoEQtvbXiRh088bZUKh3e8vGaffr0AY3P060njgSJfWKljI
	 uuJjGiFPKJErrASsMWJI3SJmrYBJsDGiOjT22g461fOAuqyma5YHHCQY1sthbgLtD5DvN
	 96xy+XhyIFsEz29ecjtbk0KElCHb3Iccpr2kU1ImORmGFjRQUIACEUa6lMa5jCE7DrGSe
	 G2b9sFmJ0//PJnDhJzfloaRRV3XIopBfQgCDRKbWJtTmHmbLhWx2z/oJPKtYDWW/X+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WCRCkM7c;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62DD6073827;
	Mon, 14 Dec 2026 14:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62DD6073827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WCRCkM7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259519;
	bh=Br7vy9LjyRrm7BY2eBaBJxCB0J4EA9UO9o3JmG7rde4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WCRCkM7csAwmfENZUyNaH3X78uO9Kaek0GCTN4ia9wv3TGk6FZvWXDms9LsW8oe6E
	 0lLyjB5I0zsjryafdW8odApy5CS9GwFx+if2Tkj4lO9jjVqtcSCfpjHf2UN3PP8kpf
	 qJbCDAmAPPEkZdbNCTIJDNfVZPiCNdDIvoR0IlWObC+lW9WMchcsMj4pzmQbMGkaVa
	 aPnJZPGdi98D1pJPXPg6ipt6cFM3S5gSlxREgpqZRnbE3ErGwkY0kEUuad/3PeFPc5
	 zsfIYli8gEmG7vyoWr2e2kAQ5hYX/gH/EGp7LtWsej1Dz7D0Mdhq4/bofPQuapc4ME
	 jvn/eKS/GU18A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z31VPWzgNT;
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
Subject: [PATCH v16 45/58] sched/deadline: Throttle a task enqueued with no runtime
Date: Mon, 14 Dec 2026 09:44:56 -0500
Message-ID: <ec15f6495dbc64c77e714c3434fa9b7d974f27d9.1797258820.git.mathieu.desnoyers@efficios.com>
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
 kernel/sched/deadline.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 5b2a43d3b538..fa89bb2c81df 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2962,6 +2962,23 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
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
+		trace_sched_dl_throttle_tp(dl_se, cpu_of(rq), dl_get_type(dl_se, rq));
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

