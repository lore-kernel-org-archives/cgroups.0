Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259537;
	b=I10/V+H30czKcO8pAO3imaCgIU/Ni4APxkvqYUWxfzOrrHY+1V83Kfiuax7SokugrVO3
	 3U7FQBGL7ApLcEMHmCSgAI/fid/26083Z4rKfxbZ7fEo1mVErE5Kbx9hd2eWXb9QAzNyf
	 ymryEJyVARyULAU17dkZcUwDfaHVRG/tEGW1Z5zqWxnReZ3bBh+k/mb1JQkLdAPlUGnnB
	 N1isD9rn8HGG3ARULuogEZNCOAT2qSQlDSTP0ivTjoKdK7z7DczspZLF4RIO4lxm6Fw2H
	 EfynDbK9jcwRtMtCZnww/rZQ5svlmTTUjKJkbiRp6+C0J2krctS9A2hpKinewM4tfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259537;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vnEd/vjY4eTW7EzwFC0qVKjyM9qBS89Vbp3HZJiWfhs=;
	b=s7mJxWlZtmmvIaLxOPPOXZpg+u6Z3zhv79dOUrJSeptQeV7dqai151k6SzsrM6Z6r+Q0
	 Z06nN7xU3qPnqdNEKZT13gdhZAY/hyM+xKlHIkRwkmwhDdn/GT5+IttDfAArMv6ULqst2
	 TlGoiak1bAsAEuq633QZi8ojj1xumAUCmoeSKnBlr3ZU9USNGJutd+OdSqDz84JKc+U05
	 kgHAyWG0+1wjVwAi16A0MxFE1LXwyjKu6y986VDy7RmqstGe8Kx7sunUl66k1fuiKVEhE
	 9O70RA1+PoPuXA1uvRp3jTVk2Tr/IbSLrRmMzpFfM9uLDwGstsUwvR28yK1768GqynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=dZqFpvjl;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03270607680D;
	Mon, 14 Dec 2026 14:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03270607680D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=dZqFpvjl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259521;
	bh=vnEd/vjY4eTW7EzwFC0qVKjyM9qBS89Vbp3HZJiWfhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dZqFpvjlWdW2CqGTuZ/GJPcK9mH8oWLE13xYJrw/RQgF0g4M4rRJbF26G65FvxYJk
	 rOiCJF0L3uoYQjIw3vJa0MWaPqX+Xk66J+b9RgjEspw/RXy76IXH42QUZ7NtVxR//w
	 pvp1kMhdkGP5MWubgOmkgl2GvI5iPQ5ZQMXJLpUKNtzBGfL7lYIjY3Q6Qz2X5cPHRZ
	 f4J8mkE5e04BAV/nvrHnXAJHhEeiwimyIIdt+6GoP0RlSc3gk26Ru0ku7lbi388a45
	 rCAkPU5RpfKKMsgzuNWblk9iRcC42EIpZ94Jt7RauPrMWlTfjjbOc9C8D/jOYZ9rYa
	 9v+ndWA5enzjg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z51NBnzfQY;
	Mon, 14 Dec 2026 09:45:21 -0500 (EST)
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
Subject: [PATCH v16 56/58] selftests/sched: Test a deboost during a rebuild in deadline_bw_test
Date: Mon, 14 Dec 2026 09:45:07 -0500
Message-ID: <c3c7d0d0087493527cdf0cea36f09e543727c770.1797258820.git.mathieu.desnoyers@efficios.com>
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

Add pi_deboost_during_rebuild to deadline_bw_test. A deadline task
waits with a timeout on a PI mutex. The owner is a deadline task too.
The case switches it to SCHED_OTHER while the waiter boosts it. The
timeout ends the boost, so the owner leaves the class before its 0-lag
time. The case times this timeout into a rebuild of the root domains'
accounting, which a write to cpuset.cpus.partition starts. A
sched_setattr() call cannot make the owner leave during the rebuild: it
takes cpuset_mutex, which the rebuild holds. The end of a boost takes
no such lock.

