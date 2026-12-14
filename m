Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259513;
	b=1ZKCc8DswZPEmzD3aB+Xcd9XzlbTmG6/ZFyj1DAOx+X9Sy757pJqJ0btxeDLuk0jIQa0
	 6KiRHG7OsdVieDmcmYkGhzu5O42Ulp9sIzjp1eti0EHCk7z8mj+xEDrdY8Jt5VrQZM5MJ
	 lvydFpTHGYxCxY8BUXQfvwNPV7tz9p9n8/2I5pJvBElxK9yIVt6okCCxz7f19p6YKL5a8
	 +ShvoGA7Pc4f2G90NYKcOPpXI9xwBtnf98/QEHJW/GOIY6oMh8RrxKwjW2h6rWsTLJ8m1
	 QyzSXli1EM7BguxHouxoYy7ID/GiUyiWLiFvuhN9v7fFBUCYYVe3vCxESjP7yp2pk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V7Qx+e0modRP4rPGj6uqX/c/IWwFbzNQvnkUQW/g/jo=;
	b=qeSXKcaVDUEIomsyZ69wDInvwOt5miQh7OlFDaUhS80SLOYoj1o+9Z9DsYZ93gX9+/17
	 enQE2rITqRKMpSWa6+6S5haWpMyauDPKQj+g0FrBKnVvVPuiStkNivATQAKOCyVtMxy7T
	 APJZ1Q73Tw9v08pyTtQtlNMVLYaKmCz6fbyvwFhCY6KteHh56mFSJ/VKNltiDANLAiHH+
	 aJMir6YtDn7FXhuD9IdwZRY/mxkj77PjFdfj+XDJhc3WLtjNuglZc+up/uXRHke08IE2u
	 6aWC4kN5Fk2B90EqwM62kGdlZ7hMw+XYBG4nSproanpmyQJtDoZ/r55/eII0De3qwYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gj15jNXn;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D54606A329;
	Mon, 14 Dec 2026 14:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D54606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gj15jNXn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259511;
	bh=V7Qx+e0modRP4rPGj6uqX/c/IWwFbzNQvnkUQW/g/jo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gj15jNXnp9fK7RnbXeDUV8xLxHKzH3T+c266BiUYSTCEQJfkceuyHjoMAU0vH7FHc
	 4zN8m2Ew9Y8V4oQEiFB9ZSU+0XQLgpANU83HV+5Wss1rKbuJKpxJ3aLJNlawfgpyr+
	 wuhI6xHSZqkj/GIy8F2Bre/59vP2Brq7iSPXwfleBI6AU4ZE3CrPUKfzNAobe/RLby
	 rYwOYHlcrlJ0AiML2R2ab2xS/cXtVvYnhZorPQatQLkM29r+XkhD5nfBvlmHXZoh19
	 5Amsn65Jeug1RrSE0f3GecfhN52Kyj6hU1rzZ0jQXHye6N8ouFHgqa1Nu/KagkFxeh
	 GrnbHURwyH+5w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yv1xJYzgNN;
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
Subject: [PATCH v16 02/58] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Mon, 14 Dec 2026 09:44:13 -0500
Message-ID: <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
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

