Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259513;
	b=oEaEYsga53DmrjIvZgLsQ7xdFWWy4HH796Jui0OPalbnPp1/WZ5G3XDyB26xGmZk3pd9
	 F5prfexljOiILO9VnBeCBYTqfeDMsAN8lzFyT+ldaL3L4gl7VYDww8+5iUkakcP5uUcOV
	 J6Z/uYb3TOYfbqNStCUrbzYVLGfbN9wwEgXFXy3bG4DkV9gA9vy8WcaQcZuhXmIBlOZef
	 C5JcVK3O8CsqWfGB+Z1dmZ3cTGJDn7pC6WL9pwIeFsjGQ2Ze6T8Aa6QEhdWHgkjiZDwOu
	 N8Djq/X3XHhppyzpIBtSPbR2TBdftjnggvQwR86AYK4sxPqxvSnzP2J4tAHswCcFBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmv3QRY43JQwr+lhogmzYJ3ZLcY5UsSDz/dNi+vRxfc=;
	b=O5yHAdsbeiSzheK4dUawm/KEgMf4e8oz9L9geIcUjBwnxX9utDkNSCr/qF5z48PJdE2C
	 VmXySkUFnxVqbrbKoX4Li9bAl0wbjwZ3pWKPw1bGFvhupAYN2F2zqlHVloPblqUEpEF4e
	 T/hAvEf6O5E2f8MkDlaNta0AA76BUDaJkVsOor57qduXWHyrn6WVf+Vc857S7qE2BViH/
	 vr9Y+DO67Nov1UkapNceVWTaO05l9+c9xp+M9171wUV3TaE8ZvikWLarS1xkD/LEDTHQt
	 cgLT8AjeE8++pK+KMx6pj90anAfgQcPEUSy1LaKx8JuvdOVdOjU2CfTy4Pfb54AJbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=P6nGWPLP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13AD606A33B;
	Mon, 14 Dec 2026 14:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=P6nGWPLP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259511;
	bh=rmv3QRY43JQwr+lhogmzYJ3ZLcY5UsSDz/dNi+vRxfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=P6nGWPLP7WwkDrybDk00XO7qZZYldeH52ZDklcUtTq39gRc0fsXSx2TaxfA+ioO0m
	 EvnJMy2TQBilinNX4cgEvS11nTv9qrIiRZC2R/i6D0xtgq3KyIdmbE4rGOv7W4QGqQ
	 4Ozn67eNhtoT7k7ZAQ4i6oetFLMFS70dWcMdU09SRslT8taNLQ8RxzxQRbG8d0Uazr
	 nG1tyNvoDYMxHGzNx6VYlg2Q7FM4V0+Mlhcl8FITUIsnLQOVA2JoEWN+b+4Vq4G8TP
	 6h2uM/RvAL9uFkLIesTMJRBepNqLTV0LKtcT7c4XRFCzAe+cGUE/p0xBRDHHLlqzJP
	 ECR/G8KfLGq6g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yv0hbBzgWL;
	Mon, 14 Dec 2026 09:45:11 -0500 (EST)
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
Subject: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the chain
Date: Mon, 14 Dec 2026 09:44:12 -0500
Message-ID: <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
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
changed. If it did, the walk goes past both checks at that owner. It
also goes past the check that the owner still has a waiter. The owner
can lose its last waiter while the walk has dropped its locks. That
waiter starts its own walk as it leaves. This walk can find the donor
already changed by the first walk, and stop at the owner. If the first
walk stopped there too, the owners below would keep the old donor.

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
 kernel/locking/rtmutex.c     | 43 +++++++++++++++++++++++++++---------
 kernel/locking/rtmutex_api.c | 14 ++++++++++--
 2 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..9268bcf0205a 100644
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
@@ -804,8 +812,14 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * Drop out, when the task has no waiters. Note,
 	 * top_waiter can be NULL, when we are in the deboosting
 	 * mode!
+	 *
+	 * Continue if the deadline donor of the task changed: the
+	 * owners below must get the new one. Continue even if the task
+	 * lost its last waiter while the locks were dropped. The walk
+	 * of that waiter can find the donor already changed by this
+	 * walk, and stop at the task.
 	 */
