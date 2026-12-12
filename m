Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080483;
	b=WO3d3C/DVhN0XDKgyDM1QnM1B+dVypyVxYf5JDW5Dinxq9lrgemkYKLZwUUYHxk3HwUE
	 9+N3mafZPpGZIqyoV3eG+GqkikacbxmZimL+eiic/5zv5b1MbsLI9MoISyv1EEpyX1c10
	 HlqaXjv+wW+G/ZSLo7b+MdoC6OE/M4t5ywQIqMB0AZLvSChLxD9pK+GYmY7lgbVrPrG84
	 mPR6ZF7xTXbWLhqFgsVg3jfJAsv80Fg6wtYrflFNshz3TsV853ENjPgxukkFmtMh+iN45
	 qcGg0uVkEQsLpJFFVQ3nLrSPAiTk+yCMlBHOKPpekdNy0IzGxP2PFIPCh9hR9iDKPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080483;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4h02hGvv3nxPQXulVmgRWXIR1hafxJeMpaDYKnZW528=;
	b=lq/+7L1AGOqRH2rqBUCgkeMihfMU23+ksl9uapERLtT8EW9RLu2FeuK6IvYVz7oFvXnm
	 9o/sZD8wqYAPK2zS5TMYfqG+vAY5ztogp7qfCWf/Uk+gPxjgrxXwMNouzAeGxI/F38loc
	 X1T7CK8BZbDdSw6Ys6tP87Ml/5AD4pl80ZOEiBQVEjmn1FA/sRbPYIZxdLztPKAS/B+cu
	 Xdt/hTQCmVYy2AfkvEfqm58fRD7itRu/JHsHM8X2vYiqbLUc/f0EkBDZOfuI4J8Yri+bM
	 z0lKJDMPd8h9g68H48B2o55ye3LjyK0uMvPH/Za8lJ+zo9rV0aJAbGdpFqtmFA0dH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pyAII15y;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F81E606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 13:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F81E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pyAII15y
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=96O0zpayffDkNddjZCjNlVJFqpE1xg3BjsDFe7bVwWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797080480; v=1; x=1797685280;
 b=pyAII15yJ//Q1X6ZQYkgurZXDNf6o3nS+hYyhhRh9ZNdEedKPnOxvu1cBq/iI085LSwol05S
 f1P1Dnv51BVBTPZu7CoiNEm1JBs+l6xzZvzgiE9LTFKptmr2R19QQt8zBmdHQiY9YnfW9HRvFxJ
 Rp9MDWyCP2yXMyEm0QSoCxhw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9f41784cdaa66026;
	Sat, 12 Dec 2026 13:01:20 +0000
X-Mizu-Trace-ID: 9f41784cdaa66026
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Waiman Long <longman@redhat.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zefan Li <lizefan@huawei.com>,
	cgroups@vger.kernel.org (open list:CONTROL GROUP (CGROUP)),
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH cgroup/for-7.4-fixes] cgroup/cpuset: Handle the mm of a thread group whose leader has exited
Date: Sat, 12 Dec 2026 21:00:49 +0800
Message-Id: <20261212130049.185644-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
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

From: Ridong Chen <chenridong@xiaomi.com>

The VMA mempolicies of a process are rebound and its pages are migrated
only for the thread group leader, in cpuset_attach_task() when the
process is moved to another cpuset and in cpuset_update_tasks_nodemask()
when cpuset.mems is changed. Once the leader calls pthread_exit(), it
becomes a zombie with no mm while the other threads keep running. The
leader is not in the taskset of an attach as it is PF_EXITING, and
get_task_mm() returns NULL for it in cpuset_update_tasks_nodemask(). The
other threads are skipped as they are not the leader. So nothing handles
the mm, and the pages stay on the nodes that are no longer allowed.

This can be reproduced on a 2-node system with cgroup v2:

  - A process maps a 64MB anonymous region R1 with the default policy
    and a 16MB region R2 bound to node 0 with mbind(MPOL_BIND), and
    touches both in a cpuset with cpuset.mems set to 0. Its main thread
    then calls pthread_exit(), and a worker thread keeps running.
  - (A) Move the process to another cpuset with cpuset.mems set to 1,
    or (B) change cpuset.mems of its cpuset to 1.
  - Check /proc/<tgid>/task/<worker tid>/numa_maps.

In both cases, all the pages of R1 and R2 stay on node 0 and the policy
of R2 is still bind:0, while the worker's Mems_allowed is 1. With the
leader alive, all the pages are migrated to node 1 and the policy of R2
becomes bind:1.

Add task_is_mm_owner() to choose the thread that handles the mm, which
is the leader if it is alive, or the first live thread with an mm in the
thread group otherwise. The thread list is only walked when the leader
has exited, so nothing changes when the leader is alive. Use it in
cpuset_attach_task(), cpuset_update_tasks_nodemask() and for
attach_ctx.old_cs in cpuset_can_attach(). mm->owner is not used as it
only exists with CONFIG_MEMCG, and it may be a task of another process
sharing the mm with CLONE_VM.

The result is stable in the attach path, as PF_EXITING is set with the
threadgroup rwsem held. cpuset_update_tasks_nodemask() may race with a
thread exiting and handle the mm twice, which is fine as
mpol_rebind_mm() is idempotent and the pages have already been migrated
the first time.

