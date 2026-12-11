Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008631;
	b=3O11276y/N1AMKNljyUY8MXrOXAjmaKWpv0MBCXXjrwPGnaZf6Hlt32Ql0A0znuY1/m7
	 Nn8If6ldMmSQD04an+5+069LMQ/Rl8kULzU5v2pYvsY5AdnFXfJhFKXS6TSMP6Mwm/nDl
	 Lbq3OsyrfZwy1XqFA2dHSuIC4iP2rsWaOkMw4lIhjHlC/5AnJPZe9jjs5NuPXG0RceqoI
	 aQjaXwxkaq3DBJT5mp5xftYrY7P5C7xAnP8vvvOQK7ORcg+QSloSAIeVP+eMRbNwZTSI6
	 tv4m9/8o7Gyl1xZgBYXMyk7qHuSRcyaJ+eSXGQZ/yqgNeFqsqRh5TOApjIog3yvWI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008631;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zRU69dX1+uFHLf9dqPZKSAWQMyC0Nwxd+RlNSG1rCHc=;
	b=dNwA3iGH1TRKTgc8bhXLwDZ0F+7/Xj4g0nwWVpSXO9Ig6oGXNxECoDMi0qXHVDdsPucr
	 sz6ZgsAB70cwDs1DY4ZEeZW8CFXxjxjQgtPBZHi3KfjoKzn3VNPN8leOOw6jsljoTJVAp
	 O5IXgeFHqEEqq6RzScpyMOCd1O6ta3wT/bqxBv4oyJMTTfrLQKcNCxYWIdck2Od5tUjiE
	 xDChgfgZHvtkhNAnGS+5nq5oQpkkkz4hTjSO6bZWneDe81aCnUxiVTSzxnynWI1NwAq/r
	 w4b7KnFkycfEY7g8tQrnIkxb9u1m/kr2s9S3e7yLT4qvGGqbXq+8N7cZtI7Go4o600g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tku5Jsw1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C006F606B731;
	Fri, 11 Dec 2026 17:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C006F606B731
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tku5Jsw1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008623;
	bh=zRU69dX1+uFHLf9dqPZKSAWQMyC0Nwxd+RlNSG1rCHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tku5Jsw1Ooe++zCVbVvL7m3R1zpj3nWmH/t6o/CWFOwBMvo1jnguB8Yx4thlCFqLF
	 NvLbeyx01MKfAmj+j/L/3xcCV6OOBorg56D0rFTbUiiPteHA3qPtjQijz7kvvcKodI
	 JbyxOebLJUp3CDnIhDtAsLoD8nEkaG5ftSXWNI/qu4imuOAZuj7j2sVh4XyH0AmGme
	 Q2PcfbmsVfjOqKn6TCZZov5AuFTmlcJdN4O33v51tk4p4W0UBhpDJMulmcv5/iNQ9+
	 QDrPzk7l5qQSlzY8psr4jGez0f691/QxWbumyHNYR9yVpo5vNx+DXAbaOzaISISp6X
	 hyWNq+fznxHDA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB72GYgzdyW;
	Fri, 11 Dec 2026 12:03:43 -0500 (EST)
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
Subject: [PATCH v15 37/58] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Fri, 11 Dec 2026 12:03:12 -0500
Message-ID: <5b48b4f41fe551e006ec6526592aef3081daae35.1797008330.git.mathieu.desnoyers@efficios.com>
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
 kernel/cgroup/cpuset.c | 98 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 242b33ef3157..1a19b39530f2 100644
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
@@ -2501,6 +2536,64 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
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
+	if (is_partition_valid(cs))
+		return true;
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		if (is_partition_valid(cp)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		trial_effective_cpus(cp, cs, trialcs, new_cpus);
+		/*
+		 * Test a mask that grows too. A task whose user affinity
+		 * holds some new CPUs and none of the old ones gets only
+		 * the new ones.
+		 */
+		if (cpumask_equal(cp->effective_cpus, new_cpus))
+			continue;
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
@@ -2533,6 +2626,11 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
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

