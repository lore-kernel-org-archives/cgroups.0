Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259532;
	b=pNqlB+Qy1NmSsyNaWk67ROSVICM9ShutXyAu+MDKhJHnuPQO4qRXVyXj8Se09iy/nxWf
	 DoWBfKf5zCfdrcaoBsVjq2s1+nG30yFvR+ALaQfSAJW/VofGiwgDw7rYb9ViIZp7pmWJ4
	 oLqG+qVwiSqT6eeAmFWjHUXk0p2u+9xnHUI8bfubte4XgAMtjHrYKG7zMgav9y5Xmep3x
	 IORRGMP1OIlrpmPNa7iI63TPmYKR/qvILgoxYm4mvitKlqtWvYw1JnJK/4NiRVB4JD3E4
	 mhmEUdfhCD6/XEyqyezGym19nrp7LD21KwIew8lDfSMqxQhwrLrVrYhIbDMXoQySBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259532;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWlFIoiERJkpAxVo1nhu1wwVRLQfbt3YlWAsRSUXFLQ=;
	b=hwqpXkw2ehvQgEQNeSjn37KxDSltnQNjYkIpXj6d9gwfPgcZ6iWFTJ3q1JV78kx+dz6H
	 GJGH6RKUmoVqdA7jyr4/rZ1guMncg/TPFL2bxZGnb8epR43g7+bwDSvuB5cptDSu9PsPM
	 vLyQiCDFw2lSDRphGm0NHkh6FpAfnv27MO7xdlKVh3hSsaRT12fiMoW256Kt53XBK4suL
	 eSd8F8TqvTmNhdd2NfQFfUWVkUkmQ2YnviSQ9JNLBy2BobPvtrn0tO39aUYLQNCTHCkCh
	 g3EDr0CzVuGTgl5XVeXaA8QljLsXmlEXn5TAJkYxoZkXaYDkdk/VzoVMSB/NVXUe1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=IkhJEi0d;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040736073C93;
	Mon, 14 Dec 2026 14:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040736073C93
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=IkhJEi0d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259519;
	bh=cWlFIoiERJkpAxVo1nhu1wwVRLQfbt3YlWAsRSUXFLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IkhJEi0dsRG2TJEXO9AmXsp7woORVZVc7QoK4rWDiPkWAqUN1TtQueKiRhKNfAVKh
	 bYxDyoFfhItNl3iQxCC315PYOmSI+IBuYYSO1lLXKTC/MwlMIR27nTBNENAXW5SGtJ
	 36pA3SJesqEq8pu+Exz2+8ftTyptJ5JieUhYQTXxjfNbiJXxu+lRRAOy3glET5qLGy
	 yhSYLKsohS8gWVQclt9sOU2WdZB/5iO36VQT4ajoDtzhdg2VZ4XpQMlhyzFooYcvjN
	 F/0PLaqK7hXz4UAoSGljiOMQJtQTvj7I1IVmcpS5EJoqtL4ScuWcDRjVyEEEcpBgnX
	 KOGvhPqOs6ONA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z33wgPzfZK;
	Mon, 14 Dec 2026 09:45:19 -0500 (EST)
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
Subject: [PATCH v16 47/58] sched/deadline: Check the new parameters of a task blocked on an rt_mutex
Date: Mon, 14 Dec 2026 09:44:58 -0500
Message-ID: <2b7d63a61da9bcb1c0b3780f878f3d35fc4148c4.1797258820.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Add a flag to check the runtime at the next enqueue"
adds dl_new_params. It marks a task after a change of parameters. Its
next enqueue then checks its runtime left, as a wakeup does.

A task blocked on an rt_mutex is not queued, so its next enqueue is its
wakeup. Until then, its deadline sorts it among the waiters of the
lock. sched_setattr() calls rt_mutex_adjust_pi(), which copies that
deadline into the waiter. That deadline can come from the old
parameters. The task could then get the lock before waiters that should
go first. As the top waiter, it would also boost the owner with that
deadline.

