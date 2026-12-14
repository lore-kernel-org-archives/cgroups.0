Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259534;
	b=yRn/yaXM5PUGkeD8glOKWlCHne3hLRPfBorI74Bh3hi5qR+XZnXg1r/kiwZxV1ZZA12j
	 kRk4O9qU7eCPnDFCZpqoVmaV4bFFsmsKSClemQF3C6Pd0ad+WFY5dYX93QQ6rcF2m3OzM
	 FLZKem8+7JTgvCsMfYwUu/pPZMc6BSVykk5cgK6sktIMbvcYYevc2iOmiTQGwgHde5AGa
	 MmbYvs2LuN+sR6ut98cFx7XzXhdjhVvF2h39mlFIeyvf6k45J4Cg9cZ1rddyEQ7ayNK6d
	 HX083m8N/9CHv0BnzNBM6/20AgYDw8h2ZkhL1epsISuTV0CTorJVo289X3Nvwl9TfiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63cgZ7LXv+zuNtGDlSaAikc9fOlPnXkBlBozVYT/QtI=;
	b=yoYoN6pxD5emqHNAqJu32zjvAxIGhQPguq7dyEqXMd8qPpKENpxJuL8dgBWVl/6wtVfM
	 t0j3jW2ZdnOQzfLzP9XFGEJ9Q0neyAl8Raj5Nhf+e/KMoELGULcejKXq+6NXNiM6a0skr
	 8dN+rNN2skZhlyFnKsoV4z+5tz2etS2uZ2GStY98kyBYxR/M/xhQRgwf230pRocnNCvkd
	 04+1BcYlnhCAfRBwHlf/zsFl4/tZQe7mvpZhZ428pyjMNuCy8BT436O3W53ugRTlBOueG
	 dm7zl/DWXHDrR/+TA8WzkLb6YAO9vA7MrCWl/GnselIEXDwVFiSPzfvqBkVTjC7/3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vGt5GP8z;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E726606E7E3;
	Mon, 14 Dec 2026 14:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E726606E7E3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vGt5GP8z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259520;
	bh=63cgZ7LXv+zuNtGDlSaAikc9fOlPnXkBlBozVYT/QtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vGt5GP8zRB4ye94uT90sRMWKuJ8ZDsEcSvJHHOVrWnCNk+RtDzOa9QW8Eb/rwlYrP
	 +GfyZ3VLSNzTE7TXmRkqwfa/Nnch7RaDzvbQcEwEo5q0V7KzaGidcoMkitMvjRtSsV
	 L96D4pCc35dpk9yIcgADe/ncDeKs8raYcvRIq+o5FauR2iHALpDqBjSQLOM+1RC0w1
	 j+dXEsCn18S/hiiHDv3KVyGG8ibkvLtBy1DOEobqwmOaIp4YWYSxBLIszHhOZ1B9XZ
	 v1n85bcx6moEdIHoWzbEG8tMqB48kT+2Hs4OeMrqfO35zWhoLuVvRp2Vi8VjIP6gFM
	 argjKonD+T2Dw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z421L5zg0b;
	Mon, 14 Dec 2026 09:45:20 -0500 (EST)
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
Subject: [PATCH v16 51/58] sched/deadline: Count a task that departs while a rebuild walks the tasks
Date: Mon, 14 Dec 2026 09:45:02 -0500
Message-ID: <5aeed107ac7f8a83325ad5955648041bb4faf1ac.1797258820.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the root domains' accounting first clears them. Then it
walks the task list, and counts each deadline task. Since
"sched/deadline: Keep departing bandwidth across a root domain
rebuild", earlier in this series, the clear also puts back the
departed tasks. These left SCHED_DEADLINE, or died, before their 0-lag
time.

The rebuild holds the locks that sched_setattr() takes to change a
policy into or out of SCHED_DEADLINE. So no such change lands between
the clear and the walk. But two departures take none of these locks.
If one lands in that window, neither step counts the task:
- A priority inheritance deboost, or sysrq-n, takes the task out of
  the class. The walk skips it.
- The task dies, and release_task() takes it off the task list. The
  walk does not find it.

