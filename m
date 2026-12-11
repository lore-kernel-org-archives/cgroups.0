Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008623;
	b=XetTWH2pLoVM/Q+TuyYbPGjdEIdLw4irWJCbr3WSECI3LxDdIfvx3pyvmYoDwOfmX2sR
	 NS8a5MJusCOK/eYpcOMHF5WiK1C7rnvZOKLO8snGjn+DBNKK71yKc0yry59ITHzb+YGgo
	 l6k/EhbQ8d4osVJ9NUVoKhLIIg2qeMaacd2R9bZTQ/QfKxBLWaZ4Zi5Sg/Or7gxUcH4fc
	 WGzl1vDYVk/fwkrbN4klNXK4UAmfHlbqE5yv1ESoISXJKpci3INDvZgQLIpF/qUx15kup
	 sfY6J8ZNfi0abM1+1a6fM/K3ctRr4aoLLyqhPYoPviU7axmsz+wIFxcHnIe/LZahfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008623;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ek5CPzK4L4M9DPVWe0xGlIUHyLU4vE5z5uZCYbGiguY=;
	b=E2O3DfBxL6FYbxZiNYaVERee9YcXf1oCHbmgGN7c6GudbUhb8Ocn0D/xLoh1TEs7TTVP
	 DBf1H5w4uHWSUnr8221d0SGCMWQIoFHHt9iaBAR3EQffPp/7ZLFRj46f6SlOUR64p5nLh
	 DfxtNlyXVw8xR2kzfMOD1xD2QQWCf9nnvxpCbYfnf/un6pO98HA088PMrgh6XMoIpgVgX
	 jZTbf/fjVU8r0qxP/2uaRahE7+hHimA0yhNt3QxfnDpPywgYCjHpkqcNgqNUaabvrQkmg
	 nEk2jF1ZYnsGvis0rrA4VwO7UIN3l4iMyOVCh0tPsSvwzbDHL6C7WVZOHYXo7VYrayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=du+JAW5L;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82E0606A331;
	Fri, 11 Dec 2026 17:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82E0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=du+JAW5L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008616;
	bh=Ek5CPzK4L4M9DPVWe0xGlIUHyLU4vE5z5uZCYbGiguY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=du+JAW5LKQkaNZGONW5nQnc9QQzVmSUjimG+ZCPKD/gnLaWbEWaaYIrXwHnYxcVHX
	 oRM2HdKWKS+o3LjWQVaJoIGRDbG+y4xp1Hhqmwf0iDlwSUqeGQQxQ5BxpGxnVdUELr
	 NuqeThCrWd7y16cM2Dd2sm18zUkoPBJr71x4gfwScsUTaALMeMIvv3Eu4H3mkKX4aR
	 lkFLrlu5z1YgjIayJw8SdMTfJlPjt+9wcFt4zONtW9i0d0FCmcDJzkCJS0/pU2kJLz
	 Sxf9H8SA6kqRnN4mzlj/VlEKROZ0QanABiWeGHpTssT3pjxJt3JE7GRnTgevKI4p3D
	 lVfAXL/KVOc6A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmG9z6vYRzddL;
	Fri, 11 Dec 2026 12:03:35 -0500 (EST)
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
Subject: [PATCH v15 01/58] rtmutex: Pass a deadline donor change down the chain
Date: Fri, 11 Dec 2026 12:02:36 -0500
Message-ID: <dd7bd1c734b0b45318bfe2103c6d933c9a16d0b0.1797008330.git.mathieu.desnoyers@efficios.com>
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

