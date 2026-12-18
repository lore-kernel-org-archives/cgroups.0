Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608907;
	b=EyFZ0F3WDCSh1h8V5AGlRImm+OKWXb1GSXMlVviK5kGTR+fcCTKgyzL+p3cKCAWtBdxb
	 hbRsmpakRpug9haVgEllfxinyHxT1jolj/Pwm12n2/V8ZBG+O3y8SozOMELHcdO6G8BPR
	 RVcINx1mxGRVZa3NlgXyn7EjqForsrn2oHhyXOcy5OBgQJZgZDqxcbTzYTXL9PF2bIhsD
	 HcisYWFaHpwWaKSDxTnNE6Kebojw10j7mvbDS47/tBGDDKlSvwXcK8r3OW2zdxd3hB6IS
	 7PCfw4keGHQQ1L0HSH1Zn+B1edm61BTNjtQ11GQdGcUTpF0dpBph0y9ZCcdGiIqLqPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608907;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TmOr73fpzhQelMfeAEVTVaQjh263xZI6PCKJUfvfXu8=;
	b=aw1XVdmgUcA/6vATTG5Hi84kywPGTfgwJArSefvovtERyi5rSxUxEqR3etYYSJSEtAWI
	 OPEHFpWBjZ8xYZUIS+4n85CZXb520T+/vRpyUyFaWl0EMa/OOnxdOOIb/MP0FccyRw5bz
	 BFlv9umRlOGsdW4q/5ggxGl8pM2GoEYZNBSjacDRpq3V1rDd9gTEZK+mIiSHEX71i5kQO
	 sQOMXzXcuacW8ZSOicj/uQ0HNBjqONcE4u2MMdjdrCk0d4fuUtYKfa9+bqv9hjvdYeA0M
	 50/+Yl6XQrccEVLAh8Doav4Oz2Jvg1GC24jSrQZcrIbuBDBlrQMUIyAEjf5v8Rkd/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aJTF3yE3;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907BA606A693;
	Fri, 18 Dec 2026 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907BA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aJTF3yE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608899;
	bh=TmOr73fpzhQelMfeAEVTVaQjh263xZI6PCKJUfvfXu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aJTF3yE3G7KVCOKkCl3u/1DqnC9aDjTT993SW9evvwgL3pb2DQZPaZGH6qT87kErk
	 8C1+36KSl6dtafz8llcygyf9HNUrjJuMvHkOZM29fwwrWqw19Rh9P/Hvt1lmNGDHAf
	 1R4kVmh6mTASSJdN1YMeTDQoV5FyC9ESrzUienD1YAg0BBBDBuI2ppmGUtqKj2JAVs
	 gg+9ugF83I8LYb62w4FAR0NOi8PJSPFOdFR4+550b5RKzyGH5ySG32svTta7FKr8mh
	 41Ch45xRku/f8E8MJKULpy4Q3dvqEkouSjudbbsyuqPyKHsMqB0zas3XsVUp0urD3G
	 R8IUO2jDRlr5w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9v5j2tzj58;
	Fri, 18 Dec 2026 10:48:19 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: tglx@kernel.org,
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
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v1 01/17] rtmutex: Do not stop the chain walk early at a deadline task
Date: Fri, 18 Dec 2026 10:48:02 -0500
Message-ID: <ccd5cb24d31825db91d02f5da1c15d1cb52734ca.1797608828.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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

From: Juri Lelli <juri.lelli@redhat.com>

