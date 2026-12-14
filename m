Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259517;
	b=xLWn91pi0gNMB4h04wTElc2vR30G8+0ax9W2fbnK2APp9YfrM1d2Bvc36hLyZRPEeRCI
	 HeqhwRmZPi8XBI2d1WiU9Ijg8Xs2xYjEeWcpGKW7dqs5qcmJaGJkicC6+s61X6uHQEeW/
	 k4f2Ap9LdMIZG7QInW7SdU5+TI0BG2d4+krdOxl3C35+xZlXPLdCOQwn+o92dCGSsNGl7
	 nDUUuWq0+lMCk5/o1C63oxpNcsJwHTR+3COJ+tcaKtQ9c7le7VEPwRjeMBhzCHehPq5Xq
	 90o7uozxOb/tRdrFxYnwQ1ZNXWId1rlDFl/mvVduFrBCBwVd5aXrk7qYw0syB647NuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259517;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qKHVIMaOU2CMFNXxUPBuuFg1xraNtqxWYpJuc2UD+94=;
	b=DSAg5wee/6k8+7REFtrgjLPr/Gky3BoDhRRpLA3I4y+Sf4mR2o1v1J/I7XvqzGemcKOq
	 MxRTjAnft9urmFxi2U8gSbiv78Ts95lHt1roGEEtQIIpXuW5vdUbAUlpr2UrqzneC2DOr
	 uXuBMTcnU+FdQ4FYBGa0c8uGSU4LIsk2L8uqGY55UJSmWPnN5+528aDkOQZ/z57Wnt2q5
	 toA2xng3+p4RUrvLUGd3GsvjTyPsIEXorXDUpOKIX4gPIv+8uEY2rahOFSVtAI1CXaWJx
	 VxbEfswcs3Du/CR2HGjx8Ui78qhMZin0pEyQa55X7gFXk51aE3usvofdrgmjOlg08og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JdR5Z5AA;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC64260A3837;
	Mon, 14 Dec 2026 14:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC64260A3837
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JdR5Z5AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259513;
	bh=qKHVIMaOU2CMFNXxUPBuuFg1xraNtqxWYpJuc2UD+94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JdR5Z5AApG1n0c1zab4WUTsoMlMkLzYLNI1BL+K9yPVX2EcWqrP/xRpdyeLyM5jQa
	 em8Ebw9gVuudZfP94SZyhNw7WPaA0Z6irX7QiSpkdVzh1KcyzUUSaNNaf1vv8Gp685
	 W+z/UBxKd7o7RvpVc/QKVyZXZNDigBY1VaAqEpxhQgDGAVZpr1hgqlilcWIVrbzGFE
	 ncWtNtD3t72fG6PKGhv64TQ9IKr/UcBjpmQbcAO3a4K7NbTnG+hPtCM9ISSRPN3IBO
	 FszUVETO7xKhAVtacSnejNraZq2Kro2JC8QEiXQyI4eopct7NgieD0U84bJJZmOYFH
	 Pob6ibDrnAtmA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yx6CbmzgcF;
	Mon, 14 Dec 2026 09:45:13 -0500 (EST)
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
Subject: [PATCH v16 16/58] sched/deadline: Admit a sleeping task in the root domain it runs in
Date: Mon, 14 Dec 2026 09:44:27 -0500
Message-ID: <8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com>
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
 kernel/sched/deadline.c | 45 ++++++++++++++++++++++++++++++-----------
 kernel/sched/sched.h    |  3 ++-
 kernel/sched/syscalls.c | 31 +++++++++++++++++++++++-----
 3 files changed, 61 insertions(+), 18 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 0f57169bf514..0af8d23fe718 100644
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
-	    p->dl.dl_bw_gen == dl_bw_gen)
-		return p->dl.dl_bw_cpu;
-	return task_cpu(p);
+	int rec = READ_ONCE(p->dl.dl_bw_cpu);
+	unsigned int cpu;
+
+	if (task_has_dl_policy(p) && READ_ONCE(p->dl.dl_bw) && rec >= 0 &&
+	    READ_ONCE(p->dl.dl_bw_gen) == READ_ONCE(dl_bw_gen))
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
@@ -4402,9 +4420,12 @@ void sched_dl_do_global(void)
  * allocated bandwidth to reflect the new situation.
  *
  * This function is called while holding p's rq->lock.
