Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259530;
	b=u2RIp8Ph9WojXHr5iLN+xyGwU/JO1VwkYy/riZlr26WKGrRt4jdDOHoc3Z8XuchVRqMY
	 7HwwCExdAWiCBb70XW/rlKQceB+W0eQe0+haa73lg6kPMXcfep08epOSEhYbCszyScPxw
	 Lsnin8NJh71MUlGpWZ/l0IeS4HY4ltQ6yHX8mxwccIP6u5viejNCqxIGOAzFzatt1iss+
	 zLMSXPoThLXhurwEdxs/o30bXq8Hwm0se9C7JSxX8qF9fIZmOX1/eL3D10BTqTg2F8U94
	 K4MqkcukZvdzSqDe6w0CoT5mhr29f6bP5bfEoqiGBGTBRT7CJdTTHnVLUShzQbG72VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259530;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VwkhnGj0od+a0bcf7WjTmVZmiReq5bhciJY97KmbKSk=;
	b=zsNbv1FeWkcwtbTdo3vEt7c4KnkljUFUPAq6l95stnVCBE4UqgaO7nb8xOdhNhG75p0Y
	 NBKG6Sg51ejM5kcIXZoUOZ+miWU7Wt2Gz4YxYL9GSKFLxP//Gz4F9Q/8B3VOlIcJCEzs9
	 kxEnDyFjdD705QqFE5YdTr8fnNbAJq58GPkX2HlLwYqUcx0VfVuSsJ6sEr3yYrqRfe+fT
	 cy8SBL9ZR5QNVZ07RsKr9fuhvxk3N/xWr2tZSgMX9FRQ+2WsG93yYJgZVgQu/1Vf3OHgf
	 1nkA7YQvchzzPXm2PIhbVRipG9nsn6lVbCaWnpodg8MNjyOsGZhKWooEg+0eaN7Lrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aJ8HUCbU;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF8E606A32F;
	Mon, 14 Dec 2026 14:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aJ8HUCbU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259519;
	bh=VwkhnGj0od+a0bcf7WjTmVZmiReq5bhciJY97KmbKSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aJ8HUCbUjOl5VGMr9uc5cpCYYdWwRlyehTs1+1rHtr/KdYhCu5wu9poCPlydTQ+cu
	 cNQrQWR0CCZEDLFCZanokEDa1Rwnd/2Ia/c+dvmZI6OKab4xxsqot5sG65asIr2TQC
	 i9MZYOT3EB1b76t8go0iLryJFftILzcatFd6hJzI6AhH+Y6CD/g4sF204yRxuiYWdM
	 BIVwFB9ttS+OKydOmkHyfArGNqIQSR6LTrybaHQsqHHXcrBI7PdzDnClPHPPSku6Nt
	 JrEpwBgsOesaN8RqzQbzOZHPm6kQY9vBkvqTGkHIUyRoTsQteXlAG5y3Bz7/By4oKi
	 5GB6QA1VPueLw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z30C8vzgNS;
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
Subject: [PATCH v16 44/58] sched/deadline: Record the start of the period
Date: Mon, 14 Dec 2026 09:44:55 -0500
Message-ID: <285236f9f88d69d6e9c56a3527f7c1b4b5d936bc.1797258820.git.mathieu.desnoyers@efficios.com>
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
index a44507880706..5b2a43d3b538 100644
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
@@ -4746,6 +4751,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 */
 	if (boosted) {
 		p->dl.deadline = 0;
+		p->dl.period_start = 0;
 		p->dl.runtime = 0;
 	}
 
@@ -5277,6 +5283,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_density		= 0;
 
 	dl_se->deadline			= 0;
+	dl_se->period_start		= 0;
 	dl_se->runtime			= 0;
 
 	dl_se->dl_throttled		= 0;
@@ -5304,6 +5311,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
  */
 static void dl_release_params(struct sched_dl_entity *dl_se)
 {
+	u64 period_start = dl_se->period_start;
 	u64 deadline = dl_se->deadline;
 	bool constrained = !dl_is_implicit(dl_se);
 
@@ -5316,8 +5324,11 @@ static void dl_release_params(struct sched_dl_entity *dl_se)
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

