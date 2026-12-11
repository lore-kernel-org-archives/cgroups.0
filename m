Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008642;
	b=mSaxKd9PaFNpVzD9xoTLa4bg4ErC/tA0G5z0h6OZ2zM2TKnxlW6igLmG3R3Gpp3yzfWS
	 SNfipm3Wsv3vg1SVzoHSvM/3BdxZAQ4xcajVz4RHdUjJYofJ5ReHrOfuC3G8VdVVEtfly
	 qk3KWAZ0ExfyAjlOzQ8idb/eyAGamGVFGa06p4ML+/tWMfkOJMY7d3wntpg2aAx367JKS
	 O/jy25Qe1F4Z2yZE9S6iHulo/3FgI63NFLbMLbUwyNT2Rwm/lL79eRxPxDsxhR1JSHz42
	 Sba/gkMz+m56waHizwNFvFBZcNwySnJxFk7tiyrcSKH/5ozmoUYUCtY10ORB2UTKjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008642;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kP5H9k7xOlPDhkxOSVUBnVDzX28x/2OhxoLNrfHlFn8=;
	b=40sho/azsVgyMD42nCdTsSd1sqXp6F+PlJyuGJYRnsUeBr3umrspTImeveF53AL8oqui
	 KjcQohqNAiYNCjNzVd8DTMKC0P8qGaZVsrLyHYbEcCdnMVOQ1vr8a692EyCPKxsCSdM20
	 zxmu2Gnlt+HDhrrfTTwzLsaY5MwErT1msMxnSI7iEINsJJ7XNke6xF5ivLJUxEM/Xr/zI
	 TCIq/tfrYUYCQg3D/Nat4i62pFmugUYr3q1DH0bfVRJsyAlNEZMwiY3ntAMvQBCjwXO0S
	 fVqV8Yyfr5g6R2nWXVBK2e2nHHaEpi6cNdbJxIBu7jn5wP2pUOXklVJGvF66B4G+T5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=v1uZhRd+;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9F360A5BE5;
	Fri, 11 Dec 2026 17:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9F360A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=v1uZhRd+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008627;
	bh=kP5H9k7xOlPDhkxOSVUBnVDzX28x/2OhxoLNrfHlFn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=v1uZhRd+mTdWPGLgBUmcdy6b5XMFrMaOuo1uOMaONOFYSU4qLTAqjewGsg8cqXpJN
	 WcNZ8d1Do5PvZdCjlUUyrPadvLTRYWBqpkYy4JHXiYRpDorqvGSomTrnsk3o3mJgPe
	 iFuqKZSpXcy/SIfprVikvkCIYxx4qmFYONGesHtBTvl1HzkUb2CBFLIaH2KIc/OtlC
	 hmGk3Wzsd3X1YPoXkdDJWfN5MzPA8ARToBW3csL2y0rEdsee9g5m8TNR3eiLRUW9Go
	 5n/b8dsgt5kF2khLnZjT73XbhaeVUk4BoesmIy+QhjEOAe/2egdnMhGEnVL4X+5dXy
	 zdKjpIoDnq9pg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGBC5CHmzf62;
	Fri, 11 Dec 2026 12:03:47 -0500 (EST)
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
Subject: [PATCH v15 58/58] sched/debug: Keep a dl server write out of a root domain rebuild
Date: Fri, 11 Dec 2026 12:03:33 -0500
Message-ID: <7ccb8f3d02316c8d63d88ab790e3ed31351b50a9.1797008330.git.mathieu.desnoyers@efficios.com>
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

A write to the runtime or period file of a dl server in debugfs is an
admission. dl_server_apply_params() tests the new bandwidth against the
total_bw of the root domain. The enable and the disable of sched_ext
admit server bandwidth too, when they attach the ext or fair server.

