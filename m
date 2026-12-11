Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008634;
	b=CgagD6cLWl1aKvRoqEtXs7/ArHOL2RhjswRpgBKoWsHkGuxa6Ic5BbazrKJM7wTnfm1F
	 V/T6rco3kD3BO8ma5isL7SkemAthwgFxszxy11t0vEleTQqckVGUoqFwgaMMx8wGRzSlF
	 NNT86K+nTdrIQX9sAmVVhL8wvBBB0xnFSUGREdq31aTE/NUIXDjRR05Z6AvIZqslmOFZA
	 pPr1PIkxDeZ/fxg/dqr7HtWJxEJF7cI6wVAxCttuyrxAQ/4pj/X8lUyBW4l8lLTjgf6RZ
	 5kBfQcBMcKkp4U13ONXiuzUZuL7xGtW0v/MNtdQWoWQNWsMfxTQ2Pcigb1Bl9WAnKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5VQOi3e+I3R51QXSMG/b0jCqDRoR4C7ZSswHgCxqEY=;
	b=iz0nIbmlZ/eth/zcV3mO8Big3jDooguvTKTxhQh+8h6sa7xdFo0VFUYSSA3U/OazPdxG
	 PsgnbpMwf+air4i/UZ72TbykR2lsbmwNWR1dPW+Iyr5DkrMDI9zTUGf5rzRNPtfS/WGJG
	 6rXlOdv/zToOJzEDXG4S3I2AwmXTuqghVxAp/bj+5yYvz4F3yokAjiNHgBXQ7VD35/es6
	 WxH2Ag4oZIq8rQP0a93dD+mDbaeEeenYJcRHqT58X85sXED2rN3TWZnpS/cM+0cOuPxYV
	 5jVSnAoIzHeFjntpDyBRgVv0nsBQAF5L6e64cR9j0IY21URpT9o68LtSwgzkqsphrlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RLF0o7SD;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28D6606D488;
	Fri, 11 Dec 2026 17:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28D6606D488
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RLF0o7SD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008624;
	bh=L5VQOi3e+I3R51QXSMG/b0jCqDRoR4C7ZSswHgCxqEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RLF0o7SDUyDNn1JPgCbATEkJk9OtmxIM9Lyia1u212tS/4PYbP8AuU3Sx3APSTc9O
	 DsAjeyNzcBEjl838yCy0M3SR+rEj+2kqlIY1A2MFgmE68ghAdEfZRPnJYosnuH72ZA
	 YatQ3AmhZgR5S5GaHqtmC6pmZ6wCuBqw1OC7Gakbl8CTlrBPx1p48ED2UYwkoUadR0
	 cw7VlXrC8HJceT7HxZceYvrGo+2Mqykkfd4KKusb43WFi04+CP1ubqW7OvaEW9CS9h
	 oeAzmnm2GGrDIEtJJswXWkMXlrQjSLKSlwgjosKIs6EQpHHR2O3SBzqUYyz3eE9YSW
	 eJ7zVpXZErqlA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB814fzzf60;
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
Subject: [PATCH v15 41/58] sched/deadline: Cancel the replenishment timer with the parameters
Date: Fri, 11 Dec 2026 12:03:16 -0500
Message-ID: <1671a9f359f3bae964299d8a110c57662b561005.1797008330.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE has its parameters cleared at its
0-lag time. Its replenishment timer can still be armed then. If the
task comes back and throttles before that timer fires, start_dl_timer()
does not restart it, since it is queued. The replenishment would then
come at the period of the reservation the task left. Too early, it would
give the task runtime it has not earned. Too late, it would delay the
task by up to a period.

Commit a649f237db18 ("sched,dl: Fix sched class hopping CBS hole") armed
the replenishment timer when a task leaves the class. The timer then
reset the task if it was still out. Commit 209a0cbda7a0
("sched/deadline: Improve the tracking of active utilization") moved
that reset to the inactive timer, at the 0-lag time. Nothing cancels
the replenishment timer there.

The timer of a throttled task fires at its next period, which can come
after the 0-lag time. A task that yielded is throttled with runtime
left. Its 0-lag time comes before its next period. Before this series,
the 0-lag time of a constrained-deadline task that overran by little
also came before its next period. "sched/deadline: Count the 0-lag time
from the next period", earlier in this series, moves it after the next
period.

Fix this by cancelling the timer where the parameters are cleared.
This includes task_non_contending(). It clears them at once for a task
that leaves the class after its 0-lag time.

The Sashiko AI review of this series found this. It has no reproducer.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c0c018aff67a..c213c31c3698 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -815,6 +815,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
 				dl_task_release_bw(p);
+				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
 			}
 		}
@@ -2677,6 +2678,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		}
 
 		dl_task_release_bw(p);
+		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
 
 		goto unlock;
-- 
2.47.3

