Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259519;
	b=YSEeVN5D+3DSEBQAluT3FdmkAYkJvj+9TibBpVWemE5GGQYnciMKGqsZRyGPlDMiyFPq
	 S2Y+7+kNDCyJf4yqjMo+oXayxqgK/+LyMevgBXPZgxBrDVA/g0foP2Ya1F00j5MNcUMZU
	 ZmMz9RgBUrZAfTeqxbskeDOtq1sTR/MN3vbFRk91pDhqbiYCvFvQESKmmY/4nWHkEqWs/
	 jPsfKXG0rYB26NuBQ+D8D7nNkifYCl+rNajv1lVhoC+VZ9MdSYn7XXn/6NwXbsahUVk2d
	 BryXpyCk30xNMZlbTqyupiln6z4lk1jnwkbAq2IqVhj+vKHKB4HAYBgL8ZPySrmkyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259519;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D334AzW0tTmzNbcV8ZpG5GoIf0yWDyOm0dGN1oysTw8=;
	b=QTIlzWYIP4IWXFrdSn+bOkSKA0c8HGCEOegf6ZSPXDRTPzkXwZ3GxZHQv5ZA5qi+fMvt
	 S7y1LHMTMv0XL8z24FqTihCapvjYAW1z1jtiMXSfbNksyBjJql4m+R+tb45FNL/KCoheP
	 yNAfkxYm9KX2Y6t4SgZXpL73HZH8zU4sFLpzy28LbPrrRRZNWIlL09CqJX/ocw6quajai
	 1B/8J0zDVVs0moSlrr96QIsuPYQbMw4gvbjApgi365JmuCe/83rymio9BMap2MzQmrmeB
	 bJ28A4Zi5GSfpSkm4OyyJRApI0DLfzXfJAO/dsaWFP4XqF8CgfOIadHOWOjGKU8lEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PAnqPTUP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81F0606BB8A;
	Mon, 14 Dec 2026 14:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81F0606BB8A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PAnqPTUP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259514;
	bh=D334AzW0tTmzNbcV8ZpG5GoIf0yWDyOm0dGN1oysTw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PAnqPTUPjJ9EYsyxxaqrzX5avz+wxMnTSiEKIvMVr09S+ziLSkOrXb+y+Ezyb2TIC
	 Mh/hB52YQJS0TXpXyuXJOhHOUSVxXTBusNrt9/JeJ+LAz6zJi111zGCHTfTiSwFWRs
	 BUYzEtUkEi+F8EHFffewjTOg7Gv7N256wb7/uscFghB7zWuWi/bWlv8ba0DXOHI1bU
	 eJ6CfBxKP3ScF3zaav0/yf+4hPEMgegzXFb1E77SVjDwx0u/7HNLnUrtkuyi+5rEmH
	 f8NlyhTIIBPAOef4KfuEYdTef3EyThDm+hGixbgynaEeolgCIgJS9Fc0kSpV5v2hyU
	 8DfaOibJjbemg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yy42zRzgF6;
	Mon, 14 Dec 2026 09:45:14 -0500 (EST)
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
Subject: [PATCH v16 20/58] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Mon, 14 Dec 2026 09:44:31 -0500
Message-ID: <aaa2f53b002e852a74bb4c00d009379f11b3f35b.1797258820.git.mathieu.desnoyers@efficios.com>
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

Add eight cases to deadline_bw_test. Seven of them test the fixes of
the root domains' accounting earlier in this series. Each runs a
scenario, then checks the bandwidth that a root domain counts. The
comment above each case gives its scenario.
hotplug_sleeper_switched and hotplug_no_admission_pinned follow
reproducers of Juri Lelli's sched-deadline-tests.

The cases ran on an earlier version of this series, on its base and
stopped at each fix. The guests ran with and without CONFIG_CPUSETS.
Each case below fails on the base in every guest of the configuration
named. It passes from the fix named on.

With CONFIG_CPUSETS, these fail until "sched/deadline: Keep departing
bandwidth across a root domain rebuild":
- hotplug_departed
- hotplug_no_admission_pinned
- death_zombie_hotplug
- pi_departed_moved
- pi_departed_setattr

Without CONFIG_CPUSETS, these fail until "sched/deadline: Rebuild the
root domains' accounting from the task list":
- hotplug_sleepers
- hotplug_departed

On that base, hotplug_sleepers also leaves a root domain that admits
no deadline task and refuses every CPU offline. So
hotplug_no_admission_pinned and hotplug_sleeper_switched skip there.
They run from the same fix on.

In both configurations, hotplug_sleeper_switched fails until
"sched/deadline: Record the root domain holding a task's bandwidth".
In guests booted with isolcpus=domain,0,1, hotplug_sleepers and
hotplug_no_admission_pinned also need that fix.

affinity_vs_setattr races sched_setaffinity() against sched_setattr()
on a sleeping task. A deadline task must be allowed on every CPU of
its root domain. So at most one of the two calls may succeed.
"sched/deadline: Admit a sleeping task in the root domain it runs in"
changes the root domain that both calls test. The case checks that
the rule still holds after it. It passes on tip sched/core with
CONFIG_CPUSETS. It was not run without. It runs first, so that the
failures of other cases do not change its result.

On that version, with the fixes up to this patch, every case passes
where it does not skip. With the whole of v15, they pass too.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Link: https://github.com/jlelli/sched-deadline-tests
---
 .../sched/deadline/deadline_bw_test.c         | 821 +++++++++++++++++-
 1 file changed, 814 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 3463364e9b46..e73c54c7f981 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -27,13 +27,19 @@
  * housekeeping CPUs, in the housekeeping root domain. The test leaves the
  * isolated CPUs out, and keeps its tasks off them.
  *
