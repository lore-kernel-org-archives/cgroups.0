Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608907;
	b=PhGV+xJ37RGeKv6qfWF0N2/PMkqxa4zCWAq7R6rBJfJaoKOrzxAQGSpPccdTjBAwuZ+5
	 hrFK3Cz2BNkpVvFriebvu18coSrvAcVOshOL7KBDDlMKkl217yMGOrxxlHIgkuc2J/YxM
	 JtgiN3Lk9tPRIxBwMI6yAhEyId0o/ziVrrI4DhQ63IKGaWoV0L4vsb+uHeWZU9akJmOHV
	 +kU9AeLDIcY/G6WuqmfW2wsnrpfRlqGmy0drzStPCWcQA4mDYcXO98KxmgT7fUaFtEf3m
	 kMRaHlgjhV+dMOfuxQy2G3X4Rmm6lnvKfGnipGVpKW03UzMF7R9laJZBGbCMRZM3OoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608907;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wNoICEbXY1B1Agx/Y1rYvqjpXyF1WIgUMh5kMLgkumw=;
	b=fWO9WF9PxPWzRlXZyazAND85MsUwa5irlaLItCUI0j3u8IgNO7IHzgwbZ7Ng11Y2EOrS
	 aAlYBe9FoEIc1t/4Rx2ANmJCme9NhhknPSXiUIty6jOF99E3qe6UD/9cDvPgeAvbaMPOW
	 V8D4P99vfBSCNUUJ9FgJS5uEQvabRufdngINLrSsIkGk1xxqRiWvJcfQaT+g08+U4Fq1A
	 i8hwkb0wJRZv2S8+i5aIjcgu5RJV82R5D5gPMJuH9LvyhVyM/Wx9+7AJPt1obrkbWKnK0
	 QDWAA/sAd0jtCWuwmQjtNow9KYPUZIgRrSEt9hGDUi0y0jmLcUhJwAQAkru5m/24qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="eOZZBnX/";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90708606A692;
	Fri, 18 Dec 2026 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90708606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=eOZZBnX/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608900;
	bh=wNoICEbXY1B1Agx/Y1rYvqjpXyF1WIgUMh5kMLgkumw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eOZZBnX/Bj0M5DHQHgTQlhBfUiQ5ZkTAcZtAb6A5dL7br9BtaidhuhY95zU4amyHI
	 eTOVwiM8MzjiyjdNAL1PSBPA44VfUdunX527jeDbk/VxSpG2JE6guuzyNpu/twix2n
	 I4BG1A32c+uaYuZu1/pEM+fHSdrGBsQyc0z5Mdic/VrCBQ8Ru6Q/L9gpD7dLWKvH/W
	 uIIhihgKO2l3VvjdMc8GTNL95oMc/zGM3PPAmnf2UODv3dZWflRfvvIxQ+o5nbCD2B
	 DzyEHAtXHIeS71xIGz1imNNGinX7tm5rM9Sx8Fyhq3TWclSqqbGcAUhsTQ4+VsJm/t
	 miUXnrTUS72Wg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9w1HN5zhKj;
	Fri, 18 Dec 2026 10:48:20 -0500 (EST)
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
Subject: [PATCH v1 03/17] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Fri, 18 Dec 2026 10:48:04 -0500
Message-ID: <caced6134cc8321853098262cfa6b1dac12ebff3.1797608828.git.mathieu.desnoyers@efficios.com>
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
Do not stop the chain walk early at a deadline task" fixes. The
preempted walk was found by reading. No test covers it.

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

By reading, dl_set_donor() leaves a non-deadline task with no donor
when the donor of its top waiter is the task itself. The task then
does not run until a chain walk reaches it. tip has the same outcome:
rt_mutex_setprio() copies pi_task->dl.pi_se.

Stable trees need these with this patch:
- "rtmutex: Do not stop the chain walk early at a deadline task".
- Before v6.17: 8671bad873eb, named in the Cc: stable tag. From it on,
  put_task_struct() frees every task through call_rcu(), and
  dl_set_donor() relies on it.
- Before v6.12: tryget_task_struct(), added by
  commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
  into SCX on ops_enable"). Only that helper is needed.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
---
 kernel/sched/core.c     | 11 ++++--
 kernel/sched/deadline.c | 12 +++---
 kernel/sched/sched.h    | 84 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/syscalls.c | 15 +++++---
 4 files changed, 108 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0a240b7e341a..f8215b5a07d8 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7864,6 +7864,7 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	int prio, oldprio, queue_flag =
 		DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	const struct sched_class *prev_class, *next_class;
+	struct task_struct *old_donor = NULL;
 	struct rq_flags rf;
 	struct rq *rq;
 
@@ -7943,19 +7944,19 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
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
@@ -7968,6 +7969,8 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 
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
index c6337416d03d..fba3a6127866 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -356,6 +356,90 @@ extern int  sched_dl_global_validate(void);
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
+ * Make the deadline donor of @pi_task the donor of @dl_se, and hold a
+ * reference on it: a preempted chain walk can reach @dl_se after the
+ * donor stopped waiting and exited.
+ *
+ * pi_task->dl.pi_se is read without @pi_task's locks, so another CPU
+ * can replace it and put the last reference on the old donor. That CPU
+ * stores the new donor first, so if tryget_task_struct() fails, read
+ * pi_se again. The rq lock holds off the RCU grace period, so the old
+ * task_struct stays readable meanwhile.
+ *
+ * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
+ * safe: the CPU that changed the donor also walks the chain, and that
+ * walk will set the donor of @dl_se.
+ *
+ * Until then, if @dl_se is already boosted, it keeps its old donor.
+ * If it is not, it needs one now (enqueue_task_dl() would not queue a
+ * non-deadline task without it), so use @pi_task: it is blocked on the
+ * lock and cannot exit.
+ *
+ * That gives @dl_se the parameters of @pi_task itself, not those of its
+ * donor. If @pi_task is not a deadline task (it is only boosted), they
+ * are all zero, and replenish_dl_entity() handles it as a donor that
+ * left the class: the task of @dl_se gets a deadline of now, and runs
+ * ahead of the deadline tasks on its CPU until the walk fixes it.
+ *
+ * Called with the rq lock and the task's pi_lock held. Returns the old
+ * donor, to be put after the rq lock is released.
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

