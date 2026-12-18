Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613426;
	b=QG6C5l+zjUy5HZIki9fcCzwW/j+JmEfet38vOj+PvrPgfwoaVgHGazbUIjn1TiRk08/z
	 hyQmcjFNci6IZy1JmpOfJUP0gjOTl6RW6lAVjK4PTSeKDKlFMPqhQPIslbjlwr5H32T/f
	 UVY8I/UJBAN6kjSzD+DeT8mSkAxcUK6FPqowylh2Bc0a87ZEDmhaTnK+mEl44q0agZFsg
	 Q8z2kx2uvZ8Y/w0Kpg7PxZRIcRTwn+k6eTkYkUsmUnp9wvqdo1mfWlppJ+gNfpNmX1BB9
	 +/630AUio8QZsHR8UWckHC1URKOJLyisW3T7JMvUYBMAYKeBaw+zBYMuevJ+54ozlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=10hdUcrZlZoAyPkpuAeV2Nwq3do1gU1H7y84XyN9nUg=;
	b=yfEZxrGXyNkZTZCKx06ErQHEFC2FPj4LNiHdtSk1mkKqn9WOV0Lhc/t5eT7L/8sw3RPq
	 6uODB4t/X79oAZ1qTxWW6ElGpExAp+CcZq9ihYKMtflIZJStkqcKxL9mDRYFkBo9IDxT8
	 F8tBRHRWoMmnqKkdpihm36Xm+NYxkf+XjY+AJ6OqWrZpRnywdWVx4Gbpt4uzjr58GV7f8
	 iSvWyCkb6V+6O1edY8eR1eNbpL4pZpUKPvmt/OfrGFjYSEnpIPSXb60tIhxJRhAgq20f2
	 sK8lSb1jDktsT8tikwHok3XP8ae8StQxJ0N5JHZJ7zXgMPkbmdk7nNjBiBB6x1SPhOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LY0GSRGW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A326606A6A9;
	Fri, 18 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A326606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LY0GSRGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613423;
	bh=10hdUcrZlZoAyPkpuAeV2Nwq3do1gU1H7y84XyN9nUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LY0GSRGWeTl3nHJLVEUfzss7MbCiL7yYmxDvhEmbAvKGecgTiKiJhdl4B1DqDMaK1
	 06qdiYxXRVoYIy5+WN8Yoy4fnLRp4qtMOMCkPscGMstzCwxiOIx1/CO2L/d0L++4cU
	 fm+U7PNKOAJp5LiF5mrDZmTMqkL/RFDDCoRP+4AJ2nYc7/es3C7Veu9majLYUc1s8I
	 FerdgyUlKevloG93ls1QkoyYkR4NoIO3G+ZX8XD5pTj1r8YuH27gvHPoe9Xvceq+xP
	 W/BK2LTHAAMehH3SeZkBywfYl248QMbKQ0+9D4q5UY1J8wXUUKgB/1PfBeOu1k6hgq
	 XlBb+265rMOWw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv5NM6zhZQ;
	Fri, 18 Dec 2026 12:03:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org,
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
Subject: Re: [PATCH v1 15/17] selftests/sched: Test returns and parameter changes in deadline_bw_test
Date: Fri, 18 Dec 2026 12:03:39 -0500
Message-ID: <20261218170341.1008468-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278163@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <8562865a3cf2350272f9d384f87b02ef45c615a2.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278163@kernel.org>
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

> Does probing after T returns mask lost bandwidth as KSFT_SKIP?

Yes, by reading. The probe runs after the return, with T's 60% in P. If
the return lost T's 60%, P would admit six probe tasks or more, and the
case would skip. measured() then skips its own check too. Only another
bug on the return path would lose T's 60%. The case should still fail
on it, not skip.

Something like this, on top of this patch:

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index ffdd8918f1b0..47c8ddf69a48 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -1507,10 +1507,21 @@ static void *runs_half_then_sleeps(void *arg)
  */
 static int params_return_full(void)
 {
-	int ret = KSFT_PASS, err;
+	int ret = KSFT_PASS, base, err;
 	uint64_t slept;
 	pthread_t t;
 
+	/*
+	 * P must have no room for two tasks of 60%. Check it before T
+	 * starts. Once T is back, the probe below counts what T holds.
+	 */
+	base = probe(NULL);
+	if (base < 0)
+		return KSFT_FAIL;
+	if (base >= 12) {
+		ksft_print_msg("P has room for two tasks of 60%%\n");
+		return KSFT_SKIP;
+	}
 	t_state = 0;
 	rt_t_slept = 0;
 	if (sem_init(&t_exit, 0, 0)) {
@@ -1544,16 +1555,9 @@ static int params_return_full(void)
 			       (unsigned long long)(slept / NSEC_PER_MSEC));
 		ret = KSFT_SKIP;
 	}
