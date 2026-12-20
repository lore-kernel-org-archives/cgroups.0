Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736276;
	b=P4CMHy4J4rHeq+2SeLT7bZ80d2p0q2p9XTD2rPgDdlJchv+sKreNPPkHHauygQB3Fmbx
	 THGfnpVhern86nu6bEl72eFd26wdDMdYT9QYLlqsCMXsqZ6lqhLExQGzCg1oXp2cFuyIV
	 v8Mb7iU+XEy8B6opNbeAKqppTO2LmJK6mHLI0YwMju7MSuHBbis+/N9K4HxhRwo5jJRP+
	 ejuAMdKwPbLO06wLz6BsB+YOOjkLs6iTcqvnSQhl+tK7Fqfho2/WlF3WwbfLIAuLI8wYU
	 G46W5rYYSN8lS8OO53z4FeRQ/dFlvjCokp6JFfCbD/q9wSN41/F4zF2zunoDP3O3FdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3XZM6R3DdVhLtUZBRO62h5LoTNVwSSFC5mXT3+nBKHc=;
	b=1knzX+nEHq9nOCfNwWA8LdPQtvQB5Tw/dNHP4gcSmVzJznk11Zs2V3OpRP+g4ym60HA8
	 XVByzqleWA8Nv/vcjeGdoBjBCXjgyaddVVczo47O98XIm0IrTddRhO8jwVPq/ogN3kqV7
	 2RH53kNuNmrqfr/y5efEmMEbOp/T3tGTWZNORbbNhfLLj9ZI/0Rh3xFKiWgazK/wCr0lk
	 fydghf1SM9gHeexFXm0QPgIAr5B9zY8M5B4gYAjb2Q2sQTwTxWXchFvWv8rQryrSjx1FG
	 F65zxjBQEhDNptwA8Ww7KpKUUkZd3p4cbvh0C4v2G0/Cmp64M+hJtdaRt5U8z5H6WpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tmYEUXrx;
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09758606A325
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 03:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09758606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tmYEUXrx
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hGONMcZEyyyS58RmjPk6+pQKqpBFCSIi2efgS9uMJK4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797736272; v=1; x=1798341072;
 b=tmYEUXrxbJ6JkJg6vX/scdIKABSsYQq7qoqW0EEvOkW37FpsVSXJQRaH+jo+80S4s5WSrzn0
 ri/YklcgUNdJT+W/IoPBqLRpaFfCyj9mol4D+NckIr993XhOUDXXIOS8pn4ZNLsLTk45WR3iSaz
 dAvqLZuz3u4Ojuq7bJZGdgY4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b95042713bb1672d;
	Sun, 20 Dec 2026 03:11:12 +0000
X-Mizu-Trace-ID: b95042713bb1672d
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
Subject: [PATCH v2 cgroup/for-7.5] cgroup/cpuset: Handle the mm of a thread group whose leader has exited
Date: Sun, 20 Dec 2026 11:10:50 +0800
Message-Id: <20261220031050.2078121-1-ridong.chen@linux.dev>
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
only for the thread group leader, both on attach and on a cpuset.mems
change. Once the leader calls pthread_exit(), it becomes a zombie with
no mm, and the other threads are skipped as they are not the leader. So
nothing handles the mm, and the pages stay on nodes that are no longer
allowed.

This can be reproduced on a 2-node system with cgroup v2: a process
touches an anonymous region and a region bound to node 0 in a cpuset
with cpuset.mems 0, then its main thread calls pthread_exit(). After
the process is moved to a cpuset with cpuset.mems 1, or cpuset.mems of
its cpuset is changed to 1, all its pages stay on node 0 and the bound
region is still bind:0. With the leader alive, they move to node 1.

Add task_handles_mm() to choose the thread that handles the mm: the
leader if it is alive, or the first thread visited otherwise. The task
that handled the mm last is recorded so that the other threads of its
process skip it. Nothing changes when the leader is alive. mm->owner is
not used as it only exists with CONFIG_MEMCG.

The leader is looked at under RCU as it may be released concurrently.
The task is recorded only after get_task_mm() succeeds, and is pinned in
cpuset_update_tasks_nodemask() so that its signal_struct can't be
reused. If the threads of a process are not visited one after another,
the mm is handled more than once, which is harmless as mpol_rebind_mm()
is idempotent. A new thread from CLONE_INTO_CGROUP still doesn't handle
the mm in cpuset_fork().