A task boosted by a SCHED_DEADLINE waiter runs on the parameters of a
donor, dl.pi_se. The top waiter can be a boosted SCHED_OTHER task,
with no deadline parameters of its own. So
commit 2279f540ea7d ("sched/deadline: Fix priority inheritance with
multiple scheduling classes") made rt_mutex_setprio() copy the donor
of the top waiter to the owner. Each owner along a chain then points
at the deadline task at its head.

rt_mutex_setprio() keeps the top waiter as a plain pointer, because a
blocked task cannot exit. The donor further up the chain can exit. An
owner keeps its donor until a chain walk reaches it, and that walk can
be preempted.

M, O and P are SCHED_OTHER tasks. W is a SCHED_DEADLINE task. L1, L2
and L3 are rt_mutexes, such as PI futexes. A task points to the lock
it waits on, and a lock points to its owner. At the start, M, O and P
run on the parameters of W:

    W --> L1 --> M --> L2 --> O --> L3 --> P

Then:

  P                   M                         W

                      times out on L2
                        O deboosted
                        walk from O: preempted
                                                times out on L1
                                                  M not blocked: no walk
                                                exits
  runs out of runtime
    replenish_dl_entity() reads P->dl.pi_se:
      W's freed task_struct

P would read freed memory until the walk of M reaches it. If the memory
was reused, P would run on whatever values it holds. By reading, it
could run before every deadline task of its CPU, with no limit. Only W
needs CAP_SYS_NICE. The FUTEX_LOCK_PI calls with a timeout need no
privilege.

KASAN reported this use after free through the case which "rtmutex:
Pass a deadline donor change down the chain" fixes. The preempted walk
was found by reading. No test covers it.

Fix this by holding a reference on the donor, for each task whose
donor is another task. P can still run on the parameters of an exited
W, but they stay readable. Once they are cleared, replenish_dl_entity()
gives P a deadline of now and no runtime. It already does so for a
donor which left the class.

The comment of dl_set_donor() explains its lockless read of the donor,
its bound of 8 tries, and its fallback when they all fail. In that
fallback, a task can run with a deadline of now, ahead of the deadline
tasks of its CPU. This lasts until the walk of the CPU which changed
the donor reaches the task.

Stable trees need these with this patch:
- "rtmutex: Pass a deadline donor change down the chain".
- Before v6.17: 8671bad873eb, named in the Cc: stable tag. From it on,
  put_task_struct() frees every task through call_rcu(), and
  dl_set_donor() relies on it.
- Before v6.12: tryget_task_struct(), added by
  commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
  into SCX on ops_enable"). Only that helper is needed.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
---
 kernel/sched/core.c     | 11 +++--
 kernel/sched/deadline.c | 12 +++---
 kernel/sched/sched.h    | 90 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/syscalls.c | 15 ++++---
 4 files changed, 114 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..bd8fdc6d6b07 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7847,6 +7847,7 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	int prio, oldprio, queue_flag =
 		DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	const struct sched_class *prev_class, *next_class;
+	struct task_struct *old_donor = NULL;
 	struct rq_flags rf;
 	struct rq *rq;
 
@@ -7923,19 +7924,19 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			if (!dl_prio(p->normal_prio) ||
 			    (pi_task && dl_prio(pi_task->prio) &&
 			     dl_entity_preempt(&pi_task->dl, &p->dl))) {
-				p->dl.pi_se = pi_task->dl.pi_se;
+				old_donor = dl_set_donor(&p->dl, pi_task);
 				scope->flags |= ENQUEUE_REPLENISH;
 			} else {
-				p->dl.pi_se = &p->dl;
+				old_donor = dl_clear_donor(&p->dl);
 			}
 		} else if (rt_prio(prio)) {
 			if (dl_prio(oldprio))
-				p->dl.pi_se = &p->dl;
+				old_donor = dl_clear_donor(&p->dl);
 			if (oldprio < prio)
 				scope->flags |= ENQUEUE_HEAD;
 		} else {
 			if (dl_prio(oldprio))
-				p->dl.pi_se = &p->dl;
+				old_donor = dl_clear_donor(&p->dl);
 			if (rt_prio(oldprio))
 				p->rt.timeout = 0;
 		}
@@ -7948,6 +7949,8 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 
 	__balance_callbacks(rq, &rf);
 	__task_rq_unlock(rq, p, &rf);
