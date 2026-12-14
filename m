Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259527;
	b=NaleMSvm1JR0LB+HZa4XEG4/cIN7JCzll4hn0pNqCB+1TXpcqIY4cHXw8P8A5vLwZS3H
	 Vrp8f+ZFtRTuB3B3ZBwaul8nrshs16VHpXJ1x865cmrOh2z4bj073Aek8iUafrAlEitnQ
	 kBMNY6Usl1SPJN7/Cguv4nrcBUoXRzhQAvAkEDr0smushOcxJ4NZcUt2E9pPEdeF4gNqI
	 ipk/xFm23x+uCqRC5GyxxKQz6qyvCf2OjLOOHgRYTsrPTjQuM5Sm/b0FIoOhKd8Iu4O2V
	 vydw2EtejNFi10s3a/TqqKrYKfWYKdQjVTlIsANLZwnR0fQfo49/4NA7UqYIxNsp5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259527;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wmy1XFnOPeWvsNTE90cYQtj35mW4iH2JBACnUz+D0P0=;
	b=p9FUrAxNZNlDXHdGHXL4ET/pX6b+LFviKgZZR1dtLqhvQlE14IA2uCavyjSDPT9xX1kx
	 AWsOBihnFnDlP+m0RI90xDjQbaNqJPKeYQnPCdCQQD3FgWmZx9wCEU7i64Q/G+SAxnC13
	 IKetl+WgE/S4eUmKSJTKidJJ3iBNJ9bXSZ/u2rPuGohTiL/YSvxVebc/O/BPbzuxA2naW
	 XpdrTK7riwq52f1Cg8ohjm+YVx5iGXqfRc2aDmvpf2fOhDgJQe2VBVoumsEAIUFh0LxOJ
	 6LCUL+zdCVt045VO3sWt+Veewer6Nads7FbfT6xJYtqXYrpKM8/cVZUkExtLMRS1k1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=scHCSZ3d;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0C46070224;
	Mon, 14 Dec 2026 14:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0C46070224
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=scHCSZ3d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259517;
	bh=Wmy1XFnOPeWvsNTE90cYQtj35mW4iH2JBACnUz+D0P0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=scHCSZ3drlTG/hoVB8sL1lgVKpx+jzUMll3URXq6id8nVcNNW6bko8rh6wXueCNLD
	 Injj+ycPKJFzknrlGm0BEvos59dT/A/J4ftTx5RjhtswBwPWYtYmDdONQDdDsOXHaW
	 7bDVTQMw64toCV1CVKnuSqTp8X93RI2/nFphH/KYqWWZOpzNVqvYYNvP5UHyVqZmwB
	 OKAVONrQUqtifkSKJMss/96b1KEDl+OSj2sdMLAn4YuJPgiSNzu2YLgPkiNwH04/XM
	 o9HhOLH+6lHYJn51fzoZcBCQeSImzMgJREKJl4TGnuy7wmr6r27rcRsCWRMEXJ7bTk
	 mxb6ZxCmYOsOQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z15287zgcK;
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
Subject: [PATCH v16 37/58] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Mon, 14 Dec 2026 09:44:48 -0500
Message-ID: <21b9ada1929da80dfb07bd786b40e66c215ca973.1797258820.git.mathieu.desnoyers@efficios.com>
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

A move to another cpuset reserves room in the new root domain. A write
does not. A rebuild of the sched domains can follow the write. The
rebuild clears every root domain, and can replace them with new ones.
So the room tested at the write would not hold after it. Without a
rebuild, the write would need its own copy of the reservation code of
an attach. A refusal is the smaller fix, as in f82f80426f7a.

Fix this by refusing with EBUSY a write to cpuset.cpus that leaves a
deadline task no CPU of the root domain that counts it. The check tests
the mask that the task would get, within its user affinity. So a write
that only adds CPUs can fail too. Without such a task, or with
admission control off, writes behave as before. To take such a task to
another root domain, move it to a cpuset there. The partition roots are
checked by "cgroup/cpuset: Refuse a partition change that moves a
deadline task".

Fixes: f82f80426f7a ("sched/deadline: Ensure that updates to exclusive cpusets don't break AC")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/cgroup/cpuset.c | 106 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 1722c4864fbe..3ec698360fa6 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1142,6 +1142,41 @@ static void update_partition_sd_lb(struct cpuset *cs, int old_prs)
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
@@ -2509,6 +2544,72 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 	}
 }
 
+/*
+ * Set @new_cpus to the effective CPUs that @cp gets if @cs takes the CPUs
+ * of @trialcs. @cp is @cs or one of its descendants.
+ */
+static void trial_effective_cpus(struct cpuset *cp, struct cpuset *cs,
+				 struct cpuset *trialcs, struct cpumask *new_cpus)
+{
+	struct cpuset *parent = parent_cs(cs);
+
+	if (!cpumask_and(new_cpus, trialcs->cpus_allowed, parent->effective_cpus) &&
+	    is_in_v2_mode())
+		cpumask_copy(new_cpus, parent->effective_cpus);
+	effective_cpus_below(cp, cs, new_cpus);
+}
+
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
+static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs,
+				      struct cpumask *new_cpus)
+{
+	struct cgroup_subsys_state *pos_css;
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
+		trial_effective_cpus(cp, cs, trialcs, new_cpus);
+		/*
+		 * Check a mask that grows too, not only one that shrinks. A
+		 * task whose user affinity holds some new CPUs and none of
+		 * the old ones gets only the new ones.
+		 *
+		 * Skip @cp if its mask stays the same. Skip the cpusets below
+		 * it too, unless @cp is an invalid partition root. Their masks
+		 * stay the same, and update_cpumasks_hier() skips them in the
+		 * same case.
+		 */
+		if (cpumask_equal(cp->effective_cpus, new_cpus)) {
+			if (!cp->partition_root_state)
+				pos_css = css_rightmost_descendant(pos_css);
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
@@ -2541,6 +2642,11 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (alloc_tmpmasks(&tmp))
 		return -ENOMEM;
 
+	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus)) {
+		free_tmpmasks(&tmp);
+		return -EBUSY;
+	}
+
 	/*
 	 * Check all the descendants in update_cpumasks_hier() if
 	 * effective_xcpus is to be changed.
-- 
2.47.3

