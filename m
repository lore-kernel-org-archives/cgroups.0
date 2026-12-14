Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259521;
	b=jkygB1dFTbkJzR3EiIUx9JvdVoSN9ajiptABPSzZJxffGOIkodtv+LB6dZZIoX2ArR/1
	 Jie3xLTe3/cMUcr7I2zbJGQhDJvz5BZlqba3o7vO0qpF69u0SCT4IjediUGe4hk1Z4OOx
	 NhqtBIlYlEP40XTCEIflYYEFpx/5q+0fbfMU3svkqXkr32OhB0yXzafelIVkivJkfG3+a
	 B369hODCSBL/CNDd9H93G9CWbGN/CFndPOk5zRBYwqZzetkDunWwHdybGnV+H8wQd4vXX
	 B8eeWVqki4NjhYUJ6lyJTGeA++a3JyPiI7W/tcT2uyZUgr1ZL+i0mYYP70svDpBGN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259521;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+bhLs9MASOZv+EsH8OpW3TxDxqRPlqHAMjCdtWdfb+Y=;
	b=DEHB+OI5g0N7klXCRrXk3xfCxzouTCsVIvv0uRdXNYc2XLtGMT1vLaxTxFU+kNpc1n/P
	 14RT6PdoaPAfNTcKrwl1Kyh7ZtILT+fpC6Cw5UoeF88UXV/lwyZ/en2npBWX1ootBFylp
	 0jVl5x2YKbNzDphq6BRjPFKifUTyxC6zf2yuEXHCPOURzPR5wLMtLzUULokqhuxS9Vj1i
	 14Sceh8bzFM6Uso5GfcUfEVD3v5UZx6vv+epE3l0yL9OTQdJHvaNV2Ty9iBR/ndQlZHcj
	 UvwOBTJcVDqnR3a8I3R8G6XRbKuTva6i+haxPLHglGhwXT+hTdRj019dxODn6fngY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KRK+3l3A;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42BE606A6B7;
	Mon, 14 Dec 2026 14:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42BE606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KRK+3l3A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259515;
	bh=+bhLs9MASOZv+EsH8OpW3TxDxqRPlqHAMjCdtWdfb+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KRK+3l3Adfimm1WH3yB0B5QU8cZEdEJ7KFkqVfRZVAVmep/2Ph73pckOQrwt9juuH
	 89zBvQf3b0pUv0zlGo3b8nfidX/gqC5uB71xNILmvgD8O4ahcCo//mT85qeeqkTV4U
	 i90LGL8G1XSCyFnCln5Yp/0t0iyl908W+PswHS0EKFgME0iB9h9LJlMhJf7+I1qb2m
	 qLQIz9hyFV4xyYGDBvqkO/wb0qmTH0EeymKIYxe58y3kvUJVYL+dr1+f6L4S+1lw6b
	 7EMuBmFfDcbjixHx9dItegUPLHJM0Zzaj1Fr4IsyG2whOb3AEOXwq8UaryvWFteNc6
	 ff362DkYTNHSA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yz36RhzgF8;
	Mon, 14 Dec 2026 09:45:15 -0500 (EST)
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
Subject: [PATCH v16 25/58] sched/deadline: Add dl_task_bw_reserve_cpu()
Date: Mon, 14 Dec 2026 09:44:36 -0500
Message-ID: <4ea29d6f0fe1857bf0da4ad1e79c3d22ae842405.1797258820.git.mathieu.desnoyers@efficios.com>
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

A cpuset attach reserves the bandwidth of a moving deadline task in the
root domain of the first active CPU of the destination cpuset. With
isolcpus=domain, the root cpuset holds CPUs of two root domains. The
task can then run in the other one. The next patch makes
cpuset_can_attach() choose the CPU from each task's new mask. Add the
functions it needs first. Nothing calls them yet: no functional change.

dl_task_bw_reserve_cpu() returns the CPU that the move should record in
dl_bw_cpu, the CPU whose root domain counts the task's bandwidth. It
saves that CPU with the task. Like the move, it keeps the new mask
within the task's user affinity, if they intersect. It takes the first
of these that applies:
 - No CPU for a special entity, or for a task boosted into the class
   with no bandwidth of its own. No root domain counts their bandwidth.
 - No CPU, if the new mask holds an active CPU of the root domain that
   counts it. This test replaces dl_task_needs_bw_move(), which the
   next patch removes.
 - The CPU the task is on, if the new mask holds it. The move leaves
   the task there.
 - The first active housekeeping CPU of the new mask. The task then
   stays off the CPUs of isolcpus=domain.
 - The first active CPU of the new mask.

