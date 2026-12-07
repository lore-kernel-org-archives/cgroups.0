Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612796;
	b=1Tb4VECJfUNLtv8tULDtNGrj0z7g8UI+9c9CC5lw51M/Fj0yZvWLECdwHamgM1ct86S5
	 i1uQpFyg8fmwYIlqOFW2zwVSZQmm8dJefRaJ0tSwdiTpNbzUTCyZOFSLJ9N5uEwgGuA6t
	 WMSwJGeMl0uoXVRqaYhpztOJebOfZIzWOXBFu/Vo5P9hhJwwmqy1EgESQX/xM6QAoJorS
	 Ke900heq+QXKxDVFU6xOKKQLY+QN93XplU8GW3R//1wIEjzh8FV9JhYJ3Ad4uIN/fkLbe
	 lND4cTf8WIj+vE9Vj2lUQCVhC4wlK9/vAqoeDs3Rsd51XkCeV4hPJpv6fer+56kVDng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612796;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cm3Pml428leqikzQUAm3lxvoK8HfAl00A4CJI8zJrEk=;
	b=dBKP+rFhS8dKi2TyNgpYM2NtQHaGrLuJtBCnViYm1ocDZtWwMZFrtZGk86U2VTOX6NVy
	 P+EE2gw3Xe7TLjJLHRUwLZYmUegaHohrZWAppCICsTvh/WBaK/iC16Yk1IysW93OuDH0H
	 49aYezBxBOi6Eb9UuywdHt+3Kwv2KhQdXZSpFrm32/aNN1hTTObhdA2g3j/p+Dkc6w3JM
	 0jvITtC2x63q6Pf3htQob2j5m3YQACzKx7/sLO9M6JpRI087CZoNMfHWB1WdVRLAY5SnG
	 scNVH4VuAPk6RwvkHnxmcYLALjKOLO9RTo2GWrA3Gn0dplZQdqqdwGqP4VtFS6HLqAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xnR4xNu5;
	arc=none smtp.remote-ip=91.218.175.145
Received: from mta0.migadu.com (out-145.mta0.migadu.com [91.218.175.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C11606A322
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C11606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xnR4xNu5
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KfjH3qrbwsNdjtSwlSM5wcZOTqHcoeCoBNvzOOQbBRE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612792; v=1; x=1797217592;
 b=xnR4xNu56amwH1PTCa6JVfb2NnBzxB1gnhQ0RD2SPEXGZ7/MX0XPRcqGZtS6rN9PF4A2A7yL
 fnW+eyUKPwRgxJts5hWJV7JLiiimtpBmeBqk/D+4nV4iWxx/HvffZ3OulRYT2Si/2fLp6WCK2bA
 dN69t5CoaOXmxmoPP9rTLPxw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e81a603a401877a2;
	Mon, 07 Dec 2026 03:06:32 +0000
X-Mizu-Trace-ID: e81a603a401877a2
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
Subject: [PATCH v7 12/13] cpuset: use local_partition_update() to update local partition
Date: Mon,  7 Dec 2026 11:05:08 +0800
Message-Id: <20261207030509.3673785-13-ridong.chen@linux.dev>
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
   with the same checks as on the other paths.
 - A partition invalidated by hotplug clears its effective_xcpus like
   any other invalid partition, unless cpuset.cpus.exclusive is set.
   So it is revived if cpuset.cpus.exclusive, or cpuset.cpus if that
   is empty, has an active CPU, and validated as a new partition.

effective_cpus is saved before any partition state change in
cpuset_hotplug_update_tasks(), as partition_disable() updates it
directly, so the tasks of an invalidated partition are still updated.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 79 +++++++++++++++++++-----------------------
 1 file changed, 36 insertions(+), 43 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 0c18e5cab813..4ebc6a0b1fab 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2175,7 +2175,7 @@ static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
 	return PERR_NONE;
 }
 
-static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
+static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
 {
 	/* Only an invalid partition without exclusive_cpus needs the check */
 	bool excl_check = is_partition_invalid(cs) &&
@@ -2223,9 +2223,9 @@ static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpma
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
@@ -2621,12 +2621,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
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
@@ -2785,8 +2785,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 					   trialcs->effective_xcpus, tmp);
 	} else {
 		if (!trialcs->prs_err)
-			update_parent_effective_cpumask(cs, partcmd_update,
-							trialcs->effective_xcpus, tmp);
+			__local_partition_update(cs, trialcs->exclusive_cpus,
+						 trialcs->effective_xcpus, tmp, false);
 		else if (is_partition_valid(cs))
 			partition_disable(cs, -cs->partition_root_state,
 					  trialcs->prs_err, tmp);
@@ -4234,60 +4234,53 @@ void cpuset_force_rebuild(void)
  */
 static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 {
-	static cpumask_t new_cpus;
+	static cpumask_t new_cpus, old_cpus;
 	static nodemask_t new_mems;
 	bool cpus_updated;
 	bool mems_updated;
-	int partcmd = -1;
 	struct cpuset *parent;
+	int old_prs;
 
 	wait_attach_done_lock();
 	parent = parent_cs(cs);
+	old_prs = cs->partition_root_state;
+	/* effective_cpus may be changed by the partition updates below */
+	cpumask_copy(&old_cpus, cs->effective_cpus);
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
+	} else if (is_partition_valid(cs) ||
+		   cpumask_intersects(user_xcpus(cs), cpu_active_mask)) {
+		/* Only try to revive an invalid partition with an active user CPU */
+		local_partition_update(cs, tmp);
 	}
 
+	compute_effective_cpumask(&new_cpus, cs, parent);
+
 update_tasks:
-	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
+	cpus_updated = !cpumask_equal(&new_cpus, &old_cpus);
 	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
 	if (!cpus_updated && !mems_updated)
 		goto unlock;	/* Hotplug doesn't affect this cpuset */
-- 
2.34.1

