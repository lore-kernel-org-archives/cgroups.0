Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259515;
	b=vydK8tN035DqfE/U2HnG+m5DIHvk0NY4fVj2and83u+uKQBxpyxFD4o7EbaWoFE1E2sf
	 Jq4maENX5Bhjf7PMHUUlb0vUcjOiv7rMQzuvGrl7hes7g3KoqiVSaKLByzHSaC6r/laVV
	 DsmeAOQws6vQHTFa7Xwo66GaT4qq+o/o/gQ/8Sz37aEBxyelbTQQD704p9XGtWalMplns
	 AbFQGWj0qmFK6V+xHMFFZH2MNbAlKBDocSz0KrdH7FQU43j9f9AygpNZN2F2Q2OFNdms0
	 WXULOhaGZGUDfnRVNwdOS9G1vf8w43f7MIcZBDQ+ul19n2Lxz9EX18/3Y6d0t7PMe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3gfrB3kelQvmHpt3Aez/aV6pI23RpFmOKqnw9unUoE4=;
	b=cvIhf6jU94KSbXRKmVtSXsiH0WHqt+Q/bVUGq4+hmZvP0WDIV641P/6649ysxWfxT+Bt
	 o9MlNUh4dlvIk0JmFsCeNh7454QoJAvv8DWlq9y75AjdxheadZkjMF66uHbfV0VMIrbYc
	 +CzAi2jF/u7NOOD41K1vZgHqM28cnmR5jOSFU/p2PiwSU8t36ZsoRm/PxG+sds2GCd6Mg
	 3uX+i4sxdNRQOr+6i7aG8vt3JTsC4wlWNffNtf5Wi+S694750LriJLqkMWmsTMaCsP2wH
	 kubOhMdHdFJbF2qUD72wvmpxhfF7/6GbYrcTqdCgjW7C1s9RkXYH+AV3TgSNzJlIDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bIWzSuNt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6EA60A2616;
	Mon, 14 Dec 2026 14:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6EA60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bIWzSuNt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259513;
	bh=3gfrB3kelQvmHpt3Aez/aV6pI23RpFmOKqnw9unUoE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bIWzSuNtgfNAdw1TKIBnZJTlv9GFc5uyxUDC9gx4iiVQXGcdD7wCpPHUBM2vA1e31
	 foLn0Q98i8lx4pyRJZeIdvu9sUBn/GkbtVGintld188UVn3rMgszvHPd/NxeWy/C2u
	 0pSQzymKS7OX0vYctisE0rmpkdvhxC6tKN0vkWhP/byFx1yw+/t8Ghr2ge/lQHgQWJ
	 iKOMx62CTwDfiYQZVU6uzJaBMc8jbiukO4p2+c9LAw9F4vhE4nPSXoBBZR6s/d6LlA
	 648U5gLaB4DpgtmzeoaSGt8/eq8fKXbT8g03x10inKkPSgARVNYhaFihjB4/evjDbO
	 5Hhi0b9sJUv+A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yw6VpPzgR3;
	Mon, 14 Dec 2026 09:45:12 -0500 (EST)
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
Subject: [PATCH v16 11/58] sched: Keep the exec_start of a running task in normalize_rt_tasks()
Date: Mon, 14 Dec 2026 09:44:22 -0500
Message-ID: <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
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

sysrq-n calls normalize_rt_tasks(). It sets exec_start to 0 for every
user task. Then it switches real-time and deadline tasks to
SCHED_NORMAL.

Commit dd41f596cda0 ("sched: cfs core code") added this reset. It set
the start times of every task to 0, together with the runqueue clock
and the CFS fair clock. The commit does not say why. It looks like a
restart of the CFS accounting from a clean state. At that time, an
exec_start of 0 matched the runqueue clock.

Commit 3e51f33fcc7f ("sched: add optional support for
CONFIG_HAVE_UNSTABLE_SCHED_CLOCK") made the runqueue clock follow
sched_clock_cpu(), and removed its reset. It kept the reset of
exec_start.

A task which is not running gets a new exec_start when it is next
picked. A running task does not. Its next runtime update charges it the
time since boot.

In testing at about 60s of uptime, sysrq-n had these effects:
- The CPU time of a running SCHED_FIFO task jumped by about 60s.
- A running SCHED_OTHER task at nice 0 got the same charge. It then
  did not run for about 60s, while a busy task on its CPU ran. With a
  cpu.max of 50ms every 100ms, its cgroup was throttled for about twice
  the uptime.
- A running SCHED_DEADLINE task of 100us every 1ms got a 0-lag time ten
  times the uptime ahead. Ten is its period over its runtime. The root
  domain kept the task's bandwidth until then. Found by reading: a new
  deadline task which needs this bandwidth would get EBUSY.

Fix this by leaving exec_start alone. A running task is then charged
only the time it ran.

Fixes: 3e51f33fcc7f ("sched: add optional support for CONFIG_HAVE_UNSTABLE_SCHED_CLOCK")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index bd8fdc6d6b07..fb3232adcb24 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
 		if (p->flags & PF_KTHREAD)
 			continue;
 
-		p->se.exec_start = 0;
 		schedstat_set(p->stats.wait_start,  0);
 		schedstat_set(p->stats.sleep_start, 0);
 		schedstat_set(p->stats.block_start, 0);
-- 
2.47.3

