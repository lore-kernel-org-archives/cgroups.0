Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008632;
	b=GaNwneEzLunRx6UFZw+L8p9Lv1m/1CwkmYbHRI+Dmtf5b7I6uEzBWg2lsFx3fCKaJvbo
	 AwKZ1GMX0HUNKtC8HoOIaPpTpFyQn/III6ZgbrQEFkYmsIWWyP6AfoNuEZK7FJZhoE2JY
	 n4y9ecVkvKC8436sQu+/XiRTHkmSIA3Z8biYJ88/lm2uO0H2juuhZD4wO5b4FItgZBgX8
	 268MRuTLliYWYUvK9g2QSPgBCQYcafi2Cl1XvaljehNOJIUsI4wQyFZ5ivd9ih5zwZc3h
	 mOiI4Tu4MflTYAbagBN/c+NWXxq9i90BS8q2digu/0Z9ejRyizwwCev0zaZNH0lYUZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZfdszYvQxoL0Ram3Ce+OEvfk6ej2i2E28bFh/bdFAZo=;
	b=P9My7MWci2Ni47Eko2TDQ8PRq9fnP1nAWS2T+uZXmr/akwhPqO4vg7XHRlSWX4TXT6oO
	 lapUy8NsoHhkQmUlA6VTqVjqE1WitGR1iaKSTZ7uwyTsSvvvElDY2j4+Ef6OqGTlY6JDP
	 dGTBNRKTBUkwxduLJFZNIzYJQcpm+H87B5hDeYXT9zbcDoMU72nOCUjh5PIMOLJdDe1VT
	 1q1If5UDHHlEm5aiK6TzPXUr3WwiFHfalN1+9SWIUyoEn4Y9GThenSGFvKXdCbRL+AU4c
	 8dtuqIHL2dEWh4SFbn743PYNjXlesW87JcmaNL2GDcZwZnR5/4hW7Iqiu0bSeDptNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nEKf+Hk1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E42760A261B;
	Fri, 11 Dec 2026 17:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E42760A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nEKf+Hk1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008624;
	bh=ZfdszYvQxoL0Ram3Ce+OEvfk6ej2i2E28bFh/bdFAZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nEKf+Hk1izBsBfe28C7Cpb5IZvn4ia7PoU8NR7KJkJrEF/rQPR2Pf8ORE0+7St3Et
	 8ybl56aS6gBFbFqBrRG6MZdWHa/5ovGo8eN7+IY6g3RNrbyUF3xwVlrO8qUeKuus47
	 PxnpDz1D/pNtIpqGkCFkS6rjLW847JQmiw2x6A3Ok7nzWdDUM4QZmp4a4897mZKBor
	 4aP22Q/SxrsHXe/rx/gZDRlAl6UeAv4UJWS8IBykLry+h+zVRHnr17Emas/a7xUp/8
	 HFqFMgpXfaL2kQKiTaDnTE6aNygqVKrRZpRW/u2ChCpkpKx0lZY3U89tE2UdbaSM1B
	 b/WSpopNgddog==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB76qhHzf0s;
	Fri, 11 Dec 2026 12:03:43 -0500 (EST)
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
Subject: [PATCH v15 40/58] sched/deadline: Count only active CPUs when spreading extra_bw
Date: Fri, 11 Dec 2026 12:03:15 -0500
Message-ID: <c48ab20811f198c6ceccfa819c4b1c78f3e829a6.1797008330.git.mathieu.desnoyers@efficios.com>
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

__dl_add() and __dl_sub() change the total_bw of a root domain. They
also spread the change over the extra_bw of its active CPUs, which
GRUB uses for SCHED_FLAG_RECLAIM tasks. So their cpus argument must
count the active CPUs. Most callers pass dl_bw_cpus(), which does.

Two callers pass cpumask_weight(rd->span) instead. That also counts
the CPUs of the span which are not active. Each active CPU then gets
a smaller share of the change than it should. The error grows with
the number of these CPUs. A later change made with dl_bw_cpus() does
not undo it exactly.

A CPU which is not online is in the span of def_root_domain. This
holds from boot, and after the rebuild which follows an offline.
Until that rebuild, a CPU that goes offline stays in the span of its
root domain. This affects:
- dl_task_offline_migration(), which moves a throttled task away from
  a CPU that went offline. The error lasts until the next rebuild
  resets extra_bw.
- dl_add_task_root_domain(), which counts each task at a rebuild.
  With isolcpus=domain or an isolated cpuset partition, the isolated
  CPUs and their deadline tasks are in def_root_domain. Each rebuild
  then makes the error again, as long as one possible CPU is not
  online. Without isolated CPUs, def_root_domain has no active CPU,
  and nothing is spread.

SCHED_FLAG_RECLAIM tasks would then reclaim more than their share
after an add, and less after a removal. A rebuild only adds. This was
found by reading.

Fix this by passing dl_bw_cpus() of the CPU whose root domain changes.

Fixes: 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all levels after offline migration")
Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 7659666848aa..c0c018aff67a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1126,7 +1126,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			dl_b = &rcu_dereference_root_domain(src_rq->rd)->dl_bw;
 			raw_spin_lock(&dl_b->lock);
 			__dl_sub(dl_b, p->dl.dl_bw,
-				 cpumask_weight(rcu_dereference_root_domain(src_rq->rd)->span));
+				 dl_bw_cpus(cpu_of(src_rq)));
 			raw_spin_unlock(&dl_b->lock);
 		}
 		/*
@@ -1138,7 +1138,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 		dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, p->dl.dl_bw,
-			 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
+			 dl_bw_cpus(cpu_of(later_rq)));
 		raw_spin_unlock(&dl_b->lock);
 		dl_record_bw_cpu(&p->dl, later_rq->cpu);
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
@@ -4479,7 +4479,7 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
 
 	raw_spin_lock(&dl_b->lock);
-	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
 	raw_spin_unlock(&dl_b->lock);
 	dl_record_bw_cpu(&p->dl, cpu);
 	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
-- 
2.47.3

