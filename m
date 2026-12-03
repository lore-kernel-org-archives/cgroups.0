Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310004;
	b=pqggzVDYKXWtL2x1EigIuC/zo7tttPNBPsod9Jq1mAkgiT5NMqR/swLFS9dpqVqldki8
	 9vKo9a7c0JMUWclx8IJP6+Xze8Y97xm19RdtLdWhjv8Ly4F73egNRJz1mTTSTwFVDomvf
	 d7cEPirPzR6jJXjkvruobEtkRDXTZwd38RzKPQa1KCDibIA8Z4jFCZDcNlrlo1mkS3BKx
	 OpaU/Lv/d0L0UhPztaX94Vxd11G2nSgxCxdQkHDqDcTwHAFiG9V/F9MRYUAJlFQyhAmiW
	 O6v+r3Cyut5BrdzEN1FGkHcL2AUhznqbwV9LK+qM7xTNlAG1kKAsjU7Cbsl4nnKAogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QypWIgmNTjFQOOmCauhBQAEagVB0VapWTuD2gK5ORcU=;
	b=CShY56uaFGrf7JemHHKxVzfcCg6nJsa/Z+oWAWsjRK7wEQoBLaWSr8ac3F5xNFKKr0ms
	 ZSKThB90nPesKzdmw+4d3siuYwjjJwDe88y5w7dh1NLw1krT4wYKXkMOh3dsGAjrjXnic
	 iW6ag9i5YbiEEbDXnoC9TRe/8NtPAqzDgOThx0vPuabUZ6QrP7ONkXJlHzmzDKtkaAJp6
	 /B9A+1e92KlLhxIuCsPFadYSPizFmoDrPHqztb0ONKawDc5f1elTccKD6SB1aoekLm93y
	 Q9YIaEZTiV0JjzFP3m2R8snJiosoo5HLGvNvB4ZDRMFJOCUlKLtYWuRaXFo/u/qgLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rUgYbGsV;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF9F606B3BF;
	Thu,  3 Dec 2026 15:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF9F606B3BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rUgYbGsV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796310002;
	bh=QypWIgmNTjFQOOmCauhBQAEagVB0VapWTuD2gK5ORcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rUgYbGsVY/JTxGS0d10Q9rJ1DdQStFGj1J4f1VXoOE/CJW4Tux4u7p+AeyBh04I/I
	 ULgGA9mIjMUsOukSVWLqB+VoNNQj8EeFexLiNhJBjN8+zqjBaEHbax0Zmnmc9Dex2B
	 N82CUW5/L7/u1TXItBHDqv7GDh4612PEAgTy8JdboqWCjRK8eWLqRBWhzbEugiT6dT
	 v2EHOYCRu/IXISSSDW0tTdiX5KojpjtpEOP8+oUBYKJ25kkKiDvD6YBb+0K1BtyMxe
	 aXsxzV8V0TfehHE2XFYkpI3gOpXNtXT310IR2JtNXD0hP96M6pOh1ptE0O+bjnllHH
	 Gxj3+77s0bodg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2605:8d80:7180:6739:ac39:5d4:4093:61c6])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jgHq473sTzb2l;
	Thu, 03 Dec 2026 10:00:00 -0500 (EST)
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
	brauner@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v14 34/39] sched/deadline: Count a task that departs while a rebuild walks the tasks
Date: Thu,  3 Dec 2026 09:58:48 -0500
Message-ID: <24df95552195c057ff0b0b95a0245bad8d27dd5b.1796296313.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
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

dl_rebuild_rd_accounting() rebuilds the root domains' accounting in
two steps. First, dl_clear_root_domains() clears the root domains.
Then it puts back the bandwidth of the departed tasks, which left
SCHED_DEADLINE or died before their 0-lag time. Second, the walk of the
task list counts each deadline task.

A task can leave the class after the clear, before the walk reaches
it: priority inheritance can deboost it. The walk then finds a task
out of the class, and skips it. Neither step counts its bandwidth. The
comment above dl_departed_list lists this as a known gap.

