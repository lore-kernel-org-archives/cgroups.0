Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071121;
	b=F/h+9P5UvcLlKxH2szQGt18TkJKOi+dckOrqFOZRswzgAJNX6etANWvhCwQAA58qn6DB
	 1q5YwytrmZcGvtgpTgI6SvdO375lT6evA1iG5UZDymGHnDRFiPwBRcYOfNhficDuwVpa9
	 MqCBlbYa7gX8ElLUal3qwIIKvb0iy8WvruJIxGxl65hwBgMw6MG1rj1+3Jwix0LnA5NB+
	 82ikjmO13WgjoorUUXgzSoBNpcdphhBSswn2KIxJJjyNSJnfeaQ0w3k6lhqUbvqcUFsCL
	 j6yn8Vxg9sXBDqPmbgWy+xhjyYFYc6RDYb9FkY++T7KA0ylT/RSTLFQNFBkEBJa8NSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071121;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=reSgY+lebKYYXsehdzio+FIMZ5pdL+9H5TD/akr3dz0=;
	b=3Hi8mPObalAAe0i0Y1GiS5kjFmPMljfmGXE2vGe/8zbWiLdFd3Oha1Indw5sLbLcFtuP
	 INIHEkaXe32APAkx6dIhORniEhmMiKQTr6luUhOlSRTQHjz6c58fk/zhw/x6U5SqownrW
	 vSOguHqI7vOyVto2xFrOLvVB8Vpzno2AZNgaR/CxV75Ecmcc9FIo1PPlS7KMCNlp8/YCl
	 tHFE1dlEhQqPRFkEpbEaDm2pAXvIoopDHCQd/0LSw6Ck57vMzCYwnuiOIcJClSclJ9GZO
	 4PSomQJipAe24SdvrYhWm4ZERp8Num0WzrWOzcTE7snHbcAFxbL6p3pBnfq3Pxjxg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NTxTdTix;
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92710606A31D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92710606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NTxTdTix
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zlTs7hFGnhdornl7OupQVwNe08YMAm1gVl8ymmFezv4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071118; v=1; x=1797675918;
 b=NTxTdTixGg209KCNqcwMq4uqO4Se4B3db9uiTGpyap3DE3BhoT8Kpyx9HNRkbXv/DmnWnp79
 HDWeg5FJ/JFuo5/IY3GRS9S9ww+Xaj+sLMDxRTXvJ369CrciTOCwI4Ta1PIu595oSIXAD6CgSMd
 KKc+Mif9WrsXoTCt0eoWNsHI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e76b93da6181d73;
	Sat, 12 Dec 2026 10:25:18 +0000
X-Mizu-Trace-ID: 6e76b93da6181d73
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
Subject: [PATCH v10 11/14] cpuset: track subpartitions_cpus clearing in hotplug
Date: Sat, 12 Dec 2026 18:23:38 +0800
Message-Id: <20261212102341.44275-12-ridong.chen@linux.dev>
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

When top_cpuset runs out of CPUs on hotplug, cpuset_handle_hotplug()
clears subpartitions_cpus, and the partitions under top_cpuset are
invalidated as cpuset_hotplug_update_tasks() finds subpartitions_cpus
empty. partition_disable() also skips its warning for a remote
partition in this case.

subpartitions_cpus may not stay empty during the walk, as a partition
revived in the walk puts its CPUs back. Add a subpartitions_cleared
flag, set when subpartitions_cpus is cleared and reset after all the
descendants are updated, and check it instead of an empty
subpartitions_cpus. While it is set, an invalid partition is not
revived.

The warning in partition_disable() is also only skipped while the flag
is set, instead of whenever subpartitions_cpus is empty.

Suggested-by: Waiman Long <longman@redhat.com>
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index a31997700236..6b7adf4e7364 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -150,6 +150,12 @@ static cpumask_var_t cpuset_scratch_mask;
  */
 static cpumask_var_t	subpartitions_cpus;	/* RWCS */
 
+/*
+ * Set if subpartitions_cpus is cleared in cpuset_handle_hotplug() as
+ * top_cpuset runs out of CPUs, until all the descendants are updated.
+ */
+static bool		subpartitions_cleared;	/* RWCS */
+
 /*
  * Exclusive CPUs in isolated partitions (shown in cpuset.cpus.isolated)
  */
@@ -1810,8 +1816,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
 	 * may already be cleared when disabling a remote partition.
 	 */
 	if (!parent)
-		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
-			     !cpumask_empty(subpartitions_cpus));
+		WARN_ON_ONCE(!subpartitions_cleared &&
+			     !cpumask_subset(cs->effective_xcpus, subpartitions_cpus));
 
 	spin_lock_irq(&callback_lock);
 	cs->remote_partition = false;
@@ -4156,9 +4162,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	if (!tmp || !cs->partition_root_state)
 		goto update_tasks;
 
-	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
-				       (cpumask_empty(&new_cpus) &&
-					partition_is_populated(cs, NULL)))) {
+	if (is_remote_partition(cs) && (subpartitions_cleared ||
+					(cpumask_empty(&new_cpus) &&
+					 partition_is_populated(cs, NULL)))) {
 		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
 				  tmp);
 		compute_effective_cpumask(&new_cpus, cs, parent);
@@ -4170,18 +4176,21 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	 * 1) empty effective cpus but not valid empty partition.
 	 * 2) parent is invalid or doesn't grant any cpus to child
 	 *    partitions.
-	 * 3) subpartitions_cpus is empty.
+	 * 3) subpartitions_cpus has been cleared.
 	 */
 	if (is_local_partition(cs) &&
 	    (!is_partition_valid(parent) ||
 	     tasks_nocpu_error(parent, cs, &new_cpus) ||
-	     cpumask_empty(subpartitions_cpus)))
+	     subpartitions_cleared))
 		partcmd = partcmd_invalidate;
 	/*
 	 * On the other hand, an invalid partition root may be transitioned
 	 * back to a regular one if its effective xcpus has an active CPU.
+	 * No partition is revived after subpartitions_cpus is cleared, or
+	 * the partitions visited later would not be invalidated.
 	 */
 	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
+		 !subpartitions_cleared &&
 		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
 		partcmd = partcmd_update;
 
@@ -4275,6 +4284,7 @@ static void cpuset_handle_hotplug(void)
 		if (!cpumask_empty(subpartitions_cpus)) {
 			if (cpumask_subset(&new_cpus, subpartitions_cpus)) {
 				cpumask_clear(subpartitions_cpus);
+				subpartitions_cleared = true;
 			} else {
 				cpumask_andnot(&new_cpus, &new_cpus,
 					       subpartitions_cpus);
@@ -4315,6 +4325,11 @@ static void cpuset_handle_hotplug(void)
 		}
 		rcu_read_unlock();
 	}
+	if (subpartitions_cleared) {
+		mutex_lock(&cpuset_mutex);
+		subpartitions_cleared = false;
+		mutex_unlock(&cpuset_mutex);
+	}
 
 	/*
 	 * rebuild_sched_domains() will always be called directly if needed
-- 
2.34.1

