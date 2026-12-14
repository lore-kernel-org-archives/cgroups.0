Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259526;
	b=R/mbaOelBgdrfZ9/+RVDNfUAob/vVo3U1MPly4JcwOBRWwU9Zo8vi/n6nDoqTeDK+hbj
	 vzO6R1iD/PkN/gGajq8x2wI/VrzgkJwn+ChETVkWKRa2+QQS0OPJKCAZf7N6mvSYdD85a
	 rkq+Vya7t5SYEBPR4o1pVpg8cMIVNe8mt8BHmKKCNrCe656d73DOWNwSPZiYfwnhEpsfJ
	 9O3mQ0Mgdrsoq+lyDXU9pReVIg9gMw0HgCcLGko1Q1Ih+Ihg4UIETTMOgTrAHtI5XiNmC
	 vGkdgmaQWrHGQCYjayTC91xwMmMjvydUXIS1EiiNu/s9uwrANhJ8S4u6FaL593gAWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259526;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDQ/zEt7gPZSXTmLURHewMUrrdzqRKwOBRYGpXZ2dSI=;
	b=uktPgIDHoBw2l3OKliE1lOlCbe4IXmxDLOk8l1haKyuLbqH0IppmRY7egp6URN2PzB+F
	 gyz2j15XGQruD01vwQuvaJnvhrbA+L7EWG2tcINP0Y59V9yRPG+nvJ6MvCIVWLqW0f8rb
	 L0KAAR5cBA7DkVFH3aUkv+TTuGtksThmF4vsr28iprBuQtgrGwowIB7MqnEUVgBBKTSa6
	 T7VNcvfL9lT3hoxEnJzn9Id5B1QJfXRHnpG+iWcNNR0C/i3xaMomTvVnIM8OYkJwTlPHr
	 OlVNe5QrPvVOzZXc+K8XABmpOlQeXxeCYdBQQbepQJf4QHbqFJOWI3Mx78Quo7gsfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=loKtL8wz;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D71606F35A;
	Mon, 14 Dec 2026 14:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D71606F35A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=loKtL8wz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259517;
	bh=zDQ/zEt7gPZSXTmLURHewMUrrdzqRKwOBRYGpXZ2dSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=loKtL8wzZ8I38EeIGEuhWQdArWDCHbN/TLOXZoXM++mkOtoE6SwMFjtkKDrYeBT98
	 0n7nLYUNy/4L/bFhGBP5BJyTqEsn47IZkN68HI8g77A/JAs8rbqcVkhbXf5Gg2xLEN
	 YdhpS2KWRoiM8JSBKLdpAM7OtqoqM8i6G6ns/5ZNSzXdXRbDCP2wJiMG+7MImQd7gY
	 w8mC+worIJkqxvh8z3xiwGJo09fgT0EuGqzcHQVp+dB/KcYVHX7MiT27CzPKjuYHP6
	 SvOhr9h/zKUAyGJB+bMcyi8MQi/QQSnkVo8NmY6oDB0mqMF25bBvJGriCZXir0V0n6
	 fZh2hT2Pj/nnQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z12V9fzgH3;
	Mon, 14 Dec 2026 09:45:17 -0500 (EST)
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
Subject: [PATCH v16 35/58] sched/deadline: Refuse an offline that moves a task to another root domain
Date: Mon, 14 Dec 2026 09:44:46 -0500
Message-ID: <1112c4b5250629a65443e9c3f3e8b430083898d7.1797258820.git.mathieu.desnoyers@efficios.com>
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

The task migrations of a CPU offline cannot fail. So commit
de212f18e92c ("sched/deadline: Fix hotplug admission control") refuses
an offline when the rest of the root domain cannot hold its deadline
bandwidth. Commit d4742f6ed7ea ("sched/deadline: Correctly account for
allocated bandwidth during hotplug") also refuses to take the last CPU
of a root domain that counts deadline bandwidth. Both checks assume
that the deadline tasks of that root domain stay in it.

Two cpuset setups move a deadline task to another root domain at an
offline:

 - With isolcpus=domain, a cpuset can hold housekeeping and isolated
   CPUs. A deadline task in it can be counted in the housekeeping root
   domain. When the last housekeeping CPU of the cpuset goes offline,
   the task moves to the isolated CPUs. The housekeeping root domain
   keeps other CPUs, so both checks accept.
 - An offline can make a partition invalid. For example, a partition
   root left with tasks and no CPU of its own takes the CPUs of a
   child partition. cpuset makes the child invalid. Its tasks then run
   in the root domain of the parent. If only one of the two is
   isolated, that root domain did not admit them. The offline of the
   last CPU of the top cpuset makes every partition invalid.

On cgroup v1, a cpuset with sched_load_balance off can give a task the
same kind of mask as in the first setup. This was not tested.

The bandwidth of the task follows it with no admission test. The new
root domain can exceed its limit, and its deadline tasks would miss
their deadlines.

Fix this by refusing such an offline: a write of 0 to cpuN/online fails
with EBUSY. The new check is skipped during a suspend, as the resume
puts the CPUs back. It is also skipped with admission control off, so
writing -1 to /proc/sys/kernel/sched_rt_runtime_us forces the offline.

Accepting the offline when the new root domain has room would need a
reservation there. The rebuild of the sched domains during the offline
would drop it. The kernel keeps no list of the deadline tasks of a root
domain, so the check walks all threads.

The check does not model the order of the cpuset hotplug walk. So with
nested partitions whose parents have no CPU of their own, it can refuse
an offline that keeps each task in its root domain.

By reading, the check misses three cases. In each, a deadline task can
run in a root domain that did not admit it:

 - a task that enters a partition which an offline left valid with
   tasks and no CPU;
 - a task that sched_setattr() makes a deadline task during the
   offline;
 - a child that a fork with CLONE_INTO_CGROUP adds during the offline.

These cases of deadline_bw_test, added later in this series, failed
without this patch and passed with it. The last three need
isolcpus=domain:

 - hotplug_first_sibling_refused
 - hotplug_isolated_child_refused
 - hotplug_nested_partition_refused
 - hotplug_partition_invalid_refused
 - hotplug_sibling_partition_refused
 - hotplug_top_last_refused
 - hotplug_last_refused
 - hotplug_nested_refused
 - hotplug_user_mask_refused

Fixes: de212f18e92c ("sched/deadline: Fix hotplug admission control")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 87 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 86 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 3ddaa5733f8d..7c6aa95600b7 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -5447,9 +5447,94 @@ static int dl_bw_manage(enum dl_bw_request req, int cpu, u64 dl_bw)
 	return overflow ? -EBUSY : 0;
 }
 
