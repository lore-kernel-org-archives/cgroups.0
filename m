Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259531;
	b=nsuK8yS3qY0kBf+YMU6EtTIVYEty4beS/9HJgEUTlMTIOoD9ONpDqXGnNvVpfLQn0sKB
	 0ITFyzIREOxUuiY3nj4DS61iItJuReXJShjokTl/EOVVfUHbVdCkC9RB5OoV0Ro1N5QVK
	 TW40ksTwWKWADvpBV0BWwiuLs9ecOQeRWbGB/aq3MXrGKhKpgnmodb776BQ4oyspVIl1s
	 qn8zxTkNItz5r/Jj3Ll9zVXraF7QkCQSngRHpfDt1iFyIy+faCcWrAutAmogvBXfB9utS
	 /mNN8iZ9bA+IEgPuVz4LJzYUQ6CYLQRShiZ32Q35PJWNN/YGI9qnUwK8/T/k2DhtPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOJ7tter08B6SZMc1O93KeF08as+wLkrnpRTKW6uofQ=;
	b=rM/sFY7G2YQFdXxoqLUp6/+NxQbaNV+D1b2DWD/FQnqaR9/JPMfdp1I21FXDBVw+AWcf
	 R+4BH18DFDK4xhJmn4sYFUE+b4MAyVMZjNQZwpe4zOLysu2WAG/KmR4UOc6k9NL5rS2KL
	 CoN/urpup/9RWVaxK/QIrCXlxfUE4gQ+fwhdzgFNsqOjaVU2b2nTx5waO5O8MgFc0Teyc
	 E+46JYXjuwfeLjyF1I9KKB+GIyreaj09f89qVVj6srjAQWqXMU+GZDzW8JfyQu7NLcgki
	 b6q5AqN3cgZiTEPnXu3GHcL3t5keDXq3IsBeX1ipEr0XQIQPbP7s5WhfzF8BZGdDW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=eZIUZ4E+;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CFB60A2630;
	Mon, 14 Dec 2026 14:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CFB60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=eZIUZ4E+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259519;
	bh=NOJ7tter08B6SZMc1O93KeF08as+wLkrnpRTKW6uofQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eZIUZ4E+/h+dgG2G6Owmf1pRliHRZCy9GFXNFp8PtwByAVv1S8F5PGdLAZ8wgisWd
	 op/tUsp0r+X1SSbWet9KLbfEpWhw1C9BWSszIFz70BJ2NU30TxQSsdIiEMUMgShpyb
	 WHAYSSFFuSjvJvD6sK4Nv/PF0gHzuYycCmYyOMJHCQkDnSdqdlAmxJuFVwvyGvLC/q
	 N91qhnIwmEEI8Se2S0eltULPTKImzYqVrnx4jYVJljaP8H4OlGn92Nqx8Ilai/N/CV
	 GhiO2rwgpRzvtw283OmZuxirW9apBjbz3XwUW8sdEptjI2xqiohe8RZV1ta0tyQSvJ
	 CW/F5Uqxf2cBw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z32hZlzgNV;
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
Subject: [PATCH v16 46/58] sched/deadline: Add a flag to check the runtime at the next enqueue
Date: Mon, 14 Dec 2026 09:44:57 -0500
Message-ID: <80b5de0dc3adf587e78d4deaac3c3adec76dc7d7.1797258820.git.mathieu.desnoyers@efficios.com>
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
change of parameters" applies new parameters to the period in progress
at sched_setattr(). It leaves three kinds of task as they are:
- A task with no period in progress: it is new to the class, or it
  left the class and its old parameters were cleared.
- A boosted task, which runs on the reservation of its donor.
- A task that comes back to the class with the same parameters, before
  its 0-lag time. It still has its old runtime and deadline.

The runtime left and the deadline of these tasks were set before the
change. They need the check that a wakeup does in update_dl_entity().
A wakeup does that check, and so does an enqueue that brings the task
into the class. A requeue inside the class does not, such as the one
of sched_setattr() or of a deboost.

