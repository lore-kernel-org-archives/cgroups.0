Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608909;
	b=2lnnqIb4rnQQ92PTTNQ1SgY3a8zo+snkNV5qkKTwJkns1NYb9nXxleY3HQHCfg4dydAY
	 cWLKlYg5dwn6pJnNgGSuXS9q/GHRp+TvkWk/xI55qu2uZBzH8omOsF1AhhnzKXI+OfM9l
	 jMu7CbUPGUuE5OjwdcHtcHUS/xc+H03Z9dcqRlEPB+cy7sci6np8JQ4fi6l5c3OvDycMG
	 Ixu488hL/aIOx5FlvmtAoo1ad5LmMrflNLCyaxdoxvD6yXAy1No/J8eJiX/C50WFPc1T9
	 GoPiyWb00AwD15KtcOwYR76Hr+R46IUuVO2+A+HEFF/mdgn6AFjnLIfdhZCMZKHraMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2SlD7BYv5z8QQqoc5iiCINYALWg7LppeQxiJYwGqpco=;
	b=1ZLUg2It841B/ELiLIWc8coud/V/+i7Q578V/okTH/7pCO7J1pJpjyFtbJyCS6NAZ8iS
	 aa057ohEZ4CZCfFbdm7DTHiPrKILkd4t/x3geEDWNWxWtMLlX5JS1qQFcbUGuQDWHuplv
	 7/HANq0WUgr0KaukaTRPXoAOidsYZgTMvGwmT2xaEtxNGvD+vaRsCVVpV2sxIdJzbAFA2
	 sHZjPzrYhwq428RC1CxxHAqCRg2CbmOCApNyUIMR2qOo3ISBqFQr8cWCvN9hnSLvkS3y6
	 VAxB/9v/i9MvImOWK9YjwVAhJGJulfq+b4AyZk9ecszPm6N1vAErQeuDaRiCCiPgmzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kl0fAjIy;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF09E606A699;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF09E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kl0fAjIy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608902;
	bh=2SlD7BYv5z8QQqoc5iiCINYALWg7LppeQxiJYwGqpco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kl0fAjIyEpY1G6MBvPCDPJbyrfk1wOt3kthc9uTMgqL+hblredEUNynEiDbWVHK8t
	 Sx7aO1WLM3bMB87xFUJEMklva1hgtLlOYNNquzM8xJnGUWTFJpYCwq0MS6zt5oNaVg
	 X2RG0hjmPVaXnbUuzXi6VyV5L0uC/EUtx81c1DjNkSAlimIqkhm1Y2JuZd0Z0ciUFs
	 6cpltaWnpzhBqQziHY+H/VeRhnH9hHkDzC8wUQqogftHzRrkq2v9HHBxvzRi/Uq0oP
	 p136/HATfnEwou/NHxarGTMDkTpByGftudyVlIoj9CKQmXEONrbG6AdIQdxQDm4akT
	 Mp59APC5KQxSg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9y3WJ1zjBW;
	Fri, 18 Dec 2026 10:48:22 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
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
	brauner@kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v1 16/17] sched/deadline: Do not register offline runqueues in cpupri/cpudl
Date: Fri, 18 Dec 2026 10:48:17 -0500
Message-ID: <6c79345f1125e24ba52219bf62cefabf39b61b58.1797608828.git.mathieu.desnoyers@efficios.com>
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

From: Keisuke Nishimura <keisuke.nishimura@inria.fr>

When a DL task is enqueued, cpupri of the CPU in the root domain is
set to CPUPRI_HIGHER. When it is dequeued, cpupri is set to the highest
priority among the remaining tasks.

When a CPU goes offline, set_rq_offline() sets its cpupri to
CPUPRI_INVALID. However, DL tasks (e.g., the fair server) can still
be enqueued and dequeued on the rq afterwards; inc_dl_deadline()
and dec_dl_deadline() may overwrite CPUPRI_INVALID without checking
rq->online. rq->online is cleared in sched_cpu_deactivate() while
cpu_online() is still true. cpuhp/N, ksoftirqd and per-CPU kworkers
keep running and may start the fair server. sched_cpu_dying() then
stops it with the rq already offline.

The stale value stays in the root domain after the rq moves to another
one, because rq_attach_root() cleans up the old root domain only if the
CPU was online there. Tasks in the old root domain may then be placed
on the CPU. Consider the situation (isolcpus=1), where CPU 2 goes
offline, a DL entity is enqueued and dequeued on it, and CPU 2 goes
online ("def" is def_root_domain):

                     initially       CPU 2 offline     CPU 2 online
                     def  other      def    other      def    other
  CPUs               1    0,2,3      1,2    0,3        1      0,2,3
  valid in cpupri    1    0,2,3      1,2    0,3        1,2    0,2,3

After CPU 2 goes online, cpupri of def_root_domain still has CPU 2. An
RT task woken on CPU 1, with CPU 2 in its affinity, is then placed on
CPU 2. A similar update runs on cpudl: if a DL entity is enqueued
before sched_cpu_activate(), the CPU stays in cpudl, and find_later_rq()
may place a DL task there.

To keep cpupri and cpudl consistent, update them only if rq->online, as
inc_rt_prio_smp() and dec_rt_prio_smp() do on the RT side.

This issue was found through random testing on QEMU. I used coding
agents to help write this patch.

Fixes: 6bfd6d72f51c ("sched/deadline: speed up SCHED_DEADLINE pushes with a push-heap")
Fixes: b13772f81356 ("sched/cpupri: Add CPUPRI_HIGHER")
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
[ Mathieu: Add Cc: stable. ]
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 77a5e2eaa60b..efd377f1b6fb 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2409,11 +2409,12 @@ static void inc_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
 
 	if (dl_rq->earliest_dl.curr == 0 ||
 	    dl_time_before(deadline, dl_rq->earliest_dl.curr)) {
-		if (dl_rq->earliest_dl.curr == 0)
+		if (rq->online && dl_rq->earliest_dl.curr == 0)
 			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
 				   CPUPRI_HIGHER);
 		dl_rq->earliest_dl.curr = deadline;
-		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
+		if (rq->online)
+			cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
 	}
 }
 
@@ -2429,14 +2430,17 @@ static void dec_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
 		dl_rq->earliest_dl.curr = 0;
 		dl_rq->earliest_dl.next = 0;
 		cpudl_clear(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, rq->online);
-		cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
-			   rq->rt.highest_prio.curr);
+		if (rq->online)
+			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
+				   rq->rt.highest_prio.curr);
 	} else {
 		struct rb_node *leftmost = rb_first_cached(&dl_rq->root);
 		struct sched_dl_entity *entry = __node_2_dle(leftmost);
 
 		dl_rq->earliest_dl.curr = entry->deadline;
-		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, entry->deadline);
+		if (rq->online)
+			cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu,
+				  entry->deadline);
 	}
 }
 
-- 
2.47.3