+/*
+ * Return true if @p has CPUs to run on once @cpu is offline, but none in
+ * @span, the root domain of @cpu. Return false if @span does not count the
+ * bandwidth of @p. Return false for a dead task too. It can stay in the
+ * thread list until it is reaped, but it runs no more.
+ */
+static bool dl_task_leaves_span(struct task_struct *p, int cpu,
+				const struct cpumask *span)
+{
+	struct cpumask *msk;
+
+	guard(raw_spinlock_irqsave)(&p->pi_lock);
+	if (READ_ONCE(p->__state) == TASK_DEAD || dl_task_bw_span(p) != span)
+		return false;
+	msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
+	/* Use cpus_mask: cpus_ptr has one CPU under migrate_disable(). */
+	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
+	cpumask_clear_cpu(cpu, msk);
+	/* With no CPU left, ask which CPUs the cpuset gives @p. */
+	if (cpumask_empty(msk) && !cpuset_cpus_allowed_without(p, cpu, msk)) {
+		/*
+		 * select_fallback_rq() picks the CPU. It gives @p the CPUs of
+		 * @span if one of them is active and @p can run on all of them.
+		 */
+		if (cpumask_any_and_but(span, cpu_active_mask, cpu) < nr_cpu_ids &&
+		    cpumask_subset(span, task_cpu_possible_mask(p)))
+			return false;
+	}
+	return !cpumask_empty(msk) && !cpumask_intersects(msk, span);
+}
+
+/*
+ * Return true if @cpu is the last CPU that a deadline task can run on in
+ * the root domain that counts its bandwidth. With @cpu offline, the task
+ * would run in another root domain, which did not admit it. The mask of
+ * a task can hold CPUs of two root domains: with isolcpus="domain", or on
+ * cgroup v1 with sched_load_balance off.
+ *
+ * Also return true if the offline makes a cpuset partition invalid, and a
+ * deadline task then runs in another root domain.
+ *
+ * A suspend takes the CPUs offline with the tasks frozen, and the resume
+ * puts them back. Without admission control, there is no limit to exceed.
+ * Return false in both cases.
+ */
+static bool dl_cpu_last_of_task(int cpu)
+{
+	const struct cpumask *span;
+	struct task_struct *g, *p;
+
+	if (cpuhp_tasks_frozen || !dl_bandwidth_enabled())
+		return false;
+	/* No task holds a bandwidth: do not walk the task list. */
+	if (!atomic_read(&dl_nr_bw_tasks))
+		return false;
+	if (cpuset_offline_moves_dl(cpu))
+		return true;
+	/*
+	 * sched_setattr() and sched_setaffinity() can run during the walk.
+	 * With admission control on, both require the mask of a deadline
+	 * task to hold its whole root domain. Such a task keeps a CPU
+	 * there: dl_bw_manage() refuses to take the last one offline. A
+	 * cpuset write, a cpuset attach or a CPU online can give a task a
+	 * smaller mask. They take the CPU hotplug lock, which the offline
+	 * holds.
+	 *
+	 * One window is left. dl_bw_manage() lets the last CPU of a root
+	 * domain go offline when that root domain counts no deadline
+	 * bandwidth. Until @cpu is inactive, sched_setattr() can still
+	 * admit a task in that root domain. A walk that has already passed
+	 * that task misses it.
+	 */
+	guard(rcu)();
+	span = rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span;
+	for_each_process_thread(g, p) {
+		if (task_has_dl_policy(p) && dl_task_leaves_span(p, cpu, span))
+			return true;
+	}
+	return false;
+}
+
 int dl_bw_deactivate(int cpu)
 {
-	return dl_bw_manage(dl_bw_req_deactivate, cpu, 0);
+	int ret = dl_bw_manage(dl_bw_req_deactivate, cpu, 0);
+
+	if (!ret && dl_cpu_last_of_task(cpu))
+		ret = -EBUSY;
+	return ret;
 }
 
 int dl_bw_alloc(int cpu, u64 dl_bw)
-- 
2.47.3