In this example, the deadline task T holds an rt_mutex. The deadline
task W waits on it with a timeout, and boosts T. T is then switched to
SCHED_OTHER, but the boost keeps it in the class. CPU 0 rebuilds the
accounting after a write to cpuset.cpus.partition.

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
Deadline tasks that use all their runtime would then miss deadlines.

Fix this by counting such a task in dl_task_depart(), on the CPU the
walk would pick, and by recording that CPU for the release. When no
CPU of the task's mask is active, the walk reads its cpuset.
dl_task_depart() then reads it with the helper of "cgroup/cpuset: Add
cpuset_cpus_allowed_rcu()".

This was found by reading the code, and by a Spin model. The case
pi_deboost_during_rebuild of "selftests/sched: Test a deboost during a
rebuild in deadline_bw_test" fails without this fix. It passes with
the whole series.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 98 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 82 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index abc449acae50..ee59ec923897 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -215,6 +215,8 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
 	       cap_scale(dl_b->bw, cap) < dl_b->total_bw - old_bw + new_bw;
 }
 
+static unsigned int dl_task_count_cpu(struct task_struct *p);
+
 /*
  * A task that leaves SCHED_DEADLINE, or dies, before its 0-lag time keeps
  * its bandwidth in total_bw until that time. Then the inactive timer
@@ -253,14 +255,14 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, u64 old_bw, u64 new_bw)
  *
  *  - The root domain has no active CPU left.
  *  - The task leaves the class while the sched domains are rebuilt,
- *    for example at the end of a boost. If it leaves after the clear,
- *    the walk finds it out of the class. If it leaves before the clear,
- *    on a CPU that is not active, the clear drops it:
- *    dl_bw_rebuild_begin() ran before the task joined the list, so it
- *    recorded no active CPU for it.
- *  - The task dies while the rebuild runs, and is reaped before the walk
- *    starts. The walk does not find it, and it was not dead yet when the
- *    list was put back.
+ *    after dl_bw_rebuild_begin(), and its recorded CPU goes offline.
+ *  - release_task() takes the task off the task list, and its last
+ *    schedule comes after the walk. The walk does not find the task, and
+ *    it was not on the departed list when the list was put back.
+ *
+ * A task can also depart after dl_clear_root_domains(), and before the
+ * walk reaches it. Priority inheritance can deboost it, or it can die.
+ * dl_task_depart() then counts it, as the walk would have.
  *
  * dl_departed_lock protects the list, dl_bw_gen, and the dl_bw_cpu and
  * dl_bw_gen of each task. sched_dl_overflow() also writes the dl_bw_cpu
@@ -418,6 +420,24 @@ bool dl_task_holds_bw(struct task_struct *p)
 	return dl_se_holds_bw(&p->dl);
 }
 
+/*
+ * Add the bandwidth of @p to the root domain of @cpu, for a task that no
+ * root domain counts now. Record @cpu, and set the dl_bw_gen of @p to
+ * dl_bw_gen, so that the walk skips @p. The caller must hold
+ * dl_departed_lock.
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
+	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+}
+
 /*
  * Put @p on dl_departed_list. The root domain of the CPU recorded with @p
  * keeps the bandwidth of @p. @p leaves SCHED_DEADLINE, or dies, before its
@@ -428,11 +448,24 @@ bool dl_task_holds_bw(struct task_struct *p)
 static void dl_task_depart(struct task_struct *p)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
+	int cpu;
 
 	lockdep_assert_irqs_disabled();
 	guard(raw_spinlock)(&dl_departed_lock);
 	if (!list_empty(&dl_se->dl_departed_node) || dl_se->dl_bw_cpu < 0)
 		return;
+	/*
+	 * Count @p now if it departs after dl_clear_root_domains(), before
+	 * the walk of the task list reaches it, as the walk would have. See
+	 * the comment above dl_departed_list. While the sched domains are
+	 * rebuilt, the clear has not run yet. It will find @p on the list,
+	 * so count nothing then.
+	 */
+	if (dl_bw_move_blocked(p) && !dl_bw_rebuilding()) {
+		cpu = dl_task_count_cpu(p);
+		if (cpu < nr_cpu_ids)
+			dl_task_count_bw(p, cpu);
+	}
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
 
