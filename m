Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=u1u/zWiDBKVfHm2jLKGiCUNU42dOjtehuJ7MU6FXzdHr/+OaIzKN+920zR++ox2FYibp
	 4tpqSnqLFwYUo578Ms0p5H3afT57yEcGBvpSIhW15F7gYLcJrRJeZs8A29KpRmCkcfcWh
	 Pj/eiSVJeAvl4d57ekqqJQiKl5ZbPNUJ8AHGqvJa9nTnTcXbN4LpxE2H2Gw0CpH2fLjn5
	 9SryjYoFCMT6/ynM6pMI/FdDNA7E1MjXaNn6x7HdwoF5OXBpVD1YO9MOikwGS78Q9TPPa
	 GGkk+ehUWvMlQndYjc870Qtz97R5TmEycNci1yc+LyQjNnyBotGmy8RdhSHHLsJyisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7HIxoBX6pkNBar4bPTQlGJ2P3PCewL6N2LgTjw8Cvjo=;
	b=3tLAVIO06Hu2/vT70q5FyHZy0FqAAOH4b0UNTOXh5r7UGw3ONvThVnNMn3/jMNu3xNsE
	 U7QQlmfzpe6UJPwOyG8O0uEEuwM43T1vI0g++7ZWFV/M1GpSLYFo6Bq0j9wgFMuMTbgvd
	 qTi+sDcnrMwe4WNrqgGEwyBjOdedclBaxrT3i4MImukco4bGZTqH80umoSA40PaX2BYqt
	 nHyJ7oO4H8Vv8Yh9GL8P6OWOSVx1V8HK6dyFgd42q61LKvcaNaiRlGxcLd0cQKoXGNBMa
	 LFttyXAZWLDwViKyEc6kmjSjywD18UkdEIVIalUNqAIeTeh84hZ85FIt7gQLZFkdANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EiAymSc5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87DE606A6A6;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87DE606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EiAymSc5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008617;
	bh=7HIxoBX6pkNBar4bPTQlGJ2P3PCewL6N2LgTjw8Cvjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EiAymSc5xN0zEO4f9xa9J6qBk1oRazO7EsAU2xVbXs5blVi5fwyOtFjjFP1JndFSd
	 DUTIZ65zmrY9Dc4SszCYAeCNYtzYyKdZMKHNkjAr76qIDnN8AgDdvN9AbiXKvehDRb
	 1VpnpNOCu8oCU4RW9NWJsVAIQzwcsp0lN4iHyAUfyz6fWnEpYvb3s86qi4oQVbQIgc
	 u8OLBsXX9trUMVI3CowRiumoz+puVIlNpQ27BrWuog0eHcU746DUmyfxr6x16V65K7
	 UaDTpLOXkHIAKNdYprrPQstdqgW5biHLO9aA4I+xBlcLRmyJv1az3/3n43KDyN98dS
	 QZr1OYjkveZ4w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB13W4QzfFZ;
	Fri, 11 Dec 2026 12:03:37 -0500 (EST)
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
Subject: [PATCH v15 08/58] sched/deadline: Leave an active task alone in the inactive timer
Date: Fri, 11 Dec 2026 12:02:43 -0500
Message-ID: <bdebfb5e734881488064e6a31f31fb035b8401ac.1797008330.git.mathieu.desnoyers@efficios.com>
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

inactive_task_timer() runs at the 0-lag time of a deadline task that
blocked. A wakeup cannot cancel the timer once its handler runs. So
task_contending() clears dl_non_contending. The comment there says that
the handler then sees the flag clear, and leaves the active utilization
alone.

But the handler first checks whether the task left the class or is
dying. It checks dl_non_contending after that. For a dying task, this
first branch releases total_bw and clears the parameters, even if the
task woke up in between. switched_to_dl() cannot cancel a running
handler either, so a task that comes back into the class and then dies
takes the same branch.

T is a SCHED_DEADLINE task on CPU 1. It blocked before its 0-lag time,
so dl_non_contending is set and its inactive timer is armed. The timer
fires on CPU 0. CPU 0 is then delayed, for example by a preempted vCPU,
and gets the rq lock of T only after T has exited:

  CPU 0                            CPU 1
  inactive_task_timer() runs
    task_rq_lock(T) waits
                                   T wakes up
                                     task_contending():
                                       dl_non_contending = 0
                                       cannot cancel the timer
                                   T exits
                                     do_task_dead():
                                       T->__state = TASK_DEAD
    gets the lock
    T is TASK_DEAD:
      releases total_bw
      __dl_clear_params()
                                     __schedule()
                                       dequeue_task_dl(T)
                                         task_non_contending():
                                           dl_runtime == 0, returns

The last dequeue of T then leaves its bandwidth in running_bw and in
this_bw of CPU 1. schedutil reads running_bw, so CPU 1 would keep a
raised minimum frequency. GRUB would also reclaim less runtime there.

Fix this by leaving the task alone when it is in the class and
dl_non_contending is clear. Its last dequeue then removes its
bandwidth, as for any task that dies.

The Sashiko AI review of this series found this case by reading. It was
not reproduced.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 83817d707958..c698afb57ea5 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2327,6 +2327,14 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 	if (dl_server(dl_se))
 		goto no_task;
 
+	/*
+	 * The task woke up, or came back into the class, while this handler
+	 * waited for the rq lock. Leave it alone, even if it is dying: its
+	 * last dequeue needs its parameters to remove its bandwidth.
+	 */
+	if (dl_task(p) && !dl_se->dl_non_contending)
+		goto unlock;
+
 	if (!dl_task(p) || READ_ONCE(p->__state) == TASK_DEAD) {
 		struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
 
-- 
2.47.3