- * The cases of p_cases[] run with P, a partition root of the last
+ * affinity_vs_setattr runs first. A case that fails can leave bandwidth
+ * counted. Its root domain may then admit no deadline task.
+ * affinity_vs_setattr needs no cpuset and takes no CPU offline.
+ *
+ * The cases of p_cases[] run next, with P, a partition root of the last
  * housekeeping CPU. P is made anew for each case. Making it rebuilds the
  * accounting, which clears what an earlier case left.
  *
- * The cases of hp_cases[] run after them, without P. They take CPUs
- * offline. The test skips them if no CPU can go offline, or while a
- * sched_ext scheduler is loaded.
+ * The cases of hp_cases[] run after them, without P. These are the
+ * hotplug cases. The test skips them if no CPU can go offline, or while
+ * a sched_ext scheduler is loaded.
+ * death_zombie_hotplug takes CPUs offline too, but it is in p_cases[]: it
+ * needs the cpuset setup of those cases. It skips under sched_ext too.
  *
  * The server cases change the fair server of a CPU through debugfs, and
  * the test then puts it back.
@@ -4564,7 +4570,13 @@ static int params_waking(void)
 	return ret;
 }
 
-/* CPU hotplug, from the main process, with no P */
+/*
+ * CPU hotplug. The cases of hp_cases[] run from the main process, with
+ * no P. death_zombie_hotplug is in p_cases[]: it needs the cpuset setup
+ * of those cases. pi_departed_moved and pi_departed_setattr are in
+ * p_cases[] too, and take no CPU offline. They share ZOMBIE_RUNTIME and
+ * ZOMBIE_PERIOD with death_zombie_hotplug.
+ */
 
 static int hp_cpu = -1;
 
@@ -4594,6 +4606,234 @@ static void cpu_up(int cpu)
 		ksft_print_msg("CPU %d cannot come back online: %s\n", cpu, strerror(-err));
 }
 