Fixes: 3df9ca0a2b8b ("cpuset: migrate memory only for threadgroup leaders")
Fixes: eda17a3a7084 ("cgroup/cpuset: Rebind/migrate mm only for threadgroup leader in cpuset_update_tasks_nodemask()")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 Documentation/admin-guide/cgroup-v2.rst |  9 +++--
 kernel/cgroup/cpuset.c                  | 50 ++++++++++++++++++-------
 2 files changed, 42 insertions(+), 17 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2c445829e24d..970694cb4706 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2623,11 +2623,12 @@ Cpuset Interface Files
 	be done frequently.
 
 	For a multithreaded process, the threadgroup leader is
-	considered the owner of the group's memory. Memory policy
+	considered the owner of the group's memory, or the first live
+	thread if the threadgroup leader has exited. Memory policy
 	rebinding and migration will only happen with respect to the
-	threadgroup leader. To avoid unexpected results, non-leading
-	threads shouldn't be put into another cgroup whose "cpuset.mems"
-	doesn't fully overlap that of the threadgroup leader.
+	owner. To avoid unexpected results, the other threads shouldn't
+	be put into another cgroup whose "cpuset.mems" doesn't fully
+	overlap that of the owner.
 
   cpuset.mems.effective
 	A read-only multiple values file which exists on all
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index aa82080dd1fa..1da36320a9c7 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2749,6 +2749,30 @@ static void cpuset_change_task_nodemask(struct task_struct *tsk,
 
 static void *cpuset_being_rebound;
 
+/*
+ * The memory of a thread group is handled by its group leader, or by the
+ * first live thread if the group leader has exited. Without this, nothing
+ * handles the mm once the group leader becomes a zombie.
+ */
+static bool task_is_mm_owner(struct task_struct *task)
+{
+	struct task_struct *leader = task->group_leader;
+	struct task_struct *t;
+
+	if (task->flags & PF_EXITING)
+		return false;
+	/* Fast path: the group leader is alive and owns the mm */
+	if (!(leader->flags & PF_EXITING) && leader->mm)
+		return task == leader;
+
+	guard(rcu)();
+	for_each_thread(task, t) {
+		if (!(t->flags & PF_EXITING) && t->mm)
+			return t == task;
+	}
+	return false;
+}
+
 /**
  * cpuset_update_tasks_nodemask - Update the nodemasks of tasks in the cpuset.
  * @cs: the cpuset in which each task's mems_allowed mask needs to be changed
@@ -2791,8 +2815,8 @@ void cpuset_update_tasks_nodemask(struct cpuset *cs)
 
 		cpuset_change_task_nodemask(task, &newmems);
 
-		/* Rebind and migrate mm only for thread group leader */
-		if (!thread_group_leader(task))
+		/* Rebind and migrate mm only once for a thread group */
+		if (!task_is_mm_owner(task))
 			continue;
 
 		mm = get_task_mm(task);
@@ -3217,13 +3241,13 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 	 * 2) Disabling v2 cpuset controller will move all the tasks in child
 	 *    cpusets to the parent cpuset.
 	 *
-	 * In the former case, it is the mm setting of the group leader that
-	 * really matters. So attach_ctx.old_cs should track the oldcs of the
-	 * group leader. It falls back to the oldcs of the first task if there
-	 * is no group leader in the taskset. In the latter case, effective_mems
-	 * of child cpusets must always be a subset of the parent. So no real
-	 * page migration will be necessary no matter which child cpuset is
-	 * selected as attach_ctx.old_cs.
+	 * In the former case, it is the mm setting of the mm owner, see
+	 * task_is_mm_owner(), that really matters. So attach_ctx.old_cs should
+	 * track the oldcs of the mm owner. It falls back to the oldcs of the
+	 * first task if there is no mm owner in the taskset. In the latter
+	 * case, effective_mems of child cpusets must always be a subset of the
+	 * parent. So no real page migration will be necessary no matter which
+	 * child cpuset is selected as attach_ctx.old_cs.
 	 *
 	 * For a v2 threaded subtree where cpuset isn't enabled in some of the
 	 * cgroups, it is possible that oldcs == cs for some of the tasks.
@@ -3255,8 +3279,8 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 		if (ret)
 			goto out_unlock;
 
-		/* Update attach_ctx.old_cs to the latest group leader */
-		if (task == task->group_leader)
+		/* Update attach_ctx.old_cs to the latest mm owner */
+		if (task_is_mm_owner(task))
 			attach_ctx.old_cs = task_cs(task);
 
 		if (setsched_check) {
@@ -3347,11 +3371,11 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	cpuset_change_task_nodemask(task, &attach_ctx.nodemask_to);
 	cpuset1_update_task_spread_flags(cs, task);
 
-	if ((task != task->group_leader) || !attach_ctx.mems_updated)
+	if (!attach_ctx.mems_updated || !task_is_mm_owner(task))
 		return;
 
 	/*
-	 * Change mm for threadgroup leader. This is expensive and may
+	 * Change mm once for a thread group. This is expensive and may
 	 * sleep and should be moved outside migration path proper.
 	 */
 	mm = get_task_mm(task);

base-commit: 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe
-- 
2.34.1

