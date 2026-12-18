Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608909;
	b=vvCv5ZVD4ARHGRFPupfGBXjmLjljENjnAF9OuHQfExc+KYluxO7Y9rSLha3OQzvxMXFC
	 kFNQDpADMMdPAS1DtvuxkaGPlJrX8gO+h5z/Rog2q4woFQYq4YBNExgKeE5O7PypjB+5+
	 7CCzPmZmBtxxLEgzfUWra/Xz1h9aBqUQvcrh+tlwT/mpGexfQrraeLsC1JKcqchd1DpSA
	 ptk7gJmnAq1vb7kx3MC4QWcscGtUh16bjXUTeODDZ34waUedmrtBZO70hP6B4yx+n477b
	 vP8acQctEvRLCyNFzgEMrEswh+Pr40YPOIKg9ueCPvNy/ZhNvdEHbbqAIskAnC/IWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XT4EYEmaYfVFEfwBLRPd7gHJ4rTKVaHMelBtQN2xbeY=;
	b=41VgX4CBoFbWfMcfH2/odOJrPy+FclV7iCvcnFRu9uFTnYIt9GwiIkZXOFzz9u+jeRZg
	 HKsTYDvax0qtyuxBEKHWiHBngoiGEtzJ8jN+Bio0RJAn0Jcve/M6Qn+EWNMtc/eQopidB
	 /uyc6gghXFgdIW1Oj7/J4JjQjj6XNvBRErzFA7EgaajGXAnLwnlPIqemPyWjDyB2g0PPZ
	 TNDG+E6R1A81jfWt5WyfVFxRFgUo3atE+K6FBkoxj4E/15mYO57vYBuxL/O5aHx+o4RsF
	 4Leelu9ktcahZFn/O+b91z9JLUonTBWAIbVGIVMv6R87M5E5wUN2gQ+766PW1e5bBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=r2c64MP+;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D95A606A6BA;
	Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D95A606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=r2c64MP+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=XT4EYEmaYfVFEfwBLRPd7gHJ4rTKVaHMelBtQN2xbeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=r2c64MP+Z2EGI99l9s1+Da1WRBXxbNfBdOIwS2cyu5Yjtqm9mXwYhc1mLKyZDaM69
	 v+JJu8UdDi2y4zQPHGlBhApOI0eY8It+SSPruUFqhBIs1HWJ2LhKwpQy9Jn+3jSGWC
	 OOvIZU+8Pt7iU7KZqAilitv1L7UDnEIXTmQK+HXifyv0dQvuWhqFFx65FyezH+WFkm
	 QQhRHbznP+OikGvQ1scJInADexTWnKRWJcbe0QX5ZCRrEqLYIe08T9bxaWHbgj2ObR
	 Ib1mjZHZwhWug1zBlSo3DXErEl8aYo1tLOrm8lQNTGZo0n/jzjad1yiT1Zxir7+No1
	 ZYjMd8KcOwHIA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x0WTXzj59;
	Fri, 18 Dec 2026 10:48:21 -0500 (EST)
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
Subject: [PATCH v1 08/17] sched/deadline: Clear dl_overrun under the rq lock
Date: Fri, 18 Dec 2026 10:48:09 -0500
Message-ID: <ecedeb9d9bff335485d80ffb2b1742baf7671180.1797608828.git.mathieu.desnoyers@efficios.com>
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

check_dl_overrun() clears dl_overrun without the rq lock. dl_overrun is
a bit field. It shares a word with other flags of the deadline entity,
such as dl_throttled, dl_non_contending and dl_bw_oncpu. These change
under the rq lock. The clear loads the whole word and stores it back.
If another CPU changes one of these flags in between, the store undoes
that change, and leaves the state of the task wrong.

check_dl_overrun() runs under the siglock. Without PREEMPT_RT, the
siglock disables interrupts, so the window is a few instructions. With
PREEMPT_RT, the siglock is a sleeping lock and interrupts stay on. The
task can be preempted between the load and the store, so the window
can be long. This was found by reading.

Fix this by clearing dl_overrun under task_rq_lock(), in a new helper,
dl_task_clear_overrun(). The caller holds the siglock.
signal_wake_up_state() takes the same lock order: the siglock, then
pi_lock and the rq lock.

Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  2 ++
 kernel/sched/deadline.c        | 22 ++++++++++++++++++++++
 kernel/time/posix-cpu-timers.c |  4 +---
 3 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 273538200a44..47c8be0ca14a 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -43,6 +43,8 @@ extern void dl_clear_root_domain_cpu(int cpu);
 extern bool dl_task_needs_bw_move(struct task_struct *p,
 				  const struct cpumask *new_mask);
 
+extern bool dl_task_clear_overrun(struct task_struct *p);
+
 extern u64 dl_cookie;
 extern bool dl_bw_visited(int cpu, u64 cookie);
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ddee79ada47e..11e62e5b10d6 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -4167,6 +4167,28 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 #endif
 }
 
+/*
+ * Clear the runtime overrun flag of @p under the rq lock.
+ *
+ * dl_overrun shares a word with other flags, such as dl_throttled,
+ * which change under the rq lock. Clear it under that lock too, or the
+ * store could undo a change to another flag.
+ *
+ * The caller holds the siglock of @p. signal_wake_up_state() takes the
+ * same lock order: siglock, then pi_lock and the rq lock.
+ *
+ * Return true if the flag was set.
+ */
+bool dl_task_clear_overrun(struct task_struct *p)
+{
+	guard(task_rq_lock)(p);
+
+	if (!p->dl.dl_overrun)
+		return false;
+	p->dl.dl_overrun = 0;
+	return true;
+}
+
 bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
diff --git a/kernel/time/posix-cpu-timers.c b/kernel/time/posix-cpu-timers.c
index 2f23d62ad446..b37a38041170 100644
--- a/kernel/time/posix-cpu-timers.c
+++ b/kernel/time/posix-cpu-timers.c
@@ -976,10 +976,8 @@ static void collect_posix_cputimers(struct posix_cputimers *pct, u64 *samples,
 
 static inline void check_dl_overrun(struct task_struct *tsk)
 {
-	if (tsk->dl.dl_overrun) {
-		tsk->dl.dl_overrun = 0;
+	if (tsk->dl.dl_overrun && dl_task_clear_overrun(tsk))
 		send_signal_locked(SIGXCPU, SEND_SIG_PRIV, tsk, PIDTYPE_TGID);
-	}
 }
 
 static bool check_rlimit(u64 time, u64 limit, int signo, bool rt, bool hard)
-- 
2.47.3

