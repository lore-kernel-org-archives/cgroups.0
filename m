Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608909;
	b=boaXf9CH0dDpMMzljdTI5/SxN7IZdVegLYy5Bw9BLo4GdOhSCFMPIrI7s/mj8D9/59OW
	 guncIAI8LLS7HQaRporOajbzRpr/5TcazLrOppWDOk4ueY3jO2ITuC4xqgeHGFusdE7rE
	 5OZ3EVO/Szr2b17kVNhBcQFl76IWgNtxcAWUyYS3moiwDCWAFOTtY6F9xOxhgTqZBbkUi
	 pp1V0SS38rJiTlo7zWQvF6UmSJFWJtfjNyIlb6TFcJnq06T3dnEqMS/MYipLjXLj3n/mI
	 Po1lHawYm0lJsGLhpfuhHMquSEDp7E+QMJonhw1l423KPthARThZmI+NlucS+VSlLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mRUnD1a9qdh0hTbeSRp6wiuZSPqnPhRMhA7ZV+4AkOg=;
	b=ge5zE7qzSLfdC5ANc3U63xzen3WZXpTlPHf8Zkk+y6IuzvBPs2kCBG0pfLED87u3b+NA
	 aOEAjKeM8oTdOJaCYHgC6lEbRAqHHqXlJ1+dDMaGgo4irpom4e4HxLGOsYoFnLdw0tzDF
	 qk7XmCOV59zPdRSsUuYe36wtfrEOoGK403RlVSaQn3Nvxt51W9k45g5TuZTm7cfQktrZp
	 f/yDAJpCuprU+u4ntN+T7qKGSY1oBKc2SEF5gIJO9mE09QdP88Wi65gHd45b+1uaUROMh
	 c/M3DnUAX/xBZgr5ipA5R1WNgOpdjgfvTfTq52uVtcjBww4RbzftQo6t+j86wYz8uKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tha4k7RX;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD79606A6A8;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD79606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tha4k7RX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608902;
	bh=mRUnD1a9qdh0hTbeSRp6wiuZSPqnPhRMhA7ZV+4AkOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tha4k7RXnt9QBliz5Xo+7SZtpQVrYSOgg5m6+5Fz1j9N6P6YThY7WZyfKpWPt1Wxi
	 ML9JPy1I8EGR39/TvekKLI6A9Vu7ifMzemzA7MkJ4hgt8RrqUia5Akj4Vc4mw3+ryo
	 NmuFC1klnSoGRLpFYOzp5Ha6njUEUmm5UNRGAzGrk40q3t94VHLD/DNKExelhwEABM
	 gnLRS9L1LPv/N6dbW0uyKCtZQc1S4lWYi5Fop2k3Owg/QSSDwtyDq2WSDzdoyUeppW
	 Nakuu6XteC6ZHiODHfApHwobsvFw0Wof4sTQLUZwL+14gXkS5wL736QvH1lC50Ij3B
	 tW25HXBSfBUYw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9y2Fybzh8F;
	Fri, 18 Dec 2026 10:48:22 -0500 (EST)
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
Subject: [PATCH v1 15/17] selftests/sched: Test returns and parameter changes in deadline_bw_test
Date: Fri, 18 Dec 2026 10:48:16 -0500
Message-ID: <8562865a3cf2350272f9d384f87b02ef45c615a2.1797608828.git.mathieu.desnoyers@efficios.com>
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

Add nine cases to deadline_bw_test, for six fixes of this series. The
comment above each case gives its scenario. Each case is listed under
the fix it tests:
- "sched/deadline: Count the 0-lag time from the next period":
  reenter_asleep_in_gap, reenter_runnable_in_gap and
  reenter_pi_blocked_in_gap. A task of 10ms in 20ms, every 500ms,
  leaves SCHED_DEADLINE after its deadline and before its 0-lag time.
  Then it comes back. It must not start a new period before 500ms. The
  task is asleep, runnable, or blocked on a PI futex.
- "sched/deadline: Admit a returning task without the bandwidth it
  holds": params_return_full. A task of 60% leaves SCHED_DEADLINE and
  comes back before its 0-lag time. Its root domain has no room for two
  such tasks. The return must be admitted.
- "sched/deadline: Keep the deadline of a departed task":
  reenter_asleep_late_in_gap and reenter_yielded_in_gap. The same task
  leaves and comes back after its 0-lag time, before its next period. It
  is asleep, or it ended its job with sched_yield().
- "sched/deadline: Clear the default root domain in a rebuild of the
  accounting": server_write_vs_rebuild. It writes the runtime of a fair
  server in debugfs, while partition changes rebuild the root domains.
  No write may fail.
- "sched/deadline: Cap the runtime left of a constrained task at
  dl_runtime": wake_constrained_new_params. A task of 50ms every 100ms
  sleeps with 30ms left. It is changed to 8ms in 20ms, every 100ms. It
  must not run on the 30ms left once it wakes up.
- "sched/deadline: Check the runtime of a task that comes back
  runnable": return_running_new_params. A running task of 50ms every
  100ms, with 30ms left, leaves SCHED_DEADLINE. It comes back at once
  with 10ms every 100ms. It must not run on the 30ms left.

return_asleep_new_params now shares return_case() with
return_running_new_params and wake_constrained_new_params. Its
scenario is unchanged.

