Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008627;
	b=fn4s40dXjsWNY3FERSGrc3O8qLblQg0pYP5nu17ON/hat47XSKexJExU6jmIReZR0gKZ
	 cIyFFwCn5KKzXBj6G+wB1Tv5vJo4G/UyIKF1T8oDrA+67l3qXGE8zvVtbvYj3es9pFKuR
	 7DsUYldhG1eA1TEIj7RSqB+vgO7WLPs0z7tP/xHHD5dKOvSgP1HrLhmnuT602LT3RRZXE
	 XZ8pJzoXzqDfISmrXOl84wVHtpxcSzU8I7E3qBooTDIckd3TOiHic2XCAe5sZQB0n7VCd
	 sHfxLXqExvUyDuG96Vo6UevuRvPh9nceL2JwkEMn/hxjsJWY3LwwUv2j45MjTcx648Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008627;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O7NXGLRrrdNp0wNQz74UgNJqRPuaAnXg3okAi8OyWsw=;
	b=CheVxFew42IRfBP/OoKhB6JUQIAgjqpb+fSO9uruvo250JYzKEnmBz866jdqmLFix/g3
	 3n2cdjZkKIF41v4t/tHk+O5OLRG3nOkGA68xxjy+i2KGANZzNHIVPbjP2zfG6KLRNjvDl
	 OVwpuln4l6yAb+6FRUsAp4U8YNOS2fwV0jARbRun3OD4jhoAQvkaLo20Sj5c2nOtZ92Gn
	 mb9MVBZQBiKYOXa93glWX5wAbtUxuS26H7Rn8Ytx+xm0FA69Ow0iChW9Vjgf/YBow5eZh
	 HPM58zwee8caOPsQDkJJsFKgcdy+yAcaJxLEJcQOQbq8GiyP3X2BB43pkj2Mgs/nvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AixEAfYP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC24160A2634;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC24160A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AixEAfYP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008620;
	bh=O7NXGLRrrdNp0wNQz74UgNJqRPuaAnXg3okAi8OyWsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AixEAfYPGAQbyPgnI/BeasXYTsyNML5h3TmmAqL97gtovRVsieZlnGJ6vWCJPTqYn
	 azKs5eldn8FXC4F1yBaeGZqwy9oFGin+rW86IP1amqFO15w6prfe096FqwBAw2m5Xh
	 h96AVqhBn5BAzSN2eDsnS/Y/6ega4eV7GsRA/3C3BE55Ru/piPcNLy4hR+h65Qq7UG
	 apf6yoQFcPS+GMvCN7KyIwFeKyev05McjJ20KlVYfUFtXjARyTEUUkeYMMFWGnUuSu
	 Vx3sCq2SSzIMNS809Q/HKWtT/kUOx2s7vwxB5EpNycLskpw5SX1G5ABjfn5wblKah1
	 NVUy5XGl91rMA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB42pwkzfJW;
	Fri, 11 Dec 2026 12:03:40 -0500 (EST)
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
Subject: [PATCH v15 22/58] cgroup/cpuset: Wait for an attach before rebuilding the sched domains
Date: Fri, 11 Dec 2026 12:02:57 -0500
Message-ID: <816f204b3d3491943873c081697d2a23504bb7f6.1797008330.git.mathieu.desnoyers@efficios.com>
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

