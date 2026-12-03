Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309948;
	b=fen+qnChVq5wgHau2gqibXkCLB4VvA3aWmc+IF1iEaT1IfETpQso0PShOHf7snFDqfC9
	 SMmiZm29dzeZqdkVln75VVGSy7cqn7lJog+0HgMDGpetytuaXM/qd8yehfTB6FyTNvEK0
	 NPwEr0TdBOllIjAN3aBMr/QTudjPumOE6XhfGZLU0LIrfvsUTaE00rv8A8LE7ujJTe17Z
	 lM9uDGaHV/8gYXPC+KIMYMB46IjGKT4wZhwxXHT5GmmKPNhcbMWO86Cm9vR3ankizNuld
	 XBqiviwkpD+rW9KGwmkeCpsrvgy5mwDWmoI2LUGJIM+VoiQVtnPrW2zaj0qgK2SYjtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnTSkw1PaKSV+H+jJ7EwV/Q5GbxO5XnX1Mq8JLMJuNM=;
	b=Bq/QO/Ol+RoxoK1sR8jz39SYlRb26Y2+SKFLCrloxP3iWJOP0MD+xcA494zuq8tnSSwC
	 c2QJ5GH+rQPWbV/oocCnz5nfbLAptkQuoL9BsoIdoiay88cPk3SWbbDXh1wP2dDRMUrbU
	 RyWD4DqmAhxE6rHSspx202ltxJlB7WfEAm3sjNC4Sd4X7VptxBtxB0QExCSC0pcU+2AkU
	 TkZ1HU31x6AW70aUSsseJtTSZ6VIsD1gh1CqWwIaaTffjH62fw3nLBCarpx8GoO/CkUnr
	 TY2DoVja/Ws6yZtV4wZRnMYORELsuvJw+WUmtxJO+KZ6niGbwjTP22ekej7ajz3e3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M0OdD6Ol;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C9D606A322;
	Thu,  3 Dec 2026 14:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C9D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M0OdD6Ol
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796309941;
	bh=mnTSkw1PaKSV+H+jJ7EwV/Q5GbxO5XnX1Mq8JLMJuNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M0OdD6OlNpQ1dc9qbeRLdbx3XfL7mI/8YkolqAmjI9KGajLY1cOAQjig5enHqj1yp
	 6+5nnZyNkK0VUkWvzXfjR+Fqu690rmi+Vq72ZNCipFbu0yZH29dm9gfMN+jE+IDfOn
	 1AZ8HqwvyROG7nLIyRzZrqVuOO8VC2BbauXIrrgnTUiyf6fxQHVMMyeAtZftoU7ct1
	 RzHDl1o4Rtb/1J36pPDx7bZFyISssDTXHL2OraVNuCrNTEig/ndiuZ/tPwxa/ccpVF
	 ceAKH3J+dlKnrSIp9vTmshUsOjLhEPKrrUUW8GgTgqwBb3fcrqAqlvHJ3PssKFGAe1
	 A0ZZeBQ3W0tKg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2605:8d80:7180:6739:ac39:5d4:4093:61c6])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jgHnv6BnPzZBM;
	Thu, 03 Dec 2026 09:58:59 -0500 (EST)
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
	brauner@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v14 01/39] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Thu,  3 Dec 2026 09:58:15 -0500