The default root domain spans the CPUs of an isolated partition, and
the offline CPUs. The mask of a move to the root cpuset also holds the
offline CPUs. So the tests look at active CPUs only. Otherwise, a task
that leaves an isolated partition for the root cpuset would stay
counted in the default root domain. It no longer runs there.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h          |  6 +++
 include/linux/sched/deadline.h | 11 +++++
 kernel/sched/deadline.c        | 83 ++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e49975eca0d3..7c272135176a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -755,10 +755,16 @@ struct sched_dl_entity {
 	 * @dl_bw_gen is the value of the global rebuild counter, dl_bw_gen,
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
+	 *
+	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
+	 * in progress reserved room for the bandwidth, or -1.
+	 * cpuset_can_attach() sets it, and cpuset_attach_task() moves the
+	 * bandwidth there.
 	 */
 	struct list_head		dl_departed_node;
 	int				dl_bw_cpu;
 	unsigned int			dl_bw_gen;
+	int				dl_bw_resv_cpu;
 
 	/*
 	 * Bits for DL-server functionality. Also see the comment near
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index fb0f51b29f9f..25fc04707f3f 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -56,6 +56,17 @@ extern void lockdep_assert_dl_accounting_held(void);
  */
 extern bool dl_task_needs_bw_move(struct task_struct *p,
 				  const struct cpumask *new_mask);
+/*
+ * Return the CPU that a move of DL task @p to @new_mask should store in
+ * p->dl.dl_bw_cpu, and save it in p->dl.dl_bw_resv_cpu. Return -1 if no
+ * bandwidth moves. Like the move, keep within the user affinity of @p.
+ * cpuset_can_attach() reserves room in the root domain of that CPU, and
+ * cpuset_attach_task() moves the bandwidth there.
+ */
+extern int dl_task_bw_reserve_cpu(struct task_struct *p,
+				  const struct cpumask *new_mask);
+extern int dl_task_bw_reserved_cpu(struct task_struct *p);
+extern void dl_task_bw_unreserve(struct task_struct *p);
 
 extern bool dl_task_clear_overrun(struct task_struct *p);
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 35af8fb9ad73..ada78fecb30e 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3816,6 +3816,88 @@ bool dl_task_needs_bw_move(struct task_struct *p,
 	return !cpumask_intersects(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask);
 }
 
+/*
+ * Return the CPU that a move of @p to the CPUs of @new_mask should record
+ * with its bandwidth. That is the CPU @p is on, if @p can stay there. Else
+ * it is the first active CPU of @new_mask, a housekeeping one if there is
+ * one. Return -1 if no bandwidth moves. The caller holds the rq lock of
+ * @p.
+ */
+static int __dl_task_bw_move_cpu(struct task_struct *p,
+				 const struct cpumask *new_mask)
+{
+	unsigned int cpu;
+
+	/*
+	 * No root domain counts the bandwidth of a special entity:
+	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
+	 * A task boosted into the class with no bandwidth of its own has
+	 * nothing to move.
+	 */
+	if (!dl_task(p) || dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
+		return -1;
+
+	/*
+	 * Test the active CPUs only. The default root domain and the mask
+	 * of a move to the top cpuset both hold the offline CPUs. For a
+	 * task counted in the default root domain, they would always
+	 * intersect.
+	 */
+	cpu = dl_task_root_domain_cpu(p);
+	if (cpumask_intersects_and(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span, new_mask,
+				   cpu_active_mask))
+		return -1;
+	/*
+	 * Prefer the CPU @p is on, if the new mask holds it: the move leaves
+	 * @p there. A task moved while asleep is still on its old CPU. So that
+	 * CPU can be outside the root domain that counts @p.
+	 */
+	cpu = task_cpu(p);
+	if (cpu_active(cpu) && cpumask_test_cpu(cpu, new_mask))
+		return cpu;
+	cpu = cpumask_first_and_and(new_mask, cpu_active_mask,
+				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	if (cpu >= nr_cpu_ids)
+		cpu = cpumask_any_and(new_mask, cpu_active_mask);
+	return cpu < nr_cpu_ids ? (int)cpu : -1;
+}
+
+int dl_task_bw_reserve_cpu(struct task_struct *p, const struct cpumask *new_mask)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+	int cpu;
+
+	/* Like __set_cpus_allowed_ptr(), keep within the user affinity. */
+	rq = task_rq_lock(p, &rf);
+	if (p->user_cpus_ptr &&
+	    cpumask_and(rq->scratch_mask, new_mask, p->user_cpus_ptr))
+		new_mask = rq->scratch_mask;
+	cpu = __dl_task_bw_move_cpu(p, new_mask);
+	WRITE_ONCE(p->dl.dl_bw_resv_cpu, cpu);
+	task_rq_unlock(rq, p, &rf);
+	return cpu;
+}
+
+/* Return the CPU that dl_task_bw_reserve_cpu() saved with @p, or -1. */
+int dl_task_bw_reserved_cpu(struct task_struct *p)
+{
+	return READ_ONCE(p->dl.dl_bw_resv_cpu);
+}
+
+/* Forget the CPU that dl_task_bw_reserve_cpu() saved with @p. */
+void dl_task_bw_unreserve(struct task_struct *p)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+
+	if (READ_ONCE(p->dl.dl_bw_resv_cpu) < 0)
+		return;
+	rq = task_rq_lock(p, &rf);
+	WRITE_ONCE(p->dl.dl_bw_resv_cpu, -1);
+	task_rq_unlock(rq, p, &rf);
+}
+
 /* Assumes rq->lock is held */
 static void rq_online_dl(struct rq *rq)
 {
@@ -4757,6 +4839,7 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	dl_se->pi_se = dl_se;
 #endif
 	WRITE_ONCE(dl_se->dl_bw_cpu, -1);
+	WRITE_ONCE(dl_se->dl_bw_resv_cpu, -1);
 	INIT_LIST_HEAD(&dl_se->dl_departed_node);
 }
 
-- 
2.47.3

