Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047758;
	b=ybMPXckHKbsaSh42nHGTLL9zB3f565h4X84lKBaJ/jus2XupFpkMFcoll95sI4uwz529
	 xC38iK928p8cz9Xkq3UQJG103JCkpnVLIOM2JXkZCYNFE9hOu6a1TKGMKH3FkFgLxNXTW
	 AiK3Z9TtkeOVyAgSvNDglBE26f2mzOIrY7U2TwBSvwFGO3fz6n4d9UiKJZUn4UoesTtrP
	 QcHKk5VnX43vfKMuYUcJCl5IXKIrfmbf4oiTf0xMG05AIhkBw10sY7Mq5f1JlBeE/I8JV
	 Hc5D5ECYRyDY6W4uYoeGfWekWQIz4aS4Qnz0Ib3pjUERNt7afiqKZ0L3BFi8YOUvFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047758;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xMfJSXMcRl2vrF7fYfyeENq3BvDFi1bod+qBZ1IXD6w=;
	b=i+xwRo15puWCO74bQVIwfvEzQaideiZyvbCYL7e8l/OXvrn33nhW0iLhjJuOuMYsnp/a
	 udWB/LHQHeR16WCmLlIR8AeIWe2fV25Ry/zgiRuPXGdecuITorafFfcJLv8vdIZBnbDLX
	 5TeS9Ll0WDWBZSPnVbx6dDJX9m7RDmn5wViW6owJb86YT1Wyzot74t8RlzE6NcykbgH89
	 lZqVeIHXUoaFcgBPSXhpGe1qgIn2wpq/EuBzD1JBjt31VrMt70bYhLFlP9L2UxXaHLTV8
	 XyaEKYLTT8Y6mScapt5BjyMTztKo1RuTUQsewl/clYz7hqa0C9/7Mf9isGyYOVJoyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MKz5Elmh;
	arc=none smtp.remote-ip=91.218.175.93
Received: from mta0.migadu.com (out-93.mta0.migadu.com [91.218.175.93])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B68606A31D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MKz5Elmh
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JcfseM/ALmTxsbJqtfZ4QwVyqbLckTeTZ65GLjqUIIc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797047755; v=1; x=1797652555;
 b=MKz5ElmhRo1YXsGfaORXyBng+d5GzgD7C6mpAZLuC5y6NTltSIFyCbuT1YucI6OHTe22qu1P
 sCo2Y7AAJ0GCH7jfO99OE/k/nPsPk6mc+Gx5+fhiVlfBPItKZwUwrTNOvseGBKA1rrQ3D35JrMH
 EMcLxtGEqRAYRSAwCPO7KjDk=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 02d836e95de93ea0;
	Sat, 12 Dec 2026 03:55:55 +0000
X-Mizu-Trace-ID: 02d836e95de93ea0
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
Subject: [PATCH v9 12/13] cpuset: use local_partition_update() to update local partition
Date: Sat, 12 Dec 2026 11:54:34 +0800
Message-Id: <20261212035435.3880502-13-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035435.3880502-1-ridong.chen@linux.dev>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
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

Replace the partcmd_update handling of update_parent_effective_cpumask()
with local_partition_update() in update_cpumasks_hier(),
cpuset_hotplug_update_tasks() and partition_cpus_change(). The first two
compute the new effective exclusive CPUs with compute_excpus(), and
partition_cpus_change() passes the ones of the trial cpuset.

In cpuset_hotplug_update_tasks(), a top level partition is still
disabled directly with PERR_HOTPLUG when subpartitions_cpus becomes
empty, and its load balance flag is updated. Otherwise,
local_partition_update() invalidates a valid partition, e.g. a nested
one with PERR_INVPARENT, or revives an invalid one. An invalid
partition is only revived under a valid parent if its new effective
exclusive CPUs have an active CPU.

There are a few behavior changes, so that a local partition is handled
the same way on all paths:

 - A valid partition updated by its parent or by hotplug is validated
   with the same checks as a new partition, so it may also be
   invalidated for a housekeeping conflict.
 - The sibling exclusivity check is no longer done when reviving an
   invalid partition, as there is no such check when creating a new
   one [1]. Its cpuset.cpus may overlap with a sibling, and it takes the
   CPUs not used exclusively by its siblings. PERR_NOTEXCL is no longer
   reported.
 - A partition invalidated by hotplug clears its effective_xcpus like
   any other invalid partition, unless cpuset.cpus.exclusive is set.
   Before, it kept them, so its siblings could not take these CPUs
   while it was invalid.
 - Hotplug updates the effective_xcpus of a cpuset that is not a valid
   partition as well, the same as update_cpumasks_hier() does. Before,
   they were not updated, e.g. a child partition invalidated in place
   kept its effective_xcpus.

As partition_disable() and partition_enable() may update effective_cpus
directly, the tasks are always updated in cpuset_hotplug_update_tasks()
when the partition state is changed.

