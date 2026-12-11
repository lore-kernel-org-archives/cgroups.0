Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=QT2YjaP2bQHcOKAiImNQexBRP+atm8YO5lAsC39UMi83zX071Ng0OwA5Brkxp1OXmtGA
	 YLmkGspaccKcR72H34BTatnbd4C5lW68kDGoi3dGC2nSuiqboEdEYDN1l9N2F3MjJvV7c
	 uZybT3/uslI8gNEYXKl6ggFdk0yOGVldj/sRBG1Kwyukj3LZINxhTg+f7X0yKIcVw2g41
	 hGpbw5EJT69wgpohcO+aU7KG5hfAAHg6LwcKQfpOqu+tepW6RfHOVdn/zF6OOI7NJq5Ev
	 beateXbtYzcianMDbfyKvUnPgUFEZYEXX5bjwVsBVi2yG+4Cr7ZjNIdJsdhGjnEhLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ucagnz8gtSdIywVGvvSOyuF05UoLrqe0VbB6EuFL9Ao=;
	b=aAoc714qT1I1neqIXFQePkjL+XGNtN0B89+6++8Y5MoMx+NAHaaUUvnqCjl7qYxYsnnn
	 4CsJm1esdZ71pNAQl4ieIHqH8ntguO3IQ1OSQ79VIUQf7t+voqIhxp0N9YhDLaZuvRd5Q
	 ju6ZnFVe2VfOHgmvng70v/4xv96KzU4d2307Z0Jo8V25XvUG0lVE3W5VwrKcy7W/CXB+2
	 PV9QYMZe2aZ0cfzbZiloxzxZSkLWx3P7Xi6X0XhLGqEE68tuxWGoXBF8MFWx2Cs1CWA6L
	 VJAamehPY9lGUNLgZxSfTmm59yermQT5v43H7yChvsJSqMOu0O/ATAEyaGoiePEmTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Vp+VaBXw;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E515606A325;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E515606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Vp+VaBXw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008619;
	bh=Ucagnz8gtSdIywVGvvSOyuF05UoLrqe0VbB6EuFL9Ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Vp+VaBXwy5rsHnNio2w7Rf2Uv9tbws3D6/ZvJiDWe+RQG9Eqi3R03e/KJPYVEA7Hk
	 sN7SUxtbgfQHEhB8CCe+RhFcS5PzZ7If3WYizAWkF6NHfpfq5JJK2m3flC8imnR4cC
	 aQkMi8vEPzX1/4diSNHCpAH9tvgdxWGjMRg2YhdYdZbGcudZe+/VtE9Iv4Q/p1WIds
	 shuJAekhqIkbKS2tp9Xfn2rp6zqrgqLELHcbW/ZyD7D/VDNC1Cg+2z1Xtv781ZkjQO
	 BsdrkDOYZ6zp8siTd4i60e3DUOr4rFfmk91wdlHkfB2SBGJ00zRxgJd8ZphMfy5cz5
	 /ZpJ0qb22ubDw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB31fjmzdyQ;
	Fri, 11 Dec 2026 12:03:39 -0500 (EST)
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
Subject: [PATCH v15 16/58] sched/deadline: Admit a sleeping task in the root domain it runs in
Date: Fri, 11 Dec 2026 12:02:51 -0500
Message-ID: <86f4bbe48d05343b030299fe3b825efa0db7c4b8.1797008330.git.mathieu.desnoyers@efficios.com>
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

Admission control works per root domain. sched_setattr() and
sched_setaffinity() test the root domain of the CPU a task is on. The
affinity mask of a deadline task must hold every CPU of it. For a task
that enters the class, sched_setattr() also wants room there. This
assumes that the task runs there. But a sleeping task stays on the CPU
it last ran on. After a cpuset move or a CPU offline, that CPU can be
out of the mask, or offline.

These calls then fail until the task wakes up:
 - sched_setattr() returns EPERM for a deadline or fair task moved into
   a partition while it sleeps.
 - sched_setaffinity() would return EBUSY for a deadline task moved
   into a partition while it sleeps, whatever the mask. The cpuset
   limits the mask to the partition.
 - sched_setattr() returns EBUSY for a fair task asleep on an offline
   CPU. Without isolcpus=domain, the default root domain of that CPU
   has no active CPU.

