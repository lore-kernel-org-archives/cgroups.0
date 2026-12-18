Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614211;
	b=R7YBrs/fCwUApOpKRA8TbnTxtiZtsIKIgRDZa2zH5pGMBnwt1koHsSHtdDNysNn6F/cf
	 WA0+me7sJVcTGExMf94CC25+ckWw8e9Fd2LYIK+H1hz1Wb3Hy6keoZzNTyQIsKIhytRaW
	 5+8MaRi7rPMJoLToGEleEYaswaoh7si6nOt/fDpww4nDkXFKi0DM1xKDPPjHmbq8V/7w9
	 AAAXvmQc7QfoVBaEF/fdH4P3vyiBN3xrlsv2AMakM3jg2MHMd8KUD53Voic44VfdDTUtG
	 ASSN0Sz/dfQNS4h0rlw0MegEDsrhWbMwLPFsvVyoFXkBAeC6aFkPqx4UT/aO5COyVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614211;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGH5qH+VY7qa3qbiUsTqpU111mZr7mIzbJgoFTo/+a8=;
	b=OwYMCaX80L4hjBXJmWaXNOgrMDMmyyjbmOSR59UWqjsOGG70bp5Ms+c9IIqBNaoN5OZ2
	 ugp2SmE9pMdXzZmRvHNzKYTNFxkowwsU3yA0HnsoCf4LhvPPXwOvnE1QI9sJJx1doxq1d
	 9iinllEV92MKeYMs2V0UTeUPVua6N56Ai8kzI/yE/NbQwgWqxWwcd38CqnRUwelbuQZNW
	 gsMJyaV01gX24CvM+0dytrPgSnUyChkR8ve2K0AZOFxXqTFkXeYQ/35y34v47q9NBB75e
	 doQb+r2w2pECX1hBHJOMyxmUfblIHaJRkew6uhzrCaeOxdQQ8Iqdglj52V3sANrb6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Yyqi5uU+;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC0B606A6AA;
	Fri, 18 Dec 2026 17:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC0B606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Yyqi5uU+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614207;
	bh=SGH5qH+VY7qa3qbiUsTqpU111mZr7mIzbJgoFTo/+a8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Yyqi5uU+HcZnCoeu4PgLAnZF9uVV89MDy8M/5KGHCpuZ2nRBtdPa8O6HUAluf6qYD
	 FPrSPbWyt4tRBEcK4bfFVpnYPnmEW7P4slJhk2eCQMlTd0nlWNlBxBLn2mqeIFxqGb
	 w1j0VwEhgI++XN+MBdvwvtLmjlYfG959ihdABuNAn7HjnU6y0vb0zrIYEWRh7Q8ops
	 k/RQttWwTllto726iPLnzLOlPlLEA+uWnx4TUO+e736QleNYYh65V54TU/blm5u1ui
	 OXth39IbIsEJYFV2rQYeMuZCtW/oeULXc+JdJnFGdEYhHcXeZePHbAF0GkHHC1qrsp
	 Wsd2+P9QDDipg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7z3p38zhv1;
	Fri, 18 Dec 2026 12:16:47 -0500 (EST)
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
Subject: [RFC PATCH v17 15/51] sched: Make deadline policy changes wait for a cpuset attach
Date: Fri, 18 Dec 2026 12:16:07 -0500
Message-ID: <0860acff8769212aa43056c3af90c151ff30dd0c.1797611986.git.mathieu.desnoyers@efficios.com>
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

