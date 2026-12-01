Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147082;
	b=SF4hvGsVBF4ntJdVKK3+Rz+PqX2/lf2PY1zAuoG3HI9okGH+V0+BKN+4MawUjifNE5ds
	 +tzHuQckdZqLHi1OFcnkrqpoYliY1UQXVCROT/wboag6+iCQMepfLpDB6tXElzfuwfKGI
	 mka4D9SMHURr8R14jmzMgTypB4kB9C71vxE9svhoTdyHM9lLo5DL+zQiiEPYnp/vj0QWh
	 KgbgqTB3kqlj5TtOKcD+Hx6hpzA6uPqgmvvxBwBgrxW4BGQlJdf+RXwm9La+Ien5VVlQl
	 /viigcjAgqEVEzAzjMdmVFRA9b1G9mYP1MXXxieqdYpiNH/Pcw4RoQ5n8YfqyXH0V3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147082;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DgvAKcnCuoskQhv0PqvppwjGTWCFJjwRodMvC1OFs/g=;
	b=YiHr4Z109pOjscDGEDxShEOLipaz+0hswciYTyTKlStjGv0ET5WQ2etZvwSef6i+LA8M
	 mJgniA+EBvikq8jQKnf6QZQvwe73QZmiHE8rosLHFkdUIXRjSn9l1bAZ3N7ycmafEXpVV
	 yXUxBVitRsNNjU0nvD4Hg5wib5+vj2OgfW60tKMqRm70KVVpn9/bsTzvH7c+qWgbwucdB
	 YmIysb0WM+EJNN5o7Ksj9eS3p8JecZtw1LoKzLJvDiInAgZn+wbbYwsQgtikzHj2gWegu
	 INSrCGHRBbvjinz5kUeeFQaQrFcAWXeP8emRYJ7Xct3cF/3YZne8QBDnatey2Gr3JZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="V8N5/rBh";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51074606A6AE;
	Tue,  1 Dec 2026 17:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51074606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=V8N5/rBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796147077;
	bh=DgvAKcnCuoskQhv0PqvppwjGTWCFJjwRodMvC1OFs/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=V8N5/rBhXmpq7Fs8cChdMFkYAl49S3l0DOYztBEFT1OGArnoAFxa5w2ksdvRrwnuH
	 JGRjymxMUUHNHAyDDnRhs1miBbWgC1CYkifA5K5HjjrtZhpuP3E9WgZSWszHnzZpzo
	 sJ5llwmVNGewpY9zn/GjVLTdFdvrEc0KG6p8IWAkaXLnwdLY2Zo25aJeVmqkcAEozl
	 YW+5+ogqYfvaX60YrKqnWt2CvLGmRq995LkoioWKu5i5CEOAkxGLIWBCxTZl3YkSnA
	 6q3hIM9XAf5Z2OlXxeRKf/zCOMRkNcuNIVqp8sqCU2G77t0NWYhtN/Do3oGK5b8BIn
	 b0/whxO2rhkKg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf7Yx4NN1zYXC;
	Tue, 01 Dec 2026 12:44:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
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
	stable@vger.kernel.org
Subject: [PATCH v13 24/36] sched/deadline: Count only active CPUs when spreading extra_bw
Date: Tue,  1 Dec 2026 12:44:18 -0500
Message-ID: <70c801e1103821df8de9023837290ee0f460a5fa.1796146461.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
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
also spread the change over the extra_bw of its CPUs, which GRUB uses
for SCHED_FLAG_RECLAIM tasks. __dl_update() changes only the active
CPUs, so the cpus argument must count those. Most callers pass
dl_bw_cpus(), which does.

dl_task_offline_migration() and dl_add_task_root_domain() pass
cpumask_weight(rd->span) instead. That also counts the inactive CPUs of
the span. A span holds one while that CPU goes offline, which is when
dl_task_offline_migration() runs. Each active CPU then gets a smaller
share of the change than it should. A later change made with
dl_bw_cpus() does not undo it exactly. extra_bw stays off until the
next rebuild of the root domains resets it. SCHED_FLAG_RECLAIM tasks
would reclaim a little more or less than their share meanwhile. This
was found by reading.

Fix this by passing dl_bw_cpus() of the CPU whose root domain changes.

Fixes: 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all levels after offline migration")
Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ba1f623bf1b8..6ca78be82b27 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1134,7 +1134,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			dl_b = &src_rq->rd->dl_bw;
 			raw_spin_lock(&dl_b->lock);
 			__dl_sub(dl_b, p->dl.dl_bw,
-				 cpumask_weight(src_rq->rd->span));
+				 dl_bw_cpus(cpu_of(src_rq)));
 			raw_spin_unlock(&dl_b->lock);
 		}
 		/*
@@ -1146,7 +1146,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 		dl_b = &later_rq->rd->dl_bw;
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, p->dl.dl_bw,
-			 cpumask_weight(later_rq->rd->span));
+			 dl_bw_cpus(cpu_of(later_rq)));
 		raw_spin_unlock(&dl_b->lock);
 		dl_record_bw_cpu(&p->dl, later_rq->cpu);
 		p->dl.dl_bw_gen = dl_bw_gen;
@@ -4469,7 +4469,7 @@ void dl_add_task_root_domain(struct task_struct *p)
 	dl_b = &rq->rd->dl_bw;
 
 	raw_spin_lock(&dl_b->lock);
-	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rq->rd->span));
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
 	raw_spin_unlock(&dl_b->lock);
 	dl_record_bw_cpu(&p->dl, cpu);
 	p->dl.dl_bw_gen = dl_bw_gen;
-- 
2.47.3

