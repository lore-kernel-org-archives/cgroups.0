Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259527;
	b=TNAQX7tcT9QQwUNiuWrAHX++wvMHmYuEMtYySZlZ7K6NoZc93lOE/4CybevbERXYGsdt
	 aPxZicoHfSAtVs8wF0v1DDQr/eBNudzKaViax2VKuNNnPdsnR4sichhYOWJLIvaYME0GE
	 5TEmhrwuQXZX8Qabj9h/F2ovF3KGoeLjSDas9esKWPXsZm7jK1De/mXNC3/AQ3zAy74/M
	 yfMCmOXEKqwFz/oBuS+X/bfRvngZ4yF8IZgzv76HCju5xP8c3e05QqF8rNsf7A8Y+EHG7
	 jooMphGnqRquqePATGEZVsjNu3NJ6jPszlf1A479NiXZVcrQE9ti7G5kVb4Ugj+cBDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259527;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47mUZvLRf7s7CvEjfTLoBE7hpYFaz4JHN511x4+1PMc=;
	b=gYeWoAvgINYsICMS6VsSlc4UD3FfcAmH2MWBMKXYDXVXb99hypLvryxqRwylkjhv3ZH4
	 l/OnQ8omroM3d4zMxtcZpDMJMs8qoclR0jDID4+RHI+qWw3hzRG0y+DR2DpA+er2dQKlq
	 yvJIO370+p6aCap71LpehM4UaE3znkvfUBJU0IsWyzTzXYHlkg/YTVzkVaLWyeftOfLiq
	 3+1PR0Ef7pDe8y3RW1OVVNr+mlvchuCHDJXRb612FscAHuvS0WltQcMo6jIeFNOd2qQPc
	 uHFOrU1R3tFmG+LS3pMRpXsCLUQvw2SVaN0ACe/MNKfsYP5Onud3i2Om0xEmCSpHqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EDkrAljB;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86037606F374;
	Mon, 14 Dec 2026 14:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86037606F374
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EDkrAljB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259517;
	bh=47mUZvLRf7s7CvEjfTLoBE7hpYFaz4JHN511x4+1PMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EDkrAljBkcigq6033Sgmroh8WmrnhV4JmlNhu4uo63H3Tohn9etImcTPD+GveTWZF
	 AK4oVVpPSdtuwrnqLVpbiqHUzp8JgKbv+Qjh4ZjwLbF1pOQjgfU6MMNMdRRd+Zm/mk
	 LQxJB2g3e2yUfrLv/tZl/hVgjUjbLViwjPs/apJBbsWEPoHLHK2HvJ1rY0ccA0b+ph
	 Y4W/ib/nRNPJfFvUOVji6knT0HGEXH5ETeXYEjOQNBAJNS3pXYXiHBsAPruNA2LzZF
	 5TieD1jhDM6OZUfKpe2wcETJTqPU47m8z3k+pH6fpTpc0PqpUFZpvPvoOz3qwLGWue
	 hyLiFMcu+m9sg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z13lhDzgH4;
	Mon, 14 Dec 2026 09:45:17 -0500 (EST)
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
Subject: [PATCH v16 36/58] sched/deadline: Add dl_task_keeps_root_domain()
Date: Mon, 14 Dec 2026 09:44:47 -0500
Message-ID: <64f5da71ef206341ec09bea66b632d3c5b4879a2.1797258820.git.mathieu.desnoyers@efficios.com>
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

A change of CPUs in a cpuset can take a deadline task out of the root
domain that counts its bandwidth. The task would then run in a root
domain that did not admit it. Two later patches make cpuset refuse such
a change:

 - "cgroup/cpuset: Refuse to take a deadline task out of its root domain"
 - "cgroup/cpuset: Refuse a partition change that moves a deadline task"

Add the deadline side of that check, dl_task_keeps_root_domain(). It
returns false if the current mask of the task holds a CPU of that root
domain, and the new mask holds none. Nothing calls it yet.

The current mask can hold none either. Then an earlier change already
took the task out. A change with admission control off does that. So
does a CPU offline during a suspend, which "sched/deadline: Refuse an
offline that moves a task to another root domain" does not refuse: the
task then runs on a CPU of another root domain. In both cases, the
bandwidth of the task follows it at its next wakeup. This change takes
nothing out, so the check accepts it. A refusal would fail later writes
to that cpuset until the task wakes up.

cpuset sets the new mask with set_cpus_allowed_ptr(). If the new mask
intersects the user affinity of the task, the task gets only that
intersection. So the check tests the same intersection.

