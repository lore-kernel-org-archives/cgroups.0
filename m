Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061431;
	b=TIboZ8fuHdgrCPfz/sT1I2W6BSU3+fTseIpXxqstXfKrLEM9crYfCppbU2M4+UrV3uP+
	 PLUhjZPGUy6CaolbTpSRKl7ELtPwaKlEgPtm+1EKNkfYYggx36mezRooG3FDO3RG+1Pjl
	 Yqc8iIAMksdQKz2ih/2nmUBQ/6jFH2WbsR3sPg1qkw3NVVUq+mbRTTIjTUk8CW2bR7sBC
	 dku5BD8Euqy3lUAV0BOUJouo6g0h9DxjV1nDefa5dG9d14ujaGNU2IBmM8PJWc5lyvy5T
	 36NsapKxcs9yoJvQMWSo8LcRWKfhDgUg13Nzk0I85FHflKBf99KEazGe1/bIqs0B94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061431;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=BLTFScwSZ0l+i4fmDArapVhT9/wxfzeo7jihCc1IDK4=;
	b=2BGK9bmpn8H8UPqg0gf7QeH4BW8fTUoFwOTPf0Rt1vtpFF6q90ct8RnmJuJdggR9n03l
	 acLe2Bkfv+N1BnSCFcDTr4QmoazBS+9UsQ/LAOmm+eryKcyFoQjHB6obspop9TpKXNKjX
	 Pb3HgffhasAosIWsGNpNIOoVLCEeT/hpW211JoIabLhPD+lQKY8sQW6aQA9bm3Cj7h6BA
	 0m6AFxEiMkZ5CSWk2frqNM+ZVzLJa80eePFv5NmUpR5dIJFoD/AB1jZ/8+BNR2isUoJw+
	 A17d6MMceJTNHHjvfMs4g+RTUDgT7ZbPqV8uVUVFGTEL24GhUkkhCAm02qYvpNf/nwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=Cp7RBGl3;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24B0606A327
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 07:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=Cp7RBGl3
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmdj91jTpz8sWQ;
	Sat, 12 Dec 2026 07:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797061410;
	bh=BLTFScwSZ0l+i4fmDArapVhT9/wxfzeo7jihCc1IDK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Cp7RBGl3ZZrU048PpaTz0iS/EXm3PAcYjTolgkyj+djMvOqhL8AcCyDoXewQJiCt3
	 Ksx6G+wa4bRDWuUSqgwDa9ebBxU3rjgyhM0ij1PMRj4XqfbsLvUZBpE9mG9BUlVqlM
	 V/blCnjXtJ5/PSTJzsxPSiJ3f9UnO/bbqnFV4JHv6zj5MUkHdgN4LpGZQ2kqGOdlmr
	 JKlEnmgtwEeSwc+dYSyfmgQg8moaPUw7nrTR/BjOlQn1U7iks8TYcLPJ4naUdi45v0
	 0p91A/5fXZzNRnWLpSO8mr0CT6Lan9vtJInYm2pQrCq8mGF78Zdta0tINK49MsYhyy
	 Y7VKlw0W8sneg==
From: Tianyi Chen <hi@tychen.cc>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Ben Segall <bsegall@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Chuck Lever <cel@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH 1/2] sched/fair: Let a throttled group draw on its next refill
Date: Sat, 12 Dec 2026 16:43:07 +0900
Message-ID: <20261212074308.558818-2-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212074308.558818-1-hi@tychen.cc>
References: <20261212074308.558818-1-hi@tychen.cc>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

An uncapped reader can wait for a throttled writer to return to user
space and finish a transaction. A busy writer may have no unused
runtime to accumulate with cpu.max.burst.

Let a lock conflict bring part of the group's next refill forward.
Require every capped level to opt in and use the smallest limit on
the path, at most half of each quota. Skip the hint if more than one
runqueue at a level is throttled.

Trylock the bandwidth path before issuing any credit so a refill or
policy change cannot invalidate a partial grant. Distribute runtime
through the slack timer, without exempting a task from throttling
or charging the reader.