The case runs rounds for 25s. Each round checks that total_bw of the
owner's root domain still counts the owner right after the rebuild,
and drops it after its 0-lag time. The case fails at the first round
where total_bw misses the owner. The comment above the case gives its
scenario. The case fails without "sched/deadline: Count a task that
departs while a rebuild walks the tasks".

Before the owner, the case forks a filler process of 1000 threads. The
walk follows the order of fork, so it meets these threads before the
owner, and the race window is wider.

The case needs 5 housekeeping CPUs, and skips without them. Like the
other cases of p_cases[], it runs with P, a partition root of the last
CPU. The partition root that the case writes to has the CPU before the
last. The owner runs in a partition root of the second and third CPUs.
The first CPU stays in the root cpuset.

The runs without that fix used this series up to the patch before it.
The case failed in 12 of 14 guests of 8 vCPUs. Such a guest runs 130
to 137 rounds in 25s. Each failure came by round 78. With the whole
series, the case passes in every run. No kernel warning is logged.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 416 +++++++++++++++++-
 1 file changed, 414 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 40d9b9e451e9..a0f8dedf6956 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -50,8 +50,8 @@
  * the test then puts it back.
  *
  * The test needs root, deadline admission control and 3 housekeeping
- * CPUs. Some cases need 4. Most also need the cgroup v2 cpuset
- * controller. Some need debugfs or CPU hotplug. Thirty-two need
+ * CPUs. Some cases need 4, one needs 5. Most also need the cgroup v2
+ * cpuset controller. Some need debugfs or CPU hotplug. Thirty-two need
  * isolcpus="domain" at boot. One needs nohz_full.
  */
 #define _GNU_SOURCE
@@ -13362,6 +13362,417 @@ static int affinity_vs_setattr(void)
 	return ret;
 }
 
