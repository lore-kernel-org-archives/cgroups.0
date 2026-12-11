Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008630;
	b=PLq1MKrvi/gwkL6TUvDOUORqQzMD0X4CvnY86W4xL7Dcw1KNY2Jryn+dy/TQMm3BheYT
	 qO4nmGHK6wbO4900VBrWe2PN/c7QWRXsFKowpJjvENGQX9VfINI5NeOz4i9Rn4dSwhay3
	 zvGgjbYrJn/LGE0fwr6A5r0oGT2I01DlUzM8LK/Vyljv5J0twxYsnv3heX9p3LphrWaoG
	 6X2pU0UtDXtQnIgfsUODbhk45ucEDu6q6M1h/Lq8jOHbCPhX7BV2qHUn/q+LGlKcdOzHI
	 K7CR5W5f7BhPu+Bt1cN3A1id6sQQHpj5kdmZSNKDtrTScvQYMF554ZMAFUoCuT3tU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008630;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DqWUgFIO/jrqD7YwQxTKO9m5HmfjJmGG2EYn89uyDe4=;
	b=VRj1KbAglNeFDpq9/auNh7hqDdtfZ1OQoDObVSMN5flG7MnYCF/hzOFI1pnKVbvmThvz
	 EmpSs8Snzs2EK6FUSASTFEaUGyAaqpNDoEm+earF9wwixWUh9SBtjeIWmhlxuL97UCcYc
	 5p509+ozOs9hitRdomIkJskRLV8ppOEE8zank5SrF5bBxHlOg+7wGn0HjODMANHiAjKr9
	 UAxGrNbVcWTYoO2fUL7xI3C3WH3XMrYP7U65S961qLorhcWp2/cc+QZag6rUfWRRBu8xp
	 EL/1OryXVdc7eJPfBjI9Iwvl547fsXtQ53ZZsyIdqoZR4f9BgdBgGzLBP7jE5Ij2wjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vDeinYQs;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86511606A33F;
	Fri, 11 Dec 2026 17:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86511606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vDeinYQs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008622;
	bh=DqWUgFIO/jrqD7YwQxTKO9m5HmfjJmGG2EYn89uyDe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vDeinYQsU2aHhFJRhc36cUQ03ovCemAdu6pfz7pxFS2ohPqdIsladdiddJXEptDea
	 e6yI/6Z04DLcpvmAKMRfHrsWwXjkHqhon0a1xh4rRFdCRM144iv0OndUpyY8Xwtbti
	 tjH3STyWQA7jL1L2i9V8/sxAD4rqr0DJQtxJzilbvYkkAWRQvXZjQ6Ht+XkMg/XGpe
	 AYJQOWFsJIubo1/W0dkgB2NwHdkl8nTw9mQQg5qe0i+1ONSQzkS5i05P+4r3Xhxjqe
	 H3QPRNpqBgaB2wwim9Xi0DDW34C99qHWJpFmTrRqedAqLZctBHTqqrKfRSCNmrqqGx
	 8G7j7CqSE5+wg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB65BHlzdyS;
	Fri, 11 Dec 2026 12:03:42 -0500 (EST)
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
Subject: [PATCH v15 34/58] cgroup/cpuset: Add the helpers of a deadline check at CPU offline
Date: Fri, 11 Dec 2026 12:03:09 -0500
Message-ID: <9fd4cc9cde110a126b44213af34872171de1bc41.1797008330.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Refuse an offline that moves a task to another root
domain" changes dl_bw_deactivate(). It refuses a CPU offline that takes
a deadline task out of the root domain that counts its bandwidth. Later
in the offline, cpuset updates the CPUs of tasks and partitions. That
update cannot fail, so the check must predict it. Add its cpuset side,
with no caller yet.

cpuset has no dry run of its hotplug update, and one would be too large
for stable. So the helpers repeat its logic.

An offline moves a deadline task to another root domain in two ways:
- The task loses every CPU of its root domain. If no CPU of its mask
  is left, cpuset gives it new ones. cpuset_cpus_allowed_without()
  returns them, within the user affinity. If the cpuset has none to
  give, it returns false and the CPUs that select_fallback_rq() falls
  back to. Its cgroup v1 path is untested.
- The task keeps its CPUs, but they change root domain. The offline
  makes a partition invalid, and its parent takes them back.
  cpuset_offline_moves_dl() checks this case.