A task boosted by a SCHED_DEADLINE task runs on the parameters of its
donor, dl.pi_se. Since commit 2279f540ea7d ("sched/deadline: Fix
priority inheritance with multiple scheduling classes"),
rt_mutex_setprio() copies the donor of the top waiter to the owner,
not the waiter itself: a waiter in the middle of a chain can be a
SCHED_OTHER task, with no deadline parameters of its own. So the
owners along a deadline-boosted chain all point at the deadline task
at the head of the chain, unless they have an earlier deadline of
their own.

For example, O and M are SCHED_OTHER tasks, and A and B are
SCHED_DEADLINE tasks. A task points to the lock it waits on, and a
lock points to its owner:

    A --> L1 --> M --> L2 --> O
                 ^
                 |
    B --> L1b ---+

A has the earlier deadline, so M and O run on the parameters of A.

When a waiter changes, the chain walk passes the change down the
chain, one owner at a time. At an owner in the middle of the chain,
the walk stops early in two cases, because nothing below can change
then:
- the owner already waits on its lock with its current priority and
  absolute deadline;
- the waiter which the walk followed to the owner is not its top
  waiter.

These checks compare only priorities and absolute deadlines. Since
that commit, the walk also passes down the donor, and the checks
don't look at it. In the example, the donor of M can change while M
keeps its priority and its absolute deadline: M sleeps on L2, so it
is not replenished meanwhile. The walk then stops at M, and O keeps
the old donor. Each of two events gives M the donor B, and leaves O
with the donor A:
- The wait of A on L1 times out. The walk from M stops at the first
  check.
- Another task switches A to SCHED_OTHER. The walk from A stops at M
  at the second check: A is no longer the top waiter of M.

O keeps the donor A until it releases L2. This goes wrong when A
leaves the class or exits:
- If A switches to SCHED_OTHER, its parameters are cleared at its
  0-lag time. replenish_dl_entity() then gives O a deadline of now,
  and the deadline tasks on its CPU miss their deadlines.
- If A exits, O reads its parameters from freed memory.
  "sched/deadline: Hold a reference on the deadline donor of a
  boosted task" keeps them readable, and the first case applies.

The locks can be PI futexes. Only setting up the deadline tasks
needs CAP_SYS_NICE: timed FUTEX_LOCK_PI calls and a switch of one's
own task to SCHED_OTHER need no privilege.

Fix this by not stopping the walk early at an owner with a deadline
priority.

sched_setscheduler() can also change the donor of a blocked task, and
then calls rt_mutex_adjust_pi(). That function makes the first check
before it starts a walk, so skip the check there as well.

The cost: a walk through a deadline-boosted chain always goes to its
end, and calls rt_mutex_setprio() at every owner. Such chains should
be rare and short, and max_lock_depth still bounds the walk. A
following patch keeps those calls from replenishing an owner whose
donor did not change.

Both outcomes were reproduced in a VM with one CPU, with a third
deadline task running 3ms jobs every 50ms while O held L2. Without
this patch, it missed 1 or 2 of every 3 deadlines. Without the
reference patch too, KASAN reported a use after free in
replenish_dl_entity(). With this patch, the third task met its
deadlines and KASAN reported nothing, with and without the reference
patch.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Cc: stable@vger.kernel.org
Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/locking/rtmutex.c     | 16 ++++++++++++++--
 kernel/locking/rtmutex_api.c |  5 ++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..8f43b9d0b0da 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -692,6 +692,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 {
 	struct rt_mutex_waiter *waiter, *top_waiter = orig_waiter;
 	struct rt_mutex_waiter *prerequeue_top_waiter;
+	bool dl_walk;
 	int ret = 0, depth = 0;
 	struct rt_mutex_base *lock;
 	bool detect_deadlock;
@@ -800,12 +801,22 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && waiter->ww_ctx && detect_deadlock)
 		detect_deadlock = false;
 
+	/*
+	 * A task boosted by a deadline task runs on the parameters of its
+	 * donor, dl.pi_se, and passes that donor down the chain. The donor
+	 * can change while the priority and the deadline of the task stay
+	 * the same, and the checks below cannot see it. Until deadline
+	 * inheritance is reworked, do not stop the walk early at a task
+	 * with a deadline priority: walk to the end of the chain.
+	 */
+	dl_walk = dl_prio(task->prio);
+
 	/*
 	 * Drop out, when the task has no waiters. Note,
 	 * top_waiter can be NULL, when we are in the deboosting
 	 * mode!
 	 */
-	if (top_waiter) {
+	if (top_waiter && !dl_walk) {
 		if (!task_has_pi_waiters(task))
 			goto out_unlock_pi;
 		/*
@@ -829,7 +840,8 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * enabled we continue, but stop the requeueing in the chain
 	 * walk.
 	 */
-	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	    !dl_walk) {
 		if (!detect_deadlock)
 			goto out_unlock_pi;
 		else
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..413beac86e2a 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -509,8 +509,11 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 
 	raw_spin_lock_irqsave(&task->pi_lock, flags);
 
+	/* See dl_walk in rt_mutex_adjust_prio_chain(). */
 	waiter = task->pi_blocked_on;
-	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (!waiter ||
+	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	     !dl_prio(task->prio))) {
 		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
 		return;
 	}
-- 
2.47.3