On release, recover available runtime against the matching debt.
Recheck throttling before returning to userspace if this empties
the local slice. Deduct the balance at refill, keeping the timer
active if a smaller quota requires multiple refills. Removing the
quota cancels the debt and disables advances.

Expose cpu.max.lock_advance_us and report the number of grants and
the runtime deducted at refill in cpu.stat.

This prototype and the tests were developed with coding assistants.

Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
The cpu.max.lock_advance_us knob and cpu.stat counters are experimental.

I ran unmodified libgdbm 1.23 in 4-vCPU KVM guests. The patched runs
used ext4; I didn't record the filesystem for the earlier stock runs.
The writer does 1,000 replacements per open, closes the DB and sleeps
5 ms. The reader targets 50 reads/s and retries open every 0.5 ms.
I measured from the first attempt to completion, 1,000 reads per boot.

Shortening the period helped too: stock at 1000 20000 with 1000 us
burst gave 36.27-46.44 ms p99. At 5000 100000 the writer completed
475/459/399 batches with advances off and 502/490/387 with a 2500 us
limit. In the separate busy-sibling test, the sibling used 489/519/361
ms of CPU time vs 484/492/413 ms with advances on, in 15 s per run.

The writer can block on I/O before releasing the lock. To check the
other extreme, I had it spin immediately after LOCK_UN. In 12 trials
the reader acquired the lock but saw no progress in the spin loop
during the next 5 ms, before refill.

 Documentation/admin-guide/cgroup-v2.rst |  34 ++++-
 include/linux/sched.h                   |   6 +
 kernel/sched/core.c                     |  82 ++++++++++-
 kernel/sched/fair.c                     | 179 +++++++++++++++++++++++-
 kernel/sched/sched.h                    |   5 +
 5 files changed, 297 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 9e3c67b02..d9323004c 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1151,7 +1151,7 @@ will be referred to. All time durations are in microseconds.
 	- user_usec
 	- system_usec
 
-	and the following five when the controller is enabled, which account for
+	and the following seven when the controller is enabled, which account for
 	only the processes under the fair-class scheduler:
 
 	- nr_periods
@@ -1159,8 +1159,13 @@ will be referred to. All time durations are in microseconds.
 	- throttled_usec
 	- nr_bursts
 	- burst_usec
+	- nr_lock_advances
+	- lock_advance_usec
 
-	Note that the above five CFS bandwidth stats are non-hierarchical;
+	The last two count advances and the amount deducted at refill,
+	not CPU time used by a particular task.
+
+	Note that the above seven CFS bandwidth stats are non-hierarchical;
 	they only account for throttling caused by this cgroup's own bandwidth
 	limit, not including throttling inherited from ancestor cgroups.
 
@@ -1237,6 +1242,31 @@ will be referred to. All time durations are in microseconds.
 	scheduler with the ``cgroup_set_bandwidth`` callback depending on what
 	the callback actually does.
 
+  cpu.max.lock_advance_us
+	A read-write single value file on non-root cgroups with CFS
+	bandwidth control. Zero (the default) disables new advances.
+
+	A positive value permits a throttled fair group to draw runtime
+	from the next refill on a lock contention hint. It requires a finite
+	quota and cannot exceed half that quota. Each capped level must opt
+	in. The smallest limit on the path applies. Reducing the quota
+	clamps the limit to half the new quota, rounded down to whole
+	microseconds. Removing the quota clears the limit and debt.
+	Reapplying a quota does not re-enable advances.
+
+	Each throttled level issues at most one advance between refills,
+	and only when a single runqueue is throttled at that level. A
+	hint is skipped if a bandwidth lock is busy or the path has more
+	than eight non-root levels.
+
+	The controller distributes advances like other group runtime. The
+	lock acquirer has no priority over peers.
+	Releasing a lock can return unused runtime toward the debt.
+	Undistributed credit is canceled at refill. While the group is
+	capped, refills pay the balance even if advances have since been
+	disabled or the group is idle. Borrowing can increase short-term
+	CPU use and change the share received by other tasks in the group.
+
   cpu.pressure
 	A read-write nested-keyed file.
 
