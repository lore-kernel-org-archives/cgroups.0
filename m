Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=YvrCutrdTSRIYZuCTNqKsp/GcaHK4GRZgFNoGyJf3q9kzOnhCAXshmxOwk41Rec7Rl8h
	 D9C37WKQklJpK5z5pwM4uHK9GZVs75uVaCQEZXiOhkdC7lUZPifOBuQGO5JZoKW8/JawT
	 mxSYAvKcla8f6qT9GI/W2awMohuVahRvGgsgOSiHsehDEieAqbvGwv5k1FPQ42WfQFrnO
	 8O+ecjx01Irx1Wfw3Lrsb0p6a1QAhEwxnVqbfzockL4jQorK8rfljnrWJ7H/rPSTKILey
	 VCP15bg9D6Pv7F5xY2If9wuWFQN/h26qH6NAuqS5p4G7hvOwRWH6pq/eMkMnklXiUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kbjo4WcTTusPsMR22iZH8vGMTfYYQlA04ZZbEPB/If4=;
	b=qHkzmw/RDk3TEXcb5OB8cR3Gp3WsJuwqm6+ebmEP3R3FcXbe1Ja3IS9i9i6sa0wAdMiY
	 BdUp1SlZnpQWx+qBoZMyP4zUckojDkJnc7shA4tVXGs988TxqBtQSQ9YYHzDr54ksjnPz
	 T57NhZ07a0RpoW1jMmEP5HiRLmQNxtIoQWRDf0PjAPVJulwmqjCZLZNsOppXWf6iubixU
	 GkRDKB4GApEdQkhGk/woBw3gGbAiehjWCIysYg/tVTNBpSC03SUQTYrbAgk2M0TW8myS7
	 +jK2M/GarIy/FpBPMqr1g8myEUALKwBYThnEVL32v65cdpDIfZIckrZKu0NZ8NdJnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nzIyoQ0Y;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAB960A3803;
	Fri, 11 Dec 2026 17:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAB960A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nzIyoQ0Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008620;
	bh=kbjo4WcTTusPsMR22iZH8vGMTfYYQlA04ZZbEPB/If4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nzIyoQ0Y2AXD9A10MaRdxDfGMZEFOXrhVB4SQCxzARhRsBz+u67bf6yZJyuFK+k2o
	 lHC60JoQ2AnRp+FHa2GQKEPQqnC5mG34Xr/Ciuyobj722M7avZzr4JNjrl+YC2/s8J
	 rcsKLF0LN8E0ckZsHH8QshdUiwWZZXgthWzcLb8QdL90cBbWHzchqKwBBe4pzdD1VS
	 v0P70w6QCs3p8Q54qL4QFZpURLqFv4t9MH0jy3ykP0de3S1u1idVj0/ZSCu10VccWb
	 6wiyP+uQwOUyesiKdyo5GL0TFJB6AlF8FLc4xgsbKbuPWwUKlGQjTcCxMDNYwiTRbb
	 C/DednN+4aIjQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB443T1zddP;
	Fri, 11 Dec 2026 12:03:40 -0500 (EST)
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
Subject: [PATCH v15 23/58] sched: Make deadline policy changes wait for a cpuset attach
Date: Fri, 11 Dec 2026 12:02:58 -0500
Message-ID: <96699cce20b0dbbce7ac8752235445e8637329b9.1797008330.git.mathieu.desnoyers@efficios.com>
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

__sched_setscheduler() takes cpuset_mutex for a change that involves
SCHED_DEADLINE. Commit 710da3c8ea7d ("sched/core: Prevent race condition
between cpuset and __sched_setscheduler()") added that lock. It keeps
the cpuset code from changing the root domains while the deadline
admission test runs.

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
as a system call, with -EINTR. The task is then dying, so user-space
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
index e5176ec7091f..7fb44094c31f 100644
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
index 7d8b19020c57..b608b0e58876 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -588,10 +588,22 @@ int __sched_setscheduler(struct task_struct *p,
 	 * the accounting. Take cpuset_mutex, or dl_accounting_mutex without
 	 * cpusets. Do not take them when pi is unset: the caller is
 	 * normalize_rt_tasks(), which holds tasklist_lock and cannot sleep.
+	 *
+	 * Wait for a task attach in progress. cpuset_can_attach() reserved
+	 * the bandwidth of the deadline tasks it saw, and cpuset_attach()
+	 * moves them. A task that enters or leaves the class, or changes its
+	 * bandwidth, in between would not match that reservation.
+	 *
+	 * The attach can be the move of any process. So a fatal signal ends
+	 * the wait when @user is set, as for a system call. The _nocheck()
+	 * calls (@user unset) come from the kernel, and might not expect
+	 * -EINTR: they wait to the end.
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