CPU hotplug and a change of a cpuset partition rebuild the root
domains. A rebuild clears their total_bw, then walks the task list to
count the deadline tasks again. In between, total_bw lacks the tasks.
So the admission of a task takes cpuset_mutex, or dl_accounting_mutex
without cpusets, as the rebuild does. The server admissions take
neither lock. Inside a rebuild, they can go wrong in two ways:
- An admission can pass where it should fail. The root domain then
  holds more bandwidth than its limit, and its deadline tasks can miss
  their deadlines.
- A CPU passes through def_root_domain during a rebuild. An admission
  there is tested against the wrong root domain, and can fail. When the
  disable of sched_ext fails to attach the fair server, an RT task can
  starve the fair tasks of that CPU.

A test kept CPUs 6-7 in a partition root. In a loop, it made and
unmade a partition root of CPU 7 below it. Meanwhile, it enabled and
disabled scx_simple 300 times. Deadline tasks filled the root domain of
CPUs 0-5, and the enable attaches a server on each CPU. So no enable
should pass. The kernel was tip sched/core with "sched/deadline: Clear
the default root domain in a rebuild of the accounting". In 2 guests of 8
CPUs, 292 and 295 enables passed. One disable warned "failed to
re-attach fair_server on CPU 6". With this patch, no enable passed.
With room left in the root domain, all 300 enables and disables passed,
with no warning. Lockdep reported nothing.

Fix this by taking cpuset_lock(), then dl_accounting_lock(), around the
server admissions. They do not wait for a cpuset attach, unlike
__sched_setscheduler(): an attach moves tasks, not servers.

The lock order holds:
- The debugfs write holds no lock when it takes them.
- sched_ext takes them under scx_enable_mutex. Its enable already takes
  cgroup_mutex there, and cpuset_mutex nests inside cgroup_mutex.
- No holder of cpuset_mutex waits for the disable work.

