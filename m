Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008636;
	b=wmp228cKVeZ4gx72f3JrnLxSz3vK2WJ1Ba2Ji3ab4pjVzGhbPr13FDOrlHsFoVUXGIZ4
	 pbI/9LWrEarhmtXBUApADNmJ1EZdZ4zdODiFuQoPo16otceirzu35Vb3taCfTrpEM9mDO
	 14WSleiJ63V6gfHa6JAqRVZdIWc6IEJT36pAZXv9wXeZ/SxSftw4Yf+I8cyBgetp5Pqw1
	 3PQbcFB341GmnSvBteIccDOUJIwbEkWtgNt/Woj1SyZLHKxwU3yEd3kMq/tJLYvhdvOyE
	 CSXFUQNRowyhuvI7LpZek//5c/M27XUROOb89tZaIMWlIGWNZLFPzsr3feIvIndkrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008636;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kzaGO/+zGAe9Wf89e6C3fSI3+gMBlNBihBhgF39ElUg=;
	b=aLWrcRuXoqe3CMTXSbVma5c5+MxjtIqkwI+X8MNBW4ZzCHJziOGRmBTL0bBiEK0otmx3
	 ti7kqm+rsFYboa2z1h9RkG7HyLm5xBi6On8gHTzRLErs2plsqWI4LDk9pOJg+UfkcIz35
	 vq7+9ySSlQD3iqavh9BjbiQBvyJMr6OzqvwTEqqR/ujd8tF/2ESgcGbv8XQdAS9HKl9zG
	 H7FwQWWcD9XOOqZQi0WUjT3Gz7Z9K6VzXki0Bmo8h+MJVGpRl1LXUAgzeSbO6B5daBgbs
	 0FlXMXWTuQ9TYnquuQuN5XOFtjxg9EjBZgOUq+oSRTAkLmrH3bk5sO631kNYgoHW0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="NZaN/9Jf";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFE5606E83A;
	Fri, 11 Dec 2026 17:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFE5606E83A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NZaN/9Jf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008625;
	bh=kzaGO/+zGAe9Wf89e6C3fSI3+gMBlNBihBhgF39ElUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NZaN/9JfoJtAt6jzh1F6Dgivr2+PNE/RpGNm8gOBu0+8Ss9IdKXDQmqOp7UJw2wAr
	 QgKSVaUsR71I11mM/sBpesfXRFUZ2kxBVhpYkWAt4kIkJfr12LUTbYmCitPMy3nF5k
	 PKIOvdE0RsAZJh3t3xWLrHue8NROJc/wwlVhy0z1S12pSEeMKRKomGrYHhqe+RJUpt
	 7X1pUghmSIKH4yxTmSaDC0O2XU1aC0P6byDnLEjoSaydGddDWOdwuOvmzyJCMTSLL2
	 JJiWob4lWYY4lA4yw8v1Cge8ytPspjM869JETf2h6McetOTvZKECDo8stQO1dRuRbm
	 GGbyW6jv3jDNg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB92XWTzfLT;
	Fri, 11 Dec 2026 12:03:45 -0500 (EST)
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
Subject: [PATCH v15 47/58] sched/deadline: Check the new parameters of a task blocked on an rt_mutex
Date: Fri, 11 Dec 2026 12:03:22 -0500
Message-ID: <57eca61f4b4c796d105c2ffc0e7847d8aaa64520.1797008330.git.mathieu.desnoyers@efficios.com>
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
index 83e2a8e8c2f3..6482aff8679a 100644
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
@@ -5170,6 +5185,46 @@ int sched_dl_overflow(struct task_struct *p, int policy,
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
index c06e937619dc..bccb04638891 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -437,6 +437,8 @@ static inline struct task_struct *dl_set_donor(struct sched_dl_entity *dl_se,
 	return NULL;
 }
 
+extern void dl_check_blocked_params(struct task_struct *p);
+
 /*
  * Make @dl_se its own donor. The caller holds the rq lock of its task.
  * Return the old donor to put, as dl_replace_donor() does.
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 00d7c0b1ec70..32747619ea53 100644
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

