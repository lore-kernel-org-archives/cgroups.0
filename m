Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871059;
	b=rxQz+TlPOKjN/56gr9hO0BhEa3TPecOEodfStRpEncptBgKsFHIQiAm67sWBKURjtw/E
	 qs/13DuCyW38M4K4k4ZenuFZdOrSk+rnm7H+PZJuN90PEcWAdDkkVMPEXo/xmIuF68F5W
	 /g1/R1jzk+hiF5BiFPuWV93GX1qTCEB+4XunNXzZgS9URbiyQwGByD6fnUCrN4ibF7SNn
	 SavAbCJ9MaFOP3wS+dYic4I0rn/XNo5XZVfw81kKHPc296onmx/ZQ/ZdnFpjtj17HGaLP
	 axjQZAWSJtYRwJSEPFllVPjDy66Bn5BNcSKVyngTQ1TfAP4vmAgSOebY/0kL66Ons7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q5yQM+L2QlcsrCJElA19vzVt4cZFZdXBsEaH2zF64a8=;
	b=KsY5mNMlyWxaWmGjr6+JBPirDAwF13emy8bfEovPY8W+vKrE9nwy8ffOyrE1PoVgHRZN
	 2+tJWdffEljEsEPjLuLZ+1uWW4LMVPcEHsBZH6DyyN2lBiORL8o3HIveGFuIbi3RW+rPR
	 g+7qWrLJXW7hHzdzHpd1uLT7DEcBZYMzRbqvOZSo31TrHaHHRQL5yjQKFqb0teFYV2pqP
	 QaACNBZb5bGLV3bBVEuAQOFvS7jPx5G4RA/2Zdrm0HT5WdPJnWDIpSrV8rlYXdrbvy/8w
	 xeEFXlMgXslmwi1ilivz3pjq5/FZYFxPArNbvpRFvTeAPXWRHxKI5HGjLSEeky6cZEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEdKtIB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC491606A683;
	Sat,  2 Jan 2027 06:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEdKtIB7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871058;
	b=Nnr+hbYTOKLviZAw3q7eIBrrt2FczdF/8Afl4Uba9d0Bl866KOaqUSpQrX4t4RGOMqIu
	 LlxLnvT7bzMPbOGYQGCgsVuWnga8TfV6KwpCJXqF7NVqu4I8ryHSoPW+6pi50wnSwhpPx
	 jwKxQ/yhlCrhwqY67M7POWDdqsAoaymo43w/eTNkQrso04frVJgDbNneP7bepo1SlPql8
	 ltow4WrLxKBHvEPiKezrqIhvhX7x4a7D1Oi7G4WGMi0lFKsAd5+P6GoWUeslEKAVDGLXh
	 TP7sBsX9FbO37ouJfY6qpnqDAe5bOvOc11d9ME1SBT+g+rS+g3CkpSnIMAZmEGWvdsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q5yQM+L2QlcsrCJElA19vzVt4cZFZdXBsEaH2zF64a8=;
	b=fAk5bWN5ESLe1Tg8Al94i/41+e3rlTxdhCtOSgBYNdEH+x/1AUa3/CghXFModoHRNoqY
	 ob+KejLple3r3g0oWMV3hRzw61xbBFhrRYc/DMeaJtS04WZmkyJnQjBx6M/FYWq0o7mR9
	 ZfqBa3wkHlK1a2G7eE01lxGCF2fRzGQkEj2PLSTEylSIpg/3gay9t1MX4T+roEUX4SWAl
	 XOmTSqSM4FVHtri10OwTtA/Su7r7wBswyccK+6FRAapK2pGTIxY+P/iSa3ZYM0gVhdumz
	 FruIM/OYtBZ7B4Ex/Cj/EZUKFY8quWqEo2XHcw9XF/hXWC6494UEEcm8i1fPE+Tn1Bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CB931F000C4;
	Sat,  2 Jan 2027 06:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871058;
	bh=q5yQM+L2QlcsrCJElA19vzVt4cZFZdXBsEaH2zF64a8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EEdKtIB7TUmyjtaG/U4HiSqWYhCjlOFEjTxdx9W+eSeqbscpPso+w2mo7vnt5kc4q
	 1Lrte10k+mqsI3VU5Ud4McMJaDkOlx5YyOVTT5ofgB2T45oI7H2Em7UGkUHT6MrVI9
	 lkcK/WGw4ZvOyJyQapNC/reVrG4/wlWXNGEpYVV9HC+T89sVZuWJu85+mGN3LUh+nf
	 I98HSqZ64ZrPl99NOy3dcGhM89ts8lFvHOjuTysfXW/sK5ErVw4EY18owYLWBM+nPm
	 nXOn3Zqi78jylUmBq/GVztHt2g7RPs4YpPDDXfiVvvZ3LQWB9iQzVcw5DkmXGXH4N/
	 4WaIAfEewAaQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAEDD594A3;
	Sat,  2 Jan 2027 06:24:17 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:17 -0600