A task boosted by a SCHED_DEADLINE task runs on the parameters of its
donor, dl.pi_se. Since commit 2279f540ea7d ("sched/deadline: Fix
priority inheritance with multiple scheduling classes"),
rt_mutex_setprio() copies the donor of the top waiter to the owner. A
waiter in the middle of a chain can be a SCHED_OTHER task, with no
deadline parameters of its own. So each owner along a chain points at
the deadline task at its head.

The chain walk stops at a task in two cases, because nothing below can
change then:
- the waiter of the task already has its priority and its deadline;
- the waiter which the walk follows is not the top waiter of the task.

That commit made the donor a third value, and these checks miss it.
The donor of a blocked task can change while its priority and its
deadline stay the same: nothing updates its deadline while it sleeps.
The walk then stops at that task, and the owners below keep the old
donor.

For example, O and M are SCHED_OTHER tasks, and A and B are
SCHED_DEADLINE tasks. A task points to the lock it waits on, and a lock
points to its owner:

    A --> L1 --> M --> L2 --> O
                 ^
                 |
    B --> L1b ---+

A has the earlier deadline, so M and O run on the parameters of A. Two
events give M the donor B, and leave O with the donor A:
- The wait of A on L1 times out. The walk from M stops at the first
  check.
- Another task switches A to SCHED_OTHER. The walk from A stops at M
  at the second check: A is no longer the top waiter of M.

O keeps the donor A until it releases L2. This goes wrong when A
leaves the class or exits:
- A switches to SCHED_OTHER. Its parameters are cleared at its 0-lag
  time. replenish_dl_entity() then gives O a deadline of now. The
  deadline tasks on its CPU wait behind O and miss their deadlines.
- A exits. A is freed after its 0-lag time, and O then reads its
  parameters from freed memory. "sched/deadline: Hold a reference on
  the deadline donor of a boosted task" keeps them readable. The first
  case then applies.

The locks can be PI futexes. Setting up the deadline tasks needs
CAP_SYS_NICE. The other steps need no privilege: FUTEX_LOCK_PI calls
with a timeout, and a switch of one's own task to SCHED_OTHER.

Both outcomes were reproduced in a VM with one CPU. In the timeout
runs, B waited on L1 itself. A third deadline task ran 3ms jobs every
50ms while O held L2:
- With the patch named above and without this one, it missed 1 or 2
  of every 3 deadlines. The count depends on the case.
- Without both patches, KASAN reported a use after free in
  replenish_dl_entity() in 3 of 4 runs, with O holding L2 for 8
  seconds.

Fix this by passing a donor change down the chain.
rt_mutex_adjust_prio() now returns whether the donor of the owner
changed. If it did, the walk goes past both checks at that owner.

rt_mutex_adjust_pi() makes the first check before it walks. But
sched_setscheduler() can change the donor of a blocked task and keep
its priority and its deadline. This case was found by reading.
rt_mutex_adjust_pi() cannot tell whether the donor changed, so it now
walks for any blocked task with a deadline priority. Passing the
change from __sched_setscheduler() would change the interface of
rt_mutex_adjust_pi() to save one step, on a rare path. The cost is one
step at most: from the next owner on, the walk uses the result of
rt_mutex_adjust_prio().

The walk still stops at the first owner whose priority, deadline and
donor all stay the same. With this patch, the third task meets its
deadlines. With this patch alone, KASAN reported nothing in 4 runs.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c     | 40 +++++++++++++++++++++++++++---------
 kernel/locking/rtmutex_api.c | 12 +++++++++--
 2 files changed, 40 insertions(+), 12 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..4af537dfd8bf 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -532,9 +532,14 @@ rt_mutex_dequeue_pi(struct task_struct *task, struct rt_mutex_waiter *waiter)
 	RB_CLEAR_NODE(&waiter->pi_tree.entry);
 }
 
-static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
+/*
+ * Return true if the deadline donor of @p changed. The donor can change
+ * while the priority and the deadline of @p stay the same.
+ */
+static __always_inline bool rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 						 struct task_struct *p)
 {
+	struct sched_dl_entity *pi_se = p->dl.pi_se;
 	struct task_struct *pi_task = NULL;
 
 	lockdep_assert_held(&lock->wait_lock);
@@ -545,6 +550,7 @@ static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 		pi_task = task_top_pi_waiter(p)->task;
 
 	rt_mutex_setprio(p, pi_task);
+	return p->dl.pi_se != pi_se;
 }
 
 /* RT mutex specific wake_q wrappers */
@@ -628,6 +634,7 @@ static __always_inline struct rt_mutex_base *task_blocked_on_lock(struct task_st
  *		depicted above or if the top waiter is gone away and we are
  *		actually deboosting the owner)
  * @top_task:	the current top waiter
+ * @donor_changed: the deadline donor of @task changed, or may have changed
  *
  * Returns 0 or -EDEADLK.
  *
@@ -688,7 +695,8 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 					      struct rt_mutex_base *orig_lock,
 					      struct rt_mutex_base *next_lock,
 					      struct rt_mutex_waiter *orig_waiter,
