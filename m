Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=V6fecl7rO2wZDs6s7/Ch1Tta3gm4IXb63c5WV3FLK3rMVkK8PZKOJSTuwUx0MrQlwYOw
	 5qkTMMnObWFfanqO0UUbhDTuPlBbjMJ3p39WQ3mPc9zym+Ok5KCAfkQX6ArYZJgAR+hJy
	 AwGySVo3H8/xV2uzoBDu9g2W763bXE4lU/TTmdyWJrg1XcNKmkhMxKzr04NcXKUZFs3yJ
	 /pOcNaglZU8gZsWI9tF8Gt9Jb1+BKrpIqLdyF/3Yi3knn1BmR/Nt1XzQIjH1k6MafR36s
	 8nd5IDAFLK9/bVpSDYj0DnkhFyibxxFkzaDqzbwS+S7L2js+QiX6zfokn1PfdFjzQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qd0nggRQKedOmO7dZtkJF4MU50+TzsGVjRbgPQqZXpU=;
	b=aQrudchdv/roJ8Zmyi8IVTHmEU6Cw99zxa6uWd9cjL5qjrq8mJmf+J0P+1UxOnRrHJ2t
	 RlDkiBWywEI64HCdP7YJYHxYdkbHGfx4Q4JIS4ryDJ7bXMmWjmm7uzKj5peRJ1UYcIcGl
	 38Ppt9EiWmzewwspie9WlFJe9GG5wZhD7ITHVMu4wO1HA5FqycMPMtHQTKrYUKKuntVN6
	 GlTRrG6C43+F/00B4QyCD+/osl+iao9xTznS21aRp1GVEa/9atSn0eRbo5Gn9vBVgj+Z/
	 FQGsl1L28kodrsLk8J2Z47WkxZYlH4UAKdmr+6xfDL+NmQVSvvKJcjeT+woL1aXiaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=BmVkwPtI;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9807606A69B;
	Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9807606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=BmVkwPtI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=qd0nggRQKedOmO7dZtkJF4MU50+TzsGVjRbgPQqZXpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BmVkwPtIW8Lb3oZeOEpapqegubIubmTXqhKP98daGDqM7Vz5rznxIKJIq6R/JXSkS
	 jrj1SlvdPsRYn7UVPKXbHJ8sDb1RsJkIzqjqxxKwJN9KgwYgBMW7IuyTEuw0z5x9H0
	 wyuGw+8oMIEYaJR7v83V1jnvrYRHDWqrmtdsZPzH2QWLroVoUGMMVHjwuTABWH/mcq
	 yoei89SC+qj8kknYcO/FYNSgdoMGzGCNgPuaTF5SBwyAkEDEIvIKb0MwyoBvg+AALd
	 Qsn8tE5zEntindUe/vtEyOI4VtQ6gzjr/Up+ncoBqsKNPl0tCzqghgzF4Z/8trb1FU
	 kbI5MePiJE9mg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ824y2Nzh69;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v17 42/51] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Fri, 18 Dec 2026 12:16:34 -0500
Message-ID: <d2cc9fa3722c3a290c550ff17fc6bb10fde1d26e.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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
  cgroup_post_fork(). No cpuset_mutex covers that window. Another task
  can make the child a deadline task in that window. If its mask then
  has no active CPU, a rebuild reads the CPUs of the top cpuset, not
  those of the child's cpuset. It can count the child in the wrong root
  domain until its next move. This was not tried.
- Outside a rebuild, the function can return the CPUs of the old cpuset
  of a task. Its bandwidth then stays in the root domain of the old
  cpuset until its release. If the task stays in the class, a wakeup, a
  move or a rebuild can move it sooner. Two later patches call the
  function outside a rebuild, through dl_task_count_cpu():
  "sched/deadline: Count again a departed task that a boost brings back"
  and "sched/deadline: Keep a reaped deadline task in a rebuild".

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
index 8532ef3ba74e..631d452cb043 100644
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
+		 * Refill @pmask if cpumask_and() emptied it, then go on to
+		 * the parent. Under RCU alone, effective_cpus can change
+		 * after the first test. It can even be empty for a moment,
+		 * as reset_partition_data() writes it twice.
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
@@ -5015,6 +5025,23 @@ void cpuset_cpus_allowed(struct task_struct *tsk, struct cpumask *pmask)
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

