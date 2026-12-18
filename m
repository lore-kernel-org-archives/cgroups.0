Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608909;
	b=oN6DhnVKEZaltHJlvqOMiItYB0c96fig7aTa/v/w3Zw2oPNmA/d+Cy1XkRgji2KTsoIB
	 ocVQd7Jt/BDZDyolbxOnzHgIHeHb+qBsX5sjPEGgbFF9yY7iJbc+2sWDUMLxl1bO6cgkf
	 kECDRH4b0ctuJgR+P3Nj+/bRDPUpZ56pgih3MKGAGvxBD0GD7M5yIwjQKo5hIl79JPgr4
	 K92kttoRmSyZ/c9oXiy93lvkMp0jk06cuaG6ZSrwfanqMXWeSRDddWtuD0MHU/h0IAp+b
	 ZXBhJe2IcXuORYkIfqSVwwSeJjoyN9REehkpNpUvrEZfkbmgnYsCIJ0O2MF35D1Zu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WvsndaMDQjniLvV9hoT4t1OdBrgfgK6yZydjbr73B8=;
	b=KkZfEwg7cmySVHgiFM3xoYnLYYKHdPRQj5q4ZkSIpm58hixBYHqX821uaBaFh5Utn8hR
	 zFXOJUxHAWc6ElHuxTK/BnwtveRxcEmH2eyPjg3rS7evtFRE8iprwEmz8gkyb4g1WRQ4a
	 cbIFq+0VUQhKvm4GQLvadAQyMmRjQERnAJgCBUXRq5mt05VRSuN6RIcalm0nPD6lVY3Vc
	 XKMmK8pf8fcgXIAbo3Oq5P5fiCsbscS18yqmphNLrCzwWo6p6OBrK60MVjqFd/kEIgtx2
	 zK5RmZ02r6rdQJkJUb4GIowANlN7VZIgskjhB9U4Uy4hfBR/0ciqlcu+u9el2xSeu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=surTIie6;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDC7606A6AA;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDC7606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=surTIie6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608902;
	bh=4WvsndaMDQjniLvV9hoT4t1OdBrgfgK6yZydjbr73B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=surTIie6hmlBymHMpBWJDGRwkS7NJr9Jay3uaFDsBxx4foOI2ZhK7Tw/5hvJsbTXr
	 aXMBekZfxWuD04KHUSTjBltrRvG3KDmnRvSe5VUUQBxFrM+Gfuncm9RpNSibTXoQ0M
	 B1PJon64zgsKPfml0LC+6bdKIqYWtH84bEz1cRd5MMQXMAr7bDXsRY8PP2zGwKCq3s
	 ENt1+gjMN0kqtHdR9XMC9Sai4l6UpTPSDksI8SH9cUbXZqbUHYAN/2Ik6AMGsQ2+Hj
	 x5dRJlukcYCLym1E0vnMqYC3//AM7lXraaxLK7RS3CdSEp0WKKR+F010esh5EKQ4HD
	 5LgD7JwmlPgFQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9y4pYNzh8G;
	Fri, 18 Dec 2026 10:48:22 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: tglx@kernel.org,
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
	brauner@kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v1 17/17] selftests/sched: Test that an offline CPU stays out of cpudl
Date: Fri, 18 Dec 2026 10:48:18 -0500
Message-ID: <9ff2acca6a37e252035ccd8421e0439745fbe821.1797608828.git.mathieu.desnoyers@efficios.com>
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

From: Juri Lelli <juri.lelli@redhat.com>

A CPU keeps running tasks after its runqueue goes offline in
sched_cpu_deactivate(), and before it comes back online in
sched_cpu_activate(): cpuhp/N, ksoftirqd, per-CPU kworkers. If its fair
server is queued then, inc_dl_deadline() and dec_dl_deadline() write
the CPU into the cpupri and cpudl of def_root_domain, where the runqueue
is attached. When the CPU goes back to the housekeeping root domain,
rq_attach_root() does not clean def_root_domain, as the CPU was never
online there, and the entries stay.

The fair server is a deferred server: it is only queued once the fair
tasks of its CPU were starved up to its zero-laxity time. So starve
them with a SCHED_RR spinner before the offline, at priority 1: the
offline waits for an RCU grace period, which on PREEMPT_RT needs the
rcuc kthread of the CPU, SCHED_FIFO 1 by default, and a spinner of
higher priority would hang it. The dequeue in sched_cpu_dying() and the
enqueue when the CPU comes back then leave CPUPRI_HIGHER in that cpupri,
which RT placement skips, and an entry in that cpudl, with the server's
deadline.

Add hotplug_dl_isolated to the hotplug cases of deadline_bw_test. A
deadline task allowed on an isolated CPU and on hp_cpu is woken up on
the isolated CPU while a deadline task with an earlier deadline runs
there. It must not be sent to hp_cpu, which is in another root domain.
With the stale entry in the cpudl of def_root_domain, find_later_rq()
picks hp_cpu until the server's deadline passes. The case checks once
before any hotplug, then after each of 3 rounds of starvation, offline
and online of hp_cpu.