Add dl_check_blocked_params(). __setscheduler_dl_pi() calls it before
that chain walk, to check a blocked task at once. It leaves the flag
set on three kinds of task:
- A boosted task runs on the reservation of its donor. Its first
  enqueue after the deboost does the check.
- A throttled task waits for its replenishment, which applies the new
  parameters.
- A task past its constrained deadline, but before its next period,
  must wait for that period. A check now would start a new period at
  once. Its wakeup throttles it instead.

A deboost while the task stays blocked requeues its waiter with the
unchecked deadline. This limit remains. Before this series, every
blocked task kept an unchecked deadline until its wakeup.

Nothing sets dl_new_params before "sched/deadline: Keep the debt of a
task across a change of parameters": no functional change.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/deadline.c | 55 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h    |  2 ++
 kernel/sched/syscalls.c |  6 +++++
 3 files changed, 63 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 55bc42a16edf..7ffc18784442 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1532,6 +1532,21 @@ static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
 	return dl_se->deadline - dl_se->dl_deadline + dl_se->dl_period;
 }
 
+/*
+ * Return true if @dl_se is in its constrained gap. Its deadline is
+ * constrained, it has started a period, and the rq clock is between its
+ * deadline and its next period. dl_check_constrained_dl() then throttles
+ * it at its enqueue, until that period.
+ */
+static inline bool dl_in_constrained_gap(struct sched_dl_entity *dl_se)
+{
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	return dl_se->deadline && !dl_is_implicit(dl_se) &&
+	       dl_time_before(dl_se->deadline, now) &&
+	       dl_time_before(now, dl_next_period(dl_se));
+}
+
 /*
  * If the entity depleted all its runtime, and if we want it to sleep
  * while waiting for some new execution time to become available, we
@@ -5194,6 +5209,46 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	return err;
 }
 
+/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
+static inline bool dl_task_pi_blocked(struct task_struct *p)
+{
+#ifdef CONFIG_RT_MUTEXES
+	return p->pi_blocked_on;
+#else
+	return false;
+#endif
+}
+
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * If @p waits on an rt_mutex and has dl_new_params set, check its
+ * runtime left now, as a wakeup does. __sched_setscheduler() calls
+ * rt_mutex_adjust_pi() next. It copies the deadline of @p into its
+ * waiter.
+ *
+ * Leave the flag set for a task that is boosted, throttled, or in its
+ * constrained gap. Its first enqueue after the deboost, its
+ * replenishment, or its wakeup takes the new parameters into account.
+ * A deboost while @p stays blocked does not call this: its waiter keeps
+ * the unchecked deadline until the wakeup.
+ *
+ * The caller holds the rq lock and the pi_lock of @p, and has updated
+ * the rq clock.
+ */
+void dl_check_blocked_params(struct task_struct *p)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+
+	if (!dl_task(p) || task_on_rq_queued(p) || !dl_task_pi_blocked(p))
+		return;
+	if (dl_se->dl_new_params && !is_dl_boosted(dl_se) &&
+	    !dl_se->dl_throttled && !dl_in_constrained_gap(dl_se)) {
+		dl_se->dl_new_params = 0;
+		update_dl_entity(dl_se);
+	}
+}
+#endif /* CONFIG_RT_MUTEXES */
+
 /*
  * This function initializes the sched_dl_entity of a newly becoming
  * SCHED_DEADLINE task.
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 1ec392a9c59d..d17c7495b01b 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -438,6 +438,8 @@ static inline struct task_struct *dl_set_donor(struct sched_dl_entity *dl_se,
 	return NULL;
 }
 
+extern void dl_check_blocked_params(struct task_struct *p);
+
 /*
  * Make @dl_se its own donor. The caller holds the rq lock of its task.
  * Return the old donor to put, as dl_replace_donor() does.
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 5ae59c481347..c2b945b6ae03 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -300,6 +300,12 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 */
 	if (!dl_prio(newprio))
 		*old_donor = dl_clear_donor(&p->dl);
+
+	/*
+	 * Check a blocked task before rt_mutex_adjust_pi() requeues its
+	 * waiter.
+	 */
+	dl_check_blocked_params(p);
 }
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
-- 
2.47.3

