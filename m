Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259533;
	b=KhxbmWf92axW7/HZJCs5lrEyzsrTPRk7ExQ0lCdlGZDwlLgHizKgswQqSHtc6tJbq+hr
	 EgJCqw8hTnjfoIOuSUWkV0y65JrLA37xhA8mL/cmx3mF2C3q4xvVw8Wqbvf0q2cjUKf2d
	 1LpznYw1ZEw/hiq6GKctjkmT08eC2V3P7rGVQao/qHqnnNUO2K6Qw9HxKrnis7b6lL6hK
	 dEF+XrUSPRIo2Ty9QuY42it2csTj86sg1lJLKNiQseAHf8DYSuxBTRhVPETrpdRd15LRZ
	 7srRZf/nZ0ZXFeOY6MLBwesRL6x4vpT+6kF/A8vuyBfe4PKm4YT8/kPdf+0vtPwScLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B/QKMWUaj1i3dYP0n9do0747xMEglb94NVYiE9c1cXI=;
	b=D0GXiLJTDqXvzJC3amOiyHUNAsnKlfpfkh5/wzvRXtyrEU8ERIp8rKqfplU6beV/VnNf
	 tv2di3mKGbPig3t0ykltjBACmuACBCFgV07sPcLhWBxNEetev7AbapVI3rIeiTWCmegVp
	 lvZw8eQYsfBYsTOejKUujRclDIfNr5CUd3hl4QejaCeqGnvw+yrk3eHwWbKibaVcx7JaE
	 ukiOlKJO+KtmS1/w45l1YfcNPU9HrcaNErnWHmrUWWusYi/ZSTQuc6p0ht+qth3OR0BZW
	 LYfCnHEyIAPTYsEYjdqqGD65CfpIBtI+TR7NmZuhlXy6GHVfD7JNoXgB/wuLRbHAhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="EPTg7//O";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B30606E7C4;
	Mon, 14 Dec 2026 14:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B30606E7C4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EPTg7//O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259520;
	bh=B/QKMWUaj1i3dYP0n9do0747xMEglb94NVYiE9c1cXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EPTg7//O2ELvlpnZ3bmiXIaIqU5stC91PPXCCsYCxVqtf5oka+eYYAQzRtfO0vGkR
	 j9uxUOCdFZdE6UJy2M+pgu03QR9SaKX+w5UlFDLcpV2TViCTbYzx4x1qOyL81PQjRc
	 iDXfpTn4wyMeb9s5Ikk2J2HsspCB+fZo/5qYPB2jL6UCNwJy/LYwbTCnkMvne2iTHh
	 PPVFA67FGFCIRV23bEDglWXApOzN7InDvWW1VSYE0r32zxW99VJcZrtxMsm289TY65
	 xfabIIcM12qtbduzKHEwsmZmZuq2J0Brk4OU4UZ+CP5DxwUAf0BogJhgEzMFmfRD3/
	 vYTxk+TpabH7Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z40kjdzg0Z;
	Mon, 14 Dec 2026 09:45:20 -0500 (EST)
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
Subject: [PATCH v16 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Mon, 14 Dec 2026 09:45:01 -0500
Message-ID: <4f9510cf338cce51a368ff5ac1ea2cc8998e07de.1797258820.git.mathieu.desnoyers@efficios.com>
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
guarantee_active_cpus() now allows such a call. Under RCU alone,
effective_cpus can also be empty for a moment, as
reset_partition_data() writes it twice. guarantee_active_cpus() then
goes on to the parent, as for a cpuset with no active CPU.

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
 kernel/cgroup/cpuset.c | 33 ++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 3 deletions(-)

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
index b8a1dfd5e0fa..3753227c25e2 100644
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
@@ -522,7 +523,17 @@ static void guarantee_active_cpus(struct cpuset *cs, struct task_struct *tsk,
 		cpumask_copy(pmask, cpu_active_mask);
 
 	rcu_read_lock();
-	while (!cpumask_intersects(cs->effective_cpus, pmask)) {
+	while (!cpumask_intersects(cs->effective_cpus, pmask) ||
+	       !cpumask_and(pmask, pmask, cs->effective_cpus)) {
+		/*
+		 * Under RCU alone, effective_cpus can change after the
+		 * test. It can even be empty for a moment, as
+		 * reset_partition_data() writes it twice. Then start again
+		 * from the parent.
+		 */
+		if (cpumask_empty(pmask) &&
+		    !cpumask_and(pmask, possible_mask, cpu_active_mask))
+			cpumask_copy(pmask, cpu_active_mask);
 		cs = parent_cs(cs);
 		if (unlikely(!cs)) {
 			/*
@@ -540,7 +551,6 @@ static void guarantee_active_cpus(struct cpuset *cs, struct task_struct *tsk,
 			goto out_unlock;
 		}
 	}
-	cpumask_and(pmask, pmask, cs->effective_cpus);
 out_unlock:
 	rcu_read_unlock();
 }
@@ -4889,6 +4899,23 @@ void cpuset_cpus_allowed(struct task_struct *tsk, struct cpumask *pmask)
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