Subject: [PATCH 1/2] cgroup/cpuset: cache nr_effective_cpus in struct
 cpuset
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-sched-cpuset-concur-shares-v1-1-efd55f4441c5@gmail.com>
References: <20270102-sched-cpuset-concur-shares-v1-0-efd55f4441c5@gmail.com>
In-Reply-To: <20270102-sched-cpuset-concur-shares-v1-0-efd55f4441c5@gmail.com>
To: tj@kernel.org, peterz@infradead.org, longman@redhat.com, 
 mingo@redhat.com
Cc: hannes@cmpxchg.org, mkoutny@suse.com, vincent.guittot@linaro.org, 
 juri.lelli@redhat.com, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, 
 cgroups@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871056; l=6430;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=3gJLmvu2+ioD6WEfFZj9RvLup7hZFSjDM0NUyCBDKQQ=;
 b=MKwpS4u80HoI9Z0wLW6XltEbGlsViRhW/TgV4dJ8JMftQ8wTrWFxdwsLDXbW6QV0taGgCEK5z
 bAS6dVi+7dJCxwqzxg0P3I/tmZbttpse/wchqV4mz+zI6vNvjzrSYU3
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

cpuset_num_cpus() is invoked on the scheduler hot path under rq->lock
with IRQs disabled via calc_concur_shares() -> tg_cpus() (and also by
scx_bpf_cgroup_nr_cpus()). Currently, on every call it reads
num_online_cpus(), chases cs->effective_cpus (an extra offstack heap
allocation on CONFIG_CPUMASK_OFFSTACK=y server kernels), and executes
out-of-line cpumask_weight() scanning O(NR_CPUS) bitmap words. Reading
multi-word cs->effective_cpus without callback_lock also races with
concurrent cpumask_copy() updates.