cpuset_can_attach() reserves the bandwidth of the moving deadline
tasks in their destination root domain. It has done so since
commit 7f51412a415d ("sched/deadline: Fix bandwidth check/update when
migrating tasks between exclusive cpusets"). That commit reserves in
cpuset_can_attach() because the attach cannot fail after it.
cpuset_attach() later frees the bandwidth in the source root domain,
and relies on the reservation for the destination. Since
commit f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting
information"), a rebuild of the sched domains counts the deadline
bandwidth again from the tasks. A rebuild between the two drops the
reservation, since the tasks have not moved yet.

Commit 75f7a25ec6bb ("cgroup/cpuset: Prevent race between task attach
and cpuset state change") lets cpuset_attach() rely on what
cpuset_can_attach() set up. The writes of cpus, mems and cpus.partition
wait for an attach in progress, in wait_attach_done_lock(). CPU hotplug
cannot run during a move of tasks either: it takes cpus_write_lock, and
the move holds cpus_read_lock throughout.

But a rebuild of the sched domains does not wait. Two kinds of callers
rebuild them:
- the callers of rebuild_sched_domains(), for example a write of
  sched_rt_runtime_us, or a change of the energy model;
- the callers of cpuset_full_lock(): the cgroup v1 writes of
  sched_load_balance and sched_relax_domain_level, and hk_sd_workfn().

In this example, T is a deadline task asleep in root domain R. Thread A
moves T to a partition root P, which has a root domain of its own.
Thread B writes sched_rt_runtime_us:

  A                                      B

  cpuset_can_attach()
    takes cpuset_mutex
    cpuset_reserve_dl_bw()
      P's total_bw += T's bandwidth
    drops cpuset_mutex
                                         rebuild_sched_domains()
                                           takes cpuset_mutex
                                           dl_rebuild_rd_accounting()
                                             clears R's and P's total_bw
                                             counts T in R (not moved yet)
                                           drops cpuset_mutex
  cpuset_attach()
    takes cpuset_mutex
    cpuset_attach_task(T)
      set_cpus_allowed_dl(T)
        R's total_bw -= T's bandwidth
        records a CPU of P

P now lacks the bandwidth of T, and admits deadline tasks beyond its
capacity. When T leaves P, P's total_bw drops by T's bandwidth. If P
held less than that, total_bw wraps, and P refuses every deadline
task. Both errors last until the next rebuild of the accounting. In
testing, T had a bandwidth of 30%. P then admitted three 10% tasks
beyond its capacity, or no deadline task at all.

Fix this by waiting for an attach in progress in
rebuild_sched_domains_cpuslocked() and in cpuset_full_lock().
cpuset_full_lock() then takes the same locks as cpuset_write_resmask()
and cpuset_partition_write(), so these two now call it.

The wait is in cpuset_full_lock(), not only in its callers that
rebuild. cpuset_write_u64() takes the locks first.
cpuset_update_flag() finds only later that sched_load_balance changed.
It then rebuilds under cpuset_mutex. The wait cannot come there. It
must run without cpuset_mutex, because cpuset_attach() takes
cpuset_mutex to end the attach. This changes the other callers of
cpuset_full_lock():
- The cgroup v1 writes of other flags, such as memory_migrate, wait
  too.
- The online, offline and kill of a cpuset never wait. They hold
  cgroup_mutex, and an attach holds it throughout.

A rebuild from hotplug can wait too:
- A fork into another cgroup (CLONE_INTO_CGROUP) also counts as an
  attach in progress, from cpuset_can_fork() to cpuset_fork(). The fork
  takes no CPU hotplug lock, so CPU hotplug can run during it.
- Memory hotplug holds cpus_read_lock, as a move does, so it can run
  during a move.
This cannot deadlock. By reading, nothing takes a CPU or memory
hotplug lock from cpuset_can_fork() to cpuset_fork(), or from
cpuset_can_attach() to cpuset_attach(). cpuset is the first
controller, so its callbacks run first.
cpuset_hotplug_update_tasks() already waits for an attach in the same
context.

The move_vs_rebuild case of deadline_bw_test tests this race. The
patch "selftests/sched: Test cpuset moves in deadline_bw_test", later
in this series, adds it. It fails in 5 of 8 VMs with 8 CPUs without
this patch, and passes in all 8 with it.

A later patch of this series needs this wait too:
"cgroup/cpuset: Give back the bandwidth an attach did not move".
Without the wait, it would give back a reservation that a rebuild
dropped already.

Before v7.3, this patch needs the wait_attach_done_lock() of
75f7a25ec6bb. Before v6.18, there is no cpuset_full_lock().

The Sashiko AI reviews of this series found the race and the cgroup v1
writes.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org # 7.2.x and older: 75f7a25ec6bb: cgroup/cpuset: Prevent race between task attach and cpuset state change
---
 kernel/cgroup/cpuset.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 850ccca3a44d..e5176ec7091f 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -296,17 +296,21 @@ void lockdep_assert_cpuset_lock_held(void)
 	lockdep_assert_held(&cpuset_mutex);
 }
 
+static void wait_attach_done_lock(void) __acquires(&cpuset_mutex);
+
 /**
  * cpuset_full_lock - Acquire full protection for cpuset modification
  *
- * Takes both CPU hotplug read lock (cpus_read_lock()) and cpuset mutex
- * to safely modify cpuset data.
+ * Takes cpuset_top_mutex, the CPU hotplug read lock (cpus_read_lock())
+ * and cpuset_mutex, to safely modify cpuset data. Waits for an attach in
+ * progress before it takes cpuset_mutex, so that cpuset_attach() can rely
+ * on what cpuset_can_attach() set up.
  */
 void cpuset_full_lock(void)
 {
 	mutex_lock(&cpuset_top_mutex);
 	cpus_read_lock();
-	mutex_lock(&cpuset_mutex);
+	wait_attach_done_lock();
 }
 
 void cpuset_full_unlock(void)
@@ -1005,7 +1009,13 @@ void rebuild_sched_domains_locked(void)
 
 static void rebuild_sched_domains_cpuslocked(void)
 {
-	mutex_lock(&cpuset_mutex);
+	/*
+	 * Wait for an attach in progress. cpuset_can_attach() reserved the
+	 * deadline bandwidth of the moving tasks in their new root domain.
+	 * cpuset_attach() relies on that reservation. A rebuild of the
+	 * accounting in between would drop it.
+	 */
+	wait_attach_done_lock();
 	rebuild_sched_domains_locked();
 	mutex_unlock(&cpuset_mutex);
 }
@@ -3385,10 +3395,7 @@ ssize_t cpuset_write_resmask(struct kernfs_open_file *of,
 
 	buf = strstrip(buf);
 
-	/* cpuset_mutex acquired in wait_attach_done_lock() */
-	mutex_lock(&cpuset_top_mutex);
-	cpus_read_lock();
-	wait_attach_done_lock();
+	cpuset_full_lock();
 
 	if (!is_cpuset_online(cs))
 		goto out_unlock;
@@ -3520,9 +3527,7 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
 	else
 		return -EINVAL;
 
-	mutex_lock(&cpuset_top_mutex);
-	cpus_read_lock();
-	wait_attach_done_lock();
+	cpuset_full_lock();
 
 	if (is_cpuset_online(cs))
 		retval = update_prstate(cs, val);
-- 
2.47.3