@@ -4408,7 +4441,8 @@ void __init init_sched_dl_class(void)
  * CPUs isolated at boot, put the active isolated CPUs instead. @cpus is
  * then empty if all the CPUs isolated at boot are offline.
  */
-static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cpus)
+static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cpus,
+				       bool cpuset_locked)
 {
 	const struct cpumask *hk_msk;
 
@@ -4434,9 +4468,13 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
 	 * take those of the closest ancestor that has one, up to the top
 	 * cpuset. @cpus then holds an active CPU. But that ancestor can be
 	 * outside the partition of @p, so its CPUs can be in another root
-	 * domain.
+	 * domain. Without cpuset_mutex, a change of the cpusets in
+	 * progress can make the CPUs stale.
 	 */
-	cpuset_cpus_allowed_locked(p, cpus);
+	if (cpuset_locked)
+		cpuset_cpus_allowed_locked(p, cpus);
+	else
+		cpuset_cpus_allowed_rcu(p, cpus);
 }
 
 /*
@@ -4475,13 +4513,16 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
  * on if it is a candidate. Else take the first candidate, a housekeeping
  * one if there is one. A task on isolated CPUs that all went offline can
  * have no candidate at all.
+ *
+ * @cpuset_locked tells whether the caller holds cpuset_mutex, for the
+ * read of the cpuset when no CPU of the mask of @p is active.
  */
-static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
+static unsigned int __dl_task_rebuild_cpu(struct task_struct *p, bool cpuset_locked)
 {
 	struct cpumask *msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
 	/*
-	 * Read the record once. The caller holds only the pi_lock. Under the
-	 * rq lock of @p, the release of a task that died or left the class
+	 * Read the record once. Some callers do not hold the rq lock of @p.
+	 * Under that lock, the release of a task that died or left the class
 	 * clears the record. It runs at the last schedule of a dead task, or
 	 * later in the inactive timer.
 	 */
@@ -4494,7 +4535,7 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
 	    (cpu == recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
 		return cpu;
 	if (cpumask_empty(msk)) {
-		dl_get_task_effective_cpus(p, msk);
+		dl_get_task_effective_cpus(p, msk, cpuset_locked);
 		cpumask_and(msk, msk, cpu_active_mask);
 	}
 	if (recorded >= 0) {
@@ -4518,6 +4559,29 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
 	return cpumask_first(msk);
 }
 
+static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
+{
+	return __dl_task_rebuild_cpu(p, true);
+}
+
+/*
+ * Return the CPU on which the walk of the task list would count @p, for a
+ * task counted outside the walk. Return nr_cpu_ids if neither the mask nor
+ * the cpuset of @p has an active CPU. This happens to a task on isolated
+ * CPUs that all went offline. The caller must disable interrupts: the mask
+ * is built in the per-CPU local_cpu_mask_dl.
+ *
+ * The callers hold raw spinlocks. They can take neither cpuset_mutex nor
+ * callback_lock, which sleeps on PREEMPT_RT. So read the cpuset under RCU
+ * alone. While the walk runs, the rebuild holds cpuset_mutex, so the
+ * answer is that of the walk. A new child before cgroup_post_fork() is
+ * the exception: it is still in the top cpuset.
+ */
+static unsigned int dl_task_count_cpu(struct task_struct *p)
+{
+	return __dl_task_rebuild_cpu(p, false);
+}
+
 /*
  * Add the bandwidth of deadline task @p to its root domain. The caller is
  * dl_rebuild_rd_accounting(), under the locks it asserts.
@@ -4567,7 +4631,9 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	 *  - a departed task that priority inheritance boosted back into
 	 *    the class after the clear: the clear counted it too;
 	 *  - a task that died after the clear, whose bandwidth
-	 *    dl_task_release_bw() released.
+	 *    dl_task_release_bw() released;
+	 *  - a task that departed before the walk reached it:
+	 *    dl_task_depart() counted it.
 	 */
 	if (p->dl.dl_bw_gen == dl_bw_gen)
 		goto unlock;
-- 
2.47.3