-	if (ret == KSFT_PASS) {
-		int n = probe(NULL);
-
-		if (n < 0) {
-			ret = KSFT_FAIL;
-		} else if (n >= 6) {
-			ksft_print_msg("P has room for two tasks of 60%%\n");
-			ret = KSFT_SKIP;
-		}
-	}
+	/* T holds 60% again: six probe tasks of 10%. */
+	if (ret == KSFT_PASS && admits(base - 6, "after T's return"))
+		ret = KSFT_FAIL;
 out:
 	stop_sleeper(t);
 	return ret;

The case now probes P before T starts. It skips there if P has room for
two tasks of 60%. After the return, P must admit six probe tasks fewer
than before. So a return that loses T's bandwidth, or counts it twice,
fails the case.

> Can proc_state_of() report 'R' indefinitely for a sleeping task when
> /proc/<pid>/wchan exists under CONFIG_KALLSYMS=y?

Yes, by reading. proc_pid_wchan() prints "0" when get_wchan() returns 0
for a task off its runqueue. On openrisc and microblaze, __get_wchan()
always returns 0. There, each wait for S would run to its time limit. No
wait hangs, but the cases that wait for S would fail on a correct
kernel.

proc_pid_wchan() also prints "0" when ptrace_may_access() fails. An LSM
cannot deny that check for a thread of the caller's own process. Of the
cases, only move_zero_bw() waits for S in another process. The check
below does not cover that case.

Something like this, on top of this patch:

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index ffdd8918f1b0..cb6ab3e822e8 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -453,14 +453,17 @@ static uint64_t cpu_time_of(pthread_t t)
 	return ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
 }
 
+/* Set by main() with wchan_works(). */
+static int use_wchan;
+
 /*
  * Return the state letter of @pid in /proc, or 0. Return 'R' for a task
  * in state S that is still on its runqueue. A task shows S from the time
  * it sets its state, before schedule() takes it off its runqueue. The
  * cases that wait for S then change the task, and need it off its
  * runqueue. The kernel gives a wait channel only for a task off its
- * runqueue, so read /proc/<pid>/wchan too. Without that file, return the
- * state letter.
+ * runqueue, so read /proc/<pid>/wchan too, if use_wchan is set. Without
+ * that file, return the state letter.
  */
 static char proc_state_of(pid_t pid)
 {
@@ -472,7 +475,7 @@ static char proc_state_of(pid_t pid)
 	p = strrchr(buf, ')');
 	if (!p || p[1] != ' ')
 		return 0;
-	if (p[2] != 'S')
+	if (p[2] != 'S' || !use_wchan)
 		return p[2];
 	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
 	if (read_file(path, buf, sizeof(buf)))
@@ -480,6 +483,56 @@ static char proc_state_of(pid_t pid)
 	return strcmp(buf, "0") ? 'S' : 'R';
 }
 