In a guest of 8 CPUs booted with isolcpus=domain,2, the case failed on
tip sched/core in the first round, in each of 2 runs: "round 0: the
deadline task of CPU 2 woke on CPU 7".

The case needs isolcpus=domain, so that a task can be allowed on both
an isolated CPU and hp_cpu, and is skipped otherwise.

Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 241 +++++++++++++++++-
 1 file changed, 240 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index ffdd8918f1b0..d1fa05e34c22 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -25,7 +25,8 @@
  * The CPUs that isolcpus="domain" isolates are in the default root
  * domain: the root domain of the isolated CPUs. The other CPUs are the
  * housekeeping CPUs, in the housekeeping root domain. The test leaves the
- * isolated CPUs out, and keeps its tasks off them.
+ * isolated CPUs out, and keeps its tasks off them, except for the deadline
+ * tasks of hotplug_dl_isolated(), which needs one.
  *
  * The cases of p_cases[] run with P, a partition root of the last
  * housekeeping CPU. P is made anew for each case. Making it rebuilds the
@@ -5417,6 +5418,243 @@ static int hotplug_server(void)
 	return KSFT_PASS;
 }
 
+static int read_online(int **cpus, int iso);
+
+/* The shared state of the hotplug cases below, after that of the others */
+#define HP_STATE	(mv_state + 32)
+
+static int dl_iso;	/* the isolated CPU of hotplug_dl_isolated() */
+static sem_t dl_wake;
+
+/* Make the calling thread SCHED_RR at @prio, on @cpu only. */
+static int rr_on(int cpu, int prio)
+{
+	struct sched_param sp = { .sched_priority = prio };
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(cpu, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) ||
+	    sched_setscheduler(0, SCHED_RR, &sp))
+		return -errno;
+	return 0;
+}
+
+/* Spin on hp_cpu as a fair task, until the process is killed. */
+static void *fair_spinner(void *arg)
+{
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(hp_cpu, &set);
+	if (sched_setaffinity(0, sizeof(set), &set))
+		return NULL;
+	while (1)
+		;
+	return NULL;
+}
+
+/*
+ * Starve the fair tasks of hp_cpu with a SCHED_RR spinner for longer
+ * than the zero-laxity time of its fair server, so that the server is
+ * queued, then take hp_cpu offline and back online. Return 0, or -1.
+ *
+ * The spinner still runs during the offline, which waits for an RCU
+ * grace period first. On PREEMPT_RT that needs the rcuc kthread of
+ * hp_cpu, SCHED_FIFO 1 by default: a SCHED_RR spinner at 1 lets it run
+ * at the end of each time slice, where a higher priority would hang.
+ */
+static int hotplug_starved(void)
+{
+	atomic_int *st = HP_STATE;
+	int err = -1;
+	pid_t pid;
+
+	st[6] = 0;
+	pid = fork_child("the spinners of the CPU to take offline");
+	if (!pid) {
+		pthread_t t;
+
+		if (pthread_create(&t, NULL, fair_spinner, NULL) ||
+		    rr_on(hp_cpu, 1)) {
+			st[6] = -1;
+			_exit(KSFT_FAIL);
+		}
+		st[6] = 1;
+		while (1)
+			;
+	}
+	if (pid < 0)
+		return -1;
+	if (wait_for(1000, st[6] != 0) || st[6] < 0) {
+		ksft_print_msg("no SCHED_RR spinner on CPU %d\n", hp_cpu);
+	} else {
+		sleep_ns(1200 * NSEC_PER_MSEC);
+		err = cpu_online(hp_cpu, 0);
+		if (err)
+			ksft_print_msg("offline of CPU %d refused: %s\n", hp_cpu,
+				       strerror(-err));
+	}
+	reap(pid);
+	if (!err) {
+		err = cpu_online(hp_cpu, 1);
+		if (err)
+			ksft_print_msg("CPU %d cannot come back online: %s\n", hp_cpu,
+				       strerror(-err));
+	}
+	return err ? -1 : 0;
+}
+
+/* Keep dl_iso busy, as a deadline task of 60ms every 100ms, until told. */
+static void *dl_hog(void *arg)
+{
+	atomic_int *st = HP_STATE;
+	uint64_t end = now_ns() + 300 * NSEC_PER_MSEC;
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(dl_iso, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) ||
+	    set_deadline(0, 60 * NSEC_PER_MSEC, PERIOD)) {
+		st[3] = -1;
+		return NULL;
+	}
+	st[3] = 1;
+	while (!st[4] && now_ns() < end)
+		;
+	return NULL;
+}
+
+/*
+ * Become a deadline task of 10ms every 200ms on dl_iso, allow hp_cpu too,
+ * and sleep. Once woken up, tell on which CPU it runs.
+ */
+static void *dl_wakee(void *arg)
+{
+	atomic_int *st = HP_STATE;
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(dl_iso, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) ||
+	    set_deadline(0, 10 * NSEC_PER_MSEC, 2 * PERIOD)) {
+		st[0] = -2;	/* not allowed there: no test */
+		return NULL;
+	}
+	spin_ns(NSEC_PER_MSEC);
+	CPU_SET(hp_cpu, &set);
+	if (sched_setaffinity(0, sizeof(set), &set)) {
+		st[0] = -2;
+		return NULL;
+	}
+	st[2] = gettid_();
+	st[0] = 1;
+	sem_wait_sig(&dl_wake);
+	st[5] = sched_getcpu();
+	st[0] = 2;
+	return NULL;
+}
+
+/*
+ * Run dl_wakee() and dl_hog() in a child, and wake dl_wakee() up while
+ * dl_hog(), with an earlier deadline, runs on dl_iso. Return the CPU
+ * dl_wakee() woke up on, -2 if it cannot be a deadline task there, or -1.
+ */
+static int dl_wake_cpu(void)
+{
+	atomic_int *st = HP_STATE;
+	int cpu = -1;
+	pid_t pid;
+
+	st[0] = st[3] = st[4] = 0;
+	st[5] = -1;
+	pid = fork_child("a deadline task of an isolated CPU");
+	if (!pid) {
+		pthread_t w, h;
+
+		if (sem_init(&dl_wake, 0, 0) ||
+		    pthread_create(&w, NULL, dl_wakee, NULL))
+			_exit(KSFT_FAIL);
+		if (wait_for(5000, st[0] != 0) || st[0] < 0)
+			_exit(KSFT_FAIL);
+		if (wait_for(1000, proc_state_of(st[2]) == 'S') ||
+		    pthread_create(&h, NULL, dl_hog, NULL) ||
+		    wait_for(1000, st[3] != 0) || st[3] < 0) {
+			st[0] = -1;
+			_exit(KSFT_FAIL);
+		}
+		sem_post(&dl_wake);
+		wait_for(200, st[0] == 2);
+		st[4] = 1;
+		join(h);
+		join(w);
+		_exit(KSFT_PASS);
+	}
+	if (pid < 0)
+		return -1;
+	if (!wait_for(2000, st[0] == 2 || st[0] < 0))
+		cpu = st[0] == 2 ? st[5] : st[0] == -2 ? -2 : -1;
+	reap(pid);
+	return cpu;
+}
+
+/*
+ * A CPU runs tasks for a while after its runqueue goes offline, and
+ * before it comes back online: cpuhp/N, ksoftirqd, per-CPU kworkers. If
+ * its fair server is queued then, inc_dl_deadline() and dec_dl_deadline()
+ * must not write the CPU into the cpupri and cpudl of def_root_domain,
+ * where the runqueue is attached. Once the CPU is back in the housekeeping
+ * root domain, nothing takes such entries out.
+ *
+ * Starve the fair tasks of hp_cpu before its offline, so that the server
+ * is queued. Then check the cpudl of def_root_domain with a deadline task
+ * allowed on an isolated CPU and on hp_cpu. Woken up on the isolated CPU,
+ * which runs a deadline task with an earlier deadline, it must not be
+ * sent to hp_cpu, in another root domain. With a stale entry of hp_cpu in
+ * that cpudl, find_later_rq() picks hp_cpu, until the deadline of the
+ * entry, a server period after the CPU came back.
+ *
+ * Needs isolcpus=domain, for a task allowed on both CPUs.
+ */
+static int hotplug_dl_isolated(void)
+{
+	int *iso = NULL, niso, round, cpu;
+
+	if (ext_switched_all()) {
+		ksft_print_msg("a hotplug can end the sched_ext scheduler\n");
+		return KSFT_SKIP;
+	}
+	niso = read_online(&iso, 1);
+	if (niso <= 0) {
+		ksft_print_msg("needs a CPU isolated by isolcpus=domain\n");
+		free(iso);
+		return KSFT_SKIP;
+	}
+	dl_iso = iso[0];
+	free(iso);
+	cpu = dl_wake_cpu();
+	if (cpu == -2) {
+		ksft_print_msg("no deadline task on isolated CPU %d\n", dl_iso);
+		return KSFT_SKIP;
+	}
+	if (cpu != dl_iso) {
+		ksft_print_msg("before any hotplug, the deadline task of CPU %d woke on CPU %d\n",
+			       dl_iso, cpu);
+		return cpu < 0 ? KSFT_FAIL : KSFT_SKIP;
+	}
+	for (round = 0; round < 3; round++) {
+		if (hotplug_starved())
+			return KSFT_FAIL;
+		cpu = dl_wake_cpu();
+		if (cpu != dl_iso) {
+			ksft_print_msg("round %d: the deadline task of CPU %d woke on CPU %d\n",
+				       round, dl_iso, cpu);
+			return KSFT_FAIL;
+		}
+	}
+	return KSFT_PASS;
+}
+
 /* Return whether @cpu is in @list, a CPU list as sysfs prints it. */
 static int in_cpu_list(const char *list, int cpu)
 {
@@ -5542,6 +5780,7 @@ static const struct hp_case {
 } hp_cases[] = {
 	{ "hotplug_refused", hotplug_refused },
 	{ "hotplug_server", hotplug_server },
+	{ "hotplug_dl_isolated", hotplug_dl_isolated },
 };
 
 #define N_HP_CASES	((int)ARRAY_SIZE(hp_cases))
-- 
2.47.3