cpuset also makes invalid a partition left with tasks and no CPU. Its
tasks take the CPUs of its parent. If the parent has none left either,
where they go depends on the order of the hotplug walk. No interface
defines that order, so the check does not predict it.
cpuset_offline_moves_dl() then returns true if a deadline task is under
these partitions, even one that would keep its root domain.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/cpuset.h         |  17 ++
 include/linux/sched/deadline.h |   1 +
 kernel/cgroup/cpuset.c         | 328 +++++++++++++++++++++++++++++++++
 kernel/sched/deadline.c        |   6 +
 4 files changed, 352 insertions(+)

diff --git a/include/linux/cpuset.h b/include/linux/cpuset.h
index 49991657d8a9..23bd676f74da 100644
--- a/include/linux/cpuset.h
+++ b/include/linux/cpuset.h
@@ -16,6 +16,7 @@
 #include <linux/nodemask.h>
 #include <linux/mm.h>
 #include <linux/mmu_context.h>
+#include <linux/sched/isolation.h>
 #include <linux/jump_label.h>
 
 extern bool lockdep_is_cpuset_held(void);
@@ -79,6 +80,9 @@ extern void lockdep_assert_cpuset_lock_held(void);
 extern void cpuset_cpus_allowed_locked(struct task_struct *p, struct cpumask *mask);
 extern void cpuset_cpus_allowed(struct task_struct *p, struct cpumask *mask);
 extern bool cpuset_cpus_allowed_fallback(struct task_struct *p);
+extern bool cpuset_cpus_allowed_without(struct task_struct *p, int cpu,
+					struct cpumask *mask);
+extern bool cpuset_offline_moves_dl(int cpu);
 extern int cpuset_num_cpus(struct cgroup *cgroup);
 extern nodemask_t cpuset_mems_allowed(struct task_struct *p);
 #define cpuset_current_mems_allowed (current->mems_allowed)
@@ -214,6 +218,19 @@ static inline bool cpuset_cpus_allowed_fallback(struct task_struct *p)
 	return false;
 }
 
+static inline bool cpuset_cpus_allowed_without(struct task_struct *p, int cpu,
+					       struct cpumask *mask)
+{
+	cpumask_and(mask, task_cpu_fallback_mask(p), cpu_active_mask);
+	cpumask_clear_cpu(cpu, mask);
+	return false;
+}
+
+static inline bool cpuset_offline_moves_dl(int cpu)
+{
+	return false;
+}
+
 static inline int cpuset_num_cpus(struct cgroup *cgroup)
 {
 	return num_online_cpus();
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 7d41fa188121..ad5c045936c7 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -32,6 +32,7 @@ static inline bool dl_time_before(u64 a, u64 b)
 struct root_domain;
 extern void dl_bw_rebuild_begin(void);
 extern void dl_rebuild_rd_accounting(void);
+extern bool dl_task_holds_bw(struct task_struct *p);
 /*
  * Keep a rebuild of the root domains' accounting and an admission of
  * bandwidth from running at the same time. With cpusets, cpuset_mutex
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2aa388b593f0..242b33ef3157 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1142,6 +1142,28 @@ static void update_partition_sd_lb(struct cpuset *cs, int old_prs)
 		cpuset_force_rebuild();
 }
 
+/*
+ * Set @new_cpus to the effective CPUs that @cp gets. On entry, @new_cpus
+ * holds those that @from gets. @from is @cp or one of its ancestors. Work
+ * down from the child of @from to @cp, as compute_effective_cpumask() does
+ * for a cpuset that is not a valid partition root.
+ */
+static void effective_cpus_below(struct cpuset *cp, struct cpuset *from,
+				 struct cpumask *new_cpus)
+{
+	struct cpuset *a;
+	int depth = 0, i;
+
+	for (a = cp; a != from; a = parent_cs(a))
+		depth++;
+	while (depth--) {
+		for (a = cp, i = 0; i < depth; i++)
+			a = parent_cs(a);
+		if (cpumask_intersects(new_cpus, a->cpus_allowed) || !is_in_v2_mode())
+			cpumask_and(new_cpus, new_cpus, a->cpus_allowed);
+	}
+}
+
 /*
  * tasks_nocpu_error - Return true if tasks will have no effective_cpus
  */
@@ -4320,6 +4342,312 @@ void cpuset_cpus_allowed(struct task_struct *tsk, struct cpumask *pmask)
 	spin_unlock_irqrestore(&callback_lock, flags);
 }
 