+/* A deboost during a rebuild of the accounting */
+
+#define RACE_T_RUNTIME	(20 * NSEC_PER_MSEC)
+#define RACE_T_PERIOD	(200 * NSEC_PER_MSEC)
+#define RACE_W_RUNTIME	(5 * NSEC_PER_MSEC)
+#define RACE_W_PERIOD	(50 * NSEC_PER_MSEC)
+#define RACE_FILLERS	1000
+#define RACE_SECS	25
+
+/*
+ * The state that pi_deboost_during_rebuild() shares with its processes, in
+ * shared memory. T and W are the threads that its comment describes. The
+ * case starts round i of T or W by setting go or w_go to i, and stops them
+ * with -1. T and W set t_ready and w_done to i when their round is done.
+ * w_abs is the CLOCK_REALTIME timeout of W, and w_ret the time at which its
+ * wait returned.
+ */
+static struct race_shm {
+	atomic_int go, t_ready, w_go, w_blocked, w_done, w_err, fill;
+	_Atomic pid_t t_tid, w_tid;
+	_Atomic int64_t w_abs, w_ret;
+} *rs;
+
+/* The priority inheritance mutex of T and W, threads of one process */
+static pthread_mutex_t race_m;
+
+static int64_t realtime_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_REALTIME, &ts);
+	return (int64_t)ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
+}
+
+/* Wait for the futex @f, in shared memory, to change from @val. */
+static void wait_change(atomic_int *f, int val)
+{
+	while (*f == val)
+		syscall(SYS_futex, f, FUTEX_WAIT, val, NULL, NULL, 0);
+}
+
+static void *race_filler(void *arg)
+{
+	for (;;)
+		pause();
+	return arg;
+}
+
+/*
+ * W: become a deadline task. In each round, block on race_m until the
+ * time rs->w_abs, CLOCK_REALTIME. The wait must time out: T holds
+ * race_m.
+ */
+static void *race_w(void *arg)
+{
+	int i = 0;
+
+	if (set_deadline(0, RACE_W_RUNTIME, RACE_W_PERIOD)) {
+		set_flag(&rs->w_err, -1);
+		return arg;
+	}
+	/*
+	 * Set w_tid only now. The case waits for w_tid, then expects W to
+	 * be a deadline task.
+	 */
+	rs->w_tid = gettid_();
+	for (;;) {
+		struct timespec ts;
+		int err;
+
+		wait_change(&rs->w_go, i);
+		i = rs->w_go;
+		if (i < 0)
+			return arg;
+		ts.tv_sec = rs->w_abs / NSEC_PER_SEC;
+		ts.tv_nsec = rs->w_abs % NSEC_PER_SEC;
+		rs->w_blocked = i;
+		err = pthread_mutex_timedlock(&race_m, &ts);
+		rs->w_ret = realtime_ns();
+		if (!err) {
+			pthread_mutex_unlock(&race_m);
+			rs->w_err = 1;
+		} else if (err != ETIMEDOUT) {
+			rs->w_err = 2;
+		}
+		set_flag(&rs->w_done, i);
+	}
+}
+
+/*
+ * Fork the process of T and W, in the cgroup @cg. T, its main thread,
+ * takes race_m and starts W. In each round, T makes itself a deadline
+ * task, runs most of its runtime and sleeps. Return the pid, or -1. If
+ * the setup fails, the process sets rs->w_err to -1, or to -2 if race_m
+ * cannot be a priority inheritance mutex.
+ */
+static pid_t race_t(const char *cg)
+{
+	pid_t pid = fork_child("T and W");
+
+	if (!pid) {
+		pthread_mutexattr_t a;
+		pthread_t w;
+		int i = 0;
+
+		if (pthread_mutexattr_init(&a) ||
+		    pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT) ||
+		    pthread_mutex_init(&race_m, &a)) {
+			set_flag(&rs->w_err, -2);
+			_exit(1);
+		}
+		if (enter(cg, getpid()) || pthread_mutex_lock(&race_m) ||
+		    pthread_create(&w, NULL, race_w, NULL)) {
+			set_flag(&rs->w_err, -1);
+			_exit(1);
+		}
+		rs->t_tid = gettid_();
+		for (;;) {
+			wait_change(&rs->go, i);
+			i = rs->go;
+			if (i < 0)
+				_exit(0);
+			if (set_deadline(0, RACE_T_RUNTIME, RACE_T_PERIOD)) {
+				set_flag(&rs->t_ready, -i);
+				continue;
+			}
+			/* 2ms left: the 0-lag time is 20ms before the deadline. */
+			spin_ns(RACE_T_RUNTIME - 2 * NSEC_PER_MSEC);
+			set_flag(&rs->t_ready, i);
+		}
+	}
+	return pid;
+}
+
+/*
+ * Fork a process of RACE_FILLERS threads that sleep. Return its pid, or
+ * -1. It sets rs->fill to the count of threads it made, or to -1.
+ */
+static pid_t race_fill(void)
+{
+	pid_t pid = fork_child("the filler");
+
+	if (!pid) {
+		pthread_attr_t at;
+		pthread_t t;
+		int n;
+
+		pthread_attr_init(&at);
+		pthread_attr_setstacksize(&at, THREAD_STACK);
+		for (n = 0; n < RACE_FILLERS; n++) {
+			if (pthread_create(&t, &at, race_filler, NULL))
+				break;
+		}
+		set_flag(&rs->fill, n ? n : -1);
+		for (;;)
+			pause();
+	}
+	return pid;
+}
+
+/*
+ * Toggle Q between a partition root and a member. Return 0, or -errno. On
+ * an error, *q_root keeps its value.
+ */
+static int toggle_q(int *q_root)
+{
+	int err = write_file(cg_q, "cpuset.cpus.partition", *q_root ? "member" : "root");
+
+	if (!err)
+		*q_root = !*q_root;
+	return err;
+}
+
+/*
+ * A rebuild of the accounting clears the bandwidth of the root domains,
+ * then walks the task list and adds back each deadline task. A task can
+ * leave the class in the window between the clear and the walk reaching
+ * it. It must still be counted until its 0-lag time. A call to
+ * sched_setattr() waits for the end of the rebuild, so it cannot make a
+ * task leave in that window. A deboost can.
+ *
+ * R is a partition root of two CPUs. Q is a partition root of one CPU. T
+ * and W are threads of one process in R. T holds race_m, a priority
+ * inheritance mutex. Before T and W, the case forks a filler process of
+ * RACE_FILLERS threads that sleep. The walk meets them before T, which
+ * makes the window wider. In each round:
+ * 1. T makes itself a deadline task of 20ms every 200ms. It runs 18ms
+ *    and sleeps. Its 0-lag time is about 160ms ahead.
+ * 2. W, a deadline task of 5ms every 50ms, blocks on race_m with a
+ *    timeout. It boosts T.
+ * 3. The case switches T to SCHED_OTHER. The boost keeps T in the class.
+ * 4. The case switches Q between member and partition root. This
+ *    rebuilds the accounting of all root domains, R included. The case
+ *    aims the timeout of W at a random point of the write. The timeout
+ *    ends the boost: T leaves the class before its 0-lag time.
+ * 5. Right after, total_bw of R must count W and T.
+ * 6. Past the 0-lag time of T, total_bw of R must count W only.
+ *
+ * The rounds run for RACE_SECS seconds. The case fails at the first
+ * round where total_bw of R misses T. A round is skipped when T is
+ * throttled before it sleeps, or when the case is too late to test the
+ * window. The case skips if it checked no round.
+ */
+static int pi_deboost_during_rebuild(void)
+{
+	int cpu[2], q_root = 1, ret = KSFT_FAIL, i;
+	long long base, bw_t, bw_w, tb;
+	char cg_r[PATH_MAX + 32], cpus[32];
+	pid_t filler = -1, proc = -1;
+	uint64_t end, d, dmax = 0, t_go;
+	int checked = 0;
+
+	if (ncpus < 5) {
+		ksft_print_msg("needs 5 non-isolated CPUs\n");
+		return KSFT_SKIP;
+	}
+	/*
+	 * Take low CPU numbers for R. total_bw_of() reads sched_debug up to
+	 * the section of its CPU. Each section before it lists the tasks of
+	 * its CPU, the filler threads included. A low CPU number keeps the
+	 * read short, so that it ends before T's 0-lag time.
+	 */
+	cpu[0] = online[1];
+	cpu[1] = online[2];
+	snprintf(cg_r, sizeof(cg_r), "%s/deadline_bw_r", root);
+	snprintf(cpus, sizeof(cpus), "%d,%d", cpu[0], cpu[1]);
+	if (make_partition_cpus(cg_r, cpus) || make_partition(cg_q, top_cpu(2))) {
+		ksft_print_msg("no partition roots R of CPUs %s and Q of CPU %d\n",
+			       cpus, top_cpu(2));
+		ret = KSFT_SKIP;
+		goto out_cg;
+	}
+	rs = mmap(NULL, sizeof(*rs), PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	if (rs == MAP_FAILED) {
+		ksft_print_msg("mmap: %s\n", strerror(errno));
+		goto out_cg;
+	}
+	memset(rs, 0, sizeof(*rs));
+	bw_t = bw_of(RACE_T_RUNTIME, RACE_T_PERIOD);
+	bw_w = bw_of(RACE_W_RUNTIME, RACE_W_PERIOD);
+
+	filler = race_fill();
+	if (filler < 0 || wait_for(10000, rs->fill) || rs->fill < 0) {
+		ksft_print_msg("no filler threads\n");
+		goto out;
+	}
+	/*
+	 * Each round puts the timeout of W at a random point after the
+	 * start of the write to Q. That point is at most 1.2 times dmax
+	 * after the start. dmax is the longest write seen. Set its first
+	 * value from 8 writes. There is no deadline task yet, so these
+	 * writes do not walk the tasks. The writes of the rounds do, and
+	 * can take longer. So each round raises dmax to the length of its
+	 * own write.
+	 */
+	for (i = 0; i < 8; i++) {
+		uint64_t t = now_ns();
+
+		if (toggle_q(&q_root)) {
+			ksft_print_msg("Q cannot change between root and member\n");
+			ret = KSFT_SKIP;
+			goto out;
+		}
+		d = now_ns() - t;
+		if (d > dmax)
+			dmax = d;
+	}
+	if (total_bw_of(cpu[0]) < 0) {
+		ksft_print_msg("no total_bw in /sys/kernel/debug/sched/debug\n");
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	proc = race_t(cg_r);
+	if (proc < 0 || wait_for(2000, (rs->w_tid && rs->t_tid) || rs->w_err) || rs->w_err) {
+		if (rs->w_err == -2) {
+			ksft_print_msg("no priority inheritance mutex\n");
+			ret = KSFT_SKIP;
+		} else {
+			ksft_print_msg("no T and W\n");
+		}
+		goto out;
+	}
+	sleep_ns(100 * NSEC_PER_MSEC);
+	base = total_bw_of(cpu[0]) - bw_w;
+
+	srand(getpid() ^ now_ns());
+	end = now_ns() + RACE_SECS * NSEC_PER_SEC;
+	for (i = 1; now_ns() < end; i++) {
+		int64_t abs, lead, w0;
+		struct timespec ts;
+		uint64_t m0;
+
+		/* T's 0-lag time comes 180ms or more after this. */
+		t_go = now_ns();
+		set_flag(&rs->go, i);
+		if (wait_for_step(1000, 100 * NSEC_PER_USEC,
+				  rs->t_ready == i || rs->t_ready == -i) ||
+		    rs->t_ready != i) {
+			ksft_print_msg("round %d: T cannot become a deadline task\n", i);
+			goto out;
+		}
+		if (wait_for_step(100, 100 * NSEC_PER_USEC, proc_state_of(rs->t_tid) == 'S')) {
+			/*
+			 * T did not sleep within 100ms: it was likely
+			 * throttled before it slept. Skip the round. Switch
+			 * T to SCHED_OTHER and wait past its 0-lag time, so
+			 * that R no longer counts T when the next round
+			 * starts.
+			 */
+			set_other(rs->t_tid);
+			sleep_ns(2 * RACE_T_PERIOD);
+			continue;
+		}
+		/* Leave W 20ms to block, then aim its timeout at the write. */
+		lead = (int64_t)((double)rand() / RAND_MAX * 1.2 * dmax);
+		abs = realtime_ns() + 20 * NSEC_PER_MSEC + dmax;
+		rs->w_abs = abs;
+		set_flag(&rs->w_go, i);
+		if (wait_for_step(100, 100 * NSEC_PER_USEC, rs->w_blocked == i) ||
+		    wait_for_step(100, 100 * NSEC_PER_USEC, proc_state_of(rs->w_tid) == 'S')) {
+			ksft_print_msg("round %d: W did not block\n", i);
+			goto out;
+		}
+		if (set_other(rs->t_tid)) {
+			ksft_print_msg("round %d: T cannot leave SCHED_DEADLINE\n", i);
+			goto out;
+		}
+		if (prio_of(rs->t_tid) != DL_TASK_PRIO) {
+			/*
+			 * T is not boosted. If the timeout of W has passed,
+			 * the case was late. Wait for W to mark its return,
+			 * and check that its wait timed out. Then skip the
+			 * round, and wait past the 0-lag time of T. In every
+			 * other case, W does not boost T: fail.
+			 */
+			if (realtime_ns() >= abs &&
+			    !wait_for_step(1000, 100 * NSEC_PER_USEC, rs->w_done == i) &&
+			    !rs->w_err) {
+				sleep_ns(2 * RACE_T_PERIOD);
+				continue;
+			}
+			ksft_print_msg("round %d: W does not boost T\n", i);
+			goto out;
+		}
+		ts.tv_sec = (abs - lead) / NSEC_PER_SEC;
+		ts.tv_nsec = (abs - lead) % NSEC_PER_SEC;
+		while (clock_nanosleep(CLOCK_REALTIME, TIMER_ABSTIME, &ts, NULL) == EINTR)
+			;
+		/*
+		 * w0 is on the clock of the timeout of W. Time the write on
+		 * the monotonic clock: CLOCK_REALTIME can step.
+		 */
+		w0 = realtime_ns();
+		m0 = now_ns();
+		if (toggle_q(&q_root)) {
+			ksft_print_msg("round %d: Q cannot change between root and member\n", i);
+			goto out;
+		}
+		d = now_ns() - m0;
+		if (d > dmax)
+			dmax = d;
+		/*
+		 * Wait for W up to 1s after its timeout, not after the write:
+		 * a write shorter than lead ends before the timeout.
+		 */
+		if (wait_for_step(1000 + (w0 + d < abs ? (abs - w0 - d) / NSEC_PER_MSEC : 0),
+				  100 * NSEC_PER_USEC, rs->w_done == i) || rs->w_err) {
+			ksft_print_msg("round %d: the wait of W did not time out\n", i);
+			goto out;
+		}
+		tb = total_bw_of(cpu[0]);
+		/*
+		 * If the case was slow, T's 0-lag time may have passed. R then
+		 * rightly no longer counts T. Skip the round.
+		 */
+		if (tb == base + bw_w && now_ns() > t_go + 180 * NSEC_PER_MSEC)
+			continue;
+		if (tb != base + bw_w + bw_t) {
+			ksft_print_msg("round %d: total_bw of R %lld, %lld expected%s\n",
+				       i, tb, base + bw_w + bw_t,
+				       tb == base + bw_w ? ": T is missing" : "");
+			ksft_print_msg("round %d: timeout %lldus into a write of %lldus\n",
+				       i, (long long)(rs->w_ret - w0) / 1000, (long long)d / 1000);
+			goto out;
+		}
+		/* Past the 0-lag time of T: R counts W only. */
+		if (wait_for_step(1000, 5 * NSEC_PER_MSEC, total_bw_of(cpu[0]) == base + bw_w)) {
+			ksft_print_msg("round %d: past the 0-lag time of T, total_bw of R %lld, %lld expected\n",
+				       i, total_bw_of(cpu[0]), base + bw_w);
+			goto out;
+		}
+		checked++;
+	}
+	ksft_print_msg("%d of %d rounds checked\n", checked, i - 1);
+	if (!checked) {
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	set_flag(&rs->go, -1);
+	set_flag(&rs->w_go, -1);
+	reap(proc);
+	reap(filler);
+	munmap(rs, sizeof(*rs));
+out_cg:
+	remove_partition(cg_q);
+	remove_partition(cg_r);
+	return ret;
+}
+
 /* The tables of the cases, and main() */
 
 enum where {
@@ -13473,6 +13884,7 @@ static const struct p_case {
 	{ "params_swap_overload", params_swap_overload, FROM_OUTSIDE },
 	{ "random_mix", random_mix, FROM_OUTSIDE },
 	{ "move_normalized", move_normalized, FROM_OUTSIDE },
+	{ "pi_deboost_during_rebuild", pi_deboost_during_rebuild, FROM_OUTSIDE },
 };
 
 #define N_P_CASES	((int)ARRAY_SIZE(p_cases))
-- 
2.47.3

