Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071058;
	b=3NWBaKK0eGRVY7TxnSmQg3wOQl3VOAp5Z64bRPW31jpcoSBJK9NE4tYhQiTYR6F3Kf2o
	 YzX9acPxQdqry4aKLidIvQBGBNioKnhPhCEPzB+i8jAUrMI75IKt1C+BTrLSH88e6gcmX
	 5ZYECpVZr+PCNNGWNeIjHurMs3g0ssxa5ZlGZI85gBLOVwasT+SaqYpbNaM1QcW197+55
	 DU/j4J3ZfpHQTc6YaKPT5sBW+3rHOyX2neMjomP1IuhcjCu2W4Tu7eSpDPghSFg/eHwYC
	 6TzDCS6on8ToZUQdY7AIVoW//MXVoTIbi+xBaAXTtovPeoQHIJUt0RAkaTjMaDrNQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6jH7Ld+xOrh6g3mv1eiot/zDVDjjCkMpQFi2hcl2Xnc=;
	b=38ecoei2aOxHhaBDZeZaftYyNjEybh/U1Qgm/q/vGYYUomuibaRKa7+uRSzIeayX6Ij2
	 8dVYr0DZWsPR/wE+pEEv9z91d5MbBsfDcbPN5Nb11T/eXbvicNcYHlx+qpamSRQTtv+iv
	 Vl46E18gZ0rgl9XtRC24Cr8njMViSZJdQ9JpzhQi/bZE2GY7U5CQgsXSAIE706blBzDeE
	 m6lGC9zT9vMAKRIWnfxA8909YzajUDNbGrEXBmq4SV0eErfEbhRfyd/EnHyAc20KlVJ7O
	 QWJatm9o05dZ9MWs+eEI5wrey5jlMWnQKuPBhrVX1xjP3En2EhMUZX/1w1WzxuhP2sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xSIvglz8;
	arc=none smtp.remote-ip=95.215.58.20
Received: from mta1.migadu.com (out-20.mta1.migadu.com [95.215.58.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5753606A33E
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5753606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xSIvglz8
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=18pB7GVWXul6xJi8NaTHW8PYLeT96I7Wo2zNMAvjLrc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071055; v=1; x=1797675855;
 b=xSIvglz8NzmAiDAAhzIl2T/Vv0vShdJm5f6tTs3mtGR82BjwwZlgs5NBLvAw6tTGU2jvMWwn
 qNWkNcDoGwOUY9Ls5aRrcz90nsU/UZNKBlWA4/Ds5mzNT41CAdt8oLnD5WS/vt8wNvJlwpYBIEl
 dxufb7lxx0DK9VTDrzv8Iyn0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed544624f4ad46e3;
	Sat, 12 Dec 2026 10:24:15 +0000
X-Mizu-Trace-ID: ed544624f4ad46e3
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v10 02/14] cpuset: introduce partition_disable()
Date: Sat, 12 Dec 2026 18:23:29 +0800
Message-Id: <20261212102341.44275-3-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212102341.44275-1-ridong.chen@linux.dev>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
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

From: Ridong Chen <chenridong@xiaomi.com>

Add partition_disable() to consolidate updates to key cpuset structures
during partition disablement, including:
1. remote_partition
2. effective_xcpus
3. partition_root_state
4. prs_err

Key operations performed:
1. Cleaning up remote_partition
2. Removing exclusive CPUs via partition_xcpus_del()
3. Recomputing effective exclusive CPUs mask
4. Updating partition state and error status
5. Triggering scheduler domain rebuilds for a valid partition
6. Sending partition change notifications
7. Propagating the change of the parent's effective_cpus

Only the CPUs actually granted by the parent are given back, as the
parent may have shrunk. An invalid partition, or a partition under an
invalid parent, has already given back its exclusive CPUs, so there is
nothing to delete. A remote partition gets its CPUs from top_cpuset,
which owns all the CPUs.

effective_xcpus is only recomputed when exclusive_cpus is set. With an
empty exclusive_cpus, it is cleared by reset_partition_data() right
after, so the sibling scan in compute_excpus() would be wasted work
under callback_lock.

The parent is derived from @cs, top_cpuset for a remote partition.
When CPUs are given back, the change of the parent's effective_cpus is
propagated to the tasks of the parent and to its other children. A
member or an invalid partition only has its state updated, so that all
the callers can call partition_disable() directly.

The walk from top_cpuset may reach a remote partition being disabled
and reset its prs_err, so prs_err is set again after the propagation,
and the change is notified at the end with the final state.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 65 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 55d797d8977b..cee437506e5c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1783,6 +1783,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
 	notify_partition_change(cs, old_prs);
 }
 
+/**
+ * partition_disable - Disable partition root state for a cpuset
+ * @cs: The cpuset to disable partition for
+ * @new_prs: New partition root state (should be non-positive)
+ * @prs_err: Error code to set if disabling due to validation failure
+ * @tmp: Temporary masks
+ *
+ * A valid partition gives its CPUs back to its parent (top_cpuset for a
+ * remote partition), and the change is propagated down the hierarchy.
+ */
+static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
+					     enum prs_errcode prs_err,
+					     struct tmpmasks *tmp)
+{
+	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
+	int old_prs = cs->partition_root_state;
+	bool parent_changed = false;
+
+	lockdep_assert_cpuset_lock_held();
+	WARN_ON_ONCE(new_prs > 0);
+	WARN_ON_ONCE(!cpuset_v2());
+	/*
+	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
+	 * which should clear subpartitions_cpus. We should not emit a warning for this
+	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
+	 * may already be cleared when disabling a remote partition.
+	 */
+	if (!parent)
+		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
+			     !cpumask_empty(subpartitions_cpus));
+
+	spin_lock_irq(&callback_lock);
+	cs->remote_partition = false;
+	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
+	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
+		if (parent)
+			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
+				    parent->effective_xcpus);
+		parent_changed = !cpumask_empty(cs->effective_xcpus);
+		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
+	}
+	/*
+	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
+	 * empty, as reset_partition_data() clears it below.
+	 */
+	if (!cpumask_empty(cs->exclusive_cpus))
+		compute_excpus(cs, cs->effective_xcpus);
+	partition_state_update(cs, new_prs, prs_err);
+	spin_unlock_irq(&callback_lock);
+	/* Only a valid partition has a sched domain to remove */
+	if (old_prs > 0)
+		cpuset_force_rebuild();
+
+	/* Propagate changes in the parent's effective_cpus down the hierarchy */
+	if (parent_changed) {
+		if (!parent)
+			parent = &top_cpuset;
+		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
+		update_sibling_cpumasks(parent, cs, tmp);
+		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
+		WRITE_ONCE(cs->prs_err, prs_err);
+	}
+	notify_partition_change(cs, old_prs);
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