-	if (top_waiter) {
+	if (top_waiter && !donor_changed) {
 		if (!task_has_pi_waiters(task))
 			goto out_unlock_pi;
 		/*
@@ -828,8 +842,13 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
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
@@ -910,6 +929,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		task = get_task_struct(rt_mutex_owner(lock));
 		raw_spin_lock(&task->pi_lock);
 
+		donor_changed = false;
 		/*
 		 * No requeue [11] here. We just do deadlock detection.
 		 *
@@ -997,6 +1017,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	raw_spin_lock(&task->pi_lock);
 
 	/* [11] requeue the pi waiters if necessary */
+	donor_changed = false;
 	if (waiter == rt_mutex_top_waiter(lock)) {
 		/*
 		 * The waiter became the new top (highest priority)
@@ -1007,7 +1028,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		rt_mutex_dequeue_pi(task, prerequeue_top_waiter);
 		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
-		rt_mutex_adjust_prio(lock, task);
+		donor_changed = rt_mutex_adjust_prio(lock, task);
 
 	} else if (prerequeue_top_waiter == waiter) {
 		/*
@@ -1024,7 +1045,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		waiter = rt_mutex_top_waiter(lock);
 		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
-		rt_mutex_adjust_prio(lock, task);
+		donor_changed = rt_mutex_adjust_prio(lock, task);
 	} else {
 		/*
 		 * Nothing changed. No need to do any priority
@@ -1220,6 +1241,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 	struct task_struct *owner = rt_mutex_owner(lock);
 	struct rt_mutex_waiter *top_waiter = waiter;
 	struct rt_mutex_base *next_lock;
+	bool donor_changed = false;
 	int chain_walk = 0, res;
 
 	lockdep_assert_held(&lock->wait_lock);
@@ -1278,7 +1300,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 		rt_mutex_dequeue_pi(owner, top_waiter);
 		rt_mutex_enqueue_pi(owner, waiter);
 
-		rt_mutex_adjust_prio(lock, owner);
+		donor_changed = rt_mutex_adjust_prio(lock, owner);
 		if (owner->pi_blocked_on)
 			chain_walk = 1;
 	} else if (rt_mutex_cond_detect_deadlock(waiter, chwalk)) {
@@ -1307,7 +1329,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 	raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
 	res = rt_mutex_adjust_prio_chain(owner, chwalk, lock,
-					 next_lock, waiter, task);
+					 next_lock, waiter, task, donor_changed);
 
 	raw_spin_lock_irq(&lock->wait_lock);
 
@@ -1560,6 +1582,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	struct task_struct *owner = rt_mutex_owner(lock);
 	struct task_struct *waiter_task = waiter->task;
 	struct rt_mutex_base *next_lock;
+	bool donor_changed;
 
 	lockdep_assert_held(&lock->wait_lock);
 
@@ -1585,7 +1608,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	if (rt_mutex_has_waiters(lock))
 		rt_mutex_enqueue_pi(owner, rt_mutex_top_waiter(lock));
 
-	rt_mutex_adjust_prio(lock, owner);
+	donor_changed = rt_mutex_adjust_prio(lock, owner);
 
 	/* Store the lock on which owner is blocked or NULL */
 	next_lock = task_blocked_on_lock(owner);
@@ -1605,7 +1628,7 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	raw_spin_unlock_irq(&lock->wait_lock);
 
 	rt_mutex_adjust_prio_chain(owner, RT_MUTEX_MIN_CHAINWALK, lock,
-				   next_lock, NULL, waiter_task);
+				   next_lock, NULL, waiter_task, donor_changed);
 
 	raw_spin_lock_irq(&lock->wait_lock);
 }
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..383b76734b55 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -506,11 +506,21 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 	struct rt_mutex_waiter *waiter;
 	struct rt_mutex_base *next_lock;
 	unsigned long flags;
+	bool dl;
 
 	raw_spin_lock_irqsave(&task->pi_lock, flags);
 
+	/*
+	 * sched_setscheduler() can change the deadline donor of a boosted
+	 * task, and keep its priority and its deadline. This function
+	 * cannot tell whether it did, so walk the chain for any task with
+	 * a deadline priority. The owners below then get the new donor.
+	 */
 	waiter = task->pi_blocked_on;
-	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	dl = dl_prio(task->prio);
+	if (!waiter ||
+	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	     !dl)) {
 		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
 		return;
 	}
@@ -521,7 +531,7 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 	get_task_struct(task);
 
 	rt_mutex_adjust_prio_chain(task, RT_MUTEX_MIN_CHAINWALK, NULL,
-				   next_lock, NULL, task);
+				   next_lock, NULL, task, dl);
 }
 
 /*
-- 
2.47.3