In this example, the deadline task W waits with a timeout on an
rt_mutex that T holds. T was a deadline task too. While W boosted it,
sched_setattr() switched T to SCHED_OTHER. The boost keeps T in the
class, with its bandwidth. W runs on CPU 1. CPU 0 rebuilds the
accounting, for example after a write to cpuset.cpus.partition.

  CPU 0                                  CPU 1
  -----                                  -----
  dl_rebuild_rd_accounting()
    dl_clear_root_domains()
      clear total_bw
      put back the departed tasks
                                         W times out: remove_waiter()
                                           rt_mutex_setprio(T)
                                             switched_from_dl(T)
                                               dl_task_depart(T)
                                                 T joins the departed list
    walk of the task list reaches T
      T is out of the class: skip it

total_bw then misses the bandwidth of T until its 0-lag time. Meanwhile,
sched_setattr() can admit tasks beyond the capacity of the root domain.

Fix this by counting such a task in dl_task_depart(), as the walk
would have. dl_bw_move_blocked() already tells whether the walk has yet
to reach the task. The new dl_task_count_cpu() picks the CPU as the
walk does in dl_task_rebuild_cpu(). But it does not ask the cpuset for
the CPUs of the task. That needs cpuset_mutex, and dl_task_depart()
runs under the rq lock. If no CPU of the mask of the task is active,
leave the task out. A rebuild drops a bandwidth in the same way when
the CPU recorded with it is no longer active.

A task that dies in the same window departs too. The walk counted it
from the departed list, unless release_task() had taken it off the
task list. dl_task_depart() now counts it in both cases.

This was found by reading the code, and by a Spin model of the
accounting. The pi_deboost_during_rebuild case of deadline_bw_test
races the timeout with the rebuild. "selftests/sched: Test PI against
hotplug and rebuilds in deadline_bw_test", later in this series, adds
the case. The runs used v13 of this series, which had an earlier
version of this fix. The case failed in 35 of 43 runs without the fix,
and passed in 35 of 35 with it.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 77 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 65 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 871507b37759..02c6e2c20027 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -223,6 +223,8 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
 	       cap_scale(dl_b->bw, cap) < dl_b->total_bw - old_bw + new_bw;
 }
 
+static unsigned int dl_task_count_cpu(struct task_struct *p);
+
 /*
  * A task that leaves SCHED_DEADLINE, or dies, before its 0-lag time keeps
  * its bandwidth in total_bw until that time. Then the inactive timer
@@ -253,12 +255,14 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  * harmless.
  *
  * A rebuild drops the bandwidth when the CPU recorded is no longer
- * active. It also drops the bandwidth of a task that dies while the
- * rebuild runs. The walk of the task list does not find that task, and
- * it was not dead yet when the list was put back. The same happens to a
- * task that priority inheritance deboosts while the rebuild runs. It was
- * in the class when the list was put back, and out of it when the walk
- * reaches it.
+ * active. It also drops the bandwidth of a task that release_task()
+ * took off the task list, if its last schedule comes after the walk.
+ * The walk does not find that task, and it was not on the departed
+ * list when the list was put back.
+ *
+ * A task can also depart after the list was put back, and before the
+ * walk reaches it. Priority inheritance can deboost it, or it can die.
+ * dl_task_depart() then counts it, as the walk would have.
  *
  * dl_departed_lock protects the list and both counts. Take it with
  * interrupts disabled, under the task's rq lock or pi_lock or in the
@@ -376,6 +380,23 @@ bool dl_task_holds_bw(struct task_struct *p)
 	return dl_se_holds_bw(&p->dl);
 }
 
+/*
+ * Add the bandwidth of @p to the root domain of @cpu, for a task that no
+ * root domain counts now. Record @cpu, and date the record with the
+ * current dl_bw_gen. The caller holds dl_departed_lock.
+ */
+static void dl_task_count_bw(struct task_struct *p, int cpu)
+{
+	struct dl_bw *dl_b = dl_bw_of(cpu);
+
+	lockdep_assert_held(&dl_departed_lock);
+	raw_spin_lock(&dl_b->lock);
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
+	raw_spin_unlock(&dl_b->lock);
+	dl_record_bw_cpu(&p->dl, cpu);
+	p->dl.dl_bw_gen = dl_bw_gen;
+}
+
 /*
  * Put @p on dl_departed_list. The root domain of the CPU recorded with it
  * keeps its bandwidth. @p leaves SCHED_DEADLINE, or dies, before its
@@ -400,6 +421,20 @@ static void dl_task_depart(struct task_struct *p)
 	if (dl_se->dl_bw_gen == dl_bw_gen && !dl_bw_rebuilding() && cpu_active(cpu) &&
 	    cpu_rq(cpu)->rd == cpu_rq(dl_se->dl_bw_cpu)->rd)
 		dl_record_bw_cpu(dl_se, cpu);
+	/*
+	 * dl_clear_root_domains() counted the departed tasks, and the walk
+	 * of the task list counts the deadline tasks. A task that departs
+	 * after the clear, before the walk reaches it, would be counted by
+	 * neither. Count it here, on the CPU the walk would have picked. If
+	 * no CPU of its mask is active, leave it out. While the sched domains
+	 * are rebuilt, the clear is still ahead, and finds the task on the
+	 * list.
+	 */
+	if (dl_bw_move_blocked(p) && !dl_bw_rebuilding()) {
+		cpu = dl_task_count_cpu(p);
+		if (cpu < nr_cpu_ids)
+			dl_task_count_bw(p, cpu);
+	}
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
 