-					      struct task_struct *top_task)
+					      struct task_struct *top_task,
+					      bool donor_changed)
 {
 	struct rt_mutex_waiter *waiter, *top_waiter = orig_waiter;
 	struct rt_mutex_waiter *prerequeue_top_waiter;
@@ -813,8 +821,11 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		 * are not the top pi waiter of the task. If deadlock
 		 * detection is enabled we continue, but stop the
 		 * requeueing in the chain walk.
+		 *
+		 * Continue if the deadline donor of the task changed:
+		 * the owners below must get the new one.
 		 */
-		if (top_waiter != task_top_pi_waiter(task)) {
+		if (top_waiter != task_top_pi_waiter(task) && !donor_changed) {
 			if (!detect_deadlock)
 				goto out_unlock_pi;
 			else
@@ -828,8 +839,13 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * deadlock detection is off, we stop the chain walk. If its
 	 * enabled we continue, but stop the requeueing in the chain
 	 * walk.
+	 *
+	 * The deadline donor of a blocked task can change while its
+	 * priority and its deadline stay the same. Continue then, so
+	 * that the owners below get the new donor.
 	 */
-	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	    !donor_changed) {
 		if (!detect_deadlock)
 			goto out_unlock_pi;
 		else
@@ -910,6 +926,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		task = get_task_struct(rt_mutex_owner(lock));
 		raw_spin_lock(&task->pi_lock);
 
+		donor_changed = false;
 		/*
 		 * No requeue [11] here. We just do deadlock detection.
 		 *
@@ -997,6 +1014,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	raw_spin_lock(&task->pi_lock);
 
 	/* [11] requeue the pi waiters if necessary */
+	donor_changed = false;
 	if (waiter == rt_mutex_top_waiter(lock)) {
 		/*
 		 * The waiter became the new top (highest priority)
@@ -1007,7 +1025,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		rt_mutex_dequeue_pi(task, prerequeue_top_waiter);
 		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
-		rt_mutex_adjust_prio(lock, task);
+		donor_changed = rt_mutex_adjust_prio(lock, task);
 
 	} else if (prerequeue_top_waiter == waiter) {
 		/*
@@ -1024,7 +1042,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		waiter = rt_mutex_top_waiter(lock);
 		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
-		rt_mutex_adjust_prio(lock, task);
+		donor_changed = rt_mutex_adjust_prio(lock, task);
 	} else {
 		/*
 		 * Nothing changed. No need to do any priority
@@ -1220,6 +1238,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 	struct task_struct *owner = rt_mutex_owner(lock);
 	struct rt_mutex_waiter *top_waiter = waiter;
 	struct rt_mutex_base *next_lock;
+	bool donor_changed = false;
 	int chain_walk = 0, res;
 
 	lockdep_assert_held(&lock->wait_lock);
@@ -1278,7 +1297,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 		rt_mutex_dequeue_pi(owner, top_waiter);
 		rt_mutex_enqueue_pi(owner, waiter);
 
-		rt_mutex_adjust_prio(lock, owner);
+		donor_changed = rt_mutex_adjust_prio(lock, owner);
 		if (owner->pi_blocked_on)
 			chain_walk = 1;
 	} else if (rt_mutex_cond_detect_deadlock(waiter, chwalk)) {
@@ -1307,7 +1326,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 	raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
 	res = rt_mutex_adjust_prio_chain(owner, chwalk, lock,
-					 next_lock, waiter, task);
+					 next_lock, waiter, task, donor_changed);
 
 	raw_spin_lock_irq(&lock->wait_lock);
 
@@ -1560,6 +1579,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	struct task_struct *owner = rt_mutex_owner(lock);
 	struct task_struct *waiter_task = waiter->task;
 	struct rt_mutex_base *next_lock;
+	bool donor_changed;
 
 	lockdep_assert_held(&lock->wait_lock);
 
@@ -1585,7 +1605,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	if (rt_mutex_has_waiters(lock))
 		rt_mutex_enqueue_pi(owner, rt_mutex_top_waiter(lock));
 
-	rt_mutex_adjust_prio(lock, owner);
+	donor_changed = rt_mutex_adjust_prio(lock, owner);
 
 	/* Store the lock on which owner is blocked or NULL */
 	next_lock = task_blocked_on_lock(owner);
@@ -1605,7 +1625,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	raw_spin_unlock_irq(&lock->wait_lock);
 
 	rt_mutex_adjust_prio_chain(owner, RT_MUTEX_MIN_CHAINWALK, lock,
-				   next_lock, NULL, waiter_task);
+				   next_lock, NULL, waiter_task, donor_changed);
 
 	raw_spin_lock_irq(&lock->wait_lock);
 }
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..b19d162bdec1 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -509,8 +509,16 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 
 	raw_spin_lock_irqsave(&task->pi_lock, flags);
 
+	/*
+	 * sched_setscheduler() can change the deadline donor of a boosted
+	 * task, and keep its priority and its deadline. This function
+	 * cannot tell whether it did, so walk the chain for any task with
+	 * a deadline priority. The owners below then get the new donor.
+	 */
 	waiter = task->pi_blocked_on;
-	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (!waiter ||
+	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	     !dl_prio(task->prio))) {
 		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
 		return;
 	}
@@ -521,7 +529,7 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 	get_task_struct(task);
 
 	rt_mutex_adjust_prio_chain(task, RT_MUTEX_MIN_CHAINWALK, NULL,
-				   next_lock, NULL, task);
+				   next_lock, NULL, task, dl_prio(task->prio));
 }
 
 /*
-- 
2.47.3

