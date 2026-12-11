Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008630;
	b=gi/u2V1axbY9R/4EjXzQFdjjya6Dz2vP8Qzwecbd5fHE+/MyZFEG8RqBvCkXag7yY2Vg
	 Uz2CRLvAlFnKJ1yxDqXr/t7xvTDn+132rnR+chlROUAbhXS+57/MeSMWwvlkuohMySDnq
	 peXoIqfsCC5PC83u2izc/0HEvi8kAPQqrDdeOff5zdzGCtp/kpL1XBS/OG68jDdZCPVRr
	 QPph4HBWCCpnQCOsu2uVe5FHDZwGSwEq6a49Weih86MyWKke5bEyRMHFikeoLSaaTScFr
	 kb8SwMCbjG3wd20fA9OTFZ22Lry/ManUPmxNgJYTqF/B1NE03RZItbxqd55Zno8SpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008630;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TBSh8gyQ2phs3XssaI+IhXBIwmSc80Fd0CJQlNiX1lo=;
	b=4E6NV0o643m9Zbkidvuxf83/FN+cxAk7vxb9hPUO6Apfx7RjCYSorjIPNL2T/Sm94twB
	 vfc5gW0aC/Uyy4yY9wYgz1ZWDA6s8JBOsniKxUqxrj+EwhkRJaQo9y7r1koyZ7i5Mk20D
	 4f66U6iIs4/S04CQkY43Q73s5STB4DLdO+CM4zg+og7ZyNQOWo4d57Bnw4n4sYKDHXCts
	 VJYvo84JYV6ndJ7Myj2Yi5j06gPg1YtnmstzjmA1+mbInSzT06Mu44JeIvnWNfEIuQO5d
	 Oondp+R07OAm3uhSqJuEukeyY/mh8TGLnAAtxBAA9RRk5zG+2OVHmMOPcPchnXCFhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wRp7GQ95;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8D6606A688;
	Fri, 11 Dec 2026 17:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8D6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wRp7GQ95
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008623;
	bh=TBSh8gyQ2phs3XssaI+IhXBIwmSc80Fd0CJQlNiX1lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wRp7GQ95A4iKKOt+Bsuh3qq8tq7YN4dJaAfPtAkTclfBJGW22aylg/dzJwDdazQgR
	 8LIyv+DskmELOYpSTbsxBss1vSKgMmjJwZSDGcewjpKULLHO3tSOWNJnPU97mNri1R
	 OclRHNO3N09w7TXd9oC44yVLqUw/QeaIM43yJtc7JsSdYv+mJKjRv9sWgizcb5roR6
	 OoNNr7PM3nA92nRL/7+IBqo6Q99xvkaRTRIoF0xGpNO7SoSLo+ASV230Jj846CjQ8D
	 K3IjqF6k8SAoAJM8MiYf7lTra21l+Ze2KN9mSjX6iKxkMMjxF3LOKo92qCxotuefk/
	 EsrLkfwTl2viQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB70qVZzdyV;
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
Subject: [PATCH v15 36/58] sched/deadline: Add dl_task_keeps_root_domain()
Date: Fri, 11 Dec 2026 12:03:11 -0500
Message-ID: <b6069acb61593bfe22793fe558ca8f977f78f7a3.1797008330.git.mathieu.desnoyers@efficios.com>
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
 kernel/sched/deadline.c        | 69 ++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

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
index 6493a6b52ed7..7659666848aa 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -5522,6 +5522,75 @@ int dl_bw_deactivate(int cpu)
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
+	 * cpus_ptr holds one CPU.
+	 */
+	if (!span || !cpumask_intersects(span, &p->cpus_mask))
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