Message-ID: <22d46c764dc269349e9d1cbb90c880d349974d2a.1796296313.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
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
donor, dl.pi_se. Since commit 2279f540ea7d ("sched/deadline: Fix
priority inheritance with multiple scheduling classes"),
rt_mutex_setprio() copies the donor of the top waiter to the owner. So
each owner along a chain points at the deadline task at its head.

rt_mutex_setprio() keeps the top waiter, pi_top_task, as a plain
pointer. The top waiter is blocked, so it cannot exit. The donor further
up the chain has no such guarantee. When it stops waiting, the owners
below it are fixed by chain walks. A walk can be preempted, and it runs
in the context of the task that started it, not the donor's. So the
donor can exit before the walk reaches the last owner.

M, O and P are SCHED_OTHER tasks. W is a SCHED_DEADLINE task:

  P         O              M                          W

  locks L3  locks L2       locks L1
            blocks on L3
                           blocks on L2
                                                      blocks on L1
                                                        M, O, P get W's parameters
                           times out on L2
                             O deboosted
                             walk from O: preempted
                                                      times out on L1
                                                        M not blocked: no walk
                                                      exits
  runs out of runtime
    refill reads P->dl.pi_se:
      W's freed task_struct

P would run on parameters read from freed memory, until M's walk
reaches it. Setting up the deadline task needs CAP_SYS_NICE. The
timeout of a FUTEX_LOCK_PI needs no privilege. This was found by
reading.

Fix this by holding a reference on the donor's task, for each task whose
donor is another task. dl_set_donor() gives a task the donor of its top
waiter. dl_clear_donor() ends the boost. Both move the reference. A
late walk can still leave P on the parameters of an exited donor for a
while. P now reads them from valid memory.

Four details of the fix:
- dl_set_donor() reads the donor of the top waiter without the waiter's
  locks. Another CPU can change that donor at the same time, and put
  the last reference on the old one. So dl_set_donor() takes its
  reference with tryget_task_struct(). If that fails, it reads the new
  donor again.
- A failed tryget_task_struct() means that another CPU stored a newer
  donor. This holds as long as every writer of pi_se holds a reference
  on the new donor. A writer that breaks this rule could leave a dead
  donor in pi_se. Every read would then fail on it, with interrupts off.
  So dl_set_donor() stops after 8 reads. It warns, and uses the top
  waiter itself as donor. The top waiter is blocked, so it cannot exit.
  If it has no parameters of its own, replenish_dl_entity() handles it
  as a donor that left the class. Correct writers reach 8 failures only
  if 8 donors exit during the loop. The boost is then only less
  accurate.
- dl_set_donor() can call tryget_task_struct() on a donor that just
  lost its last reference. So the task_struct must stay readable while
  the rq lock is held. put_task_struct() frees every task through
  call_rcu() since v6.17, with commit 8671bad873eb ("sched: Do not call
  __put_task_struct() on rt if pi_blocked_on is set"). Before it,
  put_task_struct() frees the task at once without PREEMPT_RT. So
  stable trees older than v6.17 need that commit first. Trees older
  than v6.12 also need tryget_task_struct(). It was added by
  commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
  into SCX on ops_enable"). Only that helper, in
  include/linux/sched/task.h, is needed.
- __dl_clear_params() no longer resets the donor. switched_from_dl()
  can call it on a boosted task, before the deboost drops the
  reference. init_dl_entity() resets it for a new task, whose copy of
  the pointer holds no reference.

No case tests the use after free: it needs a walk preempted at the right
step.

Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
---
 kernel/sched/core.c     |  8 ++---
 kernel/sched/deadline.c | 12 ++++---
 kernel/sched/sched.h    | 76 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/syscalls.c |  4 +--
 4 files changed, 90 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 32fe889e02fb..b9304b6629fd 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7842,19 +7842,19 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			if (!dl_prio(p->normal_prio) ||
 			    (pi_task && dl_prio(pi_task->prio) &&
 			     dl_entity_preempt(&pi_task->dl, &p->dl))) {
-				p->dl.pi_se = pi_task->dl.pi_se;
+				dl_set_donor(&p->dl, pi_task);
 				scope->flags |= ENQUEUE_REPLENISH;
 			} else {
-				p->dl.pi_se = &p->dl;
+				dl_clear_donor(&p->dl);
 			}
 		} else if (rt_prio(prio)) {
 			if (dl_prio(oldprio))
-				p->dl.pi_se = &p->dl;
+				dl_clear_donor(&p->dl);
 			if (oldprio < prio)
 				scope->flags |= ENQUEUE_HEAD;
 		} else {
 			if (dl_prio(oldprio))
-				p->dl.pi_se = &p->dl;
+				dl_clear_donor(&p->dl);
 			if (rt_prio(oldprio))
 				p->rt.timeout = 0;
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index fe6b12500b54..ac96885796bd 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -4118,10 +4118,6 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_defer_running		= 0;
 	dl_se->dl_defer_armed		= 0;
 	dl_se->dl_bw_oncpu		= 0;
-
-#ifdef CONFIG_RT_MUTEXES
-	dl_se->pi_se			= dl_se;
-#endif
 }
 
 void init_dl_entity(struct sched_dl_entity *dl_se)
@@ -4130,6 +4126,14 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 	init_dl_task_timer(dl_se);
 	init_dl_inactive_task_timer(dl_se);
 	__dl_clear_params(dl_se);
+#ifdef CONFIG_RT_MUTEXES
+	/*
+	 * The copy points at the donor of the parent, without a reference.
+	 * Reset it here only: __dl_clear_params() can run on a boosted entity,
+	 * from switched_from_dl() before the deboost drops its reference.
+	 */
+	dl_se->pi_se = dl_se;
+#endif
 }
 
 bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 20ad13f388cb..4a73661b62b1 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -356,6 +356,82 @@ extern int  sched_dl_global_validate(void);
 extern void sched_dl_do_global(void);
 extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr);
 extern void __setparam_dl(struct task_struct *p, const struct sched_attr *attr);
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * Make @pi_se the deadline donor of @dl_se. The caller holds a reference
+ * on the task of @pi_se, unless @pi_se is @dl_se. Put the reference on
+ * the old donor.
+ */
+static inline void dl_replace_donor(struct sched_dl_entity *dl_se,
+				    struct sched_dl_entity *pi_se)
+{
+	struct sched_dl_entity *old = dl_se->pi_se;
+
+	WRITE_ONCE(dl_se->pi_se, pi_se);
+	if (old != dl_se)
+		put_task_struct(container_of(old, struct task_struct, dl));
+}
+
+/* Reads of the donor of a waiter before the lookup falls back. */
+#define DL_DONOR_TRIES	8
+
+/*
+ * Make the deadline donor of the waiter @pi_task the donor of @dl_se. A
+ * boosted entity holds a reference on the task of its donor. The donor
+ * is the deadline task at the head of the chain. It can stop waiting
+ * and exit before the chain walk reaches @dl_se: that walk can be
+ * preempted.
+ *
+ * The donor of @pi_task is read without the locks of @pi_task. Another
+ * CPU can change it meanwhile, and put the last reference on the old
+ * donor. That CPU stores the new donor first: read it again then. The
+ * old task_struct stays readable while the rq lock is held:
+ * put_task_struct() frees it through call_rcu(), and the rq lock holds
+ * off the grace period.
+ *
+ * Each failed tryget_task_struct() means that another CPU stored a newer
+ * donor. This holds as long as every writer of pi_se holds a reference
+ * on the new donor. A writer that breaks this rule could leave a dead
+ * donor in pi_se, and every read would fail on it. So stop after
+ * DL_DONOR_TRIES reads, rather than spin forever with interrupts off.
+ * Warn, and fall back to @pi_task itself. It waits on a lock, so it
+ * cannot exit. If it has no parameters of its own,
+ * replenish_dl_entity() handles it as a donor that left the class.
+ *
+ * The caller holds the rq lock and the pi_lock of the task of @dl_se.
+ */
+static inline void dl_set_donor(struct sched_dl_entity *dl_se,
+				struct task_struct *pi_task)
+{
+	struct sched_dl_entity *pi_se;
+	int tries;
+
+	for (tries = 0; tries < DL_DONOR_TRIES; tries++) {
+		pi_se = READ_ONCE(pi_task->dl.pi_se);
+		if (pi_se == dl_se->pi_se)
+			return;
+		if (pi_se == dl_se ||
+		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
+			goto set;
+		/* Pairs with the ordering of refcount_dec_and_test(). */
+		smp_rmb();
+	}
+	WARN_ON_ONCE(1);
+	pi_se = &pi_task->dl;
+	if (pi_se == dl_se->pi_se)
+		return;
+	if (pi_se != dl_se)
+		get_task_struct(pi_task);
+set:
+	dl_replace_donor(dl_se, pi_se);
+}
+
+/* Make @dl_se its own donor. The caller holds the rq lock of its task. */
+static inline void dl_clear_donor(struct sched_dl_entity *dl_se)
+{
+	dl_replace_donor(dl_se, dl_se);
+}
+#endif
 extern void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags);
 extern bool __checkparam_dl(const struct sched_attr *attr);
 extern bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr);
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 5983232476a9..595bdb9bd04f 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -300,7 +300,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 		struct task_struct *pi_task = rt_mutex_get_top_task(p);
 
 		if (pi_task) {
-			p->dl.pi_se = pi_task->dl.pi_se;
+			dl_set_donor(&p->dl, pi_task);
 			scope->flags |= ENQUEUE_REPLENISH;
 		}
 	}
@@ -310,7 +310,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 * the class. Drop its boost then, as rt_mutex_setprio() does.
 	 */
 	if (!dl_prio(newprio))
-		p->dl.pi_se = &p->dl;
+		dl_clear_donor(&p->dl);
 }
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
-- 
2.47.3

