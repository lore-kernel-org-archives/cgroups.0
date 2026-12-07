Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612745;
	b=kWiH3YWxuC0wryzsl1Vztnd1rutJe/lexUAmpMiktHdhGj47IvbInrssso55yBUP5ZIl
	 QELo1LuuT01W6UfpZfjO6n1+9sTmnZBmeanzFF6pp8BlqQ1P36WRjAWjpy6i713dt7Ucb
	 CTriACFu2DjWOV+QzNcVjAIxjn17PAVJeNkkLFRvjMV1HXn7JvULRtOdenqNMR/bhyhku
	 P1TdOhlF8rlPV31eZjRTDnnlKVNxRsU1zHw48nTMlV3XeaLj11/ayfN+lmGsqk14+5iWz
	 QD8ewSYA5PAOsEde5gjgUaGlCktV/R/IFB944q093oNpsJDj1wQxbEuz/mtrEmFGGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Su2gfH4AfVrPE42LI/xU1RHlm9SLnPH4HXMcIq7NQxI=;
	b=3EJVZglPSUihRO/MgqmTHgYKU8k5FYiBvXWw+4wuZ3CXU3xjDblpMnrsl5DaEyrea0Kl
	 dW/gH9RGimuIfKPDL8spV5hBshPB7l6D+qB+ang71o9Xw0UuPZ8XW52bIAlUjdWgZekRr
	 v4OhUwJXNpAdOLM4lzLrGKvK0e7Fh37CCKYUTqeo3Yqf+G1FUBIgbfj+CK75usbevw9/O
	 SFRvSAZ82rBRlT77DMWEw/TJvCrq2YV0/uZ6RXOH+tCseke6yT0lI2mKb03mScVXwDI7E
	 t+kb/IODmCd6ZSHnjaScoqgeqdwrEelp+Wb9KghnKWmTXkGMfaDTEk+5aEo3MZXW4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t2cYnAk3;
	arc=none smtp.remote-ip=95.215.58.117
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF61606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t2cYnAk3
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=84DP6ZKcEoTWNTIX4U8nx1YQcayBSZdtCoP9d4BsUOo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612743; v=1; x=1797217543;
 b=t2cYnAk3Ty4J7jvxdxVkijozszxdQIzKqKTpFfVczLb1eA0wIQp+X2pRc8MaadqUbYlnpc0/
 2rZsOmV1dqSARvc1Fl9UeGjq8VTyDOe5DY2DTaweRcDM7pUJ1OC+uu/qOdnM+gkU4hjWRx1D06e
 YZh23xl4/D498AqWCLDrnACw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f4c2253646a90f42;
	Mon, 07 Dec 2026 03:05:36 +0000
X-Mizu-Trace-ID: f4c2253646a90f42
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
Subject: [PATCH v7 02/13] cpuset: introduce partition_disable()
Date: Mon,  7 Dec 2026 11:04:58 +0800
Message-Id: <20261207030509.3673785-3-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207030509.3673785-1-ridong.chen@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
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
5. Triggering required scheduler domain rebuilds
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
When a valid partition gives back its CPUs, the change of the parent's
effective_cpus is propagated to the tasks of the parent and to its
other children. A member or an invalid partition only has its state
updated, so that all the callers can call partition_disable()
directly.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 09b32569f41c..683cee16e831 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1775,6 +1775,67 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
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
+	cpuset_force_rebuild();
+	notify_partition_change(cs, old_prs);
+
+	/* A member or an invalid partition owns no CPU, nothing to propagate */
+	if (old_prs <= 0)
+		return;
+
+	/* Propagate changes in the parent's effective_cpus down the hierarchy */
+	if (!parent)
+		parent = &top_cpuset;
+	cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
+	update_sibling_cpumasks(parent, cs, tmp);
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