+ *
+ * @admit_cpu is the CPU whose root domain the span check of
+ * __sched_setscheduler() tested, or nr_cpu_ids if it tested none.
  */
 int sched_dl_overflow(struct task_struct *p, int policy,
-		      const struct sched_attr *attr)
+		      const struct sched_attr *attr, unsigned int admit_cpu)
 {
 	u64 period = attr->sched_period ?: attr->sched_deadline;
 	u64 runtime = attr->sched_runtime;
@@ -4434,7 +4455,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 */
 	counted = task_has_dl_policy(p) && p->dl.dl_bw_cpu >= 0 &&
 		  p->dl.dl_bw_gen == dl_bw_gen;
-	cpu = dl_task_admit_cpu(p);
+	cpu = admit_cpu < nr_cpu_ids ? admit_cpu : dl_task_admit_cpu(p);
 	dl_b = dl_bw_of(cpu);
 
 	/*
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 0fb0d7c105d7..fab407b1a523 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -354,7 +354,8 @@ struct dl_bw {
 extern void init_dl_bw(struct dl_bw *dl_b);
 extern int  sched_dl_global_validate(void);
 extern void sched_dl_do_global(void);
-extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr);
+extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr,
+			      unsigned int admit_cpu);
 extern void __setparam_dl(struct task_struct *p, const struct sched_attr *attr);
 #ifdef CONFIG_RT_MUTEXES
 /*
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index c56c2b8fe41c..107d640f7a9d 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -533,6 +533,7 @@ int __sched_setscheduler(struct task_struct *p,
 	int queue_flags = DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	struct rq *rq;
 	bool dl_locked = false;
+	unsigned int dl_cpu;
 
 	/* The pi code expects interrupts enabled */
 	BUG_ON(pi && in_interrupt());
@@ -647,6 +648,7 @@ int __sched_setscheduler(struct task_struct *p,
 		goto unlock;
 	}
 change:
+	dl_cpu = nr_cpu_ids;
 
 	if (user) {
 #ifdef CONFIG_RT_GROUP_SCHED
@@ -664,15 +666,28 @@ int __sched_setscheduler(struct task_struct *p,
 #endif /* CONFIG_RT_GROUP_SCHED */
 		if (dl_bandwidth_enabled() && dl_policy(policy) &&
 				!(attr->sched_flags & SCHED_FLAG_SUGOV)) {
-			struct root_domain *rd = rcu_dereference_root_domain(rq->rd);
+			struct root_domain *rd;
+			cpumask_t *span;
+
+			/*
+			 * Test the root domain in which @p will run. A
+			 * sleeping task can still be on a CPU of another
+			 * root domain. Pass the CPU to sched_dl_overflow(),
+			 * so that it admits @p in the same root domain. CPU
+			 * hotplug changes cpu_active() without the rq lock. A
+			 * second call could pick another CPU.
+			 */
+			dl_cpu = dl_task_admit_cpu(p);
+			rd = rcu_dereference_root_domain(cpu_rq(dl_cpu)->rd);
+			span = rd->span;
 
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
@@ -766,7 +781,7 @@ int __sched_setscheduler(struct task_struct *p,
 	 */
 	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
 	    (dl_policy(policy) || task_has_dl_policy(p)) &&
-	    sched_dl_overflow(p, policy, attr)) {
+	    sched_dl_overflow(p, policy, attr, dl_cpu)) {
 		retval = -EBUSY;
 		goto unlock;
 	}
@@ -1209,6 +1224,8 @@ SYSCALL_DEFINE4(sched_getattr, pid_t, pid, struct sched_attr __user *, uattr,
 
 int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 {
+	unsigned int cpu;
+
 	/*
 	 * If the task isn't a deadline task or admission control is
 	 * disabled then we don't care about affinity changes.
@@ -1228,9 +1245,13 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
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