[1] https://lore.kernel.org/all/20261208112928.753766-15-ridong.chen@linux.dev/

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 96 +++++++++++++++++++++++-------------------
 1 file changed, 52 insertions(+), 44 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 543a8d696f05..510c7dcf355f 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2104,9 +2104,8 @@ static int local_partition_enable(struct cpuset *cs,
  *
  * Return: Partition error code (PERR_NONE indicates success)
  */
-static int __maybe_unused
-local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
-		       struct cpumask *excpus, struct tmpmasks *tmp)
+static int local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
+				  struct cpumask *excpus, struct tmpmasks *tmp)
 {
 	struct cpuset *parent = parent_cs(cs);
 	int part_error = PERR_NONE;	/* Partition error? */
@@ -2191,9 +2190,9 @@ local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
  * check for error and so partition_root_state and prs_err will be updated
  * directly.
  */
-static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
-					   struct cpumask *newmask,
-					   struct tmpmasks *tmp)
+static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
+							  struct cpumask *newmask,
+							  struct tmpmasks *tmp)
 {
 	struct cpuset *parent = parent_cs(cs);
 	int adding;	/* Adding cpus to parent's effective_cpus	*/
@@ -2589,12 +2588,13 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
 		rcu_read_unlock();
 
 		if (update_parent) {
-			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
+			compute_excpus(cp, tmp->new_cpus);
+			local_partition_update(cp, NULL, tmp->new_cpus, tmp);
 			/*
 			 * Capture current partition_root_state as it may have
 			 * changed. Always recompute effective cpumask as tmp->new_cpus
 			 * may be clobbered when update_sibling_cpumasks() is called
-			 * within update_parent_effective_cpumask().
+			 * within local_partition_update().
 			 */
 			new_prs = cp->partition_root_state;
 			compute_effective_cpumask(tmp->new_cpus, cp, parent);
@@ -2753,8 +2753,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 					   trialcs->effective_xcpus, tmp);
 	} else {
 		if (!trialcs->prs_err)
-			update_parent_effective_cpumask(cs, partcmd_update,
-							trialcs->effective_xcpus, tmp);
+			local_partition_update(cs, trialcs->exclusive_cpus,
+					       trialcs->effective_xcpus, tmp);
 		else if (is_partition_valid(cs))
 			partition_disable(cs, -cs->partition_root_state,
 					  trialcs->prs_err, tmp);
@@ -4206,56 +4206,64 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	static nodemask_t new_mems;
 	bool cpus_updated;
 	bool mems_updated;
-	int partcmd = -1;
 	struct cpuset *parent;
+	int old_prs;
 
 	wait_attach_done_lock();
 	parent = parent_cs(cs);
+	old_prs = cs->partition_root_state;
 	compute_effective_cpumask(&new_cpus, cs, parent);
 	compute_effective_nodemask(&new_mems, cs, parent);
 
-	if (!tmp || !cs->partition_root_state)
+	if (!tmp || !old_prs)
 		goto update_tasks;
 
-	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
-				       (cpumask_empty(&new_cpus) &&
-					partition_is_populated(cs, NULL)))) {
-		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
-				  tmp);
-		compute_effective_cpumask(&new_cpus, cs, parent);
+	if (is_remote_partition(cs)) {
+		if (cpumask_empty(subpartitions_cpus) ||
+		    (cpumask_empty(&new_cpus) &&
+		     partition_is_populated(cs, NULL))) {
+			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
+			update_partition_sd_lb(cs, old_prs);
+			compute_effective_cpumask(&new_cpus, cs, parent);
+		}
+		goto update_tasks;
 	}
 
 	/*
-	 * Force the partition to become invalid if either one of
-	 * the following conditions hold:
-	 * 1) empty effective cpus but not valid empty partition.
-	 * 2) parent is invalid or doesn't grant any cpus to child
-	 *    partitions.
-	 * 3) subpartitions_cpus is empty.
-	 */
-	if (is_local_partition(cs) &&
-	    (!is_partition_valid(parent) ||
-	     tasks_nocpu_error(parent, cs, &new_cpus) ||
-	     cpumask_empty(subpartitions_cpus)))
-		partcmd = partcmd_invalidate;
-	/*
-	 * On the other hand, an invalid partition root may be transitioned
-	 * back to a regular one if its effective xcpus has an active CPU.
+	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
+	 * Nested partitions are left to local_partition_update().
 	 */
-	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
-		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
-		partcmd = partcmd_update;
-
-	if (partcmd >= 0) {
-		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
-		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
-			compute_effective_cpumask(&new_cpus, cs, parent);
-			cpuset_force_rebuild();
-		}
+	if (is_local_partition(cs) && parent == &top_cpuset &&
+	    cpumask_empty(subpartitions_cpus)) {
+		partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
+		update_partition_sd_lb(cs, old_prs);
+	} else if (is_partition_valid(cs) || is_partition_valid(parent)) {
+		compute_excpus(cs, tmp->new_cpus);
+		/* Only try to revive an invalid partition with an active CPU */
+		if (is_partition_valid(cs) ||
+		    cpumask_intersects(tmp->new_cpus, cpu_active_mask))
+			local_partition_update(cs, NULL, tmp->new_cpus, tmp);
 	}
 
+	compute_effective_cpumask(&new_cpus, cs, parent);
+
 update_tasks:
-	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
+	/*
+	 * The parent may have cleared its effective_xcpus or invalidated cs
+	 * in place, update it as update_cpumasks_hier() does.
+	 */
+	if (cpuset_v2() && !is_partition_valid(cs) &&
+	    (!cs_is_member(cs) || !cpumask_empty(cs->exclusive_cpus))) {
+		spin_lock_irq(&callback_lock);
+		if (!cpumask_empty(cs->exclusive_cpus))
+			compute_excpus(cs, cs->effective_xcpus);
+		else
+			cpumask_clear(cs->effective_xcpus);
+		spin_unlock_irq(&callback_lock);
+	}
+	/* A partition state change may have updated effective_cpus already */
+	cpus_updated = cs->partition_root_state != old_prs ||
+		       !cpumask_equal(&new_cpus, cs->effective_cpus);
 	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
 	if (!cpus_updated && !mems_updated)
 		goto unlock;	/* Hotplug doesn't affect this cpuset */
-- 
2.34.1

