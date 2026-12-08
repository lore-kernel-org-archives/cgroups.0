Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729454;
	b=5S/JDegSRbJNRGXCkK9HXZNtDagnx3cV9z5C0pZx/zG9y1VUJs/gHLOdXz7o8/2hp6Gj
	 4YfD9Ngz9P1JRkZfvFqk0tt1S5y/S3iybFOe79PpHLiUc8JLR6Y0vyiNMMEt1NQ2yirco
	 nOtoIJNlDcnHOm/AtYJPsyugr8n+Mv6XMl/PmPHVP5a8z1GCwTTvhryS6Xjl5hrwwpQMI
	 yyis3XetPZDycP6RSb4zNSA9/znsApG89+IGt5QEIp6yyxUpGHXSqC9RiV2nYBF89CdTh
	 4PaP/Wn+amvQzr16P13scf9RL7oISQoVo4Fh97H6pyp2PEtxSXCeOTNFvMgSpUYRG4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729454;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L74M2CKi7DUyhGPc/xF4jMsLlF5kqIrDW0H74RGDQPA=;
	b=OEgJY9Onk+HffxQWabjU56V0mX46Gud6gTAM35Mk+B0+uNqfSnFEjOPQU+PYjB1Z/qlL
	 zq7/VBRPuGdEnsS3JB5lRfA79A97f9uJJnkLEA84cY96n310TxTItA/GFxF3c+B5dkRWE
	 atDcvYYHrb3WltFucE3d9tS/J01ij9wCZ1jX0+uWl00VDdS/iFfKYaCylpUcS1klPdW7k
	 MVN0MMfe3WuUpgT4LN53gHzeFbXHBL/f/DWtZV+OLA6vCXx2Me07ZwdZt3k+ue3IDq3f1
	 c3NnfZjGZ0OC2O055rOfzssjzqjejKa9Vl/UBbz3azTguMWagk6MtD0nRHGDCNsL11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xdvqtWCs;
	arc=none smtp.remote-ip=95.215.58.233
Received: from mta1.migadu.com (out-233.mta1.migadu.com [95.215.58.233])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DAD606A682
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DAD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xdvqtWCs
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lr1uukYoeWq2ZFQHlzT2G0k35i4Oydp2gcDJgQQb+Hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729451; v=1; x=1797334251;
 b=xdvqtWCsro4BXAJ93BeL9llYKMjaYoWugTkofC3diK6WS3cO/CB/EzpLUABHQbHT8bZbX0b6
 U0OaHsbEy8pgLAEdwI7gjp1j5+cH4bouIxZwK05IPnvkSzYgh8t0FOCfU36DJQags+nPkMLhcHq
 pE/dp4CVPEcjmYGjAbsC3LxQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 59c070fe10e3d21b;
	Tue, 08 Dec 2026 11:30:51 +0000
X-Mizu-Trace-ID: 59c070fe10e3d21b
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
Subject: [PATCH v8 12/14] cpuset: use local_partition_update() to update local partition
Date: Tue,  8 Dec 2026 19:29:26 +0800
Message-Id: <20261208112928.753766-13-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208112928.753766-1-ridong.chen@linux.dev>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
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
with local_partition_update() in update_cpumasks_hier() and
cpuset_hotplug_update_tasks(), and with __local_partition_update() in
partition_cpus_change().

In cpuset_hotplug_update_tasks(), local_partition_update() handles
both the invalidation and the revival of a local partition. A top level
partition is still disabled directly with PERR_HOTPLUG when
subpartitions_cpus becomes empty, and a nested one is invalidated with
PERR_INVPARENT by local_partition_update(). The load balance flag is
updated after a direct disable.

There are a few behavior changes, so that a local partition is handled
the same way on all paths:

 - A valid partition updated by its parent or by hotplug is validated
   with the same checks as on the other paths. So hotplug may also
   invalidate it for a housekeeping conflict, e.g. when an isolated
   partition would be left with no active housekeeping CPU outside.
 - A partition invalidated by hotplug clears its effective_xcpus like
   any other invalid partition, unless cpuset.cpus.exclusive is set.
   So it is revived if cpuset.cpus.exclusive, or cpuset.cpus if that
   is empty, has an active CPU under a valid parent, and validated as
   a new partition. If the revival fails, the error code is updated
   to the current reason.
 - The effective_xcpus of a cpuset that is not a valid partition is
   updated on hotplug as well, the same as update_cpumasks_hier()
   does, so it follows the parent's and is cleared for a child
   partition invalidated in place.

As partition_disable() and partition_enable() may update effective_cpus
directly, the tasks are always updated in cpuset_hotplug_update_tasks()
when the partition state is changed.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 90 ++++++++++++++++++++++--------------------
 1 file changed, 48 insertions(+), 42 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 46e6da07bfff..052f0281353d 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2163,7 +2163,7 @@ static bool is_user_xcpus_exclusive(struct cpuset *cs)
 	return exclusive;
 }
 
-static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
+static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
 {
 	/*
 	 * Reviving an invalid partition without cpuset.cpus.exclusive also
@@ -2216,9 +2216,9 @@ static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpma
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
@@ -2614,12 +2614,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
 		rcu_read_unlock();
 
 		if (update_parent) {
-			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
+			local_partition_update(cp, tmp);
 			/*
 			 * Capture current partition_root_state as it may have
 			 * changed. Always recompute effective cpumask as tmp->new_cpus
 			 * may be clobbered when update_sibling_cpumasks() is called
-			 * within update_parent_effective_cpumask().
+			 * within local_partition_update().
 			 */
 			new_prs = cp->partition_root_state;
 			compute_effective_cpumask(tmp->new_cpus, cp, parent);
@@ -2778,8 +2778,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 					   trialcs->effective_xcpus, tmp);
 	} else {
 		if (!trialcs->prs_err)
-			update_parent_effective_cpumask(cs, partcmd_update,
-							trialcs->effective_xcpus, tmp);
+			__local_partition_update(cs, trialcs->exclusive_cpus,
+						 trialcs->effective_xcpus, tmp);
 		else if (is_partition_valid(cs))
 			partition_disable(cs, -cs->partition_root_state,
 					  trialcs->prs_err, tmp);
@@ -4231,56 +4231,62 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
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
+	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
+	 * Nested partitions are left to local_partition_update().
 	 */
-	if (is_local_partition(cs) &&
-	    (!is_partition_valid(parent) ||
-	     tasks_nocpu_error(parent, cs, &new_cpus) ||
-	     cpumask_empty(subpartitions_cpus)))
-		partcmd = partcmd_invalidate;
-	/*
-	 * On the other hand, an invalid partition root may be transitioned
-	 * back to a regular one if its effective xcpus has an active CPU.
-	 */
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
+	} else if (is_partition_valid(cs) ||
+		   (is_partition_valid(parent) &&
+		    cpumask_intersects(user_xcpus(cs), cpu_active_mask))) {
+		/* Only try to revive an invalid partition with an active user CPU */
+		local_partition_update(cs, tmp);
 	}
 
+	compute_effective_cpumask(&new_cpus, cs, parent);
+
 update_tasks:
-	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
+	/*
+	 * The parent may have cleared its effective_xcpus or invalidated cs
+	 * in place, update it as update_cpumasks_hier() does.
+	 */
+	if (cpuset_v2() && !is_partition_valid(cs)) {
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