Fixes: 3df9ca0a2b8b ("cpuset: migrate memory only for threadgroup leaders")
Fixes: eda17a3a7084 ("cgroup/cpuset: Rebind/migrate mm only for threadgroup leader in cpuset_update_tasks_nodemask()")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
Changes in v2:
- Rebase on cgroup/for-7.5.
- Read the leader under RCU (Sashiko).
- Don't walk the thread list, record the task that handled the mm
  instead (Sashiko).
- Rename task_is_mm_owner() to task_handles_mm().
- Link to v1: https://lore.kernel.org/all/20261212130049.185644-1-ridong.chen@linux.dev/

 Documentation/admin-guide/cgroup-v2.rst | 12 ++---
 kernel/cgroup/cpuset.c                  | 71 +++++++++++++++++++------
 2 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff294250..b65cd42c96294 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2633,12 +2633,12 @@ Cpuset Interface Files
 	a need to change "cpuset.mems" with active tasks, it shouldn't
 	be done frequently.
 
-	For a multithreaded process, the threadgroup leader is
-	considered the owner of the group's memory. Memory policy
-	rebinding and migration will only happen with respect to the
-	threadgroup leader. To avoid unexpected results, non-leading
-	threads shouldn't be put into another cgroup whose "cpuset.mems"
-	doesn't fully overlap that of the threadgroup leader.
+	For a multithreaded process, memory policy rebinding and
+	migration will only happen with respect to the threadgroup
+	leader. If the threadgroup leader has exited, it may happen
+	with respect to any live thread. To avoid unexpected results,
+	the threads shouldn't be put into cgroups whose "cpuset.mems"
+	don't fully overlap each other.
 
   cpuset.mems.effective
 	A read-only multiple values file which exists on all
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 60fb72efd8f3b..bd3688a5fbbab 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2743,6 +2743,29 @@ static void cpuset_change_task_nodemask(struct task_struct *tsk,
 
 static void *cpuset_being_rebound;
 
+/*
+ * Check if @task should handle the mm of its thread group: the leader if it
+ * is alive, or the first thread visited otherwise. @mm_done is the task whose
+ * mm was handled last.
+ */
+static bool task_handles_mm(struct task_struct *task,
+			    struct task_struct *mm_done)
+{
+	struct task_struct *leader;
+
+	lockdep_assert_cpuset_lock_held();
+
+	/* @leader may be released concurrently */
+	scoped_guard(rcu) {
+		leader = READ_ONCE(task->group_leader);
+		if (!(READ_ONCE(leader->flags) & PF_EXITING) &&
+		    READ_ONCE(leader->mm))
+			return task == leader;
+	}
+
+	return !mm_done || !same_thread_group(task, mm_done);
+}
+
 /**
  * cpuset_update_tasks_nodemask - Update the nodemasks of tasks in the cpuset.
  * @cs: the cpuset in which each task's mems_allowed mask needs to be changed
@@ -2762,6 +2785,7 @@ static void *cpuset_being_rebound;
 void cpuset_update_tasks_nodemask(struct cpuset *cs)
 {
 	static nodemask_t newmems;	/* protected by cpuset_mutex */
+	struct task_struct *mm_done = NULL;
 	struct css_task_iter it;
 	struct task_struct *task;
 
@@ -2785,14 +2809,19 @@ void cpuset_update_tasks_nodemask(struct cpuset *cs)
 
 		cpuset_change_task_nodemask(task, &newmems);
 
-		/* Rebind and migrate mm only for thread group leader */
-		if (!thread_group_leader(task))
+		/* Rebind and migrate mm only for the task that handles it */
+		if (!task_handles_mm(task, mm_done))
 			continue;
 
 		mm = get_task_mm(task);
 		if (!mm)
 			continue;
 
+		/* Pin @mm_done so that its signal_struct can't be reused */
+		if (mm_done)
+			put_task_struct(mm_done);
+		mm_done = get_task_struct(task);
+
 		migrate = is_memory_migrate(cs);
 
 		/*
@@ -2807,6 +2836,8 @@ void cpuset_update_tasks_nodemask(struct cpuset *cs)
 			mmput(mm);
 	}
 	css_task_iter_end(&it);
+	if (mm_done)
+		put_task_struct(mm_done);
 
 	/*
 	 * All the tasks' nodemasks have been updated, update
@@ -3188,6 +3219,7 @@ static void clear_attach_data(struct llist_head *head, bool cancel)
 /* Called by cgroups to determine if a cpuset is usable; cpuset_mutex held */
 static int cpuset_can_attach(struct cgroup_taskset *tset)
 {
+	struct task_struct *mm_done = NULL;
 	struct cgroup_subsys_state *css;
 	struct cpuset *cs, *oldcs;
 	struct task_struct *task;
@@ -3210,13 +3242,13 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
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
+	 * In the former case, it is the mm setting of the task that handles
+	 * the mm that really matters. So attach_ctx.old_cs should track the
+	 * oldcs of that task. It falls back to the oldcs of the first task if
+	 * there is no such task in the taskset. In the latter case,
+	 * effective_mems of child cpusets must always be a subset of the
+	 * parent. So no real page migration will be necessary no matter which
+	 * child cpuset is selected as attach_ctx.old_cs.
 	 *
 	 * For a v2 threaded subtree where cpuset isn't enabled in some of the
 	 * cgroups, it is possible that oldcs == cs for some of the tasks.
@@ -3248,9 +3280,11 @@ static int cpuset_can_attach(struct cgroup_taskset *tset)
 		if (ret)
 			goto out_unlock;
 
-		/* Update attach_ctx.old_cs to the latest group leader */
-		if (task == task->group_leader)
+		/* Track the oldcs of the task that handles the mm */
+		if (task_handles_mm(task, mm_done) && READ_ONCE(task->mm)) {
 			attach_ctx.old_cs = task_cs(task);
+			mm_done = task;
+		}
 
 		if (setsched_check) {
 			ret = security_task_setscheduler(task);
@@ -3310,7 +3344,8 @@ static void cpuset_cancel_attach(struct cgroup_taskset *tset)
 	mutex_unlock(&cpuset_mutex);
 }
 
-static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
+static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task,
+			       struct task_struct **mm_done)
 {
 	struct mm_struct *mm;
 
@@ -3333,17 +3368,18 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	cpuset_change_task_nodemask(task, &attach_ctx.nodemask_to);
 	cpuset1_update_task_spread_flags(cs, task);
 
-	if ((task != task->group_leader) || !attach_ctx.mems_updated)
+	if (!attach_ctx.mems_updated || !task_handles_mm(task, *mm_done))
 		return;
 
 	/*
-	 * Change mm for threadgroup leader. This is expensive and may
+	 * Change mm for the task that handles it. This is expensive and may
 	 * sleep and should be moved outside migration path proper.
 	 */
 	mm = get_task_mm(task);
 	if (mm) {
 		struct cpuset *oldcs = attach_ctx.old_cs;
 
+		*mm_done = task;
 		mpol_rebind_mm(mm, &cs->effective_mems);
 
 		/*
@@ -3366,6 +3402,7 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 
 static void cpuset_attach(struct cgroup_taskset *tset)
 {
+	struct task_struct *mm_done = NULL;
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
 	struct cpuset *cs;
@@ -3400,7 +3437,7 @@ static void cpuset_attach(struct cgroup_taskset *tset)
 	}
 
 	cgroup_taskset_for_each(task, css, tset)
-		cpuset_attach_task(cs, task);
+		cpuset_attach_task(cs, task, &mm_done);
 
 	if (attach_ctx.task_work_queued)
 		schedule_flush_migrate_mm();
@@ -3827,6 +3864,8 @@ static void cpuset_cancel_fork(struct task_struct *task, struct css_set *cset)
  */
 static void cpuset_fork(struct task_struct *task)
 {
+	/* Only a new process handles its mm, not a new thread */
+	struct task_struct *mm_done = task;
 	struct cpuset *cs, *oldcs;
 
 	rcu_read_lock();
@@ -3865,7 +3904,7 @@ static void cpuset_fork(struct task_struct *task)
 	attach_ctx.cpus_updated = attach_ctx.mems_updated = true;
 	attach_ctx.task_work_queued = false;
 	attach_ctx.old_cs = oldcs;
-	cpuset_attach_task(cs, task);
+	cpuset_attach_task(cs, task, &mm_done);
 	if (attach_ctx.task_work_queued)
 		schedule_flush_migrate_mm();
 
-- 
2.34.1

