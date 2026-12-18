Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614211;
	b=K0TP4IQEeJyDWebTmYfiBiyCpXUAN/trlAjAKQ6/dO6GodF7fnkRZkLLIc+mLnmAex3I
	 +MjOdj31y1PJxKBKjZ9AwXV49FtAiX/CcLlsF+dDkDxIsA+//qTR5kumEEOQtm9IiKmCu
	 6ueKRXXs0KhEN/ePV0QQFqfdVx1DIYCNJXOiFOp0cf4KLmXI7AlLDipDOVhY3tZmnB9Jt
	 XzDLstqkwEsEazIrlCjK64isfJGVZ+8p2KOOkmMbKCDVi0VA3cSckwycX6jO/dH1dKQL9
	 gee10Pp/H+cls3u9iEkR3ea0u/dE1fpyEuWQvT0zXDO9iTxLE9lVG4lj9BhySbu0atw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614211;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zXcRKzjWcqVdU5X7Q39A9+BahhiNH98qyA4W0hvWzGM=;
	b=FwUwG64xDEkrMhUl5WT58QpSiYys2PgAL5r/9HMZicY/J1XAJspxlVi/nUkZPKoIrhyM
	 x3KUU+Gd1eGlbNavWpK4NG1wtcOfDluuHv2eYb7eAyM8xTPw3I4l/Tad2iTG9e9mBTke8
	 ZLTm4iIRJR8dp6yDK5qebM2ydu4fPTxmKrj5kJdRohNNO4SubhHuJR9Xtq3QQ/doTDNk6
	 UOZ61MP+5fqS/23Sb55v7FbJBooEVb0qugd5Uw+KVzcK+pmeW/FAoWGml14AVa7qpexzc
	 VqAbM4yfh6WFmjPqlpAAuaVFvJ+m9xTdtTi9Pfn5ng4p2tBMPnF21XPYay8Hqxa+1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RC5mGyHa;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E8760A260B;
	Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E8760A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RC5mGyHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=zXcRKzjWcqVdU5X7Q39A9+BahhiNH98qyA4W0hvWzGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RC5mGyHaKfMJzgllsn/76sEnnkgzWT4HZ5Jnk6s7DmiB6EJWLaaSZ2Vp8Hwm68zUN
	 ysdTKAo5rpqK2EYFiz9eXBGn23ebTYaCy30Txn+hUFwNzUjP98aIeQEwSGWzSzD2qK
	 cG/EaYUI9D13x2m6ORYw9+NN86Sn+APaUAKtcWEhTJ724q2q8C247pu4YmNhjz4BOT
	 xTeJgdfAx4nKDmCbBtkVXo+9blImLXjSLZYIE3ynEf0IezeXIS6QAJ1Nec54Lj5Qgn
	 ARSF4+rfv4Ttxyy/PdSlL+EGQWkQb7KButYVpuuzyfNIsCkIHENq2grJaMNeKKo7g+
	 GNlo5H86vZqHQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ812wbmzjFF;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v17 31/51] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Fri, 18 Dec 2026 12:16:23 -0500
Message-ID: <1ef77c73af76f4513fb1dbca1a5312cd5b348a5c.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