@@ -4404,13 +4439,16 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
  * throttled task and its bandwidth on any active CPU. The task runs there
  * until it blocks. Inside a rebuild, that move leaves the record on the
  * CPU that went offline.
+ *
+ * With @ask_cpuset, ask the cpuset for the CPUs of @p if no CPU of its
+ * mask is active. That needs cpuset_mutex.
  */
-static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
+static unsigned int __dl_task_rebuild_cpu(struct task_struct *p, bool ask_cpuset)
 {
 	struct cpumask *msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
 	/*
 	 * Read the record once. The last schedule of a dead task clears it
-	 * under its rq lock, and the caller holds only the pi_lock.
+	 * under its rq lock, which some callers do not hold.
 	 */
 	int recorded = READ_ONCE(p->dl.dl_bw_cpu);
 	unsigned int cpu;
@@ -4427,7 +4465,7 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
 	if (cpu_active(cpu) && task_on_rq_queued(p) &&
 	    (cpu == recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
 		return cpu;
-	if (cpumask_empty(msk)) {
+	if (cpumask_empty(msk) && ask_cpuset) {
 		dl_get_task_effective_cpus(p, msk);
 		cpumask_and(msk, msk, cpu_active_mask);
 	}
@@ -4460,6 +4498,22 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
 	return cpumask_first(msk);
 }
 
+static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
+{
+	return __dl_task_rebuild_cpu(p, true);
+}
+
+/*
+ * Return the CPU on which the walk of the task list would count @p, for a
+ * task counted outside the walk. Unlike the walk, do not ask the cpuset.
+ * Return nr_cpu_ids if no CPU of the mask of @p is active. The caller must
+ * disable interrupts.
+ */
+static unsigned int dl_task_count_cpu(struct task_struct *p)
+{
+	return __dl_task_rebuild_cpu(p, false);
+}
+
 /* From dl_rebuild_rd_accounting(), under the locks it asserts. */
 void dl_add_task_root_domain(struct task_struct *p)
 {
@@ -4502,9 +4556,8 @@ void dl_add_task_root_domain(struct task_struct *p)
 	 * dl_clear_root_domains() put it back as a departed task, and
 	 * priority inheritance boosted it into the class since. Or it died
 	 * since the rebuild started, and dl_task_release_bw() released its
-	 * bandwidth. A task that died since with its 0-lag time ahead is on
-	 * the departed list. Count it in the root domain of the CPU
-	 * recorded, if that CPU is active.
+	 * bandwidth. Or it departed before the walk reached it, and
+	 * dl_task_depart() counted it.
 	 */
 	if (p->dl.dl_bw_gen == dl_bw_gen)
 		goto unlock;
-- 
2.47.3

