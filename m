Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008638;
	b=B1hqOHXa4vtWiqHH2abhUGlYS8wb+0q9IDUb3bi8w+DDBruSg3Bum40hyaMO0tZGi4Q5
	 nNX0WcRWWkraAo/ctTxiS2xEHkSVOXlm77ro8Dz6o4ML6SiO5YcWXZt9PwR5rAFSsnc8Q
	 IU+z+gCZ3o7ozh4w4WQG2vPzQFUnCTitnHwceIjngXSmoSGS+Jn/kXMvtUv2vZx6OO+bl
	 0/UPjifFi+qUMYAqC096z76bRcRbYUG2LqMb52Y7dGtbPIrqLSg6NikA76wA7jSdvWxhZ
	 LzP4nO4bjSn4uKytNkCimw2fXNfD975hIbjP6JwtGAXwgkTSBolOTGVdLIeTxFDeT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O4mq2NTq/af+SrPrhMB7/PBVqdGyPhhT2mWUNrr3tms=;
	b=PKqaULOWOqSChWXqlSpHyJWQr+1d43LQ19/TTWalt1SDXhJXinoi1lhSLDI2wIw8HCBW
	 S5Z1xVXp1O+MPI0EVH3zi9G5Cwlz9xJL+KwluRCZUDcL9wW0ALGV+40jsz5IsUC4OedHT
	 A3OI+yCqbm/jSimSuyJRFfC62DbknI86BfbbscaJd64PI1E2z8ppvKu/B1XtP8lDMmjfc
	 Ndi7x/8qQcnxQNwliuXEBQE8bizck1iLNLz9TJWdNdSLZq7ZAEqURAYdqzxATJseqmMjA
	 93pNUTeOyziIi+DrhJDchX4WdN6ZKbn6lRAPgbZ0nyup6ZT8Nsru48PWbjgIgqthoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ba0CjL9j;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D02E60A3839;
	Fri, 11 Dec 2026 17:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D02E60A3839
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ba0CjL9j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008626;
	bh=O4mq2NTq/af+SrPrhMB7/PBVqdGyPhhT2mWUNrr3tms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ba0CjL9jYz0CeL5RrDebqY4mQgoY6rn3jP/Uo2V16KpVz1MCsvLe7IZR7Nqh1/OFU
	 hBBLzFWNK1qxyDsP+YHVJ6ix5SDlMfI/PCwBn2+rK1OhKpqk65eGZv9vtjgfNRgWRR
	 ekq5B6g5OTSq6Nb2pD83nlNgDtQvbyYlU8FzP+XBpvKyKoFAJj3867lch63ZSir2BF
	 9PzbXUQEaFcFdOn1XBs+bh4sbkamDezObTHsgMVXVgHwR5MnTukBAhQY3T9j4paZ2p
	 Juxs7aCeOrEelY4QZrPLORl74gGcpBkG9T7XJRCNO3sBMA9FLilNcxvQFHZ655S+A/
	 NR71WiQV4fkdw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB96yDQzf0v;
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
Subject: [PATCH v15 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Fri, 11 Dec 2026 12:03:25 -0500
Message-ID: <9fa9ee441612acb6392ce078592ab3b4fac093cf.1797008330.git.mathieu.desnoyers@efficios.com>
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

Later in this series, "sched/deadline: Count a task that departs
while a rebuild walks the tasks" makes dl_task_depart() pick a CPU as
a rebuild does. When no CPU of the task's mask is active, it reads the
CPUs of the task's cpuset. But dl_task_depart() holds the rq lock. So
it can take neither cpuset_mutex nor callback_lock, which sleeps on
PREEMPT_RT. Add cpuset_cpus_allowed_rcu() for such a caller. Nothing
calls it yet: no functional change.

The new function reads the cpusets under RCU alone. RCU keeps them
from being freed. A change of the cpusets in progress can make the
mask stale, and the caller must accept that. The comment of
guarantee_active_cpus() now allows such a call.

During a rebuild, cpuset_mutex is held and no attach runs. So the mask
matches the one the rebuild reads. By reading, two cases are left:
- As on tip, a fork leaves the child in the top cpuset until
  cgroup_post_fork(), which takes no cpuset_mutex. Another task can
  make the child a deadline task in that window. If its mask then has
  no active CPU, a rebuild reads the CPUs of the top cpuset, not those
  of the child's cpuset. It can count the child in the wrong root
  domain until its next move. This was not tried.
- Outside a rebuild, the function can return a CPU of the old cpuset
  of a task. Its bandwidth then stays in the wrong root domain until
  the next move. Two later patches reach it there, through
  dl_task_count_cpu(): "sched/deadline: Count again a departed task
  that a boost brings back" and "sched/deadline: Keep a reaped
  deadline task in a rebuild".

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/cpuset.h |  7 +++++++
 kernel/cgroup/cpuset.c | 20 +++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/include/linux/cpuset.h b/include/linux/cpuset.h
index 23bd676f74da..f61c8837dc86 100644
--- a/include/linux/cpuset.h
+++ b/include/linux/cpuset.h
@@ -79,6 +79,7 @@ extern void cpuset_unlock(void);
 extern void lockdep_assert_cpuset_lock_held(void);
 extern void cpuset_cpus_allowed_locked(struct task_struct *p, struct cpumask *mask);
 extern void cpuset_cpus_allowed(struct task_struct *p, struct cpumask *mask);
+extern void cpuset_cpus_allowed_rcu(struct task_struct *p, struct cpumask *mask);
 extern bool cpuset_cpus_allowed_fallback(struct task_struct *p);
 extern bool cpuset_cpus_allowed_without(struct task_struct *p, int cpu,
 					struct cpumask *mask);
@@ -213,6 +214,12 @@ static inline void cpuset_cpus_allowed(struct task_struct *p,
 	cpuset_cpus_allowed_locked(p, mask);
 }
 
+static inline void cpuset_cpus_allowed_rcu(struct task_struct *p,
+					   struct cpumask *mask)
+{
+	cpuset_cpus_allowed_locked(p, mask);
+}
+
 static inline bool cpuset_cpus_allowed_fallback(struct task_struct *p)
 {
 	return false;
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 7cc857717995..315466725867 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -511,7 +511,8 @@ static inline bool partition_is_populated(struct cpuset *cs,
  * One way or another, we guarantee to return some non-empty subset
  * of cpu_active_mask.
  *
- * Call with callback_lock or cpuset_mutex held.
+ * Call with callback_lock or cpuset_mutex held. Or call it under RCU
+ * alone, and accept a stale mask, as cpuset_cpus_allowed_rcu() does.
  */
 static void guarantee_active_cpus(struct cpuset *cs, struct task_struct *tsk,
 				  struct cpumask *pmask)
@@ -4861,6 +4862,23 @@ void cpuset_cpus_allowed(struct task_struct *tsk, struct cpumask *pmask)
 	spin_unlock_irqrestore(&callback_lock, flags);
 }
 
+/**
+ * cpuset_cpus_allowed_rcu - return cpus_allowed mask from a task's cpuset.
+ * @tsk: pointer to task_struct from which to obtain cpuset->cpus_allowed.
+ * @pmask: pointer to struct cpumask variable to receive cpus_allowed set.
+ *
+ * Similar to cpuset_cpus_allowed(), but read the cpusets under RCU
+ * alone, so that a caller can hold a raw spinlock. RCU keeps the cpusets
+ * from being freed. Without cpuset_mutex or callback_lock, a change of
+ * the cpusets in progress can make the mask stale. The caller must
+ * accept a stale mask.
+ */
+void cpuset_cpus_allowed_rcu(struct task_struct *tsk, struct cpumask *pmask)
+{
+	guard(rcu)();
+	__cpuset_cpus_allowed_locked(tsk, pmask);
+}
+
 /*
  * Return true if @cs or one of its descendants holds a task. Skip the
  * valid partition roots under @cs, with all their descendants. This is
-- 
2.47.3

