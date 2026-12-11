Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=hU1luSwoKbfP4T1wv/hSItY3qJ9fd/I7c24b5Gt6img0FlX/Ll5+s9RY5nl2kOZsvapo
	 FxKbge5akim2bKriRQ3naI5CDnOeGsEbqLY3Pt6QVv2wIlewKWE3KNnii9vaRpCPvO7rB
	 CnBisfIKcnq9PJ3s4i1DgXT5NnRa0yNMhmbgj2EDjxMDiBKRqfv0WkjhHxWCQFgdtlB2h
	 uptVEj1FlAsEGaPrpcM6oiywd9FwGP61flhLmS9NxaLE69ak7ZQeChL8RX263na/2s0Dl
	 u+9gYsfbfJ4Igmk2nbf0IHM9cgXMRAZeuo8v3V9tUSXeqsf7UZrJFc1SYejnYjQqnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rUPeG99Xxd3KyhpyXz2IktqPAbhnNIcdE7/I7uX8U9I=;
	b=dl49fywMomBh5tS2+4bl02CBLBhhPq+vJQNUV1DM85EvpOHYaYkE8tk0SFpRT7I+e4/i
	 RWGFd1pgEQJS6O06JnQmGgSEvFEL0Z1QWsk5gwV3Or0wN+mlkl8XVwpro2lDKha975cKh
	 NSxtgOrTw1L1zO4qFG5Usegr7IORhoiPcX3ZMC0plBgZw17Mmfp4S0t19RlUGBlVbHZus
	 mHsPG2fGU/AuWmqylRTDQjvnfjYV/Auz329OW9ymWotv5ngSp78wIM10PTzn6hhOsJ1a3
	 PkxLp/KQFqKcB+KJ0vo3vNoWGTv7zJoSLF9hqybEtMWokqTo8s5ePLu3G2asfg/VJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PHLDGOSt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C86606A6A7;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C86606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PHLDGOSt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008617;
	bh=rUPeG99Xxd3KyhpyXz2IktqPAbhnNIcdE7/I7uX8U9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PHLDGOStUKCQI7VdlzJGPpq2jEf3hm7C0SAdtIQvQIKnwtkpPhOqr5xfpNqP4fxTj
	 vMuYh4qnuRo7PQBZ2GwBrm8HOd+pJgI8iC1vr8iE8wrI2ZAGgayjPXNQGw7kEDMB82
	 KruuHELxNCisFtovWKfRMnhEdazoZ4DLd2bJefCV47oP4DA/vJLuM5irOXPg+kKJ44
	 rdOOS/s8xL7lIGnWm5l/g040PHmxa3Lj/AugUSlRJjmcOsV3aqjm9bdmjxW5DaRT4S
	 DcOZbFQtG9StE5pI5nvZzbT8ccSTGdpVipGPnc38J8QCNriMFBY3vGlhannSkiNqWI
	 Y6QeXbDZvOclA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB11wfpzfFY;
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
Subject: [PATCH v15 07/58] sched/deadline: Admit a returning task without the bandwidth it holds
Date: Fri, 11 Dec 2026 12:02:42 -0500
Message-ID: <2229fde398821d1a5df078a3a02b126cc9edb113.1797008330.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE keeps its bandwidth in total_bw until
its 0-lag time. If it comes back before then, sched_dl_overflow()
removes that old bandwidth and adds the new one. But its admission
check passes 0 as the old bandwidth:

	if (dl_policy(policy) && !task_has_dl_policy(p) &&
	    !__dl_overflow(dl_b, cap, 0, new_bw)) {

So the new bandwidth must fit on top of the old one. The check for a
task that stays in the class does leave the old bandwidth out. When the
root domain has no room for both, sched_setattr() returns EBUSY to a
task that leaves and comes back with the same parameters.

Fix this by passing the old bandwidth to __dl_overflow() when the
inactive timer is active. This is the same condition as the one for
removing it.

The params_return_full case, which "selftests/sched: Test parameter
changes in deadline_bw_test" adds later in this series, tests this.

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b2b57db2eeb6..83817d707958 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3968,6 +3968,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	u64 period = attr->sched_period ?: attr->sched_deadline;
 	u64 runtime = attr->sched_runtime;
 	u64 new_bw = dl_policy(policy) ? to_ratio(period, runtime) : 0;
+	u64 old_bw;
 	int cpus, err = -1, cpu = task_cpu(p);
 	struct dl_bw *dl_b = dl_bw_of(cpu);
 	unsigned long cap;
@@ -3988,10 +3989,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	cpus = dl_bw_cpus(cpu);
 	cap = dl_bw_capacity(cpu);
 
+	/*
+	 * A task that comes back before its 0-lag time still holds the
+	 * bandwidth it left with. The new bandwidth replaces it, so leave
+	 * the old one out of the check, as for a task that stays in the
+	 * class.
+	 */
+	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
+
 	if (dl_policy(policy) && !task_has_dl_policy(p) &&
-	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
-		if (hrtimer_active(&p->dl.inactive_timer))
-			__dl_sub(dl_b, p->dl.dl_bw, cpus);
+	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
+		if (old_bw)
+			__dl_sub(dl_b, old_bw, cpus);
 		__dl_add(dl_b, new_bw, cpus);
 		err = 0;
 	} else if (dl_policy(policy) && task_has_dl_policy(p) &&
-- 
2.47.3