+/*
+ * Return true if @cs or one of its descendants holds a task. Skip the
+ * valid partition roots under @cs, with all their descendants. This is
+ * partition_is_populated() for the offline path, which holds the CPU
+ * hotplug lock for writing instead of cpuset_mutex. That lock keeps tasks
+ * from moving to another cgroup: cgroup_attach_lock() takes it. The
+ * caller holds rcu_read_lock().
+ */
+static bool partition_populated_offline(struct cpuset *cs)
+{
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp;
+
+	if (cgroup_has_tasks(cs->css.cgroup))
+		return true;
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		if (cp == cs)
+			continue;
+		if (is_partition_valid(cp)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		if (cgroup_is_populated(cp->css.cgroup))
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Return the child partition of the valid partition root @p that the
+ * offline of @cpu makes invalid, or NULL. Set @new_cpus to the active CPUs
+ * that @p then has. This follows compute_partition_effective_cpumask(). It
+ * takes the CPUs of each child partition out of those of @p, in turn. If
+ * @p has tasks and all the CPUs left are in the child it reaches, it does
+ * not take them out. cpuset makes that child invalid, and @p keeps its
+ * CPUs. The caller holds rcu_read_lock().
+ */
+static struct cpuset *partition_child_lost(struct cpuset *p, int cpu,
+					   struct cpumask *new_cpus)
+{
+	bool populated = partition_populated_offline(p);
+	struct cgroup_subsys_state *css;
+	struct cpuset *child, *lost = NULL;
+
+	cpumask_and(new_cpus, p->effective_xcpus, cpu_active_mask);
+	cpumask_clear_cpu(cpu, new_cpus);
+	if (cpumask_empty(new_cpus))
+		return NULL;
+	cpuset_for_each_child(child, css, p) {
+		if (!is_partition_valid(child))
+			continue;
+		if (populated && cpumask_subset(new_cpus, child->effective_xcpus)) {
+			lost = child;
+			continue;
+		}
+		cpumask_andnot(new_cpus, new_cpus, child->effective_xcpus);
+	}
+	return lost;
+}
+
+/*
+ * Set @pmask to the active CPUs that the cpuset of @tsk gives it once @cpu
+ * is offline. Keep only those in task_cpu_possible_mask(), as
+ * cpuset_update_tasks_cpumask() does. Then keep only those in the affinity
+ * the user set, if one of them is left, as __set_cpus_allowed_ptr() does.
+ * Return true.
+ *
+ * If no CPU possible for @tsk is left, the cpuset cannot set the mask of
+ * @tsk. select_fallback_rq() then picks the CPU. On cgroup v2, it widens
+ * the mask to cpuset.cpus first, if @tsk can run on all of them. Then it
+ * widens it to task_cpu_fallback_mask(): the housekeeping CPUs. It drops
+ * the affinity the user set. Set @pmask to the active CPUs of that wider
+ * mask, and return false. For a deadline task, select_fallback_rq()
+ * may then pick a CPU of its root domain instead. The caller checks for
+ * that.
+ *
+ * The caller holds the CPU hotplug lock for writing. It keeps the cpusets
+ * as they are, and keeps tasks from moving to another cpuset. A fork or an
+ * exit can still change the tasks of a cpuset. The lock also keeps the
+ * housekeeping CPUs: housekeeping_publish() runs under cpus_read_lock().
+ * The caller holds the pi_lock of @tsk, which keeps its user affinity.
+ */
+bool cpuset_cpus_allowed_without(struct task_struct *tsk, int cpu,
+				 struct cpumask *pmask)
+{
+	const struct cpumask *possible = task_cpu_possible_mask(tsk);
+	struct cpuset *cs = task_cs(tsk), *from, *gone = NULL;
+
+	guard(rcu)();
+	if (!is_in_v2_mode()) {
+		/*
+		 * cgroup v1 moves the tasks of a cpuset left with no CPU to
+		 * the nearest ancestor that keeps one.
+		 */
+		for (from = cs; from; from = parent_cs(from)) {
+			cpumask_and(pmask, from->effective_cpus, cpu_active_mask);
+			cpumask_clear_cpu(cpu, pmask);
+			if (!cpumask_empty(pmask))
+				break;
+		}
+	} else {
+		/*
+		 * cgroup v2 works out the CPUs of each cpuset from the top
+		 * down. A cpuset keeps those of its parent that cpuset.cpus
+		 * holds, or takes all of them if there are none. Start from
+		 * the nearest partition root that keeps an active CPU, or from
+		 * the top cpuset. For a partition root left with no CPU of
+		 * its own, see cpuset_offline_moves_dl(). If its tasks then
+		 * take their CPUs from a parent with no CPU of its own either,
+		 * where they go depends on the order of the hotplug walk.
+		 * Stop there, with no CPU from the cpuset.
+		 * cpuset_offline_moves_dl() returns true for that offline if a
+		 * deadline task is under that parent. dl_bw_deactivate() then
+		 * refuses the offline.
+		 */
+		for (from = cs; ; from = parent_cs(from)) {
+			if (from != &top_cpuset && !is_partition_valid(from))
+				continue;
+			cpumask_and(pmask, from->effective_cpus, cpu_active_mask);
+			cpumask_clear_cpu(cpu, pmask);
+			if (cpumask_empty(pmask) && from != &top_cpuset && !gone &&
+			    !partition_child_lost(from, cpu, pmask))
+				cpumask_clear(pmask);
+			if (!cpumask_empty(pmask) || from == &top_cpuset || gone)
+				break;
+			if (partition_populated_offline(from))
+				gone = from;
+		}
+		effective_cpus_below(cs, from, pmask);
+	}
+	if (!cpumask_and(pmask, pmask, possible)) {
+		if (is_in_v2_mode() && cpumask_subset(cs->cpus_allowed, possible)) {
+			cpumask_and(pmask, cs->cpus_allowed, cpu_active_mask);
+			cpumask_clear_cpu(cpu, pmask);
+			if (!cpumask_empty(pmask))
+				return false;
+		}
+		cpumask_and(pmask, task_cpu_fallback_mask(tsk), cpu_active_mask);
+		cpumask_clear_cpu(cpu, pmask);
+		return false;
+	}
+	if (tsk->user_cpus_ptr && cpumask_intersects(pmask, tsk->user_cpus_ptr))
+		cpumask_and(pmask, pmask, tsk->user_cpus_ptr);
+	return true;
+}
+
+/*
+ * Scratch mask of cpuset_offline_moves_dl(). The CPU hotplug lock
+ * protects it.
+ */
+static cpumask_t dl_offline_cpus;
+
+/*
+ * Return true if a task of @cs has the deadline policy and holds a
+ * bandwidth. A dead task does not count: it runs no more.
+ */
+static bool dl_task_in_cpuset(struct cpuset *cs)
+{
+	struct css_task_iter it;
+	struct task_struct *task;
+	bool found = false;
+
+	css_task_iter_start(&cs->css, 0, &it);
+	while (!found && (task = css_task_iter_next(&it)))
+		found = task->policy == SCHED_DEADLINE && dl_task_holds_bw(task) &&
+			READ_ONCE(task->__state) != TASK_DEAD;
+	css_task_iter_end(&it);
+	return found;
+}
+
+/*
+ * The caller found that the offline of @cpu leaves a child partition of
+ * @pp with tasks and no CPU. cpuset makes that child invalid, and its
+ * tasks take their CPUs from @pp. Return true if a deadline task could
+ * then change root domain.
+ *
+ * If @pp keeps a CPU of its own, return false: the walk of the deadline
+ * tasks in dl_cpu_last_of_task() checks the tasks of that child.
+ * Otherwise, where they go depends on the order of the cpuset hotplug
+ * walk, and on later hotplug events. Do not predict it. Go up from @pp
+ * while each partition has no CPU of its own. Return true if a deadline
+ * task is in the highest of them, or in a cpuset under it. The caller holds
+ * rcu_read_lock(). This function drops it while it walks the tasks of a
+ * cpuset.
+ */
+static bool dl_offline_order_dependent(struct cpuset *pp, int cpu)
+{
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp, *top = NULL;
+	bool found = false;
+
+	for (cp = pp; cp != &top_cpuset && is_partition_valid(cp);
+	     cp = parent_cs(cp)) {
+		cpumask_and(&dl_offline_cpus, cp->effective_cpus, cpu_active_mask);
+		cpumask_clear_cpu(cpu, &dl_offline_cpus);
+		if (!cpumask_empty(&dl_offline_cpus))
+			break;
+		top = cp;
+	}
+	if (!top)
+		return false;
+	cpuset_for_each_descendant_pre(cp, pos_css, top) {
+		if (!css_tryget_online(&cp->css))
+			continue;
+		rcu_read_unlock();
+		found = dl_task_in_cpuset(cp);
+		rcu_read_lock();
+		css_put(&cp->css);
+		if (found)
+			break;
+	}
+	return found;
+}
+
+/*
+ * Return true if the offline of @cpu makes a partition invalid, and a
+ * deadline task then runs on CPUs of another root domain. That root domain
+ * did not admit the task. The caller checks, with
+ * cpuset_cpus_allowed_without(), each task that loses every CPU of its
+ * root domain. This function checks the tasks that keep their CPUs while
+ * these CPUs change root domain. It also checks those whose CPUs depend on
+ * the order of the cpuset hotplug walk.
+ *
+ * The partition root p that holds @cpu can be left with tasks and no CPU
+ * of its own. If a child partition of p keeps active CPUs, cpuset makes
+ * one such child, c, invalid. It makes the partitions under c invalid
+ * too. p takes the CPUs of c: see partition_child_lost(). If no active
+ * CPU is left to p, cpuset makes p invalid, and its tasks take their CPUs
+ * from its parent. The caller checks those tasks, unless the parent has
+ * no CPU of its own either: see dl_offline_order_dependent().
+ *
+ * When p takes the CPUs of c, a task in c, or in a cpuset under c, keeps
+ * its root domain in two cases:
+ * - Its partition is isolated, and so is p. The CPUs stay in the default
+ *   root domain.
+ * - Its partition is c, and neither p nor c is isolated. The root domain
+ *   of p then spans all the CPUs of the root domain of c, and counts the
+ *   bandwidth admitted there. A child partition of c had a root domain of
+ *   its own: this case does not cover its tasks.
+ *
+ * If @cpu is the last CPU left to the top cpuset, every partition becomes
+ * invalid. The top cpuset takes their CPUs, and every deadline task
+ * changes root domain, those of the top cpuset too.
+ *
+ * The caller holds the CPU hotplug lock for writing. It keeps the cpusets
+ * as they are, and keeps tasks from moving to another cpuset. A fork or
+ * an exit can still change the tasks of a cpuset.
+ */
+bool cpuset_offline_moves_dl(int cpu)
+{
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp, *a, *p = &top_cpuset, *lost = NULL;
+	bool found = false;
+
+	if (!is_in_v2_mode())
+		return false;
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, &top_cpuset) {
+		if (cp != &top_cpuset && is_partition_valid(cp) &&
+		    cpumask_test_cpu(cpu, cp->effective_cpus)) {
+			p = cp;
+			break;
+		}
+	}
+	if (p != &top_cpuset) {
+		lost = partition_child_lost(p, cpu, &dl_offline_cpus);
+		if (!lost && cpumask_empty(&dl_offline_cpus) &&
+		    partition_populated_offline(p) &&
+		    parent_cs(p) != &top_cpuset && is_partition_valid(parent_cs(p))) {
+			found = dl_offline_order_dependent(parent_cs(p), cpu);
+			rcu_read_unlock();
+			return found;
+		}
+	} else {
+		cpumask_and(&dl_offline_cpus, top_cpuset.effective_cpus, cpu_active_mask);
+		cpumask_clear_cpu(cpu, &dl_offline_cpus);
+		if (cpumask_empty(&dl_offline_cpus) && !cpumask_empty(subpartitions_cpus))
+			lost = &top_cpuset;
+	}
+	if (!lost) {
+		rcu_read_unlock();
+		return false;
+	}
+	cpuset_for_each_descendant_pre(cp, pos_css, lost) {
+		/* The partition that gives @cp its CPUs. */
+		for (a = cp; a != lost && !is_partition_valid(a); a = parent_cs(a))
+			;
+		if (lost != &top_cpuset &&
+		    ((a->partition_root_state == PRS_ISOLATED &&
+		      p->partition_root_state == PRS_ISOLATED) ||
+		     (a == lost && a->partition_root_state != PRS_ISOLATED &&
+		      p->partition_root_state != PRS_ISOLATED)))
+			continue;
+		if (!css_tryget_online(&cp->css))
+			continue;
+		rcu_read_unlock();
+		found = dl_task_in_cpuset(cp);
+		rcu_read_lock();
+		css_put(&cp->css);
+		if (found)
+			break;
+	}
+	rcu_read_unlock();
+	return found;
+}
+
 /**
  * cpuset_cpus_allowed_fallback - final fallback before complete catastrophe.
  * @tsk: pointer to task_struct with which the scheduler is struggling
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index dc8074649706..3c6f26532a52 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -412,6 +412,12 @@ static inline bool dl_se_holds_bw(struct sched_dl_entity *dl_se)
 	       !(dl_se->flags & SCHED_FLAG_SUGOV);
 }
 
+/* Return true if a root domain counts the bandwidth of @p. */
+bool dl_task_holds_bw(struct task_struct *p)
+{
+	return dl_se_holds_bw(&p->dl);
+}
+
 /*
  * Put @p on dl_departed_list. The root domain of the CPU recorded with @p
  * keeps the bandwidth of @p. @p leaves SCHED_DEADLINE, or dies, before its
-- 
2.47.3