Both patches run the check before the rebuild of the sched domains at
the end of the cpuset change. The root domains do not span their new
CPUs yet. So two optional masks, @pending and @leaving, tell the check
what the rebuild will do.

With dl_tasks_hold_bw(), cpuset skips its walk of the tasks when no
task holds a bandwidth, or with admission control off.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  5 +++
 kernel/sched/deadline.c        | 70 ++++++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index ad5c045936c7..29fcc60b6ad8 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -59,6 +59,11 @@ extern int dl_task_bw_reserve_cpu(struct task_struct *p,
 				  const struct cpumask *new_mask);
 extern int dl_task_bw_reserved_cpu(struct task_struct *p);
 extern void dl_task_bw_unreserve(struct task_struct *p);
+extern bool dl_task_keeps_root_domain(struct task_struct *p,
+				      const struct cpumask *new_mask,
+				      const struct cpumask *pending,
+				      const struct cpumask *leaving);
+extern bool dl_tasks_hold_bw(void);
 
 extern bool dl_task_clear_overrun(struct task_struct *p);
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 7c6aa95600b7..5be16a5f04a2 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -5537,6 +5537,76 @@ int dl_bw_deactivate(int cpu)
 	return ret;
 }
 
+/*
+ * Return false if the mask of @p holds a CPU of the root domain that
+ * counts the bandwidth of @p, and @new_mask holds none. A cpuset refuses
+ * such a mask: only a move to another cpuset asks the other root domain
+ * for room. Like __set_cpus_allowed_ptr(), test @new_mask within the user
+ * affinity of @p, if they intersect.
+ *
+ * @pending and @leaving are NULL, or describe the rebuild of the sched
+ * domains at the end of the cpuset change. @pending holds the CPUs that a
+ * partition root has after the change. The rebuild puts them all in one
+ * root domain. @leaving holds CPUs that leave their root domain at the
+ * rebuild, so they do not keep @p in it.
+ */
+bool dl_task_keeps_root_domain(struct task_struct *p,
+			       const struct cpumask *new_mask,
+			       const struct cpumask *pending,
+			       const struct cpumask *leaving)
+{
+	const struct cpumask *span, *user = cpu_possible_mask;
+
+	if (!dl_bandwidth_enabled() || !task_has_dl_policy(p))
+		return true;
+	/* A dead task does not run again, so its mask does not matter. */
+	if (READ_ONCE(p->__state) == TASK_DEAD)
+		return true;
+	/* pi_lock also protects p->user_cpus_ptr. */
+	guard(raw_spinlock_irqsave)(&p->pi_lock);
+	guard(rcu)();
+	span = dl_task_bw_span(p);
+	/*
+	 * Already out of that root domain, or counted nowhere: this change
+	 * takes nothing out. Test cpus_mask: in a migrate_disable() section,
+	 * cpus_ptr holds one CPU. Test the active CPUs only: offline CPUs
+	 * stay in the span of def_root_domain.
+	 */
+	if (!span || !cpumask_intersects_and(span, &p->cpus_mask, cpu_active_mask))
+		return true;
+	if (p->user_cpus_ptr && cpumask_intersects(new_mask, p->user_cpus_ptr))
+		user = p->user_cpus_ptr;
+	if (leaving) {
+		int cpu;
+
+		for_each_cpu_and(cpu, span, new_mask) {
+			if (cpumask_test_cpu(cpu, user) &&
+			    !cpumask_test_cpu(cpu, leaving))
+				return true;
+		}
+	} else if (cpumask_intersects_and(span, new_mask, user)) {
+		return true;
+	}
+	/*
+	 * If the root domain of @p holds CPUs of @pending now, it spans all
+	 * of @pending after the rebuild. So a CPU of @pending in @new_mask
+	 * also keeps @p in it.
+	 */
+	return pending && cpumask_intersects(span, pending) &&
+	       cpumask_intersects_and(pending, new_mask, user);
+}
+
+/*
+ * Return true if admission control is on and a task holds a bandwidth.
+ * Otherwise dl_task_keeps_root_domain() accepts any mask. The caller must
+ * hold cpuset_mutex. A task gets a bandwidth only under it, in
+ * __sched_setscheduler(), so none gets one while the caller holds it.
+ */
+bool dl_tasks_hold_bw(void)
+{
+	return dl_bandwidth_enabled() && atomic_read(&dl_nr_bw_tasks);
+}
+
 int dl_bw_alloc(int cpu, u64 dl_bw)
 {
 	return dl_bw_manage(dl_bw_req_alloc, cpu, dl_bw);
-- 
2.47.3