+	if (old_donor)
+		put_task_struct(old_donor);
 }
 #endif /* CONFIG_RT_MUTEXES */
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..e02f117b214f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -4097,7 +4097,9 @@ bool __checkparam_dl(const struct sched_attr *attr)
 
 /*
  * Clear the static parameters of @dl_se. Also reset its deadline and its
- * runtime, so that its next enqueue starts a new period.
+ * runtime, so that its next enqueue starts a new period. Leave pi_se
+ * alone: switched_from_dl() can call this on a boosted entity, and the
+ * deboost must still find the old donor to put.
  */
 static void __dl_clear_params(struct sched_dl_entity *dl_se)
 {
@@ -4120,10 +4122,6 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_defer_running		= 0;
 	dl_se->dl_defer_armed		= 0;
 	dl_se->dl_bw_oncpu		= 0;
-
-#ifdef CONFIG_RT_MUTEXES
-	dl_se->pi_se			= dl_se;
-#endif
 }
 
 void init_dl_entity(struct sched_dl_entity *dl_se)
@@ -4132,6 +4130,10 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	init_dl_task_timer(dl_se);
 	init_dl_inactive_task_timer(dl_se);
 	__dl_clear_params(dl_se);
+#ifdef CONFIG_RT_MUTEXES
+	/* A new task has a copy of its parent's pi_se, without a reference. */
+	dl_se->pi_se = dl_se;
+#endif
 }
 
 bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..0fb0d7c105d7 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -356,6 +356,96 @@ extern int  sched_dl_global_validate(void);
 extern void sched_dl_do_global(void);
 extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr);
 extern void __setparam_dl(struct task_struct *p, const struct sched_attr *attr);
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * Make @pi_se the deadline donor of @dl_se. Unless @pi_se is @dl_se, the
+ * caller has taken a reference on the task of @pi_se, and @dl_se keeps
+ * it. Return the task of the old donor, or NULL if @dl_se was its own
+ * donor. The caller puts the returned task after it releases the rq
+ * lock: put_task_struct() can call call_rcu(), which can take the rq
+ * lock with Tiny RCU.
+ */
+static inline struct task_struct *dl_replace_donor(struct sched_dl_entity *dl_se,
+						   struct sched_dl_entity *pi_se)
+{
+	struct sched_dl_entity *old = dl_se->pi_se;
+
+	WRITE_ONCE(dl_se->pi_se, pi_se);
+	if (old == dl_se)
+		return NULL;
+	return container_of(old, struct task_struct, dl);
+}
+
+/* dl_set_donor() reads the donor of the top waiter at most this many times. */
+#define DL_DONOR_TRIES	8
+
+/*
+ * Make the deadline donor of the waiter @pi_task the donor of @dl_se. A
+ * boosted entity holds a reference on the task of its donor. The deadline
+ * task at the head of the chain can stop waiting and exit before the
+ * chain walk reaches @dl_se: that walk can be preempted. The donor can
+ * also be @pi_task itself (see below).
+ *
+ * The donor of @pi_task is read without the locks of @pi_task. Another
+ * CPU can change it meanwhile, and put the last reference on the old
+ * donor. That CPU stores the new donor before it puts the old one. So
+ * read the donor again when tryget_task_struct() fails. The old
+ * task_struct stays readable while the rq lock is held:
+ * put_task_struct() frees it through call_rcu(), and the rq lock holds
+ * off the grace period.
+ *
+ * The loop runs with interrupts off, so it stops after DL_DONOR_TRIES
+ * reads. Stopping there only delays the update. Each failed
+ * tryget_task_struct() means that another CPU changed the donor of
+ * @pi_task. That CPU then walks the chain from @pi_task, and the walk
+ * sets the donor of @dl_se again. Until then, a boosted @dl_se keeps
+ * its current donor. The bound also stops the loop if a bug leaves a
+ * dead donor in pi_se.
+ *
+ * If the loop stops and @dl_se is not boosted yet, use @pi_task itself
+ * as its donor: there is no old donor to keep. A task outside the
+ * deadline class needs a donor: without one, enqueue_task_dl() would
+ * not queue it. @pi_task waits on a lock, so it cannot exit. If it has
+ * no parameters of its own, replenish_dl_entity() handles it as a donor
+ * that left the class. The task of @dl_se then runs with a deadline of
+ * now, ahead of the deadline tasks of its CPU. This lasts until the walk
+ * of the other CPU sets its donor.
+ *
+ * The caller holds the rq lock and the pi_lock of the task of @dl_se.
+ * Return the old donor to put, as dl_replace_donor() does.
+ */
+static inline struct task_struct *dl_set_donor(struct sched_dl_entity *dl_se,
+					       struct task_struct *pi_task)
+{
+	struct sched_dl_entity *pi_se;
+	int tries;
+
+	for (tries = 0; tries < DL_DONOR_TRIES; tries++) {
+		pi_se = READ_ONCE(pi_task->dl.pi_se);
+		if (pi_se == dl_se->pi_se)
+			return NULL;
+		if (pi_se == dl_se ||
+		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
+			return dl_replace_donor(dl_se, pi_se);
+		/* Pairs with the release in refcount_dec_and_test(). */
+		smp_rmb();
+	}
+	if (dl_se->pi_se == dl_se) {
+		get_task_struct(pi_task);
+		return dl_replace_donor(dl_se, &pi_task->dl);
+	}
+	return NULL;
+}
+
+/*
+ * Make @dl_se its own donor. The caller holds the rq lock of its task.
+ * Return the old donor to put, as dl_replace_donor() does.
+ */
+static inline struct task_struct *dl_clear_donor(struct sched_dl_entity *dl_se)
+{
+	return dl_replace_donor(dl_se, dl_se);
+}
+#endif
 extern void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags);
 extern bool __checkparam_dl(const struct sched_attr *attr);
 extern bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr);
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index ebf21f80d707..0c896ec5d652 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -275,7 +275,8 @@ static bool check_same_owner(struct task_struct *p)
 #ifdef CONFIG_RT_MUTEXES
 static inline void __setscheduler_dl_pi(int newprio, int policy,
 			      struct task_struct *p,
-			      struct sched_change_ctx *scope)
+			      struct sched_change_ctx *scope,
+			      struct task_struct **old_donor)
 {
 	/*
 	 * In case a DEADLINE task (either proper or boosted) gets
@@ -288,7 +289,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 		struct task_struct *pi_task = rt_mutex_get_top_task(p);
 
 		if (pi_task) {
-			p->dl.pi_se = pi_task->dl.pi_se;
+			*old_donor = dl_set_donor(&p->dl, pi_task);
 			scope->flags |= ENQUEUE_REPLENISH;
 		}
 	}
@@ -298,12 +299,13 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 * the class. Drop its boost then, as rt_mutex_setprio() does.
 	 */
 	if (!dl_prio(newprio))
-		p->dl.pi_se = &p->dl;
+		*old_donor = dl_clear_donor(&p->dl);
 }
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
 			      struct task_struct *p,
