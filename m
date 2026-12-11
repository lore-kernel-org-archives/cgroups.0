Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008634;
	b=xkfYnpiuzye7kzSmN9EcSy78/m8HMO78yE2gfl3iMkypNe/l9d3OtY2D2JrB2o3M5xQv
	 2rvrFP3e8GK+4fGpGF49uxmbh0cIbMEtMfaIf24ir+PM+EQ8GF1+4HKmjd30QMVpnVX0P
	 O/9Hguvc/Iw6Omrd5QpIUWgoTS1y/zTeUtUvvFBHPpwVlTmdiP+luq0DN0LPK9cwE2use
	 x80J2OY+lNO59rFrHbnQ6Xx6mK661IepMRAQANTZRO3yvuIhUi7Z85ghaE4adeB4MMcfU
	 ReoHHOCVQpbCY2obyzte1HmxW7UsvRrSrR5aRTUOMShcILeJOzYz+jarVfbtX+wSVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TGGWQcPDgMiVLDu6hd+Mwj3ZN0T9TtYjrOKAp6MSS8s=;
	b=3qFxAOOZ98kxgAaSp93XJA7sL0qYVHd4wzGZoPmpvC7fWsTD1dddL/HoBWewkYHsTZCQ
	 CPcRoCMDtKVAaxHesKDJMF3JiYlO0OU9At7rQ65w6beiApYCODanXtoq++K0obzY6w5tC
	 1oXg40RDt4VGJZDV1i0XFW9aSJiPZWQx2GNZV8qgppSl1B0vBZp+VUjkBUwOzVqbGHDBr
	 L0AVAxyOPPQtkt/CKgvB/FG2/0ip12HzIEXJj4mGWYYmQWCxQmCatcRrrFhnDYW4jwwR6
	 CyEFnjODkOarT7gFogZ3JEtAQtcMZ2Xt+AHaUUCbDFiFKP85HEJGfB5xWzossVwgmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JFZIMga4;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E907606E807;
	Fri, 11 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E907606E807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JFZIMga4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008624;
	bh=TGGWQcPDgMiVLDu6hd+Mwj3ZN0T9TtYjrOKAp6MSS8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JFZIMga4KAkUghwEaEL0pOUMeYNpmxx4dRrfsz4HiVWD/7W4y5mdKKk8kipcgNw1v
	 MI0sjWUuj4Uw8AS3+4inAhTtnIN0wRKZp0wGfzBRklZYKQoqRmyBuH21owALvCGdvL
	 UI0FQpuQOk3ul+vaOEUcz0s1VpIqxW/eQaLqeSG0BEFMPBE1Xhb0X8tzw9nbLX8A0s
	 1ZZI0XVvqbvVha5F898tDhAqg9wT24WjSW4qTKCUS8/xf8wdBkWeJfz+gU4I7G9HH3
	 qM01sIFB4OZVZXjoCqrY5HBJb8c1ITcl6TcoBT48srw/ExPNS3zhu5/FCaoiTmpJwQ
	 3V8zIc/tLz6tQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB85LbQzfLQ;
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
Subject: [PATCH v15 44/58] sched/deadline: Record the start of the period
Date: Fri, 11 Dec 2026 12:03:19 -0500
Message-ID: <e8376621e7c9c728d3116324dcdf5a08fd70bf24.1797008330.git.mathieu.desnoyers@efficios.com>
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

The later patch "sched/deadline: Keep the debt of a task across a
change of parameters" applies new parameters to the period in
progress at sched_setattr(). It needs the start of that period to
find the debt of the task. The debt is the runtime the task used
beyond what its old bandwidth gave it since that start.

Nothing records that start. It could be derived from the deadline,
as dl_next_period() derives the next period: deadline - dl_deadline
+ dl_period. The result is wrong in two cases:
- sched_setattr() changed dl_deadline after the deadline was set.
- A PI deboost left a deadline that came from the donor.

The later patch also makes dl_next_period() count from the start.