Commit f82f80426f7a ("sched/deadline: Ensure that updates to exclusive
cpusets don't break AC") refuses to shrink an exclusive cpuset below
the room its deadline tasks need. It treats the cpuset as one root
domain.

But with isolcpus=domain, or on cgroup v1 with sched_load_balance off,
a cpuset can hold CPUs of several root domains. For example, boot with
isolcpus=domain,1. A deadline task runs on CPU 1 in a cpuset of CPUs 1
and 2. Writing "2" to cpuset.cpus moves the task out of the default
root domain, to one that did not admit it.

Before this series, that root domain would not count the task. Its
total_bw would wrap when the task releases its bandwidth. Until the
next rebuild, it would then refuse small deadline tasks with EBUSY, and
admit large ones. Since "sched/deadline: Move a task's bandwidth to the
root domain it runs in", the bandwidth follows the task. The new root
domain would then go over its capacity, and its tasks would miss
deadlines. Both were found by reading.

Refusing the write is the smaller fix, as in f82f80426f7a. The other
way is to reserve room at the write, as a move to another cpuset does
in the new root domain. But a rebuild of the sched domains can follow
the write. The rebuild clears every root domain, and can replace them
with new ones. So the room reserved at the write would not hold after
it. When no rebuild follows, the write would need its own copy of the
reservation code of an attach.

Fix this by refusing with EBUSY a write to cpuset.cpus that leaves a
deadline task no CPU of the root domain that counts it. The check tests
the mask that the task would get, within its user affinity. So a write
that only adds CPUs can fail too. Without such a task, or with
admission control off, writes behave as before. To take such a task to
another root domain, move it to a cpuset there. Valid partition roots,
and the cpusets below them, are checked by "cgroup/cpuset: Refuse a
partition change that moves a deadline task".

The check walks the cpusets below the one written, from the top down.
Each cpuset gets a trial mask, dl_trial_cpus, protected by cpuset_mutex.
The walk computes it from the trial mask of the parent. It skips a
cpuset whose mask stays the same, with the cpusets below it. So a write
costs one step per cpuset whose mask changes. Computing each mask again
from the written cpuset would cost the square of the depth of a chain of
cpusets, under rcu_read_lock(). The owner of a delegated subtree can
build such a chain.

By reading, the check misses a boost that starts after it. The check
accepts any mask for a task that left SCHED_DEADLINE before its 0-lag
time and is not boosted, since that task is out of the class. A boost
takes no cpuset_mutex, so it can start after the check. It brings the
task back into the class. Its bandwidth then follows it to its new
root domain, with no test for room.

Fixes: f82f80426f7a ("sched/deadline: Ensure that updates to exclusive cpusets don't break AC")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/cgroup/cpuset-internal.h |   6 ++
 kernel/cgroup/cpuset.c          | 130 +++++++++++++++++++++++++++++++-
 2 files changed, 134 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index a83443dfb788..cb26b0966356 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -134,6 +134,12 @@ struct cpuset {
 	 */
 	cpumask_var_t exclusive_cpus;
 
+	/*
+	 * Scratch mask of the deadline checks of a change: the effective
+	 * CPUs that this cpuset would get. Protected by cpuset_mutex.
+	 */
+	cpumask_var_t dl_trial_cpus;
+
 	/*
 	 * This is old Memory Nodes tasks took on.
 	 *
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index d5cdf2778f10..d0cea45b19c8 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -645,11 +645,12 @@ struct cpuset *dup_or_alloc_cpuset(struct cpuset *cs)
 	init_llist_node(&trial->attach_node);
 
 	/* Setup cpumask pointer array */
-	cpumask_var_t *pmask[4] = {
+	cpumask_var_t *pmask[5] = {
 		&trial->cpus_allowed,
 		&trial->effective_cpus,
 		&trial->effective_xcpus,
-		&trial->exclusive_cpus
+		&trial->exclusive_cpus,
+		&trial->dl_trial_cpus
 	};
 
 	if (alloc_cpumasks(pmask, ARRAY_SIZE(pmask))) {
@@ -678,6 +679,7 @@ void free_cpuset(struct cpuset *cs)
 	free_cpumask_var(cs->effective_cpus);
 	free_cpumask_var(cs->effective_xcpus);
 	free_cpumask_var(cs->exclusive_cpus);
+	free_cpumask_var(cs->dl_trial_cpus);
 	kfree(cs);
 }
 
@@ -1142,6 +1144,41 @@ static void update_partition_sd_lb(struct cpuset *cs, int old_prs)
 		cpuset_force_rebuild();
 }
 
+/*
+ * Return false if @new_cpus as the CPUs of @cp would take a deadline
+ * task of @cp out of the root domain that counts its bandwidth.
+ * @pending and @leaving are NULL, or describe the rebuild at the end
+ * of the change, as for dl_task_keeps_root_domain(). The caller must
+ * hold rcu_read_lock(). This function drops it and takes it again.
+ */
+static bool dl_tasks_keep_cpus(struct cpuset *cp, const struct cpumask *new_cpus,
+			       const struct cpumask *pending,
+			       const struct cpumask *leaving)
+{
+	struct css_task_iter it;
+	struct task_struct *task;
+	bool keep = true;
+
+	if (!dl_tasks_hold_bw() || !css_tryget_online(&cp->css))
+		return true;
+	rcu_read_unlock();
+
+	css_task_iter_start(&cp->css, 0, &it);
+	while (keep && (task = css_task_iter_next(&it))) {
+		/* The top cpuset leaves the mask of these tasks alone. */
+		if (cp == &top_cpuset &&
+		    (task->flags & (PF_KTHREAD | PF_NO_SETAFFINITY)))
+			continue;
+		keep = dl_task_keeps_root_domain(task, new_cpus, pending,
+						 leaving);
+	}
+	css_task_iter_end(&it);
+
+	rcu_read_lock();
+	css_put(&cp->css);
+	return keep;
+}
+
 /*
  * Set @new_cpus to the effective CPUs that @cp gets. On entry, @new_cpus
  * holds those that @from gets. @from is @cp or one of its ancestors. Work
@@ -1172,6 +1209,33 @@ static void effective_cpus_below(struct cpuset *cp, struct cpuset *from,
 	}
 }
 
+/*
+ * Set the trial mask of @cp to the effective CPUs that @cp would get.
+ * @cpus stands for the CPUs of @cp, and @from for the effective CPUs of
+ * its parent. Compute it as compute_effective_cpumask() does for a
+ * cpuset that is not a valid partition root. Return the trial mask.
+ */
+static struct cpumask *dl_set_trial_cpus(struct cpuset *cp,
+					 const struct cpumask *cpus,
+					 const struct cpumask *from)
+{
+	struct cpumask *new_cpus = cp->dl_trial_cpus;
+
+	if (!cpumask_and(new_cpus, cpus, from) && is_in_v2_mode())
+		cpumask_copy(new_cpus, from);
+	return new_cpus;
+}
+
+/*
+ * Set the trial mask of @cp from that of its parent, and return it. The
+ * caller has set the trial mask of the parent earlier in the same walk.
+ */
+static struct cpumask *dl_trial_below(struct cpuset *cp)
+{
+	return dl_set_trial_cpus(cp, cp->cpus_allowed,
+				 parent_cs(cp)->dl_trial_cpus);
+}
+
 /*
  * tasks_nocpu_error - Return true if tasks will have no effective_cpus
  */
@@ -2509,6 +2573,62 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 	}
 }
 
