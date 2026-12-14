Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259514;
	b=mUSoc/va2LrrCpWJYDHF3ZpXiN3res07cf6dwfzjMpLcIYjwL//Psa0Pkct8I8hjBZ0R
	 ZbiR7G07MDTegwrM9nGOoQjuRBccYPgr05zhLftElw2IDhYoFSX4Nwf25MJMNc/TiBRk6
	 0Xmo7M8E4Y2dGxcoqDCmQek5DVZamtvJqQb7MaAdiBkevobNW7NZoOomC0VeBQZv0GaQF
	 if6MCzU2rOpLS7o+U1ZDkzZsylBSEEhZtUk4QTT07WvfLnLNgvju45mWKa/ow5pfySFfn
	 URIehMtEhuKQ9wm186219erBEmuxyUHJr4ShLaVHiQONFuCNzue7q96vSd8+ZkWLKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259514;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KXjlHEfPtB/zm6DszlPiMFhdg3H15Lv8q66+6dgz4Qw=;
	b=cQ2iAJufZK4QVpn6Dz4KtYLhVKc+mSYBoLtffmInRfAmXQY5kTA9HPoDNx25NalFkZhm
	 sXQt9JnNYDmEiuUWQ4n//v1lCMQ4ptkEt9MMpiLsl/zyM/okqKsAhvQDXCfFEKZCRfGzd
	 TwfsmQm5Zy00gfQ8VXcRX8L/LfAM+xvyfd/5D68aWHrDVtsZxCBVhwQwhx/ttyvaU0DY+
	 GVgTq9cUIPe4Atnt4UlagkF+gOgSQ3Gl0RTFwKNSa/4xCB/O4yrRmop022x57knEjbU3a
	 mMXD5UkN/4HXJ8bqAITUWEmY8v0ypbJkl1HzWTY/hk3XCPEoRs+7+Rb4lU5p+rvxLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="nx4/Q3HK";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E1F606A6AF;
	Mon, 14 Dec 2026 14:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E1F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nx4/Q3HK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259512;
	bh=KXjlHEfPtB/zm6DszlPiMFhdg3H15Lv8q66+6dgz4Qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nx4/Q3HK/2rlY3f8b8KOP/GgN+CJwqSJKV1Pxo6cKuFuKJ9K60OSIecLKLKpBItes
	 xAvYpNrsD1I2nQutCk4cWVeDPwFy/I+507MwEscNQJW3Iy0yR2BnpJv2mSXCWDH4GQ
	 pTmBSBRSlZvP+z6XcnuaaREwJH9IuAiD8FJBnPw8eURYta6bsJoU5E7eHKkV5SzKov
	 Udfew9qDDt5VcxdRXUYwVAGGm8iBxwIDSwpfvWUbKxHwz1UluEWDPRhZIFP1iy0Wd2
	 F/z35vIiZZ4zqHF7YC6i/v/du7/WbsH5kenqtAhXng5WkXYcGAsHQ4bx89hXG1b57I
	 +8mXFzrK5JlFg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yv74ygzgWN;
	Mon, 14 Dec 2026 09:45:11 -0500 (EST)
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
Subject: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq lock
Date: Mon, 14 Dec 2026 09:44:17 -0500
Message-ID: <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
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
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  2 ++
 kernel/sched/deadline.c        | 20 ++++++++++++++++++++
 kernel/time/posix-cpu-timers.c |  4 +---
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index 8c4bd99fd30b..b2b57db2eeb6 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -4161,6 +4161,26 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 #endif
 }
 
+/*
+ * Clear the runtime overrun flag of @p. Return true if it was set.
+ *
+ * dl_overrun shares a word with other flags, such as dl_throttled,
+ * which change under the rq lock. Clear it under that lock too, or the
+ * store could undo a change to another flag.
+ *
+ * The caller holds the siglock of @p. signal_wake_up_state() takes the
+ * same lock order: siglock, then pi_lock and the rq lock.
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

