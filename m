Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008634;
	b=swuQTAN5c+nF6DrB+CI18aYsXmtoVIprzMFo27UpkGwV7+2DszWNsDnM7wp84vT3TmdT
	 EhpDCoLEMr8nHrAN0hTTmuKIq/cy7HKRd0924M6YIignORqPhMmVBvVxXdsVDVhk5n20e
	 JV1+f+LKy9psTQgla2is/PHbi50Dloz+E2qxYMx3pL8gkuiBe1cqPKEb/ILV/aEDZa9Oj
	 dy/7snL2xfv81Qw3KtPNYNJVYasQhF+xhanN6AD9y5WXTJy7Ff3teAetn+k0px1mr1913
	 NnFdpnVbQi+6CobJo5zQ2pA8uh7QYFSShWl7aIxZKA28CvkRoziRRgTr8pXsfvB0XOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gd63gHYBfU9OKeNO8PzcGDT7pK983nJ7uNq8fE99K3M=;
	b=37yc+H15noRUVsVv/GQIVdqtzUqzeoYteccD0vSBYLX2KhSRv5cRJITH9yGzA97f7wDa
	 yDEve+sRqn2dTz87vtm9PbPxo2mHwA/rgzjVoiTusoq2oDFJD2Dj4GMR87yLNZ+eloYys
	 bqV7VP+b+u9c2tQsLXCl8bBFKu0l4qZWmqOi+iRLNFQqQSKmow0egYxx6J3TLHahLnQvV
	 /aeYUsvjOx/PpXtjHu5w/8s1bIaZ/3xNfhQ/rvh6wq3vrPZCiPrNNk25z2YtAS2soMz6B
	 fwKf3R0r/lKktd3ztG9vjl3UFHe92HPGztTj08ThlyA0AsZV1vWkTGE9/J8znL7arQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xf9hkxjU;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8905606D4B6;
	Fri, 11 Dec 2026 17:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8905606D4B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xf9hkxjU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008624;
	bh=Gd63gHYBfU9OKeNO8PzcGDT7pK983nJ7uNq8fE99K3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=xf9hkxjUbVkXPcET+aR98fOgg3mf8dYmTM9WO0cr0Tq1pwvHtEszV4IYXacd5MuCO
	 S3Fmxsq8zVOuVWip54LqL1EGGTgUx9QAdmxsxs+K3OY2Koz+BwCTiZiXco/EhosM66
	 KfN69qgZai7DTxU7HlDPB3DoVRlQ+RYllVhYyABOsq2Vc4Ie9vXVSeYwc1Zy5OsU+n
	 Ur1qYqsS+jAcyEiz6YSaRxpJMzMbdgU/KypqHEtBQkVW+PzAtWxDavdXMMXGmbyBk1
	 0l0xarOFZEshRNR4OWgD+wv9UV8jJfpUjzza0xZSN8HQqC9PFYEq9UTHz8nsUQkurU
	 uZNtEZryZnlBw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB83svyzfLP;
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
Subject: [PATCH v15 43/58] sched/deadline: Check the runtime of a task that comes back runnable
Date: Fri, 11 Dec 2026 12:03:18 -0500
Message-ID: <e6088c93719acc3a1f5c2e8f83f0c900c9fc4393.1797008330.git.mathieu.desnoyers@efficios.com>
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
index 223cf305437b..b4c876290ca5 100644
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