__sched_setscheduler() takes cpuset_mutex for a change that involves
SCHED_DEADLINE. Commit 710da3c8ea7d ("sched/core: Prevent race condition
between cpuset and __sched_setscheduler()") made it take the cpuset
lock. The lock keeps the cpuset code from changing the root domains
while the deadline admission test runs.

But a cpuset attach drops cpuset_mutex between cpuset_can_attach() and
cpuset_attach(). cpuset_can_attach() reserves room in the destination
root domain for the deadline tasks it moves. cpuset_attach() then moves
their bandwidth, relying on that reservation. A sched_setattr() can run
in between.

In this example, R is the root domain of the root cgroup. A process
there has two deadline threads of 20% of a CPU each. Its thread T is
not a deadline task. P is a partition root with one CPU and a root
domain of its own. Task A, outside the process, moves the process into
P. Task B makes T a deadline task of 30%:

  A                                    B

  echo PID > P/cgroup.procs
  cpuset_can_attach()
    lock cpuset_mutex
    cpuset_reserve_dl_bw()
      P's total_bw += 2 x 20%
      (T is not a deadline task)
    unlock cpuset_mutex
                                       sched_setattr(T, SCHED_DEADLINE)
                                         lock cpuset_mutex
                                         sched_dl_overflow()
                                           R's total_bw += 30%
                                         unlock cpuset_mutex
  cpuset_attach()
    lock cpuset_mutex
    move T to P
      set_cpus_allowed_dl(T)
        R's total_bw -= 30%
    unlock cpuset_mutex

P has no room reserved for T, so no root domain counts T any more. In
testing, P then admitted three tasks of 10% beyond its capacity.
Deadline tasks that use all their runtime would then miss deadlines
there.

A deadline thread that leaves the class, or changes its bandwidth, in
that window would leave P wrong too. P keeps the bandwidth reserved
for the thread, which no longer matches it. P would then refuse tasks
that fit, or admit too many.

Fix this by making these calls wait until no cpuset attach is in
progress:
 - sched_setattr() and sched_setscheduler() on a deadline task
 - sched_setattr() that makes a task a deadline task

They take cpuset_mutex with the new cpuset_lock_no_attach(). It waits
on the count of attaches in progress, as cpuset_partition_write() and
cpuset_hotplug_update_tasks() already do with wait_attach_done_lock().
A policy change then comes before the attach and is part of its
reservation, or comes after it.

For user-space, these calls can now wait for any process that moves
to another cpuset, or forks a child into one. The wait is for any
attach, not only for an attach of the task, for these reasons:
 - cpuset has one count of the attaches in progress.
 - These calls already waited on cpuset_mutex, which both halves of an
   attach take.
 - A wait per task would need a mark on every task of the attach,
   deadline task or not. That is more than a fix for stable should add.

A fatal signal ends the wait of a call that checks permissions, such
as a system call, with -EINTR. The caller is then dying, so user-space
never sees this error. Other signals stay pending, as they did while
these calls slept on cpuset_mutex. The _nocheck() calls come from the
kernel, and might not expect this error: they wait to the end. When
no attach is in progress, the results of these calls are unchanged.

With two threads of 30% and a T of 40%, P has no room for the three.
The move and the sched_setattr() then no longer both succeed:
 - If the sched_setattr() comes first, the move fails with EBUSY.
 - If it comes after, sched_setattr() asks P for room, and fails with
   EBUSY.

Two cases of deadline_bw_test test this, one per configuration:
move_became_deadline and move_became_deadline_no_room. Both fail
without this patch. The patch "selftests/sched: Test cpuset moves in
deadline_bw_test", later in this series, adds them.

Fixes: 710da3c8ea7d ("sched/core: Prevent race condition between cpuset and __sched_setscheduler()")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # 7.2.x and older: 75f7a25ec6bb: cgroup/cpuset: Prevent race between task attach and cpuset state change
---
 include/linux/cpuset.h  |  2 ++
 kernel/cgroup/cpuset.c  | 28 ++++++++++++++++++++++++++++
 kernel/sched/syscalls.c | 14 +++++++++++++-
 3 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/include/linux/cpuset.h b/include/linux/cpuset.h
index db1cc2fc0324..49991657d8a9 100644
--- a/include/linux/cpuset.h
+++ b/include/linux/cpuset.h
@@ -73,6 +73,7 @@ extern void cpuset_init_smp(void);
 extern void cpuset_force_rebuild(void);
 extern void cpuset_update_active_cpus(void);
 extern void cpuset_lock(void);
+extern int cpuset_lock_no_attach(bool killable);
 extern void cpuset_unlock(void);
 extern void lockdep_assert_cpuset_lock_held(void);
 extern void cpuset_cpus_allowed_locked(struct task_struct *p, struct cpumask *mask);
@@ -192,6 +193,7 @@ static inline void cpuset_update_active_cpus(void)
 }
 
 static inline void cpuset_lock(void) { }
+static inline int cpuset_lock_no_attach(bool killable) { return 0; }
 static inline void cpuset_unlock(void) { }
 static inline void lockdep_assert_cpuset_lock_held(void) { }
 
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fcece3ea24fe..6b20e8e61706 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -379,6 +379,34 @@ static void wait_attach_done_lock(void)
 	}
 }
 
+/**
+ * cpuset_lock_no_attach - Acquire cpuset_mutex with no task attach in progress
+ * @killable: let a fatal signal end the wait for the attach
+ *
+ * A task attach drops cpuset_mutex between cpuset_can_attach() and
+ * cpuset_attach(). Use this to keep a change out of that window.
+ * Release cpuset_mutex with cpuset_unlock().
+ *
+ * Return: 0 with cpuset_mutex held, or -EINTR without it if @killable is
+ * set and a fatal signal ended the wait.
+ */
+int cpuset_lock_no_attach(bool killable)
+{
+	if (!killable) {
+		wait_attach_done_lock();
+		return 0;
+	}
+	for (;;) {
+		mutex_lock(&cpuset_mutex);
+		if (!attach_ctx.in_progress)
+			return 0;
+		mutex_unlock(&cpuset_mutex);
+		if (wait_event_killable(cpuset_attach_wq,
+					attach_ctx.in_progress == 0))
+			return -EINTR;
+	}
+}
+
 static inline void check_insane_mems_config(nodemask_t *nodes)
 {
 	if (!cpusets_insane_config() &&
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 019b931f1325..0e01841d3a16 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -612,10 +612,22 @@ int __sched_setscheduler(struct task_struct *p,
 	 * the accounting. Take cpuset_mutex, or dl_accounting_mutex without
 	 * cpusets. Do not take them when pi is unset: the caller is
 	 * normalize_rt_tasks(), which holds tasklist_lock and cannot sleep.
+	 *
+	 * Wait for a task attach in progress. cpuset_can_attach() reserved
+	 * the bandwidth of the deadline tasks it saw, and cpuset_attach()
+	 * moves them. A task that enters or leaves the class, or changes its
+	 * bandwidth, in between would not match that reservation.
+	 *
+	 * When @user is set, as for a system call, a fatal signal ends the
+	 * wait: the attach can be the move of any process. The _nocheck()
+	 * calls (@user unset) come from the kernel and might not expect
+	 * -EINTR, so they wait to the end.
 	 */
 	if (pi && (dl_policy(policy) || dl_policy(p->policy))) {
+		retval = cpuset_lock_no_attach(user);
+		if (retval)
+			return retval;
 		dl_locked = true;
-		cpuset_lock();
 		dl_accounting_lock();
 	}
 
-- 
2.47.3

