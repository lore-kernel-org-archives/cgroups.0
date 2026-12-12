Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071151;
	b=PSgjpoF3GjQJsg7GjeJ1WRAbZpI4bmssTfgXxYSWZSNcYHqMyRyBQld1siWYhFnoGp8x
	 XKrXJ2NQRI1qXY1PX+QC9QyRVt15MOjzgIZ/NrMX7Lf/Ade4kHTf/9Y9JvjH4yqxttpoc
	 y2/PM7Ui8l7R1WPOTq5yYkPmzU63XBy6WheqkRP0w/rrJTIwCb61leDjh+DgbkOiWOISJ
	 Oq+aMT40Eawrgk79jwGMJquck2sh9xcM7iyvBqly/tihtBCUXCbp7iKHmHGErVqViSFa5
	 5r9tVhwgtvogLn8fP3TUs212kJ6NGj9FNXhyKIwgzodqtf26TOWdR8GO1XDzDYlRGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071151;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mCtd9WF7hzaKUd46AHoWvUyCEzcFtfpshuBvZ3KGMTg=;
	b=WAaXlkJD3ppjDretols8a1jJInVvh9h7vWWrSibbn8qxkXRlZgyWhrVvyqmZMtOz5+g5
	 T63NB9wT8OWii3Im0xOWLxLADWdWru5FnjSMNx+RzX//uz0zUN/Xq5P60Edr+1xDNJ+bn
	 BelsycWlMWOBusa6OoNxKxqGgpmWiHPgMsIM+nLyVraknVmJPkkqr4Bsit+t7SFjwI79h
	 acLlndHjJLYOt4u9+WNVEihWJSvWedLDpPD0OfB3vEK4ztarx3+dWG9aoWxDm9CPBwwJl
	 SOmV95zc/A9gQ1oA3KLKCK8U4rNrTXMyFDwnCf/4Jboqa5RpzGGT+g0KwDWkUTXLIKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cug+flnc;
	arc=none smtp.remote-ip=95.215.58.59
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3BB606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cug+flnc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oc4NcSgjEDM4AahIiBMK07Uzt9BkYJCm/cYXbV/hNMY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071149; v=1; x=1797675949;
 b=Cug+flncVJ6m01un7ltEnHSYDCJMmnDmvewqSqbMBQglQlc3fXELS+vQoFOJSEiUbfUelx2I
 DcjazugihUTriop3QZkd4UvGxDNPQpuxIT32TZZkUnHIHpsWxuM4oC40jWHpjB4DYCOPVB+fvBN
 OKxMBrcaUvpWIIrujQNiM20A=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6f6acccb20d906ca;
	Sat, 12 Dec 2026 10:25:49 +0000
X-Mizu-Trace-ID: 6f6acccb20d906ca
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
Subject: [PATCH v10 13/14] cpuset: use local_partition_update() to update local partition
Date: Sat, 12 Dec 2026 18:23:40 +0800
Message-Id: <20261212102341.44275-14-ridong.chen@linux.dev>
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

Replace the partcmd_update handling of update_parent_effective_cpumask()
with local_partition_update() in update_cpumasks_hier(),
cpuset_hotplug_update_tasks() and partition_cpus_change(). The first two
compute the new effective exclusive CPUs with compute_excpus(), and
partition_cpus_change() passes the ones of the trial cpuset.

