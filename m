Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613424;
	b=fTMWJs9GHswZqTcYWKBaXvwml4TknVqR7/aZ8D3KDeOZLPR/RYW1rmVqV8CnMkNfVODW
	 smG2j02dM2IDVU2tfbkJO7avLQ6gz+BrkdJAtDQ2Cwape0gg5K2QYpODJRWrl6EvlnURh
	 wYIr4Y/ENtAZVI3m8lMbGJijoc2LG/qjj61Kloq551zY3DX+RZDdm7P90ZhThzIM9x7pY
	 3Rn/IwdsLPVgLxHuY28sVjAhMwqtB9OWHeoNuIHvu+0wQcgEwKnEflOe+L9RA2lFe7PKy
	 5a76LWDeBEuuzkups+htZ+ZgLsllC7dlxCeT4sTrlUnuQq+TvafLe9skrs49p0sQXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AhJ0Mm3tNYA2H+vZa5WVlGLOtZ7KlN8utUhcLThzwcw=;
	b=nYkLSuD8NHwiAxs22lyarisvEc/ntET+ENydF9ytRfb2WWlmjqMQaqZIc0zhLYrWC7F2
	 dFh28rqFN1H7u5H/QZWhMGm+HQoNjlgUZj0czQSQHFfluOsfAG5OnI7/SFG2Az5dsAT0V
	 EQmvpn/JlnHDvGl/iq6EdKpAWtpXrzdLwvP5KUqgAFMIz5NOHjBpylPILw6wRT4d1oYU5
	 EmOobt09jfozrN/epzpxxmnyWbApuSPHDgH3+5ktN8DmCbE8DDI+J3YXC1hZlYI01crLJ
	 jciAw6N7nZAgeTPecG1aEcD41v/WQRPinDBRe2xLPjWBFKGE4McN+yG86pDAG6ZcYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xD6fDQK5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF61606A32F;
	Fri, 18 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF61606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xD6fDQK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613422;
	bh=AhJ0Mm3tNYA2H+vZa5WVlGLOtZ7KlN8utUhcLThzwcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=xD6fDQK594JFo2TQa1hnr9uXbF7+uVKGVRpxdS++UBUo3l0RsGZeI8m/yMtSugMJ6
	 o/eNQGuwsX+K8RGlfqAvGN9xZolTalGUe73JF92ClP0J6z5gBKiLF8yUrnWAr7acJ3
	 ywHQ112flyNKwDw53V+IIOqIB7hNeNDal/NYQQMuKF7MlroGJ/Feexj3K8FHBgG0+r
	 uSXHcwIw1h6G+l4zo/MiCZ7plGDn06fB4VT6n66Z/ooyGuVo+sIGSdDM1eG6pZOtgh
	 eV9T9muFCc09xnpbcqZJ3RQWve5JGi9uL3KiJxh1yR1VU/wsRBtmUC4OmiSLCCuLgV
	 wHu6bnl5ftkBg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrt5qStzhgb;
	Fri, 18 Dec 2026 12:03:42 -0500 (EST)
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
Subject: Re: [PATCH v1 02/17] sched/deadline: Do not refill a boosted owner whose donor did not change
Date: Fri, 18 Dec 2026 12:03:34 -0500
Message-ID: <20261218170341.1008468-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278137@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <9d9090f6482a287de607df7b04896ab152b70793.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278137@kernel.org>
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

> Can dl_donor_unchanged() race with concurrent updates to pi_task on
> another CPU?

Yes, by reading, but this is not new. On tip, rt_mutex_setprio() makes
the same reads under the same locks. __rt_effective_prio() reads
pi_task->prio before any rq lock is taken. Inside the sched_change
guard, the boost test reads pi_task->prio and pi_task->dl.deadline in
the same expression, and then pi_task->dl.pi_se. This patch copies that
test into dl_donor_unchanged() and calls it earlier, under the same
locks. It adds READ_ONCE() on pi_se. So the race and the 32-bit tear
exist on tip in the same expression.

> Does this early return compare pi_task->dl.deadline against a stale
> p->dl.deadline?

Yes, by reading. Before this patch, a deadline task always entered the
sched_change guard. There, dequeue_task_dl() calls update_curr_dl()
before the boost test. dl_donor_unchanged() runs before that update.

The update moves the deadline of p in one case. p is running and has
run out of runtime, and update_curr_dl() replenishes it at once. It
does so when the next period of p has started, or when p is boosted.
Then a waiter whose deadline lies between the old and the new deadline
of p does not boost it. p stays unboosted until the next call of
rt_mutex_setprio() on it: at release of the lock, or at a change of
its top waiter. In the other cases the deadline of p stays, and the
outcome is the same as on tip.

The message of this patch says that dl_donor_unchanged() makes the same
choice of donor as the boost code. It uses the same test, but the boost
code runs it after the update.

Juri, a minimal fix is the one which the review suggests: update the
runtime of p first when p is running. With it, the claim of the message
holds. Something like this, on top of this patch:

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0a240b7e341a..e082b0b8090c 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7895,7 +7895,13 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	 * For DEADLINE the donor must match too. A chain walk calls in here
 	 * at every owner of a deadline-boosted chain, and the re-enqueue
 	 * below would replenish the owner for nothing.
+	 *
+	 * If @p is running, update its runtime first, as the dequeue below
+	 * does: running out of runtime can move its deadline, and
+	 * dl_donor_unchanged() compares that deadline.
 	 */
+	if (prio == p->prio && dl_prio(prio) && task_current_donor(rq, p))
+		p->sched_class->update_curr(rq);
 	if (prio == p->prio && (!dl_prio(prio) || dl_donor_unchanged(p, pi_task)))
 		goto out_unlock;
 

> Should the pre-lock early exit in rt_mutex_setprio() also handle
> unchanged deadline donors?

No. The pre-lock exit would only save the rq lock of each owner. A walk
through a deadline-boosted chain now goes to its end. It calls
rt_mutex_setprio() at every owner. The message of patch 1, "rtmutex: Do
not stop the chain walk early at a deadline task", states this cost.
Each step of the walk already takes the pi_lock of the owner and the
wait_lock of the lock. The rq lock is one more lock per owner. On tip,
a walk which reaches a deadline owner already takes its rq lock.

The refill which this patch removes gave the owners runtime that
admission control does not count. The rq lock costs time to the walk,
as the other locks of each step do. It gives no task extra runtime.

Thanks,

Mathieu