Older trees need cpuset_lock() only. Before "sched/deadline: Rebuild
the root domains' accounting from the task list", only cpusets rebuilt
the accounting. Trees without commit e7b63427fdb4 ("sched_ext:
Auto-register/unregister dl_server reservations") need only the
debugfs part.

Fixes: d741f297bcea ("sched/fair: Fair server interface")
Fixes: e7b63427fdb4 ("sched_ext: Auto-register/unregister dl_server reservations")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/debug.c   | 24 ++++++++++++++++++------
 kernel/sched/ext/ext.c | 40 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 53 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index ae221bf214e3..de627e1d087c 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -377,6 +377,13 @@ static ssize_t sched_server_write_common(struct file *filp, const char __user *u
 	if (err)
 		return err;
 
+	/*
+	 * A change of the server's bandwidth is an admission. Keep it out of
+	 * a rebuild of the root domains' accounting, like the admission of a
+	 * task (see dl_accounting_lock()).
+	 */
+	cpuset_lock();
+	dl_accounting_lock();
 	scoped_guard (rq_lock_irqsave, rq) {
 		old_runtime = runtime = dl_se->dl_runtime;
 		period = dl_se->dl_period;
@@ -397,7 +404,8 @@ static ssize_t sched_server_write_common(struct file *filp, const char __user *u
 		if (runtime > period ||
 		    period > dl_server_period_max ||
 		    period < dl_server_period_min) {
-			return  -EINVAL;
+			retval = -EINVAL;
+			break;
 		}
 
 		/*
@@ -409,17 +417,21 @@ static ssize_t sched_server_write_common(struct file *filp, const char __user *u
 		 * counts it. cpu_active() is set before that. On the way
 		 * down, cpu_active() is cleared first.
 		 */
-		if (!rq->online || !cpu_active(cpu_of(rq)))
-			return -EBUSY;
+		if (!rq->online || !cpu_active(cpu_of(rq))) {
+			retval = -EBUSY;
+			break;
+		}
 
 		update_rq_clock(rq);
 		dl_server_stop(dl_se);
 		retval = dl_server_apply_params(dl_se, runtime, period, 0);
 		dl_server_start(dl_se);
-
-		if (retval < 0)
-			return retval;
 	}
+	dl_accounting_unlock();
+	cpuset_unlock();
+
+	if (retval < 0)
+		return retval;
 
 	if (!!old_runtime ^ !!runtime) {
 		pr_info("%s server %sabled on CPU %d%s.\n",
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 81018f6fa45c..1fb780ef6b3e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -7631,8 +7631,13 @@ static void scx_root_disable(struct scx_sched *sch)
 	 * Tasks fall back to fair from here on. Attach fair_server now, or an
 	 * RT task can starve them while we wait for RCU grace periods below.
 	 * If its bandwidth doesn't fit, the swap at the end attaches it.
+	 *
+	 * The attach is an admission: keep it out of a rebuild of the root
+	 * domains' accounting, as the enable path does.
 	 */
 	if (was_switched_all) {
+		cpuset_lock();
+		dl_accounting_lock();
 		for_each_possible_cpu(cpu) {
 			struct rq *rq = cpu_rq(cpu);
 
@@ -7640,6 +7645,8 @@ static void scx_root_disable(struct scx_sched *sch)
 			update_rq_clock(rq);
 			dl_server_attach_bw(&rq->fair_server);
 		}
+		dl_accounting_unlock();
+		cpuset_unlock();
 	}
 
 	static_branch_disable(&__scx_switched_all);
@@ -7702,7 +7709,16 @@ static void scx_root_disable(struct scx_sched *sch)
 	 * The swap can still fail with -EBUSY if someone bumped ext_server's
 	 * runtime via debugfs between enable and disable; in that narrow case
 	 * both servers end up detached and we just WARN.
+	 *
+	 * The swap is an admission too. Take cpuset_lock(), then
+	 * dl_accounting_lock(), as the enable path does. Inside a rebuild,
+	 * the CPU can sit in a root domain it is only passing through, and
+	 * the swap would be tested there. This disable holds
+	 * scx_enable_mutex. Only the enable and disable works take it, and
+	 * no holder of cpuset_mutex waits for them.
 	 */
+	cpuset_lock();
+	dl_accounting_lock();
 	for_each_possible_cpu(cpu) {
 		struct rq *rq = cpu_rq(cpu);
 
@@ -7717,6 +7733,8 @@ static void scx_root_disable(struct scx_sched *sch)
 			}
 		}
 	}
+	dl_accounting_unlock();
+	cpuset_unlock();
 
 	scx_ops_cid_sched_updated_disable(sch);
 
@@ -8910,7 +8928,15 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 * On failure, err_disable funnels into scx_root_disable() which
 	 * detaches ext_server, so partially-attached state is cleaned up
 	 * automatically.
+	 *
+	 * The attach is an admission. Keep it out of a rebuild of the root
+	 * domains' accounting, as a debugfs write to a server does: take
+	 * cpuset_lock(), then dl_accounting_lock(). A rebuild clears total_bw
+	 * before it counts the tasks again, and an attach in between would
+	 * be tested without them.
 	 */
+	cpuset_lock();
+	dl_accounting_lock();
 	for_each_possible_cpu(cpu) {
 		struct rq *rq = cpu_rq(cpu);
 
@@ -8918,11 +8944,15 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 			update_rq_clock(rq);
 			ret = dl_server_attach_bw(&rq->ext_server);
 		}
-		if (ret) {
-			pr_warn("sched_ext: failed to attach ext_server on CPU %d (%d)\n",
-				cpu, ret);
-			goto err_disable;
-		}
+		if (ret)
+			break;
+	}
+	dl_accounting_unlock();
+	cpuset_unlock();
+	if (ret) {
+		pr_warn("sched_ext: failed to attach ext_server on CPU %d (%d)\n",
+			cpu, ret);
+		goto err_disable;
 	}
 
 	/*
-- 
2.47.3