Cache the effective CPU count in cs->nr_effective_cpus, updated via
WRITE_ONCE(cs->nr_effective_cpus, cpumask_weight(cs->effective_cpus)) at
all 11 effective_cpus write sites (9 in cpuset.c and 2 in cpuset-v1.c,
all holding callback_lock or running during __init). In
cpuset_num_cpus(), read READ_ONCE(cs->nr_effective_cpus) in O(1) and
move num_online_cpus() to the fallback path.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/cgroup/cpuset-internal.h |  6 ++++++
 kernel/cgroup/cpuset-v1.c       |  2 ++
 kernel/cgroup/cpuset.c          | 18 +++++++++++++-----
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 84a67bfea..780b418c1 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -106,6 +106,7 @@ struct cpuset {
 	/* effective CPUs and Memory Nodes allow to tasks */
 	cpumask_var_t effective_cpus;
 	nodemask_t effective_mems;
+	int nr_effective_cpus;
 
 	/*
 	 * Exclusive CPUs dedicated to current cgroup (default hierarchy only)
@@ -269,6 +270,11 @@ static inline bool cpuset_is_populated(struct cpuset *cs)
 	return cgroup_is_populated(cs->css.cgroup);
 }
 
+static inline void cpuset_update_nr_effective_cpus(struct cpuset *cs)
+{
+	WRITE_ONCE(cs->nr_effective_cpus, cpumask_weight(cs->effective_cpus));
+}
+
 /**
  * cpuset_for_each_child - traverse online children of a cpuset
  * @child_cs: loop cursor pointing to the current child
diff --git a/kernel/cgroup/cpuset-v1.c b/kernel/cgroup/cpuset-v1.c
index babea80f3..03e0de279 100644
--- a/kernel/cgroup/cpuset-v1.c
+++ b/kernel/cgroup/cpuset-v1.c
@@ -286,6 +286,7 @@ void cpuset1_hotplug_update_tasks(struct cpuset *cs,
 	cpuset_callback_lock_irq();
 	cpumask_copy(cs->cpus_allowed, new_cpus);
 	cpumask_copy(cs->effective_cpus, new_cpus);
+	cpuset_update_nr_effective_cpus(cs);
 	cs->mems_allowed = *new_mems;
 	cs->effective_mems = *new_mems;
 	cpuset_callback_unlock_irq();
@@ -637,6 +638,7 @@ void cpuset1_online_css(struct cgroup_subsys_state *css)
 	cs->effective_mems = parent->mems_allowed;
 	cpumask_copy(cs->cpus_allowed, parent->cpus_allowed);
 	cpumask_copy(cs->effective_cpus, parent->cpus_allowed);
+	cpuset_update_nr_effective_cpus(cs);
 	cpuset_callback_unlock_irq();
 }
 
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 8a27edef4..9ef2b5840 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1199,6 +1199,7 @@ static void reset_partition_data(struct cpuset *cs)
 
 	if (!cpumask_and(cs->effective_cpus, parent->effective_cpus, cs->cpus_allowed))
 		cpumask_copy(cs->effective_cpus, parent->effective_cpus);
+	cpuset_update_nr_effective_cpus(cs);
 }
 
 static inline bool is_remote_partition(struct cpuset *cs)
@@ -1279,6 +1280,7 @@ static void partition_xcpus_add(int new_prs, struct cpuset *parent,
 	isolated_cpus_update(new_prs, xcpus);
 
 	cpumask_andnot(parent->effective_cpus, parent->effective_cpus, xcpus);
+	cpuset_update_nr_effective_cpus(parent);
 }
 
 /*
@@ -1309,6 +1311,7 @@ static void partition_xcpus_del(int old_prs, struct cpuset *parent,
 
 	cpumask_or(parent->effective_cpus, parent->effective_cpus, xcpus);
 	cpumask_and(parent->effective_cpus, parent->effective_cpus, cpu_active_mask);
+	cpuset_update_nr_effective_cpus(parent);
 }
 
 /*
@@ -2353,6 +2356,7 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
 
 		spin_lock_irq(&callback_lock);
 		cpumask_copy(cp->effective_cpus, tmp->new_cpus);
+		cpuset_update_nr_effective_cpus(cp);
 		cp->partition_root_state = new_prs;
 		/*
 		 * Need to compute effective_xcpus if either exclusive_cpus
@@ -3703,6 +3707,7 @@ static int cpuset_css_online(struct cgroup_subsys_state *css)
 	spin_lock_irq(&callback_lock);
 	if (is_in_v2_mode()) {
 		cpumask_copy(cs->effective_cpus, parent->effective_cpus);
+		cpuset_update_nr_effective_cpus(cs);
 		cs->effective_mems = parent->effective_mems;
 	}
 	spin_unlock_irq(&callback_lock);
@@ -3913,6 +3918,7 @@ int __init cpuset_init(void)
 	cpumask_setall(top_cpuset.cpus_allowed);
 	nodes_setall(top_cpuset.mems_allowed);
 	cpumask_setall(top_cpuset.effective_cpus);
+	cpuset_update_nr_effective_cpus(&top_cpuset);
 	cpumask_setall(top_cpuset.effective_xcpus);
 	cpumask_setall(top_cpuset.exclusive_cpus);
 	nodes_setall(top_cpuset.effective_mems);
@@ -3942,6 +3948,7 @@ hotplug_update_tasks(struct cpuset *cs,
 
 	spin_lock_irq(&callback_lock);
 	cpumask_copy(cs->effective_cpus, new_cpus);
+	cpuset_update_nr_effective_cpus(cs);
 	cs->effective_mems = *new_mems;
 	spin_unlock_irq(&callback_lock);
 
@@ -4107,6 +4114,7 @@ static void cpuset_handle_hotplug(void)
 			}
 		}
 		cpumask_copy(top_cpuset.effective_cpus, &new_cpus);
+		cpuset_update_nr_effective_cpus(&top_cpuset);
 		spin_unlock_irq(&callback_lock);
 		/* we don't mess with cpumasks of tasks in top_cpuset */
 	}
@@ -4202,6 +4210,7 @@ void __init cpuset_init_smp(void)
 	top_cpuset.old_mems_allowed = top_cpuset.mems_allowed;
 
 	cpumask_copy(top_cpuset.effective_cpus, cpu_active_mask);
+	cpuset_update_nr_effective_cpus(&top_cpuset);
 	top_cpuset.effective_mems = node_states[N_MEMORY];
 
 	hotplug_node_notifier(cpuset_track_online_nodes, CPUSET_CALLBACK_PRI);
@@ -4329,17 +4338,16 @@ bool cpuset_cpus_allowed_fallback(struct task_struct *tsk)
  */
 int cpuset_num_cpus(struct cgroup *cgrp)
 {
-	int nr = num_online_cpus();
-	struct cpuset *cs;
-
 	if (cpuset_v2()) {
+		struct cpuset *cs;
+
 		guard(rcu)();
 		cs = css_cs(cgroup_e_css(cgrp, &cpuset_cgrp_subsys));
 		if (cs)
-			nr = cpumask_weight(cs->effective_cpus);
+			return READ_ONCE(cs->nr_effective_cpus);
 	}
 
-	return nr;
+	return num_online_cpus();
 }
 
 void __init cpuset_init_current_mems_allowed(void)

-- 
2.43.0