So add the flag dl_new_params. The next enqueue of a task that is not
boosted checks its runtime left and clears the flag. For a queued
task, this is the requeue of sched_setattr() itself. A throttled task
keeps the flag, and its replenishment checks its runtime left. A
boosted task keeps the flag until its first enqueue after the deboost.

The flag comes in its own patch, so that the later patch is smaller to
review. Nothing sets the flag yet: no functional change.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h   |  6 ++++++
 kernel/sched/deadline.c | 32 ++++++++++++++++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 8d42b125a5ba..1ca809cb40d6 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -711,6 +711,11 @@ struct sched_dl_entity {
 	 * @dl_bw_oncpu tells if the this_bw of a runqueue counts the task's
 	 * @dl_bw: add_rq_bw() and sub_rq_bw() set and clear it, under that
 	 * runqueue's lock. Not for servers, which keep @dl_bw_attached.
+	 *
+	 * @dl_new_params tells that the runtime left still needs the check
+	 * that a wakeup does, after sched_setattr(). The next enqueue does
+	 * that check, or the replenishment of a throttled task. It stays
+	 * set while the task is boosted.
 	 */
 	unsigned int			dl_throttled      : 1;
 	unsigned int			dl_yielded        : 1;
@@ -724,6 +729,7 @@ struct sched_dl_entity {
 	unsigned int			dl_defer_idle     : 1;
 	unsigned int			dl_bw_attached    : 1;
 	unsigned int			dl_bw_oncpu       : 1;
+	unsigned int			dl_new_params     : 1;
 
 	/*
 	 * Bandwidth enforcement timer. Each -deadline task has its
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index fa89bb2c81df..55bc42a16edf 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2899,8 +2899,9 @@ static void __dequeue_dl_entity(struct sched_dl_entity *dl_se)
 static void
 enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 {
-	WARN_ON_ONCE(on_dl_rq(dl_se));
+	bool new_params = dl_se->dl_new_params;
 
+	WARN_ON_ONCE(on_dl_rq(dl_se));
 	update_stats_enqueue_dl(dl_rq_of_se(dl_se), dl_se, flags);
 
 	/*
@@ -2938,6 +2939,15 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		return;
 	}
 
+	/*
+	 * Clear the flag: the code below checks the runtime left, as a
+	 * wakeup does. A throttled task keeps the flag until its
+	 * replenishment. A boosted task runs on its donor's reservation:
+	 * keep the flag for its first enqueue after the deboost.
+	 */
+	if (!is_dl_boosted(dl_se))
+		dl_se->dl_new_params = 0;
+
 	/*
 	 * If this is a wakeup or a new instance, the scheduling
 	 * parameters of the task might need updating. Otherwise,
@@ -2948,12 +2958,21 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		update_dl_entity(dl_se);
 	} else if (flags & ENQUEUE_REPLENISH) {
 		replenish_dl_entity(dl_se);
-	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
 		/*
-		 * The task enters the class runnable. It may come back before
-		 * its deadline, with the runtime left from older parameters.
-		 * Check that runtime against the new parameters, as a wakeup
-		 * does.
+		 * The replenishment starts the next period at the start of
+		 * the last one, plus the new dl_period. After a change to a
+		 * shorter period, that start can be in the past. The task
+		 * would then get a full runtime with a deadline close to
+		 * now. Check the runtime left, as a wakeup does.
+		 */
+		if (new_params && !is_dl_boosted(dl_se))
+			update_dl_entity(dl_se);
+	} else if (((flags & ENQUEUE_CLASS) || new_params) &&
+		   !is_dl_boosted(dl_se)) {
+		/*
+		 * The task enters the class while it is runnable, or it has
+		 * dl_new_params set. Its runtime left may come from older
+		 * parameters. Check it as a wakeup does.
 		 */
 		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
@@ -5312,6 +5331,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_defer_running		= 0;
 	dl_se->dl_defer_armed		= 0;
 	dl_se->dl_bw_oncpu		= 0;
+	dl_se->dl_new_params		= 0;
 }
 
 /*
-- 
2.47.3

