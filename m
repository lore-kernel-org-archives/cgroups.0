Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008624;
	b=MzsQMZkLbkNuJ/Boxn1nSi5NyBuoZsR8SNNlLAj7C4pJkR7O1MuROtiXdhk+OE9YkmSN
	 6Rl+1V0qrU+N5CMuscKcaxwbIUmo7SItP3FpCnUUVD0WGlpmLxlxltdXreCGAWyPTPDBc
	 r1rQN2tLGcE0ca1lwHLQB+3wmLYkZmJaadkuIstM4cwJUBfad/dMuIVSYymfNEOgHKJNy
	 nWvguXyxCqZl4XxHVM8E5mQVagN6cyVFlJVGj0jYG8stw3q+dr9KxKaswmHMfyVWM+hvH
	 e9dxs2f37zA8tu8LM9Wi/fknaoMrHkiV/0mFmn1RIkiuX+yEGLbkHGSz3VlIlZ1aHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008624;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GkfGBj9BlRoDC6GhIaIwJyEy+RlB1rXfc8Qucd17FiE=;
	b=XPwFLz6Khe0j7+aSGrzQcBGNa7bGwq9lbE0T2DzrdmXY3t5bHf4Q6ICoY5BxC78f0/PX
	 TxSrKzcqOFxlL4rkqZ84SY7bGDnVoBtYNyJ72hyZkJIY8nauLmpcxX822Rk/pHOaFglKV
	 aRjUurnqH1f7oDMc1PGK1Xp+T87xoyA6vrXWx4Hq+0/KVKbRrQseZWyx8uWY+Y6kgRk7n
	 HSxXtZpdYtP3ZIG3kxy7OG0CpPmdbje0hKDXPg/f0YVYxy264kezDv5GRi0ErcyB8QSSR
	 M89DaMu5HZJUOm+cD9NIv8o7ElgPyTjenJfHMHjUv5FRTT7lQ39hGwJ3CcRmi9VRn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=uG1RPBE3;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B489606A690;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B489606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=uG1RPBE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008616;
	bh=GkfGBj9BlRoDC6GhIaIwJyEy+RlB1rXfc8Qucd17FiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uG1RPBE3pM5COTbvc7LYGi31BWGOsbQFdzHXepEZNNsz/iRu5FuXZufVIyMrYJwXN
	 ljFMwnzAoGc00JpesbMuhaxxbtWVSmBLa1EyBUqVoKFbtN13Df6JlXA3ofdus8Lg0r
	 JfsR7z33i8G6O6f9oilDLKJ73nLe+fUY0A3gm/qV2JDdxh7DDFX/3Ud3Hnbwv6UJLa
	 YkEPmmIafYtkdsNuLByvm5fCD92F9OyyzDEU6h7gJg9XdYGtHhvdjLVAOEcEZi6WBZ
	 zodGTcP0JvKkxiHqgBh3Ltzs8sv26Lqtoi784R1qQlhAQWXztZDNoDErl+G71dHAlx
	 48yy9nQs8S9Tw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB04CQjzdRD;
	Fri, 11 Dec 2026 12:03:36 -0500 (EST)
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
Subject: [PATCH v15 04/58] sched/deadline: Do not truncate a bandwidth to 32 bits in __dl_add/sub()
Date: Fri, 11 Dec 2026 12:02:39 -0500
Message-ID: <a439a218f0737125f53a94e746a9c92a0675ca57.1797008330.git.mathieu.desnoyers@efficios.com>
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

__dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
of the active CPUs of the root domain. They cast the bandwidth to s32
before the division. Commit daec57983670 ("sched/deadline: Reclaim
bandwidth not used by dl tasks") added the cast for the bandwidth of
one task. That is at most 1 << 20, the bandwidth of one CPU, so it
fits.

Commit 2ef269ef1ac0 ("cgroup/cpuset: Free DL BW in case can_attach()
fails") changed that. Since then, cpuset_can_attach() reserves the sum
of the bandwidths of the deadline tasks it moves to another root
domain. From the bandwidth of 2048 CPUs (2^31) up, the cast makes this
sum negative, or too small by a multiple of 2^32. The extra_bw of each
CPU then moves the wrong way, or by too little, until the next rebuild
of the root domain. Tasks with SCHED_FLAG_RECLAIM use extra_bw.
Reclaiming tasks then run beyond the free bandwidth, and other deadline
tasks on these CPUs can miss deadlines. Or they get less runtime than
is free.

This needs a second root domain: a cpuset partition, a cgroup v1 cpuset
with sched_load_balance off, or isolcpus=domain. It also needs one
write, to cgroup.procs for example, which moves a total bandwidth of
2048 CPUs or more. With admission control on, the destination must
have room for the sum. That takes at least 4096 CPUs, half of them for
the sources. With admission control off (sched_rt_runtime_us = -1),
two CPUs are enough.

The Sashiko AI review found this by reading. No test covers it.

Fix this by dividing on 64 bits, with div_u64().

Fixes: 2ef269ef1ac0 ("cgroup/cpuset: Free DL BW in case can_attach() fails")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 67dd22e5061b..14927ddb0e28 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -191,7 +191,7 @@ void __dl_sub(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
 {
 	dl_b->total_bw -= tsk_bw;
 	if (cpus)
-		__dl_update(dl_b, (s32)tsk_bw / cpus);
+		__dl_update(dl_b, div_u64(tsk_bw, cpus));
 }
 
 static inline
@@ -199,7 +199,7 @@ void __dl_add(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
 {
 	dl_b->total_bw += tsk_bw;
 	if (cpus)
-		__dl_update(dl_b, -((s32)tsk_bw / cpus));
+		__dl_update(dl_b, -(s64)div_u64(tsk_bw, cpus));
 }
 
 static inline bool
-- 
2.47.3

