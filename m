Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613426;
	b=yPP4sgps/LsONKX+I7xRLbUgcKuCeRY0211QMZmv6vBrYLkRT8P+pFMN8X+7NPiT9HZX
	 PLxaeJKN6lemLp7apwPj2+y3wrh2nRMjHHoyWmOGaRPFma2xwartjvVIXYlLdjBPfnrTa
	 yJ27h5ZteyIwiqWTGHG7LyadRW5f2QZiWNIEpsHkTP6NgH+/r9k8EJ2v7+XCo8C+PK0ZX
	 pWvNizEZbkDfllzr+AdrdWGInqCveusHgW8UjQSZN4VrpGCJ2IWIvOMDCr2zTeIuL6IjV
	 qRuDEWPyUU3W9HBCzbBl3P3G8CiP5iiACSwzqKH502Lz6002roleEIlQj3YaQ61qQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NdXrlFx7FhT2qfYv9eTZ3xZNJm4DsRVjZIkktnEuGVU=;
	b=UmWE++2Xu38DyLtOEF2P9oJLyRlv1OiPNHs4xLJb7ZzZ32TyIi5ZFjqX1QLvMWcSBDgz
	 AZkfmZzELBJKvD94w/dHaZCHbgmIUjWnA6g/Kx87GJxYtz4Tup4cRrX/+q0jwNGI184P3
	 +1dzzdxe+fsjNmxqpoeH8ufWz+jBCviqFejMd1sR6m2yWx1sOokUd8xACc1vuIiNaNFnW
	 Vw4FQXUNyYNavG9a5jRtAN+8utHD9rFTQ0iYEJch+wS82viXE8+uoUWmdb+1yG+uOsDvW
	 pNVWr3M/HxKOX482Zf1FHTVmL6x6P0dWry0P5HwiCF7pb2tMIDzfDcUOPiuhd7Xp37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WmUh5da8;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3CB606A6AA;
	Fri, 18 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A3CB606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WmUh5da8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613424;
	bh=NdXrlFx7FhT2qfYv9eTZ3xZNJm4DsRVjZIkktnEuGVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WmUh5da8Hjt3gjTL0uR4+Yq5I/6zzJZOo+98UYrIU9pDW2bZI6cLbGrGGqJv8fsiT
	 U29PJmxPlCO0qgMV0AvMBs221Rxket5ukmIHmjAutwC2sXbaZtYMDS15Dvt2HIS/Tc
	 CTZsum/4Wi9ndvYNksw19zhAAzwk9nvIneGFUW1vai8yRMNP9pEvr/OoCjaohS/nd2
	 NZN09LjIDyVdvPEIX7OTlVx0Pr0J9jMa5abOjILSl1vzkMZ7B6KHTkFYpXaEXtBdCJ
	 XfYKuBPOXL0sgiiEzS72zFG0ntoyUmqF3H7Em7Pvfmo+gH5sHy/i+HVyXlgo3ltq4h
	 Hk8wdhLIFd5zQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv6h5QzjFB;
	Fri, 18 Dec 2026 12:03:43 -0500 (EST)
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
Subject: Re: [PATCH v1 17/17] selftests/sched: Test that an offline CPU stays out of cpudl
Date: Fri, 18 Dec 2026 12:03:40 -0500
Message-ID: <20261218170341.1008468-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278154@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <9ff2acca6a37e252035ccd8421e0439745fbe821.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278154@kernel.org>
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

> Should hotplug_dl_isolated() return KSFT_SKIP instead of KSFT_FAIL
> when rr_on() fails with -EPERM under CONFIG_RT_GROUP_SCHED?

Yes, by reading. The hotplug cases run in the cgroup that the test was
started in. With RT group scheduling, a task group with no RT runtime
refuses SCHED_RR with EPERM. SCHED_DEADLINE has no such check. So the
check before any hotplug, which uses a deadline task, passes. The case
then fails in its first round, when the spinner of hotplug_starved()
is refused SCHED_RR. server_client() already turns this EPERM into a
skip.

A suggestion, on top of this patch:

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index d1fa05e34c22..6e193604e5a8 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -5457,7 +5457,9 @@ static void *fair_spinner(void *arg)
 /*
  * Starve the fair tasks of hp_cpu with a SCHED_RR spinner for longer
  * than the zero-laxity time of its fair server, so that the server is
- * queued, then take hp_cpu offline and back online. Return 0, or -1.
+ * queued, then take hp_cpu offline and back online. Return 0, -1 on an
+ * error, or -2 if SCHED_RR is refused with EPERM. With RT group
+ * scheduling, a cgroup with no RT runtime refuses it.
  *
  * The spinner still runs during the offline, which waits for an RCU
  * grace period first. On PREEMPT_RT that needs the rcuc kthread of
@@ -5475,11 +5477,15 @@ static int hotplug_starved(void)
 	if (!pid) {
 		pthread_t t;
 
-		if (pthread_create(&t, NULL, fair_spinner, NULL) ||
-		    rr_on(hp_cpu, 1)) {
+		if (pthread_create(&t, NULL, fair_spinner, NULL)) {
 			st[6] = -1;
 			_exit(KSFT_FAIL);
 		}
+		err = rr_on(hp_cpu, 1);
+		if (err) {
+			st[6] = err == -EPERM ? -2 : -1;
+			_exit(KSFT_FAIL);
+		}
 		st[6] = 1;
 		while (1)
 			;
@@ -5502,6 +5508,8 @@ static int hotplug_starved(void)
 			ksft_print_msg("CPU %d cannot come back online: %s\n", hp_cpu,
 				       strerror(-err));
 	}
+	if (st[6] == -2)
+		return -2;
 	return err ? -1 : 0;
 }
 
@@ -5643,7 +5651,13 @@ static int hotplug_dl_isolated(void)
 		return cpu < 0 ? KSFT_FAIL : KSFT_SKIP;
 	}
 	for (round = 0; round < 3; round++) {
-		if (hotplug_starved())
+		int err = hotplug_starved();
+
+		if (err == -2) {
+			ksft_print_msg("SCHED_RR refused: no RT runtime in this cgroup\n");
+			return KSFT_SKIP;
+		}
+		if (err)
 			return KSFT_FAIL;
 		cpu = dl_wake_cpu();
 		if (cpu != dl_iso) {

Thanks,

Mathieu
