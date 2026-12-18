Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608908;
	b=dmF7WN9k0cFzCFh6SqyBVCpxCkqcIDRW/v/xM4akNWp60L2VXVAQ989AvgpvSiG13v/4
	 eUix7R4UT9qlNygeduUakeUqlS27FneEUXw/LKbPoNfoSLCiJmGaGdEYZOVW/tDJF5osW
	 KnYnKo4G4L841h8IZUvBfHfRw49oIzkJxHgPi2eLRjroGTxQNpeHHSddm1senIdjt83wh
	 csgHN6WhmpZCalq7h1S67P15boxPrYvEeL5eMke5tXKmfP2jguEMRhlpbMIJdkIq6JQd8
	 cPiwaucz0Nx5eWix+0cDXu9J0W7+vB3+MvVWjGcj9FPXpNnXabqRmcapra4aP3Oly7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608908;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6nHvL45JvjX13OI7Xb8zavgXY8HLwjpzwqTJBe/LOnE=;
	b=OGykkWEPsCNMtV4yMmTKhs27U1XOHc+3rOa8xgZhdgL25dcgblVhi+sRUaHNQjY536lB
	 S25moB6N8MA2MsuKTdjWjw1BKldE/xgRIUz8qS2XJEueTvLfI2h16Kdgna5zm/fnx+pj+
	 H8tRRTYX5KVcMFe5MCkZ5lVJnMSAShM5beIIp3yz+A1DphYtXytaBULQdJ4P/irId6/dX
	 unbIeUQmy0fmQw9JfM06H+K776vooSfAO4t8zOEbIztFED2Hnu2t0ly1KuOeabkCwyFQZ
	 Qurhy8nIIYe1BjI4k7/UDimMawsC1koX175ni9vO68iBWbaVoHu47pPfLE4ARoA4/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vWqcKMvm;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8B7606A69C;
	Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8B7606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vWqcKMvm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608902;
	bh=6nHvL45JvjX13OI7Xb8zavgXY8HLwjpzwqTJBe/LOnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vWqcKMvmkS82FSvVciwKHhLcYzRgd7V1z+wxr5/v/+IPBSaZer0OH1RjlyUjUHV3o
	 5MQRtn4TlUUHEqY/KOMewKD23w6aory9xpKdY1TAGw1LAO79Yl/ldUYcLlaoyhA4wm
	 HpQDNLX15CannJSHtQVRp4gEzbofN2V+k9WMM01woWi+V9saJaaQYdGYVAx1Rcr8yV
	 2WFsBbXj+GRmZIfAkWjuJce8y2wPSW3/acgfQEr3Ncjt1Fpp12VrrQlwUSOfYgDoHO
	 pmD35v+X5Rl4G6g1kI+gzqq/mXBh94r9Tt99Sn0pkk/QwAASaYIohgyROF7/+FarB8
	 WGvMSQqCaNV7Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x6t1CzhH8;
	Fri, 18 Dec 2026 10:48:21 -0500 (EST)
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
Subject: [PATCH v1 13/17] sched/deadline: Cap the runtime left of a constrained task at dl_runtime
Date: Fri, 18 Dec 2026 10:48:14 -0500
Message-ID: <7aea466d166320bfb6bc37750d918cd1133d2836.1797608828.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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

After sched_setattr() shortens the dl_deadline of a constrained
SCHED_DEADLINE task, its next wakeup can leave it more runtime than its
new dl_runtime.

sched_setattr() keeps the runtime and the absolute deadline of the
task: the new parameters take effect at the next period. At the next
wakeup, update_dl_entity() checks the runtime left against the new
parameters. For a constrained task, that check uses the density,
dl_runtime / dl_deadline:
- Commit 2317d5f1c349 ("sched/deadline: Use deadline instead of period
  when calculating overflow") made dl_entity_overflow() compare with
  it: "We care about if the runtime can make its deadline, not its
  period."
- Commit 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule for
  suspending constrained dl tasks") cut the runtime of a constrained
  task that overflows to density * laxity.

Both bound the runtime by dl_runtime only while the deadline is at
most dl_deadline ahead. After a change to a shorter dl_deadline, the
old deadline can be farther ahead. The check then keeps more runtime
than the new dl_runtime, or computes more.

For example, take a task of 50ms every 100ms, with 49ms left and its
deadline 99ms ahead. Changed to 8ms in 20ms every 100ms, it would wake
with 0.4 * 99ms = 39.6ms. Admission control already counts the new,
smaller bandwidth. So other deadline tasks could miss their deadlines.

An implicit task is not affected. Its check compares with its
bandwidth, which keeps it within its reservation for any deadline.

Fix this by keeping no more than dl_runtime before the check, for a
constrained task. A boosted task runs on the parameters of its donor,
and is left alone. The runtime left is signed and can be negative, so
compare it as signed.

The wake_constrained_new_params case, added to deadline_bw_test at the
end of this series, tests this with a sleeping task. It fails without
this patch, and passes with it.

The Sashiko AI review found this.

Fixes: 2317d5f1c349 ("sched/deadline: Use deadline instead of period when calculating overflow")
Fixes: 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule for suspending constrained dl tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 42d9cacf7401..673d62daf727 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1146,6 +1146,22 @@ static void update_dl_entity(struct sched_dl_entity *dl_se)
 {
 	struct rq *rq = rq_of_dl_se(dl_se);
 
+	/*
+	 * Cap the runtime of a constrained task at dl_runtime before the
+	 * checks below. They let it keep up to its density times the time
+	 * left to its deadline. After a change to a shorter dl_deadline, the
+	 * deadline can be more than dl_deadline ahead, and that allows more
+	 * than dl_runtime.
+	 *
+	 * An implicit task is checked against its bandwidth, which keeps it
+	 * within its reservation for any deadline.
+	 *
+	 * A boosted task runs on the parameters of its donor.
+	 */
+	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
+	    dl_se->runtime > (s64)dl_se->dl_runtime)
+		dl_se->runtime = dl_se->dl_runtime;
+
 	if (dl_time_before(dl_se->deadline, rq_clock(rq)) ||
 	    dl_entity_overflow(dl_se, rq_clock(rq))) {
 
-- 
2.47.3

