Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008624;
	b=1z8wpu57JuNeLaAGFmxAUa9p81umO2P1F5qZ9EMZK3odfZevpfALLWgvVd6XYgeOTc3t
	 h6ZePfLWmYS3dIsR/2m42EhnE0NHPhp4jQLGuQjq3rxjWWPrZ+skJLlQd9GZJawALCKk+
	 vGvmBttq2bruh9+x4NXLtrVYSgmz/2ZAVxssh4b68/YUbZIJKYlAqolr8KRU5Qoijnq4B
	 PxrRwHn4EYpfrNCU5+Bw2/SL4sLN7UMWwQKeIqi+bAdEyTBVzfF+vL2c5Idr7c9Ir9Pqg
	 c5dRG9edgV9CV7yA+e0++p3rVsWJp7QvuW9rDqmDGjo8A1gSi4pQNuL3Q5FMX2iBfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008624;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KXjlHEfPtB/zm6DszlPiMFhdg3H15Lv8q66+6dgz4Qw=;
	b=YQ69LlMmzQrai8lJfgCozknLiMs9rMZqI/P9YaxtZzU8cTSqxQsWk4f0iL33oCsv2t89
	 ImV1ylJJqHpNB/1B57yxFWZPc3Y03Z3yjGQt4dEy278GKu9Twpb3rFmKtr8hmGOLSFeXl
	 Jh4KLFPWljIoMNd0tDwsWFOQSnA5qLBypIrj8vvEEFuPg9Wyf4U093+Xlf7RDrAFlfVdk
	 1rCR7uhHtad+FAjokqsFyqdNC/a+OQhSCZdI/15XQlkFtV5fftxnkGWv6eiMuwvGT2NSk
	 +iJXqhW2kNyhypFD0b0YETDtOvH+x/vs2/9EPZNombMhP6HfkBntrqVXW6izvSTrxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NyAcAGLY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F0F606A697;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F0F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NyAcAGLY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008617;
	bh=KXjlHEfPtB/zm6DszlPiMFhdg3H15Lv8q66+6dgz4Qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NyAcAGLY1kVolooYe4H59Z4JRztS1Uft9CHU/ZjT6p8cfTtZljJWAyVgpf5Vo9X5J
	 Yf7m06p+H2DfesB0c5b6Hr5ezXUg5sg3SjKUGMBLAwt6fhYPfmuEb6Y6LA3M8qjOEp
	 iJIHlPOTVyEDfHa5XlExUGS28SudjC6J7OOx/JdnZCShHPE7mfudcsspvvzqhLLWqW
	 eg7JGHKGeRzEQSm2h0alL/RJ1ySamdpvKKKCqzhUnWPWhcviVY1oiFICaO2vAy+De/
	 Ir2D0tKBcKGhCDoB9zvBmMzN5W6cpweGJrS787rqPtIlydt4Cm37Rf/IVBT0FBGZsm
	 BKs3NPOlc9tRA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB10QM2zfFX;
	Fri, 11 Dec 2026 12:03:37 -0500 (EST)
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
Subject: [PATCH v15 06/58] sched/deadline: Clear dl_overrun under the rq lock
Date: Fri, 11 Dec 2026 12:02:41 -0500
Message-ID: <f4caf6312a07e2e91671ba9231bdcf2877ae23e4.1797008330.git.mathieu.desnoyers@efficios.com>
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