proc_state_of() now reads /proc/<pid>/wchan too. A task shows state S
before schedule() takes it off its runqueue. The new cases wait for S,
then change the task as a sleeping one. A task still on its runqueue
would be changed as a runnable one. The kernel gives a wait channel
only for a task off its runqueue.

The test ran in guests of 8 CPUs, with and without PREEMPT_RT, 2 runs
of each. On tip sched/core, the nine cases failed in every run. With
this series, every case of deadline_bw_test passed in every run.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 801 +++++++++++++++++-
 1 file changed, 766 insertions(+), 35 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 6ff9da964403..ffdd8918f1b0 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -271,6 +271,20 @@ static int set_deadline(pid_t tid, uint64_t runtime, uint64_t period)
 	return set_deadline_flags(tid, runtime, period, 0);
 }
 
+/* Make @tid a deadline task with a relative deadline shorter than @period. */
+static int set_constrained(pid_t tid, uint64_t runtime, uint64_t deadline, uint64_t period)
+{
+	struct dl_attr attr = {
+		.size = sizeof(attr),
+		.sched_policy = SCHED_DEADLINE,
+		.sched_runtime = runtime,
+		.sched_deadline = deadline,
+		.sched_period = period,
+	};
+
+	return syscall(SYS_sched_setattr, tid, &attr, 0) ? -errno : 0;
+}
+
 static int set_other(pid_t tid)
 {
 	struct dl_attr attr = { .size = sizeof(attr), .sched_policy = SCHED_OTHER };
@@ -439,7 +453,15 @@ static uint64_t cpu_time_of(pthread_t t)
 	return ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
 }
 