+/*
+ * Four deadline tasks of 30% sleep. Take hp_cpu offline and back. Once
+ * the sleepers are gone, the housekeeping root domain must admit what it
+ * did before. Skip unless 22 probe tasks fit: the sleepers take the room
+ * of 12, and the offline CPU that of about 10.
+ */
+static int hotplug_sleepers(void)
+{
+	int base = probe(NULL), after, i, ret = KSFT_PASS;
+	pid_t pid[4];
+
+	if (base < 0)
+		return KSFT_FAIL;
+	if (base < 22) {
+		ksft_print_msg("needs room for 22 probe tasks\n");
+		return KSFT_SKIP;
+	}
+	for (i = 0; i < 4; i++) {
+		mv_state[0] = 0;
+		pid[i] = mover(MV_ASLEEP, 30 * NSEC_PER_MSEC);
+		if (pid[i] < 0 || child_up("a deadline sleeper", 0)) {
+			while (i >= 0)
+				reap(pid[i--]);
+			return KSFT_FAIL;
+		}
+	}
+	if (cpu_online(hp_cpu, 0) || cpu_online(hp_cpu, 1)) {
+		ksft_print_msg("offline and online of CPU %d with deadline sleepers failed\n",
+			       hp_cpu);
+		ret = KSFT_FAIL;
+		cpu_up(hp_cpu);
+	}
+	for (i = 0; i < 4; i++)
+		reap(pid[i]);
+	sleep_ns(3 * PERIOD);
+	after = probe(NULL);
+	if (ret == KSFT_PASS && after != base) {
+		ksft_print_msg("hotplug with sleepers: %d probe tasks admitted before, %d after\n",
+			       base, after);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
+/*
+ * Fork a task that runs on @cpu, then restores its affinity, becomes a
+ * deadline task of 30% and sleeps. A deadline task cannot have an
+ * affinity of one CPU, so the task goes to @cpu first. It sets
+ * mv_state[0] as mover() does. Return its pid, or -1.
+ */
+static pid_t sleeper_on(int cpu)
+{
+	pid_t pid = fork_child("a deadline sleeper");
+
+	if (!pid) {
+		cpu_set_t all, one;
+
+		CPU_ZERO(&one);
+		CPU_SET(cpu, &one);
+		if (sched_getaffinity(0, sizeof(all), &all) ||
+		    sched_setaffinity(0, sizeof(one), &one)) {
+			mv_state[0] = -1;
+			_exit(1);
+		}
+		spin_ns(NSEC_PER_MSEC);
+		if (sched_setaffinity(0, sizeof(all), &all) ||
+		    set_deadline(0, 30 * NSEC_PER_MSEC, PERIOD)) {
+			mv_state[0] = -1;
+			_exit(1);
+		}
+		mv_state[0] = 1;
+		for (;;)
+			pause();
+	}
+	return pid;
+}
+
+/*
+ * A deadline task of 30% sleeps on hp_cpu. Take hp_cpu offline, then
+ * switch the task to SCHED_OTHER. hp_cpu has left the housekeeping root
+ * domain by then, but that root domain still counts the task. The switch
+ * must release the bandwidth there.
+ *
+ * Check this with hp_cpu still offline: bringing it back rebuilds the
+ * accounting, which would hide a bandwidth left behind. The reference is
+ * what the housekeeping root domain admits with hp_cpu offline and no
+ * task. Once the CPU is back and the task is gone, that root domain must
+ * also admit what it did at first.
+ */
+static int hotplug_sleeper_switched(void)
+{
+	int base = probe(NULL), base_off, after, cpu, ret = KSFT_PASS;
+	pid_t pid;
+
+	if (cpu_online(hp_cpu, 0)) {
+		ksft_print_msg("CPU %d cannot go offline\n", hp_cpu);
+		cpu_up(hp_cpu);
+		return KSFT_SKIP;
+	}
+	base_off = probe(NULL);
+	cpu_up(hp_cpu);
+	if (base < 0 || base_off < 0)
+		return KSFT_FAIL;
+	/* The sleeper of 30% must fit with hp_cpu offline. */
+	if (base_off < 3) {
+		ksft_print_msg("needs room for 3 probe tasks with CPU %d offline\n", hp_cpu);
+		return KSFT_SKIP;
+	}
+	mv_state[0] = 0;
+	pid = sleeper_on(hp_cpu);
+	if (pid < 0 || child_up("a deadline sleeper", 0)) {
+		reap(pid);
+		/* Past the 0-lag time of the sleeper, for the next case. */
+		sleep_ns(3 * PERIOD);
+		return KSFT_FAIL;
+	}
+	sleep_ns(PERIOD);
+	cpu = task_cpu_of(pid);
+	if (cpu != hp_cpu) {
+		ksft_print_msg("the sleeper is on CPU %d, not on CPU %d\n", cpu, hp_cpu);
+		reap(pid);
+		sleep_ns(3 * PERIOD);
+		return KSFT_SKIP;
+	}
+	if (cpu_online(hp_cpu, 0)) {
+		ksft_print_msg("CPU %d cannot go offline under a deadline sleeper\n", hp_cpu);
+		ret = KSFT_FAIL;
+	} else if (set_other(pid)) {
+		ksft_print_msg("the sleeper cannot leave SCHED_DEADLINE\n");
+		ret = KSFT_FAIL;
+	} else {
+		sleep_ns(3 * PERIOD);
+		after = probe(NULL);
+		if (after != base_off) {
+			ksft_print_msg("a sleeper switched out, its CPU still offline: %d probe tasks admitted, %d expected\n",
+				       after, base_off);
+			ret = KSFT_FAIL;
+		}
+	}
+	cpu_up(hp_cpu);
+	reap(pid);
+	sleep_ns(3 * PERIOD);
+	after = probe(NULL);
+	if (ret == KSFT_PASS && after != base) {
+		ksft_print_msg("a sleeper switched out on an offline CPU: %d probe tasks admitted before, %d after\n",
+			       base, after);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
+/*
+ * Without admission control (sched_rt_runtime_us = -1), a deadline task
+ * can have an affinity of one CPU. Turn admission control off. A task
+ * pins itself to hp_cpu, becomes a deadline task of 50% and spins. Take
+ * hp_cpu offline: the mask of the task then holds no active CPU. The task
+ * must go on running on another CPU. Then bring the CPU back, kill the
+ * task and turn admission control on again. The housekeeping root domain
+ * must then admit what it did before.
+ */
+static int hotplug_no_admission_pinned(void)
+{
+	int base = probe(NULL), after, ret = KSFT_PASS, last;
+	char saved[64];
+	pid_t pid;
+
+	if (base < 0)
+		return KSFT_FAIL;
+	if (read_file("/proc/sys/kernel/sched_rt_runtime_us", saved, sizeof(saved)) ||
+	    write_file("/proc/sys/kernel", "sched_rt_runtime_us", "-1")) {
+		ksft_print_msg("admission control cannot be turned off\n");
+		return KSFT_SKIP;
+	}
+	mv_state[0] = 0;
+	mv_state[1] = 0;
+	pid = fork_child("a pinned deadline task");
+	if (!pid) {
+		cpu_set_t one;
+
+		CPU_ZERO(&one);
+		CPU_SET(hp_cpu, &one);
+		if (sched_setaffinity(0, sizeof(one), &one) ||
+		    set_deadline(0, 50 * NSEC_PER_MSEC, PERIOD)) {
+			mv_state[0] = -1;
+			_exit(1);
+		}
+		mv_state[0] = 1;
+		for (;;)
+			mv_state[1]++;
+	}
+	if (pid < 0 || child_up("a pinned deadline task", 0)) {
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	sleep_ns(PERIOD);
+	if (cpu_online(hp_cpu, 0)) {
+		ksft_print_msg("CPU %d cannot go offline under a pinned deadline task\n", hp_cpu);
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	last = mv_state[1];
+	sleep_ns(3 * PERIOD);
+	if (mv_state[1] == last) {
+		ksft_print_msg("the pinned task does not run after its CPU went offline\n");
+		ret = KSFT_FAIL;
+	}
+out:
+	cpu_up(hp_cpu);
+	reap(pid);
+	/*
+	 * The killed task keeps its bandwidth until its 0-lag time. Until
+	 * then, the write can fail with EBUSY. Retry for up to 1s.
+	 */
+	if (wait_for_step(1000, PERIOD,
+			  !write_file("/proc/sys/kernel", "sched_rt_runtime_us", saved))) {
+		ksft_print_msg("admission control cannot be turned on again\n");
+		return KSFT_FAIL;
+	}
+	sleep_ns(3 * PERIOD);
+	after = probe(NULL);
+	if (ret == KSFT_PASS && after != base) {
+		ksft_print_msg("a pinned task without admission control: %d probe tasks admitted before, %d after\n",
+			       base, after);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
 /*
  * Deadline sleepers take most of the free bandwidth. Taking hp_cpu
  * offline must then fail with EBUSY. Once the sleepers are gone, the
@@ -4648,6 +4888,418 @@ static int hotplug_refused(void)
 	return ret;
 }
 
+/*
+ * A deadline task of 40% spins. The case switches it to SCHED_OTHER before
+ * its 0-lag time. Then the case takes offline the CPU that the task is on,
+ * also before that time. Past the 0-lag time, with the CPU still offline,
+ * the housekeeping root domain must admit what it admits with that CPU
+ * offline and no task. Once the CPU is back and the task is gone, it must admit
+ * what it did at the start.
+ */
+static int hotplug_departed(void)
+{
+	int base = probe(NULL), base_off, after, gone_off = -1, cpu, ret = KSFT_PASS;
+	pid_t pid;
+
+	/*
+	 * Take the reference with hp_cpu offline and no task of ours. The
+	 * task may run on another CPU, and the case then takes that CPU
+	 * offline instead. With CPUs of different capacity, that CPU offline
+	 * leaves a different room. The case then takes the reference again at
+	 * the end, with that CPU offline and the task gone.
+	 */
+	if (cpu_online(hp_cpu, 0)) {
+		ksft_print_msg("offline of CPU %d refused\n", hp_cpu);
+		return KSFT_FAIL;
+	}
+	base_off = probe(NULL);
+	cpu_up(hp_cpu);
+	if (base < 0 || base_off < 0)
+		return KSFT_FAIL;
+	/* The task of 40% must fit with a CPU offline. */
+	if (base_off < 4) {
+		ksft_print_msg("needs room for 4 probe tasks with a CPU offline\n");
+		return KSFT_SKIP;
+	}
+	mv_state[0] = 0;
+	mv_state[1] = 0;
+	pid = mover(MV_THROTTLED, 40 * NSEC_PER_MSEC);
+	if (pid < 0 || child_up("a departing deadline task", 0)) {
+		reap(pid);
+		return KSFT_FAIL;
+	}
+	sleep_ns(PERIOD / 2);
+	/* Not asleep: its bandwidth stays until its 0-lag time. */
+	if (set_other(pid))
+		ret = KSFT_FAIL;
+	cpu = task_cpu_of(pid);
+	if (cpu < 0 || !cpu_hotpluggable(cpu)) {
+		cpu_set_t set;
+
+		/* Out of the class now, the task can be pinned to hp_cpu. */
+		cpu = hp_cpu;
+		CPU_ZERO(&set);
+		CPU_SET(cpu, &set);
+		if (sched_setaffinity(pid, sizeof(set), &set))
+			ret = KSFT_FAIL;
+	}
+	if (ret == KSFT_PASS && cpu_online(cpu, 0)) {
+		ksft_print_msg("offline of CPU %d refused\n", cpu);
+		ret = KSFT_FAIL;
+	}
+	sleep_ns(3 * PERIOD);	/* past its 0-lag time, the CPU still offline */
+	/*
+	 * Probe before the CPU comes back. Bringing it back rebuilds the
+	 * accounting, which would hide an error.
+	 */
+	if (ret == KSFT_PASS)
+		gone_off = probe(NULL);
+	cpu_up(cpu);
+	reap(pid);
+	sleep_ns(3 * PERIOD);
+	if (ret == KSFT_PASS && cpu != hp_cpu) {
+		if (cpu_online(cpu, 0)) {
+			ksft_print_msg("offline of CPU %d refused\n", cpu);
+			ret = KSFT_FAIL;
+		} else {
+			base_off = probe(NULL);
+			cpu_up(cpu);
+		}
+	}
+	if (ret == KSFT_PASS && (base_off < 0 || gone_off != base_off)) {
+		ksft_print_msg("departed, CPU %d offline: %d admitted, %d expected\n",
+			       cpu, gone_off, base_off);
+		ret = KSFT_FAIL;
+	}
+	after = probe(NULL);
+	if (ret == KSFT_PASS && after != base) {
+		ksft_print_msg("departed, CPU back online: %d admitted before, %d after\n",
+			       base, after);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
+#define ZOMBIE_RUNTIME	(200 * NSEC_PER_MSEC)
+#define ZOMBIE_PERIOD	(2 * NSEC_PER_SEC)
+
+/*
+ * Q is a partition root of two CPUs. For each task, the kernel records in
+ * dl_bw_cpu a CPU of the root domain that counts its bandwidth. The steps:
+ * 1. A task enters Q and becomes a deadline task of 200ms every 2s.
+ * 2. It runs 190ms and exits, its 0-lag time about 1.7s ahead. The case
+ *    does not reap it yet. A rebuild of the accounting still finds a
+ *    zombie in the task list.
+ * 3. total_bw of Q must count the zombie.
+ * 4. The case takes each CPU of Q offline and back, one after the other.
+ *    One of them is the CPU recorded with the bandwidth of the zombie.
+ *    At its offline, the kernel records the other CPU of Q. So Q keeps
+ *    counting the zombie.
+ * 5. Before the 0-lag time, total_bw of Q must still count the zombie,
+ *    once.
+ * 6. The case reaps the zombie. Past the 0-lag time, total_bw of Q must
+ *    be back to what it was without the task. The release at the 0-lag
+ *    time must take the bandwidth from Q.
+ *
+ * The case runs with the cases in P, from the main process: Q needs the
+ * cpuset controller. Q has two CPUs because the last CPU of a root domain
+ * that holds deadline bandwidth cannot go offline.
+ */
+static int death_zombie_hotplug(void)
+{
+	int cpu[2] = { top_cpu(3), top_cpu(2) }, i, ret = KSFT_PASS;
+	long long base, bw, held, after;
+	char cpus[32];
+	uint64_t t;
+	pid_t pid;
+
+	if (ext_loaded()) {
+		ksft_print_msg("a hotplug can end the sched_ext scheduler\n");
+		return KSFT_SKIP;
+	}
+	if (ncpus < 4 || !cpu_hotpluggable(cpu[0]) || !cpu_hotpluggable(cpu[1])) {
+		ksft_print_msg("needs 4 non-isolated CPUs, 2 hotpluggable beside P\n");
+		return KSFT_SKIP;
+	}
+	snprintf(cpus, sizeof(cpus), "%d,%d", cpu[0], cpu[1]);
+	if (make_partition_cpus(cg_q, cpus)) {
+		ksft_print_msg("no partition root Q of CPUs %s\n", cpus);
+		remove_partition(cg_q);
+		return KSFT_SKIP;
+	}
+	base = total_bw_of(cpu[0]);
+	if (base < 0) {
+		ksft_print_msg("no total_bw in /sys/kernel/debug/sched/debug\n");
+		remove_partition(cg_q);
+		return KSFT_SKIP;
+	}
+	bw = bw_of(ZOMBIE_RUNTIME, ZOMBIE_PERIOD);
+	mv_state[0] = 0;
+	pid = fork_child("a deadline task that exits");
+	if (!pid) {
+		if (enter(cg_q, getpid()) || set_deadline(0, ZOMBIE_RUNTIME, ZOMBIE_PERIOD))
+			_exit(1);
+		/* 10ms left: the 0-lag time is 100ms before the deadline. */
+		spin_ns(ZOMBIE_RUNTIME - 10 * NSEC_PER_MSEC);
+		mv_state[0] = 1;
+		_exit(0);
+	}
+	if (pid < 0 || child_up("a task of Q that exits", 0) ||
+	    wait_for(1000, proc_state_of(pid) == 'Z')) {
+		ksft_print_msg("no zombie deadline task\n");
+		reap(pid);
+		remove_partition(cg_q);
+		return KSFT_FAIL;
+	}
+	/* Its 0-lag time is about 1.7s ahead. Check total_bw within 1s. */
+	t = now_ns();
+	held = total_bw_of(cpu[0]);
+	if (held != base + bw) {
+		ksft_print_msg("total_bw of Q: %lld with the zombie, %lld expected\n",
+			       held, base + bw);
+		ret = KSFT_FAIL;
+	}
+	for (i = 0; i < 2 && ret == KSFT_PASS; i++) {
+		if (cpu_online(cpu[i], 0) || cpu_online(cpu[i], 1)) {
+			ksft_print_msg("offline and online of CPU %d failed\n", cpu[i]);
+			cpu_up(cpu[i]);
+			ret = KSFT_FAIL;
+		}
+	}
+	after = total_bw_of(cpu[0]);
+	if (ret == KSFT_PASS && now_ns() - t > NSEC_PER_SEC) {
+		ksft_print_msg("the hotplugs took over 1s: the 0-lag time may be past\n");
+		ret = KSFT_SKIP;
+	} else if (ret == KSFT_PASS && after != base + bw) {
+		ksft_print_msg("total_bw of Q after the hotplugs: %lld, %lld expected%s\n",
+			       after, base + bw,
+			       after == base ? ": the zombie dropped" :
+			       after == base + 2 * bw ? ": the zombie counted twice" : "");
+		ret = KSFT_FAIL;
+	}
+	reap(pid);
+	sleep_ns(ZOMBIE_PERIOD);		/* past its 0-lag time */
+	after = total_bw_of(cpu[0]);
+	if (ret == KSFT_PASS && after != base) {
+		ksft_print_msg("total_bw of Q past the 0-lag time: %lld, %lld expected\n",
+			       after, base);
+		ret = KSFT_FAIL;
+	}
+	remove_partition(cg_q);
+	return ret;
+}
+
+/*
+ * Fork the owner of pi_departed_moved() and pi_departed_setattr(). It
+ * takes shm_lock, becomes a deadline task and runs most of its runtime.
+ * It sets mv_state[0] to 1 and sleeps 300ms. Then it sets mv_state[1] to
+ * 1 and sleeps with the lock. Return its pid, or -1.
+ */
+static pid_t departed_owner(void)
+{
+	pid_t pid = fork_child("the owner of the lock");
+
+	if (!pid) {
+		if (pthread_mutex_lock(shm_lock) ||
+		    set_deadline(0, ZOMBIE_RUNTIME, ZOMBIE_PERIOD)) {
+			mv_state[0] = -1;
+			_exit(1);
+		}
+		/* 20ms left: the 0-lag time is 200ms before the deadline. */
+		spin_ns(ZOMBIE_RUNTIME - 20 * NSEC_PER_MSEC);
+		mv_state[0] = 1;
+		sleep_ns(300 * NSEC_PER_MSEC);
+		mv_state[1] = 1;
+		for (;;)
+			pause();
+	}
+	return pid;
+}
+
+/*
+ * The owner is a deadline task of 200ms every 2s, outside P. It holds
+ * shm_lock, runs 180ms and sleeps, its 0-lag time about 1.6s ahead. The
+ * steps:
+ * 1. The case switches the sleeping owner to SCHED_OTHER. The
+ *    housekeeping root domain keeps its bandwidth until the 0-lag time.
+ * 2. The case moves the owner into P. The 300ms sleep of the owner ends:
+ *    it runs in P, then sleeps again with the lock.
+ * 3. A deadline waiter of 5ms every 50ms, outside P, blocks on shm_lock
+ *    and boosts the owner.
+ * 4. The case kills the waiter, which ends the boost.
+ *
+ * After step 4, total_bw of the housekeeping root domain must still count
+ * the bandwidth of the owner. total_bw of P never counted it and must be
+ * unchanged: the end of the boost must not subtract it there. Past the
+ * 0-lag time, both must be what they were at the start.
+ */
+static int pi_departed_moved(void)
+{
+	int p_cpu = top_cpu(1), r_cpu = online[0], ret = KSFT_PASS;
+	long long base_p, base_r, bw, in_p, in_r;
+	pid_t owner, waiter = -1;
+
+	base_p = total_bw_of(p_cpu);
+	base_r = total_bw_of(r_cpu);
+	if (base_p < 0 || base_r < 0) {
+		ksft_print_msg("no total_bw in /sys/kernel/debug/sched/debug\n");
+		return KSFT_SKIP;
+	}
+	if (shm_lock_init())
+		return KSFT_SKIP;
+	bw = bw_of(ZOMBIE_RUNTIME, ZOMBIE_PERIOD);
+	mv_state[0] = 0;
+	mv_state[1] = 0;
+	owner = departed_owner();
+	if (owner < 0)
+		return KSFT_FAIL;
+	if (child_up("the owner of the lock", 0)) {
+		reap(owner);
+		return KSFT_FAIL;
+	}
+	/* The owner is asleep, about 1.6s before its 0-lag time. */
+	sleep_ns(20 * NSEC_PER_MSEC);
+	if (set_other(owner) || enter(cg_p, owner)) {
+		ksft_print_msg("the owner cannot leave the class and enter P\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	if (wait_state(&mv_state[1], 1) || task_cpu_of(owner) != p_cpu) {
+		ksft_print_msg("the owner did not run in P\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	waiter = lock_waiter();
+	if (waiter < 0) {
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	if (wait_state(&mv_state[2], 1)) {
+		ksft_print_msg("no waiter\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	sleep_ns(50 * NSEC_PER_MSEC);	/* blocked, boosting the owner */
+	reap(waiter);
+	waiter = -1;
+	sleep_ns(150 * NSEC_PER_MSEC);	/* the waiter is past its 0-lag time */
+	in_p = total_bw_of(p_cpu);
+	in_r = total_bw_of(r_cpu);
+	if (in_p != base_p || in_r != base_r + bw) {
+		ksft_print_msg("after the boost: total_bw of P %lld, %lld expected\n",
+			       in_p, base_p);
+		ksft_print_msg("after the boost: total_bw outside %lld, %lld expected\n",
+			       in_r, base_r + bw);
+		ret = KSFT_FAIL;
+	}
+out:
+	reap(waiter);
+	reap(owner);
+	sleep_ns(ZOMBIE_PERIOD);	/* past the owner's 0-lag time */
+	in_p = total_bw_of(p_cpu);
+	in_r = total_bw_of(r_cpu);
+	if (ret == KSFT_PASS && (in_p != base_p || in_r != base_r)) {
+		ksft_print_msg("past the 0-lag time: total_bw of P %lld, %lld expected\n",
+			       in_p, base_p);
+		ksft_print_msg("past the 0-lag time: total_bw outside %lld, %lld expected\n",
+			       in_r, base_r);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
+/*
+ * The owner is a deadline task of 200ms every 2s, outside P. It holds
+ * shm_lock, runs 180ms and sleeps, its 0-lag time about 1.6s ahead. The
+ * steps:
+ * 1. The case switches the sleeping owner to SCHED_OTHER. Its bandwidth
+ *    stays counted until the 0-lag time.
+ * 2. A deadline waiter of 5ms every 50ms blocks on shm_lock and boosts
+ *    the owner. The boost cancels the timer of the 0-lag time.
+ * 3. During the boost, the case gives the owner SCHED_DEADLINE again,
+ *    with 100ms every 2s.
+ * 4. The case kills the waiter, which ends the boost.
+ *
+ * After step 4, total_bw of the housekeeping root domain must count the
+ * new bandwidth of the owner, and not the old one. Once the owner is
+ * killed, and past its 0-lag time, it must be what it was at the start.
+ */
+static int pi_departed_setattr(void)
+{
+	int r_cpu = online[0], ret = KSFT_PASS;
+	long long base, bw_new, in_r;
+	pid_t owner, waiter = -1;
+	int err;
+
+	base = total_bw_of(r_cpu);
+	if (base < 0) {
+		ksft_print_msg("no total_bw in /sys/kernel/debug/sched/debug\n");
+		return KSFT_SKIP;
+	}
+	if (shm_lock_init())
+		return KSFT_SKIP;
+	bw_new = bw_of(ZOMBIE_RUNTIME / 2, ZOMBIE_PERIOD);
+	mv_state[0] = 0;
+	mv_state[1] = 0;
+	owner = departed_owner();
+	if (owner < 0)
+		return KSFT_FAIL;
+	if (child_up("the owner of the lock", 0)) {
+		reap(owner);
+		return KSFT_FAIL;
+	}
+	/* The owner is asleep, about 1.6s before its 0-lag time. */
+	sleep_ns(20 * NSEC_PER_MSEC);
+	if (set_other(owner)) {
+		ksft_print_msg("the owner cannot leave the class\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	waiter = lock_waiter();
+	if (waiter < 0) {
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	if (wait_state(&mv_state[2], 1)) {
+		ksft_print_msg("no waiter\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	sleep_ns(50 * NSEC_PER_MSEC);	/* blocked, boosting the owner */
+	if (prio_of(owner) != DL_TASK_PRIO) {
+		ksft_print_msg("the waiter never boosted the owner\n");
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	err = set_deadline(owner, ZOMBIE_RUNTIME / 2, ZOMBIE_PERIOD);
+	if (err) {
+		ksft_print_msg("SCHED_DEADLINE on the boosted owner: %s\n",
+			       strerror(-err));
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	reap(waiter);
+	waiter = -1;
+	sleep_ns(150 * NSEC_PER_MSEC);	/* the waiter is past its 0-lag time */
+	in_r = total_bw_of(r_cpu);
+	if (in_r != base + bw_new) {
+		ksft_print_msg("after the boost: total_bw %lld, %lld expected\n",
+			       in_r, base + bw_new);
+		ret = KSFT_FAIL;
+	}
+out:
+	reap(waiter);
+	reap(owner);
+	sleep_ns(ZOMBIE_PERIOD);	/* past the owner's 0-lag time */
+	in_r = total_bw_of(r_cpu);
+	if (ret == KSFT_PASS && in_r != base) {
+		ksft_print_msg("past the 0-lag time: total_bw %lld, %lld expected\n",
+			       in_r, base);
+		ret = KSFT_FAIL;
+	}
+	return ret;
+}
+
 /*
  * The bandwidth of a fair server must leave the root domain with its CPU
  * and come back with it, whatever its size. Probe the housekeeping root
@@ -4749,6 +5401,140 @@ static void report(const char *name, int ret)
 		ksft_test_result_fail("%s\n", name);
 }
 
+/* sched_setaffinity() against sched_setattr(), with no P */
+
+/*
+ * The state that affinity_racer() shares with the case. pid and one are
+ * its target and its mask. go and done count the rounds. stop ends the
+ * thread. ret is the result of its last call.
+ */
+static struct {
+	pid_t pid;
+	cpu_set_t one;
+	atomic_int go;
+	atomic_int done;
+	atomic_int stop;
+	int ret;
+} aff;
+
+/*
+ * Give aff.pid the affinity aff.one, once for each new value of aff.go.
+ * Return when aff.stop is set.
+ */
+static void *affinity_racer(void *arg)
+{
+	int round;
+
+	for (round = 1; ; round++) {
+		while (aff.go < round && !aff.stop)
+			;
+		if (aff.stop)
+			break;
+		aff.ret = sched_setaffinity(aff.pid, sizeof(aff.one), &aff.one) ? -errno : 0;
+		aff.done = round;
+	}
+	return arg;
+}
+
+/*
+ * Race sched_setaffinity() against sched_setattr() on a sleeping task.
+ * One thread gives the task an affinity of one CPU. Another one makes it
+ * a deadline task. A deadline task must be allowed on its whole root
+ * domain, so at most one of the two calls may succeed:
+ * - sched_setattr() fails with EPERM if the affinity came first;
+ * - sched_setaffinity() fails with EBUSY if the policy came first.
+ *
+ * Do it 1000 times. Each round starts with the task back in SCHED_OTHER
+ * with its full affinity. Once the task is gone, the free bandwidth must
+ * be what it was. The case needs no cpuset, so it runs without P.
+ */
+static int affinity_vs_setattr(void)
+{
+	const char *name = "affinity_vs_setattr";
+	int base, i, cpu, both = 0, ret = KSFT_PASS;
+	cpu_set_t all;
+	pthread_t t;
+	pid_t pid;
+
+	base = probe(NULL);
+	if (base < 0)
+		return KSFT_FAIL;
+	if (!base) {
+		ksft_print_msg("%s: no room for a deadline task\n", name);
+		return KSFT_SKIP;
+	}
+	pid = fork_child(name);
+	if (!pid) {
+		for (;;)
+			pause();
+	}
+	if (pid < 0)
+		return KSFT_FAIL;
+	/*
+	 * Wait until the task sleeps in pause(). A task that still runs
+	 * when it becomes a deadline task can overrun its 2us. Its
+	 * bandwidth then stays counted until its 0-lag time, seconds after
+	 * it is gone. The check at the end of the case would see it, and
+	 * so would the cases after it.
+	 */
+	if (wait_for(1000, proc_state_of(pid) == 'S') ||
+	    sched_getaffinity(pid, sizeof(all), &all)) {
+		reap(pid);
+		return KSFT_FAIL;
+	}
+	CPU_ZERO(&aff.one);
+	for (cpu = 0; cpu < CPU_SETSIZE; cpu++) {
+		if (CPU_ISSET(cpu, &all)) {
+			CPU_SET(cpu, &aff.one);
+			break;
+		}
+	}
+	aff.pid = pid;
+	aff.go = 0;
+	aff.done = 0;
+	aff.stop = 0;
+	if (pthread_create(&t, NULL, affinity_racer, NULL)) {
+		reap(pid);
+		return KSFT_FAIL;
+	}
+
+	for (i = 1; i <= 1000 && ret == KSFT_PASS; i++) {
+		int err;
+
+		if (set_other(pid) || sched_setaffinity(pid, sizeof(all), &all)) {
+			ksft_print_msg("%s: the task cannot be reset: %s\n", name, strerror(errno));
+			ret = KSFT_FAIL;
+			break;
+		}
+		aff.go = i;
+		err = set_deadline(pid, 2 * NSEC_PER_USEC, PERIOD);
+		while (aff.done < i)
+			;
+		if (!err && !aff.ret) {
+			both++;
+		} else if ((err && err != -EPERM) || (aff.ret && aff.ret != -EBUSY)) {
+			ksft_print_msg("%s: round %d: sched_setattr: %s, sched_setaffinity: %s\n",
+				       name, i, strerror(-err), strerror(-aff.ret));
+			ret = KSFT_FAIL;
+		}
+	}
+	aff.stop = 1;
+	join(t);
+	if (both) {
+		ksft_print_msg("%s: %d rounds of %d: a deadline task with an affinity of one CPU\n",
+			       name, both, i - 1);
+		ret = KSFT_FAIL;
+	}
+	/* A deadline task of 2us every 100ms would take seconds to exit. */
+	if (set_other(pid))
+		ksft_print_msg("%s: the task stays a deadline task\n", name);
+	reap(pid);
+	sleep_ns(3 * PERIOD);
+	if (ret == KSFT_PASS && admits(base, "after the task is gone"))
+		ret = KSFT_FAIL;
+	return ret;
+}
+
 /* The tables of the cases, and main() */
 
 enum where {
@@ -4766,6 +5552,8 @@ static const struct p_case {
 	{ "pi_other_owner_asleep", pi_other_owner_asleep, MEASURED_IN_P },
 	{ "pi_unlock_running", pi_unlock_running, MEASURED_IN_P },
 	{ "pi_chain_two_owners", pi_chain_two_owners, MEASURED_IN_P },
+	{ "pi_departed_moved", pi_departed_moved, FROM_OUTSIDE },
+	{ "pi_departed_setattr", pi_departed_setattr, FROM_OUTSIDE },
 	{ "params_asleep", params_asleep, IN_P },
 	{ "params_non_contending", params_non_contending, MEASURED_IN_P },
 	{ "params_switched_asleep", params_switched_asleep, MEASURED_IN_P },
@@ -4796,6 +5584,7 @@ static const struct p_case {
 	{ "death_pi_deadline_owner", death_pi_deadline_owner, MEASURED_IN_P },
 	{ "death_group", death_group, MEASURED_IN_P },
 	{ "death_zombie_switched", death_zombie_switched, FROM_OUTSIDE },
+	{ "death_zombie_hotplug", death_zombie_hotplug, FROM_OUTSIDE },
 	{ "yield_switched_out", yield_switched_out, IN_P },
 	{ "yield_killed", yield_killed, MEASURED_IN_P },
 	{ "overrun_caught", overrun_caught, IN_P },
@@ -4815,7 +5604,11 @@ static const struct hp_case {
 	const char *name;
 	int (*fn)(void);
 } hp_cases[] = {
+	{ "hotplug_sleepers", hotplug_sleepers },
+	{ "hotplug_sleeper_switched", hotplug_sleeper_switched },
+	{ "hotplug_no_admission_pinned", hotplug_no_admission_pinned },
 	{ "hotplug_refused", hotplug_refused },
+	{ "hotplug_departed", hotplug_departed },
 	{ "hotplug_server", hotplug_server },
 };
 
@@ -4909,13 +5702,26 @@ static int read_online(int **cpus, int iso)
 
 int main(void)
 {
-	char buf[64];
+	char buf[4096], *p;
 	cpu_set_t set;
 	int i, ext;
 
 	ksft_print_header();
 	if (geteuid())
 		ksft_exit_skip("needs root\n");
+	/*
+	 * The test uses cpu_set_t, of CPU_SETSIZE CPUs. With more possible
+	 * CPUs, sched_getaffinity() fails with EINVAL and CPU_SET() drops
+	 * the CPUs beyond. The last number of the file is the highest CPU.
+	 */
+	if (read_file("/sys/devices/system/cpu/possible", buf, sizeof(buf)) ||
+	    strlen(buf) >= sizeof(buf) - 1)
+		ksft_exit_fail_msg("the possible CPUs cannot be read\n");
+	for (p = buf + strlen(buf); p > buf && p[-1] != '-' && p[-1] != ','; p--)
+		;
+	if (atoi(p) >= CPU_SETSIZE)
+		ksft_exit_skip("CPU %d is possible: a cpu_set_t holds %d CPUs\n",
+			       atoi(p), CPU_SETSIZE);
 	/* No such file: nothing isolated. */
 	if (read_file("/sys/devices/system/cpu/isolated", isolated, sizeof(isolated)))
 		isolated[0] = 0;
@@ -4944,8 +5750,9 @@ int main(void)
 		ksft_exit_fail_msg("mmap: %s\n", strerror(errno));
 	shm_lock = (pthread_mutex_t *)((char *)mv_state + 256);
 
-	ksft_set_plan(N_P_CASES + N_HP_CASES);
+	ksft_set_plan(1 + N_P_CASES + N_HP_CASES);
 	server_init();
+	report("affinity_vs_setattr", affinity_vs_setattr());
 	run_p_cases();
 
 	/*
-- 
2.47.3