+static int wchan_fd[2];
+static _Atomic pid_t wchan_tid;
+
+/* Sleep in a read of wchan_fd[0], until wchan_works() closes the pipe. */
+static void *wchan_sleeper(void *arg)
+{
+	char c;
+
+	wchan_tid = gettid_();
+	while (read(wchan_fd[0], &c, 1) < 0 && errno == EINTR)
+		;
+	return NULL;
+}
+
+/* Return 1 if /proc/<pid>/wchan names a wait channel, or 0. */
+static int wchan_shown(pid_t pid)
+{
+	char path[64], buf[256];
+
+	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
+	return !read_file(path, buf, sizeof(buf)) && strcmp(buf, "0");
+}
+
+/*
+ * Return 1 if /proc/<pid>/wchan shows a wait channel for a sleeping
+ * thread, or 0. On an architecture that does not report the wait
+ * channel, the file reads "0" for a task off its runqueue too.
+ * proc_state_of() would then take every sleeping task as on its
+ * runqueue, and each wait for S would fail. So start a thread that
+ * sleeps in a read of a pipe, and wait up to 1s for its wait channel.
+ */
+static int wchan_works(void)
+{
+	pthread_t t;
+	int ret = 0;
+
+	if (pipe(wchan_fd))
+		return 0;
+	wchan_tid = 0;
+	if (!pthread_create(&t, NULL, wchan_sleeper, NULL)) {
+		ret = !wait_for(1000, wchan_tid && wchan_shown(wchan_tid));
+		close(wchan_fd[1]);	/* wakes the thread */
+		join(t);
+	} else {
+		close(wchan_fd[1]);
+	}
+	close(wchan_fd[0]);
+	return ret;
+}
+
 /*
  * Wait a period. Then return the CPU share, in percent, that @t uses
  * over the next @ns.
@@ -5669,6 +5722,9 @@ int main(void)
 		ksft_exit_fail_msg("mmap: %s\n", strerror(errno));
 	shm_lock = (pthread_mutex_t *)((char *)mv_state + 256);
 
+	use_wchan = wchan_works();
+	if (!use_wchan)
+		ksft_print_msg("/proc/<pid>/wchan shows no wait channel: not used\n");
 	ksft_set_plan(N_P_CASES + N_HP_CASES);
 	server_init();
 	run_p_cases();

main() checks once that a thread asleep in a read of a pipe shows a
wait channel. If it shows none within 1s, proc_state_of() returns the
state letter and does not read wchan.

asleep() in deadline_rebuild_test.c, the test of a later patch of this
work, reads wchan the same way. It has the same problem.

> Does pthread_mutex_init() with PTHREAD_PRIO_INHERIT actually detect
> kernels built without CONFIG_FUTEX_PI?

Yes, on glibc. With PTHREAD_PRIO_INHERIT, pthread_mutex_init() tests
the kernel once with FUTEX_UNLOCK_PI. It returns ENOTSUP when the
kernel answers ENOSYS, and the case skips. A C library without that
test would get a FUTEX_LOCK_PI error in rb2_t(), and a fail.

> Also, when FUTEX_LOCK_PI fails in rb2_t(), rb2_t_locking stays 1
> instead of being set to -1, so the main thread's wait_for() loop spins
> until its 1-second timeout expires.

Yes. The case then fails after 1s, where it could fail at once.

Something like this, on top of this patch:

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index ffdd8918f1b0..d03e5906ca4c 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -2256,6 +2256,7 @@ static void *rb2_t(void *arg)
 		    0, NULL, NULL, 0)) {
 		ksft_print_msg("FUTEX_LOCK_PI: %s\n", strerror(errno));
 		set_other(0);
+		rb2_t_locking = -1;	/* the main thread stops waiting */
 		return (void *)1;
 	}
 	rb2_t_got = now_ns();

> Does calling reap(pid) right after w->stop = 1 race SIGKILL against
> the child's counter updates?

Yes, but it gives no false result. This was answered on an earlier
posting, and the code is the same here. A lost count needs the only
failing write to be the last one. The bug that the case tests makes
total_bw of the default root domain grow at each rebuild. So once a
write fails, the writes that land in the later rebuilds fail too. w->writes == 0 needs the writer to never run during 300
rebuilds.

> Can out: call set_other() on a dead or zero TID?

Yes. Both paths already fail the case. On a dead T, set_other() gets
ESRCH, which is ignored. Another thread would need T's TID reused in
the few microseconds before the call, after a full wrap of the TIDs.
TID 0 needs T to not reach gettid() in 1s. set_other(0) then sets the
main thread of the case to SCHED_OTHER, which it already is. The call
should still be skipped.

Something like this, on top of this patch:

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index ffdd8918f1b0..762dadfeaa1e 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -2595,7 +2595,9 @@ static int reenter_runnable_case(int yield, int at_ms)
 	sleep_ns(50 * NSEC_PER_MSEC);
 	ret = KSFT_PASS;
 out:
-	set_other(rr_t_tid);
+	/* T may have exited, or not have stored its TID yet. */
+	if (rr_t_ready > 0)
+		set_other(rr_t_tid);
 	rr_stop = 1;
 	if (pthread_join(t, &t_ret) || t_ret)
 		ret = KSFT_FAIL;

The next version of this series will carry these four fixes.

Thanks,

Mathieu