+/*
+ * Return false if the CPUs of @trialcs make a deadline task of @cs, or of
+ * a descendant, leave the root domain that counts its bandwidth. A cpuset
+ * can hold CPUs of several root domains: with isolcpus="domain", or on
+ * cgroup v1 with sched_load_balance off. If the task gets only CPUs of
+ * another root domain, it runs there, but that root domain did not admit
+ * it. Only a move to another cpuset may take the task there: the move
+ * asks that root domain for room.
+ *
+ * Valid partition roots and the cpusets below them are not checked here.
+ * This includes @cs if it is one.
+ */
+static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs)
+{
+	struct cgroup_subsys_state *pos_css;
+	struct cpumask *new_cpus;
+	struct cpuset *cp;
+	bool keep = true;
+
+	if (is_partition_valid(cs) || !dl_tasks_hold_bw())
+		return true;
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		if (is_partition_valid(cp)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		if (cp == cs)
+			new_cpus = dl_set_trial_cpus(cs, trialcs->cpus_allowed,
+						     parent_cs(cs)->effective_cpus);
+		else
+			new_cpus = dl_trial_below(cp);
+		/*
+		 * Check a mask that grows too, not only one that shrinks. A
+		 * task whose user affinity holds some new CPUs and none of
+		 * the old ones gets only the new ones.
+		 *
+		 * Skip @cp and the cpusets below it if the mask of @cp stays
+		 * the same: their masks stay the same too. Then each cpuset
+		 * that the walk reaches has a parent with a trial mask set.
+		 * An invalid partition root below @cs keeps its mask too.
+		 * update_cpumasks_hier() leaves it invalid, because its parent
+		 * is not a valid partition root: the walk skips those.
+		 */
+		if (cpumask_equal(cp->effective_cpus, new_cpus)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		keep = dl_tasks_keep_cpus(cp, new_cpus, NULL, NULL);
+		if (!keep)
+			break;
+	}
+	rcu_read_unlock();
+	return keep;
+}
+
 /**
  * update_cpumask - update the cpus_allowed mask of a cpuset and all tasks in it
  * @cs: the cpuset to consider
@@ -2541,6 +2661,11 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (alloc_tmpmasks(&tmp))
 		return -ENOMEM;
 
+	if (!dl_tasks_keep_root_domain(cs, trialcs)) {
+		free_tmpmasks(&tmp);
+		return -EBUSY;
+	}
+
 	/*
 	 * Check all the descendants in update_cpumasks_hier() if
 	 * effective_xcpus is to be changed.
@@ -3989,6 +4114,7 @@ int __init cpuset_init(void)
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.effective_cpus, GFP_KERNEL));
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.effective_xcpus, GFP_KERNEL));
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.exclusive_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&top_cpuset.dl_trial_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
-- 
2.47.3