diff --git a/include/linux/sched.h b/include/linux/sched.h
index adde12445..279335ca6 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2529,4 +2529,10 @@ extern void migrate_enable(void);
 
 DEFINE_LOCK_GUARD_0(migrate, migrate_disable(), migrate_enable())
 
+#ifdef CONFIG_CFS_BANDWIDTH
+DECLARE_STATIC_KEY_FALSE(sched_lock_advance);
+u64 sched_try_lock_advance(struct task_struct *p);
+void sched_end_lock_advance(u64 cookie);
+#endif
+
 #endif
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b529..07646be12 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9602,10 +9602,18 @@ static void cpu_cgroup_css_released(struct cgroup_subsys_state *css)
 	sched_release_group(tg);
 }
 
+#ifdef CONFIG_CFS_BANDWIDTH
+DEFINE_STATIC_KEY_FALSE(sched_lock_advance);
+#endif
+
 static void cpu_cgroup_css_free(struct cgroup_subsys_state *css)
 {
 	struct task_group *tg = css_tg(css);
 
+#ifdef CONFIG_CFS_BANDWIDTH
+	if (tg->cfs_bandwidth.advance_limit)
+		static_branch_dec(&sched_lock_advance);
+#endif
 	/*
 	 * Relies on the RCU grace period between css_released() and this.
 	 */
@@ -9862,6 +9870,7 @@ static int tg_set_cfs_bandwidth(struct task_group *tg,
 {
 	int i, ret = 0, runtime_enabled, runtime_was_enabled;
 	struct cfs_bandwidth *cfs_b = &tg->cfs_bandwidth;
+	bool disable_advance = false;
 	u64 period, quota, burst;
 
 	period = (u64)period_us * NSEC_PER_USEC;
@@ -9891,6 +9900,17 @@ static int tg_set_cfs_bandwidth(struct task_group *tg,
 		cfs_b->quota = quota;
 		cfs_b->burst = burst;
 
+		if (!runtime_enabled) {
+			disable_advance = cfs_b->advance_limit != 0;
+			WRITE_ONCE(cfs_b->advance_limit, 0);
+			cfs_b->runtime -= min(cfs_b->runtime, cfs_b->advance_debt);
+			cfs_b->advance_debt = 0;
+			cfs_b->advance_cookie = 0;
+		} else if (cfs_b->advance_limit > quota / 2) {
+			/* Keep the configured limit in whole microseconds. */
+			WRITE_ONCE(cfs_b->advance_limit, quota_us / 2 * NSEC_PER_USEC);
+		}
+
 		__refill_cfs_bandwidth_runtime(cfs_b);
 
 		/*
@@ -9916,6 +9936,8 @@ static int tg_set_cfs_bandwidth(struct task_group *tg,
 		}
 	}
 
+	if (disable_advance)
+		static_branch_dec_cpuslocked(&sched_lock_advance);
 	if (runtime_was_enabled && !runtime_enabled)
 		cfs_bandwidth_usage_dec();
 
@@ -10235,6 +10257,46 @@ static int cpu_burst_write_u64(struct cgroup_subsys_state *css,
 }
 #endif /* CONFIG_GROUP_SCHED_BANDWIDTH */
 
+#ifdef CONFIG_CFS_BANDWIDTH
+static u64 cpu_lock_advance_read_u64(struct cgroup_subsys_state *css,
+				     struct cftype *cft)
+{
+	struct cfs_bandwidth *cfs_b = &css_tg(css)->cfs_bandwidth;
+	u64 bound_us = READ_ONCE(cfs_b->advance_limit);
+
+	do_div(bound_us, NSEC_PER_USEC);
+	return bound_us;
+}
+
+static int cpu_lock_advance_write_u64(struct cgroup_subsys_state *css,
+				      struct cftype *cft, u64 val_us)
+{
+	struct task_group *tg = css_tg(css);
+	struct cfs_bandwidth *cfs_b = &tg->cfs_bandwidth;
+	bool enabled;
+
+	if (tg == &root_task_group || val_us > max_bw_runtime_us)
+		return -EINVAL;
+
+	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_max_mutex);
+	if (val_us && (cfs_b->quota == RUNTIME_INF ||
+		       val_us * NSEC_PER_USEC > cfs_b->quota / 2))
+		return -EINVAL;
+
+	enabled = cfs_b->advance_limit != 0;
+	if (val_us && !enabled)
+		static_branch_inc_cpuslocked(&sched_lock_advance);
+
+	scoped_guard(raw_spinlock_irq, &cfs_b->lock)
+		WRITE_ONCE(cfs_b->advance_limit, val_us * NSEC_PER_USEC);
+
+	if (!val_us && enabled)
+		static_branch_dec_cpuslocked(&sched_lock_advance);
+	return 0;
+}
+#endif /* CONFIG_CFS_BANDWIDTH */
+
 #ifdef CONFIG_RT_GROUP_SCHED
 static int cpu_rt_runtime_write(struct cgroup_subsys_state *css,
 				struct cftype *cft, s64 val)
@@ -10395,20 +10457,26 @@ static int cpu_extra_stat_show(struct seq_file *sf,
 	{
 		struct task_group *tg = css_tg(css);
 		struct cfs_bandwidth *cfs_b = &tg->cfs_bandwidth;
-		u64 throttled_usec, burst_usec;
+		u64 throttled_usec, burst_usec, advance_usec, nr_advances;
 
 		throttled_usec = cfs_b->throttled_time;
 		do_div(throttled_usec, NSEC_PER_USEC);
 		burst_usec = cfs_b->burst_time;
 		do_div(burst_usec, NSEC_PER_USEC);
+		advance_usec = READ_ONCE(cfs_b->advance_total);
+		do_div(advance_usec, NSEC_PER_USEC);
+		nr_advances = READ_ONCE(cfs_b->nr_advances);
 
 		seq_printf(sf, "nr_periods %d\n"
 			   "nr_throttled %d\n"
 			   "throttled_usec %llu\n"
 			   "nr_bursts %d\n"
-			   "burst_usec %llu\n",
+			   "burst_usec %llu\n"
+			   "nr_lock_advances %llu\n"
+			   "lock_advance_usec %llu\n",
 			   cfs_b->nr_periods, cfs_b->nr_throttled,
-			   throttled_usec, cfs_b->nr_burst, burst_usec);
+			   throttled_usec, cfs_b->nr_burst, burst_usec,
+			   nr_advances, advance_usec);
 	}
 #endif /* CONFIG_CFS_BANDWIDTH */
 	return 0;
@@ -10590,6 +10658,14 @@ static struct cftype cpu_files[] = {
 		.read_u64 = cpu_burst_read_u64,
 		.write_u64 = cpu_burst_write_u64,
 	},
+#endif /* CONFIG_GROUP_SCHED_BANDWIDTH */
+#ifdef CONFIG_CFS_BANDWIDTH
+	{
+		.name = "max.lock_advance_us",
+		.flags = CFTYPE_NOT_ON_ROOT,
+		.read_u64 = cpu_lock_advance_read_u64,
+		.write_u64 = cpu_lock_advance_write_u64,
+	},
 #endif /* CONFIG_CFS_BANDWIDTH */
 #ifdef CONFIG_UCLAMP_TASK_GROUP
 	{
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9..205596816 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6793,6 +6793,14 @@ void __refill_cfs_bandwidth_runtime(struct cfs_bandwidth *cfs_b)
 	if (unlikely(cfs_b->quota == RUNTIME_INF))
 		return;
 
+	/* A refill can beat the slack timer. Cancel undistributed credit. */
+	if (cfs_b->advance_debt) {
+		u64 unused = min(cfs_b->advance_debt, cfs_b->runtime);
+
+		cfs_b->runtime -= unused;
+		cfs_b->advance_debt -= unused;
+	}
+
 	cfs_b->runtime += cfs_b->quota;
 	runtime = cfs_b->runtime_snap - cfs_b->runtime;
 	if (runtime > 0) {
@@ -6800,6 +6808,16 @@ void __refill_cfs_bandwidth_runtime(struct cfs_bandwidth *cfs_b)
 		cfs_b->nr_burst++;
 	}
 
+	/* Repay issued runtime, even if further advances were disabled. */
+	if (cfs_b->advance_cookie) {
+		u64 paid = min(cfs_b->advance_debt, cfs_b->quota);
+
+		cfs_b->runtime -= paid;
+		cfs_b->advance_debt -= paid;
+		cfs_b->advance_total += paid;
+		if (!cfs_b->advance_debt)
+			cfs_b->advance_cookie = 0;
+	}
 	cfs_b->runtime = min(cfs_b->runtime, cfs_b->quota + cfs_b->burst);
 	cfs_b->runtime_snap = cfs_b->runtime;
 }
@@ -7337,6 +7355,151 @@ static void unthrottle_cfs_rq_async(struct cfs_rq *cfs_rq)
 	__unthrottle_cfs_rq_async(cfs_rq);
 }
 
+/*
+ * Keep the path stable under rq->lock and hold all bandwidth locks
+ * through the grant. A hint is optional: skip busy or deep paths rather
+ * than waiting for another bandwidth lock with one already held.
+ */
+static u64 cfs_advance_path(struct task_struct *p)
+{
+	static atomic64_t sequence = ATOMIC64_INIT(0);
+	struct cfs_rq *path[8];
+	struct sched_entity *se = &p->se;
+	u64 amount = U64_MAX, deficit = 0, cookie = 0;
+	unsigned int nr = 0, i;
+	bool throttled = false;
+
+	for_each_sched_entity(se) {
+		struct cfs_rq *q = cfs_rq_of(se);
+		struct cfs_bandwidth *b = tg_cfs_bandwidth(q->tg);
+
+		if (is_root_task_group(q->tg))
+			break;
+		if (nr == ARRAY_SIZE(path) || !raw_spin_trylock(&b->lock))
+			goto unlock;
+		path[nr++] = q;
+
+		if (b->quota == RUNTIME_INF) {
+			if (q->throttled)
+				goto unlock;
+			continue;
+		}
+		if (!b->advance_limit)
+			goto unlock;
+		amount = min3(amount, b->advance_limit, b->quota / 2);
+		if (!q->throttled)
+			continue;
+
+		/* Do not choose between CPUs competing for the same refill. */
+		if (!list_is_singular(&b->throttled_cfs_rq) || q->h_curr ||
+		    b->advance_cookie || b->runtime || q->runtime_remaining > 0 ||
+		    !list_empty(&q->throttled_csd_list))
+			goto unlock;
+
+		deficit = max_t(u64, deficit, -q->runtime_remaining);
+		throttled = true;
+	}
+
+	if (!throttled || amount <= deficit)
+		goto unlock;
+
+	cookie = atomic64_inc_return(&sequence);
+	for (i = 0; i < nr; i++) {
+		struct cfs_rq *q = path[i];
+		struct cfs_bandwidth *b = tg_cfs_bandwidth(q->tg);
+
+		if (!q->throttled)
+			continue;
+
+		b->advance_debt = amount;
+		b->advance_cookie = cookie;
+		b->nr_advances++;
+		/* Reuse normal distribution rather than picking a CPU. */
+		b->runtime += amount;
+		b->slack_started = true;
+		hrtimer_start(&b->slack_timer, 0, HRTIMER_MODE_REL);
+	}
+unlock:
+	while (nr) {
+		struct cfs_rq *q = path[--nr];
+
+		raw_spin_unlock(&tg_cfs_bandwidth(q->tg)->lock);
+	}
+	return cookie;
+}
+
+u64 sched_try_lock_advance(struct task_struct *p)
+{
+	struct task_group *tg;
+
+	if (same_thread_group(current, p))
+		return 0;
+
+	guard(rcu)();
+	tg = READ_ONCE(current->sched_task_group);
+	if (READ_ONCE(tg->cfs_bandwidth.hierarchical_quota) != RUNTIME_INF)
+		return 0;
+
+	scoped_guard(task_rq_lock, p) {
+		if (p->sched_class != &fair_sched_class || !p->throttled ||
+		    list_empty(&p->throttle_node) || (p->flags & PF_EXITING))
+			return 0;
+
+		return cfs_advance_path(p);
+	}
+	return 0;
+}
+
+/*
+ * Only recover runtime available to the releasing task and its groups.
+ * A different task may close the file, or the acquirer may have moved.
+ * Any unrecovered balance is still charged to the original group.
+ */
+void sched_end_lock_advance(u64 cookie)
+{
+	struct sched_entity *se = &current->se;
+	struct rq_flags rf;
+	struct rq *rq;
+
+	rq = task_rq_lock(current, &rf);
+	if (current->sched_class != &fair_sched_class ||
+	    !task_current_donor(rq, current))
+		goto out;
+
+	update_rq_clock(rq);
+	update_curr_fair(rq);
+	for_each_sched_entity(se) {
+		struct cfs_rq *q = cfs_rq_of(se);
+		struct cfs_bandwidth *b = tg_cfs_bandwidth(q->tg);
+		bool exhausted = false;
+		u64 refund;
+
+		if (is_root_task_group(q->tg))
+			continue;
+		scoped_guard(raw_spinlock, &b->lock) {
+			if (b->advance_cookie != cookie)
+				break;
+
+			refund = min(b->runtime, b->advance_debt);
+			b->runtime -= refund;
+			b->advance_debt -= refund;
+			if (q->runtime_remaining > 0) {
+				refund = min_t(u64, q->runtime_remaining,
+					       b->advance_debt);
+				q->runtime_remaining -= refund;
+				b->advance_debt -= refund;
+				exhausted = !q->runtime_remaining;
+			}
+		}
+
+		/* Throttling may take b->lock again to refill the local slice. */
+		if (exhausted)
+			account_cfs_rq_runtime(q, 0);
+	}
+out:
+	task_rq_unlock(rq, current, &rf);
+}
+
 static bool distribute_cfs_runtime(struct cfs_bandwidth *cfs_b)
 {
 	bool throttled = false, unthrottle_local = false;
@@ -7442,10 +7605,10 @@ static int do_sched_cfs_period_timer(struct cfs_bandwidth *cfs_b, int overrun, u
 	__refill_cfs_bandwidth_runtime(cfs_b);
 
 	/*
-	 * idle depends on !throttled (for the case of a large deficit), and if
-	 * we're going inactive then everything else can be deferred
+	 * Stay active for throttled queues and outstanding debt. A quota
+	 * reduction may spread repayment across several idle refills.
 	 */
-	if (cfs_b->idle && !throttled)
+	if (cfs_b->idle && !throttled && !cfs_b->advance_debt)
 		goto out_deactivate;
 
 	if (!throttled) {
@@ -7577,7 +7740,10 @@ static void do_sched_cfs_slack_timer(struct cfs_bandwidth *cfs_b)
 
 		cfs_b->slack_started = false;
 
-		if (runtime_refresh_within(cfs_b, min_bandwidth_expiration))
+		/* An advance may be smaller than a bandwidth slice. */
+		if (cfs_b->advance_debt)
+			slice = 0;
+		else if (runtime_refresh_within(cfs_b, min_bandwidth_expiration))
 			return;
 
 		if (cfs_b->quota != RUNTIME_INF && cfs_b->runtime > slice)
@@ -7713,6 +7879,11 @@ void init_cfs_bandwidth(struct cfs_bandwidth *cfs_b, struct cfs_bandwidth *paren
 	cfs_b->quota = RUNTIME_INF;
 	cfs_b->period = us_to_ktime(default_bw_period_us());
 	cfs_b->burst = 0;
+	cfs_b->advance_limit = 0;
+	cfs_b->advance_debt = 0;
+	cfs_b->advance_total = 0;
+	cfs_b->nr_advances = 0;
+	cfs_b->advance_cookie = 0;
 	cfs_b->hierarchical_quota = parent ? parent->hierarchical_quota : RUNTIME_INF;
 
 	INIT_LIST_HEAD(&cfs_b->throttled_cfs_rq);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 804c70317..9706c6659 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -471,6 +471,11 @@ struct cfs_bandwidth {
 	int			nr_burst;
 	u64			throttled_time;
 	u64			burst_time;
+	u64			advance_limit;
+	u64			advance_debt;
+	u64			advance_total;
+	u64			nr_advances;
+	u64			advance_cookie;
 #endif /* CONFIG_CFS_BANDWIDTH */
 };
 
-- 
2.56.1