-			      struct sched_change_ctx *scope)
+			      struct sched_change_ctx *scope,
+			      struct task_struct **old_donor)
 {
 }
 #endif /* !CONFIG_RT_MUTEXES */
@@ -521,6 +523,7 @@ int __sched_setscheduler(struct task_struct *p,
 			 const struct sched_attr *attr,
 			 bool user, bool pi)
 {
+	struct task_struct *old_donor = NULL;
 	int oldpolicy = -1, policy = attr->sched_policy;
 	int retval, oldprio, newprio;
 	const struct sched_class *prev_class, *next_class;
@@ -777,7 +780,7 @@ int __sched_setscheduler(struct task_struct *p,
 			__setscheduler_params(p, attr);
 			p->sched_class = next_class;
 			p->prio = newprio;
-			__setscheduler_dl_pi(newprio, policy, p, scope);
+			__setscheduler_dl_pi(newprio, policy, p, scope, &old_donor);
 		}
 		__setscheduler_uclamp(p, attr);
 
@@ -795,6 +798,8 @@ int __sched_setscheduler(struct task_struct *p,
 	preempt_disable();
 	head = splice_balance_callbacks(rq);
 	task_rq_unlock(rq, p, &rf);
+	if (old_donor)
+		put_task_struct(old_donor);
 
 	if (pi) {
 		if (cpuset_locked)
-- 
2.47.3