Add the field period_start. Set it wherever a period starts. Clear it
with the deadline. dl_release_params() keeps the deadline of a
constrained task, so that the task waits for its next period if it
comes back to the class. Keep period_start there too: dl_next_period()
needs it for that wait, once the later patch changes it. Nothing reads
period_start yet: no functional change.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h   |  1 +
 kernel/sched/deadline.c | 17 ++++++++++++++---
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 5d01df6c93b0..8d42b125a5ba 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -661,6 +661,7 @@ struct sched_dl_entity {
 	 */
 	s64				runtime;	/* Remaining runtime for this instance	*/
 	u64				deadline;	/* Absolute deadline for this instance	*/
+	u64				period_start;	/* Absolute start of this instance	*/
 	unsigned int			flags;		/* Specifying the scheduler behaviour	*/
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b4c876290ca5..0a34a552b8ce 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1161,7 +1161,8 @@ static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 					    struct rq *rq)
 {
 	/* for non-boosted task, pi_of(dl_se) == dl_se */
-	dl_se->deadline = rq_clock(rq) + pi_of(dl_se)->dl_deadline;
+	dl_se->period_start = rq_clock(rq);
+	dl_se->deadline = dl_se->period_start + pi_of(dl_se)->dl_deadline;
 	dl_se->runtime = pi_of(dl_se)->dl_runtime;
 
 	/*
@@ -1260,6 +1261,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 		WARN_ON_ONCE(!is_dl_boosted(dl_se));
 		if (!dl_se->dl_deadline) {
 			dl_se->deadline = rq_clock(rq);
+			dl_se->period_start = dl_se->deadline;
 			dl_se->runtime = 0;
 		}
 		if (dl_se->runtime < 0 || dl_se->dl_yielded)
@@ -1281,7 +1283,8 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 */
 	if (dl_se->dl_deadline == 0 ||
 	    (dl_se->dl_defer_armed && dl_entity_overflow(dl_se, rq_clock(rq)))) {
-		dl_se->deadline = rq_clock(rq) + deadline;
+		dl_se->period_start = rq_clock(rq);
+		dl_se->deadline = dl_se->period_start + deadline;
 		dl_se->runtime = runtime;
 	}
 
@@ -1296,6 +1299,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 */
 	while (dl_se->runtime <= 0) {
 		dl_se->deadline += period;
+		dl_se->period_start += period;
 		dl_se->runtime += runtime;
 	}
 
@@ -2445,6 +2449,7 @@ int dl_server_apply_params(struct sched_dl_entity *dl_se, u64 runtime, u64 perio
 
 	dl_se->runtime = 0;
 	dl_se->deadline = 0;
+	dl_se->period_start = 0;
 
 	dl_se->dl_bw = to_ratio(dl_se->dl_period, dl_se->dl_runtime);
 	dl_se->dl_density = to_ratio(dl_se->dl_deadline, dl_se->dl_runtime);
@@ -4734,6 +4739,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 */
 	if (boosted) {
 		p->dl.deadline = 0;
+		p->dl.period_start = 0;
 		p->dl.runtime = 0;
 	}
 
@@ -5262,6 +5268,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_density		= 0;
 
 	dl_se->deadline			= 0;
+	dl_se->period_start		= 0;
 	dl_se->runtime			= 0;
 
 	dl_se->dl_throttled		= 0;
@@ -5289,6 +5296,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
  */
 static void dl_release_params(struct sched_dl_entity *dl_se)
 {
+	u64 period_start = dl_se->period_start;
 	u64 deadline = dl_se->deadline;
 	bool constrained = !dl_is_implicit(dl_se);
 
@@ -5301,8 +5309,11 @@ static void dl_release_params(struct sched_dl_entity *dl_se)
 		return;
 
 	__dl_clear_params(dl_se);
-	if (constrained)
+	if (constrained) {
+		/* Keep the start of the period with its deadline. */
+		dl_se->period_start = period_start;
 		dl_se->deadline = deadline;
+	}
 }
 
 void init_dl_entity(struct sched_dl_entity *dl_se)
-- 
2.47.3