Fix this by testing the root domain in which the task will run. For a
deadline task, that is the root domain which counts its bandwidth.
Since commit 7f51412a415d ("sched/deadline: Fix bandwidth check/update
when migrating tasks between exclusive cpusets"), a cpuset attach moves
the bandwidth there. It does so when the destination cpuset is one root
domain. Later in this series, "cgroup/cpuset: Reserve the bandwidth in
the root domain a task moves to" covers the other cases. For other
tasks, it is the root domain of an active CPU of the task's mask.

sched_setattr() now succeeds in these cases if that root domain has
room. sched_setaffinity() accepts a mask that holds the CPUs of the
partition. Nothing changes for a task on an active CPU of its mask, in
the root domain that counts it.

Test cases added later in this series reproduce the sched_setattr()
cases. They fail without this patch, and pass with it when no CPU is
isolated. The sched_setaffinity() case was found by reading.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 36 +++++++++++++++++++++++++++---------
 kernel/sched/syscalls.c | 21 +++++++++++++++++----
 2 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 393841ada427..dc45753f811e 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3714,19 +3714,37 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
 }
 
 /*
- * Return a CPU of the root domain that admits new parameters for @p, in
- * sched_dl_overflow(). It is the CPU recorded with the bandwidth of a
- * deadline task, if that bandwidth is counted and not 0. Else it is the
- * CPU @p is on. The caller holds the rq lock of @p. It also holds
- * cpuset_mutex, or dl_accounting_mutex without cpusets. So no rebuild
- * writes the record meanwhile.
+ * Return a CPU of the root domain in which @p will run, to admit new
+ * parameters for @p. A sleeping task can still be on a CPU out of its
+ * mask, or offline. So for a deadline task whose bandwidth is counted
+ * and not 0, return the CPU recorded with it. Else return the CPU of @p
+ * if it is active and in its mask. Else return an active CPU of that
+ * mask, or the CPU of @p if the mask has none.
+ *
+ * sched_setattr() holds the rq lock of @p. It also holds cpuset_mutex, or
+ * dl_accounting_mutex without cpusets. So no rebuild writes the record
+ * meanwhile. sched_setaffinity() holds the rq lock of @p, and may hold
+ * neither mutex. A rebuild can then write the record while it is read,
+ * but a rebuild writes only valid CPUs. On arm64, compat_elf_check_arch()
+ * holds no lock at all. A policy change or a release of the bandwidth can
+ * then write -1 meanwhile. So read the record once.
  */
 static unsigned int dl_task_admit_cpu(struct task_struct *p)
 {
-	if (task_has_dl_policy(p) && p->dl.dl_bw && p->dl.dl_bw_cpu >= 0 &&
+	int rec = READ_ONCE(p->dl.dl_bw_cpu);
+	unsigned int cpu;
+
+	if (task_has_dl_policy(p) && p->dl.dl_bw && rec >= 0 &&
 	    p->dl.dl_bw_gen == dl_bw_gen)
-		return p->dl.dl_bw_cpu;
-	return task_cpu(p);
+		return rec;
+	cpu = task_cpu(p);
+	if (!cpumask_test_cpu(cpu, &p->cpus_mask) || !cpu_active(cpu)) {
+		unsigned int other = cpumask_first_and(cpu_active_mask, &p->cpus_mask);
+
+		if (other < nr_cpu_ids)
+			cpu = other;
+	}
+	return cpu;
 }
 
 static void set_cpus_allowed_dl(struct task_struct *p,
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index c56c2b8fe41c..7d8b19020c57 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -664,15 +664,22 @@ int __sched_setscheduler(struct task_struct *p,
 #endif /* CONFIG_RT_GROUP_SCHED */
 		if (dl_bandwidth_enabled() && dl_policy(policy) &&
 				!(attr->sched_flags & SCHED_FLAG_SUGOV)) {
-			struct root_domain *rd = rcu_dereference_root_domain(rq->rd);
+			/*
+			 * Test the root domain in which @p will run. A
+			 * sleeping task can still be on a CPU of another
+			 * root domain.
+			 */
+			struct root_domain *rd =
+				rcu_dereference_root_domain(cpu_rq(dl_task_admit_cpu(p))->rd);
+			cpumask_t *span = rd->span;
 
 			/*
 			 * Don't allow tasks with an affinity mask smaller than
 			 * the entire root_domain to become SCHED_DEADLINE. We
 			 * will also fail if there's no bandwidth available.
 			 */
-			if (!cpumask_subset(rd->span, &p->cpus_mask) ||
-			    rq->rd->dl_bw.bw == 0) {
+			if (!cpumask_subset(span, &p->cpus_mask) ||
+			    rd->dl_bw.bw == 0) {
 				retval = -EPERM;
 				goto unlock;
 			}
@@ -1209,6 +1216,8 @@ SYSCALL_DEFINE4(sched_getattr, pid_t, pid, struct sched_attr __user *, uattr,
 
 int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 {
+	unsigned int cpu;
+
 	/*
 	 * If the task isn't a deadline task or admission control is
 	 * disabled then we don't care about affinity changes.
@@ -1228,9 +1237,13 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	 * if admission test is enabled, we only admit -deadline
 	 * tasks allowed to run on all the CPUs in the task's
 	 * root_domain.
+	 *
+	 * That is the root domain in which @p will run. dl_task_admit_cpu()
+	 * gives a CPU of it, as for sched_setattr().
 	 */
+	cpu = dl_task_admit_cpu(p);
 	guard(rcu)();
-	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->span, mask))
+	if (!cpumask_subset(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, mask))
 		return -EBUSY;
 
 	return 0;
-- 
2.47.3

