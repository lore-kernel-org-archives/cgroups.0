Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259530;
	b=5gyFpzIk7qwY9pmapjQVYy07nQ7Mb4tEWYq4cfML+bL3wow/SIbUz+bO5chdv/l3idC0
	 BqIuXMJwpG7AO9kzZiJ3ztEXqrO1sNcltcTAkXZNHnbuoRYcdEB+wnvkdwwEuqwV7OdV/
	 WjefASsMwPK+mWt2gG/8oy+C+9Hfg7IPyeTFyq4V/n+lwtM4L9W1AkzGa50F+F3AsZSBj
	 CkGgnRh4u1YBfQ4vUuWkhz11insc1/kYWX/uHzBwx1mDmvlNMieKV5NJcGFC6Y00sPLhz
	 pW/RxkLrb7ih9VpMZnwlw/N1mOQRZBW3yJUi51fqUEII2lr4X4yjOTtoi8izLJhu4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259530;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oQBkMC5/A8nBIhJ1Hl6XlKeZRdT+nt2z3aAld9DAqo4=;
	b=r21KNGJVEVlgD2wutRz+ypnxsS8bVwjgxUniuzYjLE8+4WShej2EVkoZFlToOadz1IOF
	 NKzhUry3s0Iu+m1PQkosQN8nvv/k/itu6gCNyUlLs+ASdBBOKI9ViOjOZbN2K/F6//D63
	 DCJoyaEIUqdNMo9/uAZQ1sDo65cubZjqUP0rW/Pd0WjmFDcld0pZ8wk+a+wKBDxDosKqn
	 Hsdd5M1rMp8H5w6khaNIDLTphaU8jEn5rDzVX4+aBNaFc3AizqSEkpbQfkSbolgsjvXuu
	 j1ziUVE/f1zBT2E4SnkYKgrwFeiH/wFBZfW1U1d9DXtEMMBuJLLjEfG0yrti7DZijrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=dB82iyx8;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07520607212F;
	Mon, 14 Dec 2026 14:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07520607212F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=dB82iyx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259518;
	bh=oQBkMC5/A8nBIhJ1Hl6XlKeZRdT+nt2z3aAld9DAqo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dB82iyx8FoB/7vsxNlzoaFyuDzEO0wZQpBvXM2RbLDnHWPcQ9LSy8DvBKAhflYV4u
	 NhyVKQEpLI1NJn1nBl7qppoFYAGT83syhAYy6X7un5OcW/UdktVWy83wxJeBo49dpF
	 wAUGIFz4LQilTQBuFMZcvZbexBrWfKh4wSnCexZnx6aTFuIY9QGwcw+SPrCLLB2DoN
	 LKiR8V2LqGiWkHpnrOLgM/dHlnYODPCBv1UeZYL/elRKRlciDnM8cGrmqWpy8SECHd
	 82C396yACHHXdm1uxymakOTNstx8L2yJyM7qxGfcuneX+vwFQyDLlP2H+I0kiJ8mxA
	 /vwPpsON6vOCg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z262vczfZJ;
	Mon, 14 Dec 2026 09:45:18 -0500 (EST)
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
Subject: [PATCH v16 43/58] sched/deadline: Check the runtime of a task that comes back runnable
Date: Mon, 14 Dec 2026 09:44:54 -0500
Message-ID: <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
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

Commit a649f237db18 ("sched,dl: Fix sched class hopping CBS hole")
keeps the runtime and the deadline of a task that leaves
SCHED_DEADLINE. A task that comes back before its deadline goes on with
them. So leaving the class and coming back gives no new runtime.

But the task can come back with new parameters. If it is asleep, its
wakeup checks the runtime left against them, with dl_entity_overflow().
If it is runnable, enqueue_dl_entity() starts a new period only if the
deadline has passed. The runtime left is not checked.

So a task can come back with a smaller runtime, and still run on the
old one. Admission control counts only the new one. Juri Lelli found
this case. On v7.4-rc2, a task of 50ms every 100ms came back through
SCHED_OTHER with 10ms every 100ms. It ran 39ms of the next 100ms.

Fix this by applying the wakeup rule to a task that enters the class
runnable, with update_dl_entity(). It starts a new period, or reduces
the runtime of a constrained task, if the runtime left does not fit the
new parameters. The task gets no more than a wakeup would give it.

The return_running_new_params case, added to deadline_bw_test later in
this series, tests this. It fails on v7.4-rc2 and passes with this
patch. The return_asleep_new_params case tests the wakeup, and passes on
both.

Fixes: a649f237db18 ("sched,dl: Fix sched class hopping CBS hole")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/avHvPjz4dL0zNyGb@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index edaf12a86b51..a44507880706 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2943,6 +2943,14 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		update_dl_entity(dl_se);
 	} else if (flags & ENQUEUE_REPLENISH) {
 		replenish_dl_entity(dl_se);
+	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
+		/*
+		 * The task enters the class runnable. It may come back before
+		 * its deadline, with the runtime left from older parameters.
+		 * Check that runtime against the new parameters, as a wakeup
+		 * does.
+		 */
+		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
 		   !is_dl_boosted(dl_se) &&
 		   dl_time_before(dl_se->deadline, rq_clock(rq_of_dl_se(dl_se)))) {
-- 
2.47.3