-/* Return the state letter of @pid in /proc, or 0. */
+/*
+ * Return the state letter of @pid in /proc, or 0. Return 'R' for a task
+ * in state S that is still on its runqueue. A task shows S from the time
+ * it sets its state, before schedule() takes it off its runqueue. The
+ * cases that wait for S then change the task, and need it off its
+ * runqueue. The kernel gives a wait channel only for a task off its
+ * runqueue, so read /proc/<pid>/wchan too. Without that file, return the
+ * state letter.
+ */
 static char proc_state_of(pid_t pid)
 {
 	char path[64], buf[1024], *p;
@@ -450,7 +472,12 @@ static char proc_state_of(pid_t pid)
 	p = strrchr(buf, ')');
 	if (!p || p[1] != ' ')
 		return 0;
-	return p[2];
+	if (p[2] != 'S')
+		return p[2];
+	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
+	if (read_file(path, buf, sizeof(buf)))
+		return 'S';
+	return strcmp(buf, "0") ? 'S' : 'R';
 }
 
 /*
@@ -1446,6 +1473,92 @@ static int params_refused(void)
 	return ret;
 }
 
+static _Atomic uint64_t rt_t_slept;
+
+/*
+ * Run as T of params_return_full(). Become a deadline task of 60ms every
+ * 100ms. Sleep one period, so that the next wakeup starts a new period.
+ * Run 30ms of it, then sleep until t_exit is posted. Return NULL, or 1
+ * on an error.
+ */
+static void *runs_half_then_sleeps(void *arg)
+{
+	t_tid = gettid_();
+	if (set_deadline(0, 60 * NSEC_PER_MSEC, PERIOD)) {
+		t_state = -1;
+		return (void *)1;
+	}
+	sleep_ns(PERIOD);	/* a fresh period */
+	spin_ns(30 * NSEC_PER_MSEC);
+	rt_t_slept = now_ns();
+	t_state = 1;
+	sem_wait_sig(&t_exit);
+	return NULL;
+}
+
+/*
+ * A deadline task T of 60ms every 100ms runs 30ms of a fresh period, then
+ * sleeps with 30ms left. Its 0-lag time is 100 - 30 * 100 / 60 = 50ms
+ * into the period. Before then, the main thread switches T to
+ * SCHED_OTHER, then back to SCHED_DEADLINE with the same parameters. T
+ * still holds its 60% until its 0-lag time. P has no room for two tasks
+ * of 60%. The return must be admitted: its new bandwidth replaces the old
+ * one.
+ */
+static int params_return_full(void)
+{
+	int ret = KSFT_PASS, err;
+	uint64_t slept;
+	pthread_t t;
+
+	t_state = 0;
+	rt_t_slept = 0;
+	if (sem_init(&t_exit, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	if (pthread_create(&t, NULL, runs_half_then_sleeps, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		return KSFT_FAIL;
+	}
+	if (wait_for_step(5000, 100 * NSEC_PER_USEC, t_state) || t_state != 1 ||
+	    wait_for_step(5, 50 * NSEC_PER_USEC, proc_state_of(t_tid) == 'S')) {
+		ksft_print_msg("T was refused SCHED_DEADLINE, or never slept\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	err = set_other(t_tid);
+	if (!err)
+		err = set_deadline(t_tid, 60 * NSEC_PER_MSEC, PERIOD);
+	slept = now_ns() - rt_t_slept;
+	/*
+	 * Fail on a refusal, even when T switched back late. Past the 0-lag
+	 * time, T no longer holds its 60%. P then has more room, not less.
+	 */
+	if (err) {
+		ksft_print_msg("T refused back as a deadline task: %s\n", strerror(-err));
+		ret = KSFT_FAIL;
+	} else if (slept > 15 * NSEC_PER_MSEC) {
+		/* Too late: the 0-lag time may have passed. */
+		ksft_print_msg("T switched back %llums after it slept\n",
+			       (unsigned long long)(slept / NSEC_PER_MSEC));
+		ret = KSFT_SKIP;
+	}
+	if (ret == KSFT_PASS) {
+		int n = probe(NULL);
+
+		if (n < 0) {
+			ret = KSFT_FAIL;
+		} else if (n >= 6) {
+			ksft_print_msg("P has room for two tasks of 60%%\n");
+			ret = KSFT_SKIP;
+		}
+	}
+out:
+	stop_sleeper(t);
+	return ret;
+}
+
 /*
  * A SCHED_OTHER task with a slice of 40ms asks for SCHED_DEADLINE with
  * SCHED_FLAG_KEEP_PARAMS. That changes the class, so it must be refused
@@ -1931,17 +2044,24 @@ static _Atomic pid_t ret_tid;
 static atomic_int ret_first_period_ms;
 
 /*
- * Run as the thread of return_asleep_new_params(). Become a deadline task
- * of 50ms every 100ms and run 20ms. 30ms of runtime are left, and the
- * 0-lag time is about 20ms ahead. Then sleep. The main thread switches
- * the thread to SCHED_OTHER and back, with 10ms every 100ms. Then spin
- * for 100ms, and store the CPU time used, in ms, in ret_first_period_ms.
- * Return NULL, or 1 on an error.
+ * Run as the thread of the return cases. Become a deadline task of 50ms
+ * every 100ms and run 20ms. 30ms of runtime are left, and the 0-lag time
+ * is about 20ms ahead. Then change to new parameters, as @arg says:
+ * - 0: the thread switches itself to SCHED_OTHER and back to
+ *   SCHED_DEADLINE, while it runs.
+ * - 1: the thread sleeps. The main thread switches it to SCHED_OTHER and
+ *   back.
+ * - 2: the thread sleeps. The main thread changes it to 8ms in 20ms,
+ *   every 100ms.
+ * The new parameters are 10ms every 100ms, except in mode 2. Then
+ * spin until 100ms have passed. Store in ret_first_period_ms the CPU time
+ * used in those 100ms, in ms. Return NULL, or 1 on an error.
  */
 static void *returner(void *arg)
 {
+	long mode = (long)arg;
 	uint64_t t0, cpu0;
-	int err;
+	int err = 0;
 
 	ret_tid = gettid_();
 	err = set_deadline(0, 50 * NSEC_PER_MSEC, PERIOD);
@@ -1950,8 +2070,18 @@ static void *returner(void *arg)
 		return (void *)1;
 	}
 	spin_ns(20 * NSEC_PER_MSEC);
-	sem_post(&ret_ready);
-	sem_wait_sig(&ret_go);
+	if (mode) {
+		sem_post(&ret_ready);
+		sem_wait_sig(&ret_go);
+	} else {
+		err = set_other(0);
+		if (!err)
+			err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	}
+	if (err) {
+		ksft_print_msg("the task could not change: %s\n", strerror(-err));
+		return (void *)1;
+	}
 	t0 = now_ns();
 	cpu0 = thread_time_ns();
 	while (now_ns() - t0 < PERIOD)
@@ -1961,16 +2091,15 @@ static void *returner(void *arg)
 }
 
 /*
- * A task leaves SCHED_DEADLINE while it sleeps, and comes back at once
- * with a smaller runtime. Its 0-lag time is ahead, so it keeps its
- * deadline and the runtime it has left. returner() runs the task. It must
- * get about 10ms of CPU time in the 100ms after the change: its new
- * runtime, not the 30ms left from the old one. The case fails above 20ms.
+ * Run a return case: returner() with @mode as its argument. The thread
+ * must get about 10ms of CPU time in the 100ms after the change, 8ms in
+ * mode 2. That is its new runtime, not the 30ms left from the old
+ * one. The case fails above 20ms.
  */
-static int return_asleep_new_params(void)
+static int return_case(long mode)
 {
-	void *t_ret;
 	int err, ret = KSFT_PASS;
+	void *t_ret = NULL;
 	pthread_t t;
 
 	if (sem_init(&ret_ready, 0, 0) || sem_init(&ret_go, 0, 0)) {
@@ -1978,27 +2107,33 @@ static int return_asleep_new_params(void)
 		return KSFT_FAIL;
 	}
 	ret_first_period_ms = -1;
-	if (pthread_create(&t, NULL, returner, NULL)) {
+	if (pthread_create(&t, NULL, returner, (void *)mode)) {
 		ksft_print_msg("the task thread could not start\n");
 		return KSFT_FAIL;
 	}
-	if (sem_wait_for(&ret_ready, 5000)) {
-		/* The thread may get there late. Let it end. */
+	if (mode) {
+		if (sem_wait_for(&ret_ready, 5000)) {
+			/* The thread may get there late. Let it end. */
+			sem_post(&ret_go);
+			join(t);
+			return KSFT_FAIL;	/* the task said why */
+		}
+		/* Before its 0-lag time, about 20ms ahead */
+		err = wait_for(10, proc_state_of(ret_tid) == 'S') ? -EAGAIN : 0;
+		if (!err && mode == 1)
+			err = set_other(ret_tid);
+		if (!err && mode == 1)
+			err = set_deadline(ret_tid, 10 * NSEC_PER_MSEC, PERIOD);
+		if (!err && mode == 2)
+			err = set_constrained(ret_tid, 8 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
+					      PERIOD);
 		sem_post(&ret_go);
-		join(t);
-		return KSFT_FAIL;	/* the task said why */
-	}
-	/* Before its 0-lag time, about 20ms ahead */
-	err = wait_for(10, proc_state_of(ret_tid) == 'S') ? -EAGAIN : 0;
-	if (!err)
-		err = set_other(ret_tid);
-	if (!err)
-		err = set_deadline(ret_tid, 10 * NSEC_PER_MSEC, PERIOD);
-	sem_post(&ret_go);
-	if (err) {
-		ksft_print_msg("the task could not change asleep: %s\n", strerror(-err));
-		join(t);
-		return KSFT_FAIL;
+		if (err) {
+			ksft_print_msg("the task could not change asleep: %s\n",
+				       strerror(-err));
+			join(t);
+			return KSFT_FAIL;
+		}
 	}
 	err = pthread_join(t, &t_ret);
 	if (err) {
@@ -2016,6 +2151,518 @@ static int return_asleep_new_params(void)
 	return ret;
 }
 
+/*
+ * A running task leaves SCHED_DEADLINE and comes back at once with a
+ * smaller runtime. Its 0-lag time is ahead, so it goes on in its job. That
+ * job must keep no more than the new runtime, not the 30ms left of the old
+ * one.
+ */
+static int return_running_new_params(void)
+{
+	return return_case(0);
+}
+
+/* The same, for a task that leaves and comes back while it sleeps. */
+static int return_asleep_new_params(void)
+{
+	return return_case(1);
+}
+
+/*
+ * A task of 50ms every 100ms has 30ms left, and sleeps. The main thread
+ * changes it to 8ms in 20ms, every 100ms. Its deadline stays 80ms ahead.
+ * A check by density alone would keep the 30ms: over those 80ms, the new
+ * density allows 32ms. The task must keep no more than its new 8ms. The
+ * check is at its wakeup.
+ */
+static int wake_constrained_new_params(void)
+{
+	return return_case(2);
+}
+
+/*
+ * Return the absolute deadline of the deadline task @tid, in ns of the rq
+ * clock, from dl.deadline in /proc/<tid>/sched. Return -1 if it cannot be
+ * read.
+ */
+static long long dl_deadline_of(pid_t tid)
+{
+	char path[64], line[256];
+	long long d = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/%d/sched", tid);
+	f = fopen(path, "r");
+	if (!f)
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		char *val = strchr(line, ':');
+
+		if (!strncmp(line, "dl.deadline", 11) && val) {
+			d = atoll(val + 1);
+			break;
+		}
+	}
+	fclose(f);
+	return d;
+}
+
+/* Milliseconds from @from to @to, both from now_ns(). */
+#define MS_FROM(from, to)	((long long)((int64_t)((to) - (from)) / (int64_t)NSEC_PER_MSEC))
+
+/*
+ * Wait for the third period of T, so that measured() probes after T
+ * released its bandwidth. T of reenter_pi_blocked_in_gap() and of
+ * reenter_asleep_case() is a task of 10ms in 20ms, every 500ms. It entered
+ * the class at @start. It leaves the class for good once it runs in its
+ * second period, at about 500ms. It keeps its bandwidth until its 0-lag
+ * time, before its third period at 1000ms.
+ */
+static void wait_third_period(uint64_t start)
+{
+	uint64_t end = start + 10 * PERIOD + 50 * NSEC_PER_MSEC, now = now_ns();
+
+	if (start && now < end)
+		sleep_ns(end - now);
+}
+
+static _Atomic uint32_t rb2_pi;
+static atomic_int rb2_t_locking;
+static _Atomic pid_t rb2_t_tid;
+static _Atomic uint64_t rb2_t_start, rb2_t_got;
+
+/*
+ * Run as T of reenter_pi_blocked_in_gap(). Become a deadline task of 10ms
+ * in 20ms, every 500ms. Spin 2ms of CPU time, then take rb2_pi with
+ * FUTEX_LOCK_PI. Once T holds it, store the time and unlock. Return NULL,
+ * or 1 on an error.
+ */
+static void *rb2_t(void *arg)
+{
+	uint32_t tid = gettid_();
+	int err;
+
+	rb2_t_tid = tid;
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	rb2_t_start = now_ns();
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		rb2_t_locking = -1;
+		return (void *)1;
+	}
+	spin_ns(2 * NSEC_PER_MSEC);
+	rb2_t_locking = 1;
+	if (syscall(SYS_futex, &rb2_pi, FUTEX_LOCK_PI | FUTEX_PRIVATE_FLAG,
+		    0, NULL, NULL, 0)) {
+		ksft_print_msg("FUTEX_LOCK_PI: %s\n", strerror(errno));
+		set_other(0);
+		return (void *)1;
+	}
+	rb2_t_got = now_ns();
+	if (!atomic_compare_exchange_strong(&rb2_pi, &tid, 0))
+		syscall(SYS_futex, &rb2_pi, FUTEX_UNLOCK_PI | FUTEX_PRIVATE_FLAG,
+			0, NULL, NULL, 0);
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * A task blocked on an rt_mutex leaves the deadline class in its
+ * constrained gap and comes back. The main thread holds the PI futex
+ * rb2_pi. P has one CPU:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms. It
+ *    spins 2ms and blocks on rb2_pi. Its deadline is 20ms.
+ * 2. At 40ms, T is past its deadline and before its next period, at
+ *    500ms. The main thread switches T to SCHED_OTHER, then back to
+ *    SCHED_DEADLINE with the same parameters. T still waits on rb2_pi.
+ * 3. At about 45ms, the main thread unlocks rb2_pi.
+ *
+ * T used 2ms of its 10ms. Past its deadline, it gets no more runtime in
+ * that period: a wakeup would throttle it until 500ms. Leaving the class
+ * and coming back must not give it a new period before then. The case
+ * fails if T gets rb2_pi before 490ms.
+ */
+static int reenter_pi_blocked_in_gap(void)
+{
+	long long dl_gap = -1, dl_back = -1;
+	uint64_t back_at = 0, unlock_at;
+	int ret = KSFT_FAIL, err;
+	pthread_mutexattr_t a;
+	pthread_mutex_t m;
+	void *t_ret = NULL;
+	pthread_t t;
+
+	/*
+	 * T takes rb2_pi with FUTEX_LOCK_PI. A kernel without PI futexes
+	 * refuses it. glibc then refuses a priority inheritance mutex too,
+	 * so check with one, as pi_init() does.
+	 */
+	err = pthread_mutexattr_init(&a);
+	if (!err) {
+		err = pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
+		if (!err)
+			err = pthread_mutex_init(&m, &a);
+		if (!err)
+			pthread_mutex_destroy(&m);
+		pthread_mutexattr_destroy(&a);
+	}
+	if (err) {
+		ksft_print_msg("no priority inheritance mutex: %s\n", strerror(err));
+		return KSFT_SKIP;
+	}
+	rb2_pi = gettid_();
+	rb2_t_locking = 0;
+	rb2_t_tid = 0;
+	rb2_t_start = 0;
+	rb2_t_got = 0;
+	if (pthread_create(&t, NULL, rb2_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		return KSFT_FAIL;
+	}
+	if (wait_for(1000, rb2_t_locking &&
+		     (rb2_t_locking < 0 || (proc_state_of(rb2_t_tid) == 'S' &&
+					    (rb2_pi & FUTEX_WAITERS)))) ||
+	    rb2_t_locking < 0) {
+		ksft_print_msg("T never blocked on rb2_pi\n");
+		goto out;
+	}
+	while (now_ns() - rb2_t_start < 40 * NSEC_PER_MSEC)
+		sleep_ns(NSEC_PER_MSEC);
+	dl_gap = dl_deadline_of(rb2_t_tid);
+	err = set_other(rb2_t_tid);
+	if (err) {
+		ksft_print_msg("T cannot leave SCHED_DEADLINE: %s\n", strerror(-err));
+		goto out;
+	}
+	err = set_constrained(rb2_t_tid, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	back_at = now_ns();
+	if (err) {
+		ksft_print_msg("T refused back as a deadline task: %s\n", strerror(-err));
+		goto out;
+	}
+	dl_back = dl_deadline_of(rb2_t_tid);
+	if (proc_state_of(rb2_t_tid) != 'S' || !(rb2_pi & FUTEX_WAITERS)) {
+		ksft_print_msg("T no longer waits on rb2_pi\n");
+		goto out;
+	}
+	sleep_ns(5 * NSEC_PER_MSEC);
+	ret = KSFT_PASS;
+out:
+	unlock_at = now_ns();
+	{
+		uint32_t tid = gettid_();
+
+		if (!atomic_compare_exchange_strong(&rb2_pi, &tid, 0))
+			syscall(SYS_futex, &rb2_pi, FUTEX_UNLOCK_PI | FUTEX_PRIVATE_FLAG,
+				0, NULL, NULL, 0);
+	}
+	if (pthread_join(t, &t_ret) || t_ret || ret != KSFT_PASS)
+		return KSFT_FAIL;	/* the thread said why */
+	wait_third_period(rb2_t_start);
+	ksft_print_msg("T back at %lld ms, deadline moved by %lld ms; next period at 500 ms\n",
+		       MS_FROM(rb2_t_start, back_at),
+		       dl_back < 0 || dl_gap < 0 ? -1LL :
+		       (dl_back - dl_gap) / (long long)NSEC_PER_MSEC);
+	ksft_print_msg("(0: kept, %lld: new period); unlock %lld ms; T got the lock %lld ms\n",
+		       MS_FROM(rb2_t_start, back_at),
+		       MS_FROM(rb2_t_start, unlock_at), MS_FROM(rb2_t_start, rb2_t_got));
+	if (MS_FROM(rb2_t_start, rb2_t_got) < 490) {
+		ksft_print_msg("T ran before its next period\n");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
+static int ra_fd[2];
+static atomic_int ra_t_asleep;
+static _Atomic pid_t ra_t_tid;
+static _Atomic uint64_t ra_t_start, ra_t_run;
+
+/*
+ * Run as T of reenter_asleep_case(). Become a deadline task of 10ms in
+ * 20ms, every 500ms. Spin 2ms of CPU time, then sleep in a read of
+ * ra_fd[0]. Once woken, store the time and leave SCHED_DEADLINE. Return
+ * NULL, or 1 on an error.
+ */
+static void *ra_t(void *arg)
+{
+	char c;
+	int err;
+
+	ra_t_tid = gettid_();
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	ra_t_start = now_ns();
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		ra_t_asleep = -1;
+		return (void *)1;
+	}
+	spin_ns(2 * NSEC_PER_MSEC);
+	ra_t_asleep = 1;
+	if (read(ra_fd[0], &c, 1) != 1) {
+		ksft_print_msg("T: read: %s\n", strerror(errno));
+		set_other(0);
+		return (void *)1;
+	}
+	ra_t_run = now_ns();
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * The same as reenter_pi_blocked_in_gap(), without the rt_mutex. P has
+ * one CPU:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms. It
+ *    spins 2ms and sleeps in a read of a pipe, with 8ms left. Its
+ *    deadline is 20ms. Its 0-lag time is 100ms.
+ * 2. At @at_ms, T is past its deadline and before its next period, at
+ *    500ms. The main thread switches T to SCHED_OTHER, then back to
+ *    SCHED_DEADLINE with the same parameters.
+ * 3. About 5ms later, the main thread wakes T up.
+ *
+ * Leaving the class and coming back must not give T a new period before
+ * 500ms. The case fails if T, once woken, runs before 490ms.
+ */
+static int reenter_asleep_case(int at_ms)
+{
+	long long dl_gap = -1, dl_back = -1;
+	uint64_t back_at = 0, wake_at = 0;
+	int ret = KSFT_FAIL, err;
+	void *t_ret = NULL;
+	pthread_t t;
+
+	if (pipe(ra_fd)) {
+		ksft_print_msg("pipe: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	ra_t_asleep = 0;
+	ra_t_tid = 0;
+	ra_t_start = 0;
+	ra_t_run = 0;
+	if (pthread_create(&t, NULL, ra_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		goto close;
+	}
+	if (wait_for(1000, ra_t_asleep &&
+		     (ra_t_asleep < 0 || proc_state_of(ra_t_tid) == 'S')) ||
+	    ra_t_asleep < 0) {
+		ksft_print_msg("T never slept\n");
+		goto out;
+	}
+	while (now_ns() - ra_t_start < (uint64_t)at_ms * NSEC_PER_MSEC)
+		sleep_ns(NSEC_PER_MSEC);
+	dl_gap = dl_deadline_of(ra_t_tid);
+	err = set_other(ra_t_tid);
+	if (err) {
+		ksft_print_msg("T cannot leave SCHED_DEADLINE: %s\n", strerror(-err));
+		goto out;
+	}
+	err = set_constrained(ra_t_tid, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	back_at = now_ns();
+	if (err) {
+		ksft_print_msg("T refused back as a deadline task: %s\n", strerror(-err));
+		goto out;
+	}
+	dl_back = dl_deadline_of(ra_t_tid);
+	if (proc_state_of(ra_t_tid) != 'S') {
+		ksft_print_msg("T is no longer asleep\n");
+		goto out;
+	}
+	sleep_ns(5 * NSEC_PER_MSEC);
+	ret = KSFT_PASS;
+out:
+	wake_at = now_ns();
+	if (write(ra_fd[1], "x", 1) != 1)
+		ksft_print_msg("write: %s\n", strerror(errno));
+	if (pthread_join(t, &t_ret) || t_ret)
+		ret = KSFT_FAIL;	/* the thread said why */
+close:
+	close(ra_fd[0]);
+	close(ra_fd[1]);
+	wait_third_period(ra_t_start);
+	if (ret != KSFT_PASS)
+		return KSFT_FAIL;
+	ksft_print_msg("T back at %lld ms, deadline %s%lld ms; next period at 500 ms\n",
+		       MS_FROM(ra_t_start, back_at),
+		       dl_back == 0 ? "is 0, moved by " : "moved by ",
+		       dl_back < 0 || dl_gap < 0 ? -1LL :
+		       (dl_back - dl_gap) / (long long)NSEC_PER_MSEC);
+	ksft_print_msg("T woken at %lld ms, ran at %lld ms\n",
+		       MS_FROM(ra_t_start, wake_at), MS_FROM(ra_t_start, ra_t_run));
+	if (MS_FROM(ra_t_start, ra_t_run) < 490) {
+		ksft_print_msg("T ran before its next period\n");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
+/* Run reenter_asleep_case() before T's 0-lag time. */
+static int reenter_asleep_in_gap(void)
+{
+	return reenter_asleep_case(40);
+}
+
+/* Run reenter_asleep_case() after T's 0-lag time, before its next period. */
+static int reenter_asleep_late_in_gap(void)
+{
+	return reenter_asleep_case(150);
+}
+
+static atomic_int rr_t_ready, rr_stop, rr_yield;
+static _Atomic pid_t rr_t_tid;
+static _Atomic uint64_t rr_t_start, rr_back_at, rr_t_ran;
+
+/*
+ * Run as T of reenter_runnable_case(). Become a deadline task of 10ms in
+ * 20ms, every 500ms, and spin until rr_stop. With rr_yield, run 2ms of
+ * the job first, then end it with sched_yield(). Store in rr_t_ran the first
+ * time T runs more than 2ms after rr_back_at. The 2ms leave out the time T
+ * may run as SCHED_OTHER before it is back. A fair slice can be longer,
+ * so T also checks that it is a deadline task. Return NULL, or 1 on an
+ * error.
+ */
+static void *rr_t(void *arg)
+{
+	int err;
+
+	rr_t_tid = gettid_();
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	rr_t_start = now_ns();
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		rr_t_ready = -1;
+		return (void *)1;
+	}
+	rr_t_ready = 1;
+	if (rr_yield) {
+		while (now_ns() - rr_t_start < 2 * NSEC_PER_MSEC)
+			;
+		sched_yield();
+	}
+	while (!rr_stop) {
+		uint64_t t = now_ns(), b = rr_back_at;
+
+		if (b && !rr_t_ran && t > b + 2 * NSEC_PER_MSEC &&
+		    sched_getscheduler(0) == SCHED_DEADLINE)
+			rr_t_ran = t;
+	}
+	return NULL;
+}
+
+/*
+ * Start T, the thread of rr_t(), with @yield as rr_yield. At @at_ms after
+ * T starts, switch T to SCHED_OTHER, then back to SCHED_DEADLINE with the
+ * same parameters. Fail if T runs from 2ms to 50ms after rr_back_at: a T
+ * given a new period would run at once.
+ */
+static int reenter_runnable_case(int yield, int at_ms)
+{
+	int ret = KSFT_FAIL, err;
+	void *t_ret = NULL;
+	pthread_t t;
+
+	rr_yield = yield;
+	rr_t_ready = 0;
+	rr_stop = 0;
+	rr_t_tid = 0;
+	rr_t_start = 0;
+	rr_back_at = 0;
+	rr_t_ran = 0;
+	if (pthread_create(&t, NULL, rr_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		return KSFT_FAIL;
+	}
+	if (wait_for(1000, rr_t_ready) || rr_t_ready < 0) {
+		ksft_print_msg("T never started\n");
+		goto out;
+	}
+	while (now_ns() - rr_t_start < (uint64_t)at_ms * NSEC_PER_MSEC)
+		sleep_ns(NSEC_PER_MSEC);
+	err = set_other(rr_t_tid);
+	if (err) {
+		ksft_print_msg("T cannot leave SCHED_DEADLINE: %s\n", strerror(-err));
+		goto out;
+	}
+	/* Store rr_back_at first: a T given a new period runs at once. */
+	rr_back_at = now_ns();
+	err = set_constrained(rr_t_tid, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, 5 * PERIOD);
+	if (err) {
+		ksft_print_msg("T refused back as a deadline task: %s\n", strerror(-err));
+		goto out;
+	}
+	sleep_ns(50 * NSEC_PER_MSEC);
+	ret = KSFT_PASS;
+out:
+	set_other(rr_t_tid);
+	rr_stop = 1;
+	if (pthread_join(t, &t_ret) || t_ret)
+		ret = KSFT_FAIL;
+	/*
+	 * Wait until T has released its bandwidth, so that measured() finds
+	 * it released. T left the class throttled, in its constrained gap. It
+	 * keeps its bandwidth until its 0-lag time.
+	 *
+	 * Without the hrtick, its runtime is checked at the tick. So T can
+	 * have run up to a tick past its runtime: a debt. The 0-lag time is
+	 * then its next period, 5 * PERIOD after its start, plus the time to
+	 * repay the debt at 10ms every 5 * PERIOD. A debt of a 10ms tick adds
+	 * 5 * PERIOD.
+	 */
+	if (rr_t_start) {
+		uint64_t end = rr_t_start + 10 * PERIOD + 50 * NSEC_PER_MSEC;
+		uint64_t now = now_ns();
+
+		if (now < end)
+			sleep_ns(end - now);
+	}
+	if (ret != KSFT_PASS)
+		return KSFT_FAIL;
+	ksft_print_msg("T back at %lld ms, ran again at %lld ms\n",
+		       MS_FROM(rr_t_start, rr_back_at),
+		       rr_t_ran ? MS_FROM(rr_t_start, rr_t_ran) : -1LL);
+	if (rr_t_ran && rr_t_ran < rr_back_at + 50 * NSEC_PER_MSEC) {
+		ksft_print_msg("T ran before its next period\n");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
+/*
+ * The same as reenter_asleep_in_gap(), for a task that stays runnable. P
+ * has one CPU:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms, and
+ *    spins. It is throttled at 10ms, until its next period at 500ms.
+ * 2. At 40ms, the main thread switches T to SCHED_OTHER, then back to
+ *    SCHED_DEADLINE with the same parameters.
+ *
+ * Leaving the class and coming back must not give T a new period before
+ * 500ms.
+ */
+static int reenter_runnable_in_gap(void)
+{
+	return reenter_runnable_case(0, 40);
+}
+
+/*
+ * The same, for a task that ends its job with sched_yield(). P has one
+ * CPU:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms. At
+ *    2ms, it calls sched_yield() with 8ms left. It is throttled until its
+ *    next period at 500ms, and stays runnable. Its 0-lag time is
+ *    500 - 8 * 500 / 10 = 100ms.
+ * 2. At 150ms, after that 0-lag time, the main thread switches T to
+ *    SCHED_OTHER, then back to SCHED_DEADLINE with the same parameters.
+ *    Leaving the class releases the bandwidth of T.
+ *
+ * T must keep its deadline, and wait for 500ms.
+ */
+static int reenter_yielded_in_gap(void)
+{
+	return reenter_runnable_case(1, 150);
+}
+
 static pthread_mutex_t pi_lock2;
 static sem_t holder_go;
 static atomic_int holder_holds, chain_waits, donor_done, x_waits, l2_takes;
@@ -4149,6 +4796,81 @@ static int server_rebuilds(void)
 	return KSFT_PASS;
 }
 
+/*
+ * Change the runtime of a fair server while rebuilds of the sched domains
+ * run. No change may be refused: each root domain the CPU goes through
+ * has room for it.
+ *
+ * A rebuild of the sched domains attaches each CPU of a root domain it
+ * destroys to the default root domain. Then it attaches the CPU to its
+ * new root domain. Each attach adds the bandwidth of the CPU's fair
+ * server to the root domain. The default root domain must lose it again:
+ * once no CPU is left there, the rebuild clears it. Otherwise its
+ * total_bw grows at each rebuild. A change of a fair server, while its
+ * CPU passes through the default root domain, would then be refused.
+ *
+ * Make and unmake Q on one CPU many times. Each change rebuilds the root
+ * domains. Meanwhile, a child changes the runtime of the fair server of
+ * Q's CPU as fast as it can. It switches between 10% and 10.1%.
+ */
+static int server_write_vs_rebuild(void)
+{
+	int cpu = top_cpu(2), i, err, ret = KSFT_FAIL;
+	struct { atomic_int stop; atomic_long writes, busy, other; } *w;
+	pid_t pid;
+
+	if (server_set(cpu, SERVER_RUNTIME, SERVER_PERIOD)) {
+		ksft_print_msg("the fair server of CPU %d cannot be set\n", cpu);
+		return KSFT_SKIP;
+	}
+	if (make_partition(cg_q, cpu)) {
+		remove_partition(cg_q);
+		ksft_print_msg("no partition root Q beside P\n");
+		return KSFT_SKIP;
+	}
+	w = mmap(NULL, sizeof(*w), PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	if (w == MAP_FAILED) {
+		ksft_print_msg("mmap: %s\n", strerror(errno));
+		remove_partition(cg_q);
+		return KSFT_FAIL;
+	}
+	pid = fork_child("the server writer");
+	if (!pid) {
+		for (i = 0; !w->stop; i++) {
+			err = server_put(cpu, "runtime",
+					 SERVER_RUNTIME + (i & 1) * SERVER_RUNTIME / 100);
+			w->writes++;
+			if (err == -EBUSY)
+				w->busy++;
+			else if (err)
+				w->other++;
+		}
+		_exit(0);
+	}
+	if (pid < 0)
+		goto out;
+	for (i = 0; i < 300; i++) {
+		err = write_file(cg_q, "cpuset.cpus.partition", i & 1 ? "root" : "member");
+		if (err) {
+			ksft_print_msg("round %d: Q made %s: %s\n", i,
+				       i & 1 ? "a root" : "a member", strerror(-err));
+			goto out;
+		}
+	}
+	w->stop = 1;
+	reap(pid);
+	pid = 0;
+	ksft_print_msg("%ld changes of the server, %ld refused with EBUSY, %ld failed otherwise\n",
+		       (long)w->writes, (long)w->busy, (long)w->other);
+	if (!w->busy && !w->other && w->writes)
+		ret = KSFT_PASS;
+out:
+	reap(pid);
+	munmap(w, sizeof(*w));
+	remove_partition(cg_q);
+	return ret;
+}
+
 /* Wait for the futex @f, in shared memory, to be set. */
 static void wait_set(atomic_int *f)
 {
@@ -4766,12 +5488,20 @@ static const struct p_case {
 	{ "params_shrunk_long_period", params_shrunk_long_period, MEASURED_IN_P },
 	{ "params_throttled", params_throttled, MEASURED_IN_P },
 	{ "params_refused", params_refused, IN_P },
+	{ "params_return_full", params_return_full, MEASURED_IN_P },
 	{ "params_keep_class_change", params_keep_class_change, MEASURED_IN_P },
 	{ "params_keep_boosted", params_keep_boosted, MEASURED_IN_P },
 	{ "boosted_owner_policy", boosted_owner_policy, MEASURED_IN_P },
 	{ "deboost_resets_period", deboost_resets_period, MEASURED_IN_P },
 	{ "deboost_keeps_own_runtime", deboost_keeps_own_runtime, MEASURED_IN_P },
+	{ "return_running_new_params", return_running_new_params, MEASURED_IN_P },
 	{ "return_asleep_new_params", return_asleep_new_params, MEASURED_IN_P },
+	{ "wake_constrained_new_params", wake_constrained_new_params, MEASURED_IN_P },
+	{ "reenter_pi_blocked_in_gap", reenter_pi_blocked_in_gap, MEASURED_IN_P },
+	{ "reenter_asleep_in_gap", reenter_asleep_in_gap, MEASURED_IN_P },
+	{ "reenter_asleep_late_in_gap", reenter_asleep_late_in_gap, MEASURED_IN_P },
+	{ "reenter_runnable_in_gap", reenter_runnable_in_gap, MEASURED_IN_P },
+	{ "reenter_yielded_in_gap", reenter_yielded_in_gap, MEASURED_IN_P },
 	{ "deboost_blocked_keeps_order", deboost_blocked_keeps_order, MEASURED_IN_P },
 	{ "pi_chain_donor_leaves", pi_chain_donor_leaves, MEASURED_IN_P },
 	{ "move_refused", move_refused, FROM_OUTSIDE },
@@ -4798,6 +5528,7 @@ static const struct p_case {
 	{ "reclaim_switched", reclaim_switched, MEASURED_IN_P },
 	{ "server_params", server_params, IN_P },
 	{ "server_rebuilds", server_rebuilds, FROM_OUTSIDE },
+	{ "server_write_vs_rebuild", server_write_vs_rebuild, FROM_OUTSIDE },
 	{ "server_states", server_states, FROM_OUTSIDE },
 	{ "server_reclaim", server_reclaim, MEASURED_IN_P },
 	{ "params_waking", params_waking, FROM_OUTSIDE },
-- 
2.47.3