In cpuset_hotplug_update_tasks(), while subpartitions_cleared is set, a
valid partition is disabled directly with PERR_HOTPLUG and its load
balance flag is updated, and no invalid partition is revived.
Otherwise, local_partition_update() invalidates a valid partition, e.g.
a nested one with PERR_INVPARENT, or revives an invalid one.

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
 - An invalid partition is revived on hotplug with the same checks as
   a new partition, so it may be revived without an active CPU if it
   has no task.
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
 kernel/cgroup/cpuset.c | 98 ++++++++++++++++++++++--------------------
 1 file changed, 52 insertions(+), 46 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 5c3e74bd73fa..26946216e1d1 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2110,9 +2110,8 @@ static int local_partition_enable(struct cpuset *cs,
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
@@ -2197,9 +2196,9 @@ local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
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
@@ -2595,12 +2594,13 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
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
@@ -2759,8 +2759,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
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
@@ -4212,59 +4212,65 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	static nodemask_t new_mems;
 	bool cpus_updated;
 	bool mems_updated;
-	int partcmd = -1;
 	struct cpuset *parent;
+	int old_prs;
 
 	wait_attach_done_lock();
 	parent = parent_cs(cs);
-	compute_effective_cpumask(&new_cpus, cs, parent);
+	old_prs = cs->partition_root_state;
 	compute_effective_nodemask(&new_mems, cs, parent);
 
-	if (!tmp || !cs->partition_root_state)
+	if (!tmp || !old_prs)
 		goto update_tasks;
 
-	if (is_remote_partition(cs) && (subpartitions_cleared ||
-					(cpumask_empty(&new_cpus) &&
-					 partition_is_populated(cs, NULL)))) {
-		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
-				  tmp);
+	if (is_remote_partition(cs)) {
 		compute_effective_cpumask(&new_cpus, cs, parent);
+		if (subpartitions_cleared ||
+		    (cpumask_empty(&new_cpus) &&
+		     partition_is_populated(cs, NULL))) {
+			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
+			update_partition_sd_lb(cs, old_prs);
+			goto update_tasks;
+		}
+		goto update_xcpus;
 	}
 
 	/*
-	 * Force the partition to become invalid if either one of
-	 * the following conditions hold:
-	 * 1) empty effective cpus but not valid empty partition.
-	 * 2) parent is invalid or doesn't grant any cpus to child
-	 *    partitions.
-	 * 3) subpartitions_cpus has been cleared.
+	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
+	 * Disable all the partitions and revive none of them, or the
+	 * partitions visited later would not be invalidated.
 	 */
-	if (is_local_partition(cs) &&
-	    (!is_partition_valid(parent) ||
-	     tasks_nocpu_error(parent, cs, &new_cpus) ||
-	     subpartitions_cleared))
-		partcmd = partcmd_invalidate;
-	/*
-	 * On the other hand, an invalid partition root may be transitioned
-	 * back to a regular one if its effective xcpus has an active CPU.
-	 * No partition is revived after subpartitions_cpus is cleared, or
-	 * the partitions visited later would not be invalidated.
-	 */
-	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
-		 !subpartitions_cleared &&
-		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
-		partcmd = partcmd_update;
-
-	if (partcmd >= 0) {
-		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
-		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
-			compute_effective_cpumask(&new_cpus, cs, parent);
-			cpuset_force_rebuild();
+	if (subpartitions_cleared) {
+		if (is_partition_valid(cs)) {
+			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
+			update_partition_sd_lb(cs, old_prs);
 		}
+	} else {
+		compute_excpus(cs, tmp->new_cpus);
+		local_partition_update(cs, NULL, tmp->new_cpus, tmp);
 	}
 
 update_tasks:
-	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
+	compute_effective_cpumask(&new_cpus, cs, parent);
+update_xcpus:
+	/*
+	 * The parent may have cleared its effective_xcpus or invalidated cs
+	 * in place, update it as update_cpumasks_hier() does.
+	 */
+	if (cpuset_v2() && !is_partition_valid(cs)) {
+		if (!cpumask_empty(cs->exclusive_cpus)) {
+			spin_lock_irq(&callback_lock);
+			compute_excpus(cs, cs->effective_xcpus);
+			spin_unlock_irq(&callback_lock);
+		} else if (!cpumask_empty(cs->effective_xcpus)) {
+			spin_lock_irq(&callback_lock);
+			cpumask_clear(cs->effective_xcpus);
+			spin_unlock_irq(&callback_lock);
+		}
+	}
+	/* A partition state change may have updated effective_cpus already */
+	cpus_updated = cs->partition_root_state != old_prs ||
+		       !cpumask_equal(&new_cpus, cs->effective_cpus);
 	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
 	if (!cpus_updated && !mems_updated)
 		goto unlock;	/* Hotplug doesn't affect this cpuset */
-- 
2.34.1

