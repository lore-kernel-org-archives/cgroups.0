Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612765;
	b=H9qyGcyUCIm7mJjaWkkJRxQH8rw+OyTSZpwO7yub0Ln1Zeww39L69tsUKpyB+gP7LfXk
	 IegvWWxSGSfF57nT28yhzLMl3BKBw2CMTdw2p3kwObKiHbMpf3WSo3uV0XivSa3eEgSP+
	 Nrt/HvoxBXEdzGMgIuMTr0a5dcZXxpXkiWuCOKDe7/32HRgtd5w0+qSIp3o9kjiVBq8ta
	 Ty96jEcrM0VgaGo4FofSdgbYJiUYab7COoAMO7KvJ53z0FliDnCESBWCSTEow6LmoB/1A
	 Wbck0m6I0EazSjAWu6ILwTUmRt+oQAW8rMTOObdKaf1z9HNDFnkTs4OPDz9W+Q90D5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3HlbyAiFMOnzKCdZ6X58TpGycFUlO8uKiupd5iPYAZ4=;
	b=WIpv4fh4YHJHAB3kSx1MkbliCZVy8iV2uTNtqd5zYzkvIeGctchanRgYgS5+9M66JTv+
	 S750pK5fE/zhTqiwzpP7miQ5YV58tsXSAsLKQK6DoTlcNVHsiA3SyOzdmc8cob34fEMkL
	 Z2qJFMQtwJthHgSeui7klRlSceFprRuMCNWsck5fsez3DU+PDiqeTf+7JZSaObHAQPyb1
	 Qhgh44vdzil/4eUfbCR1eIbfCWEYJxrvFTuSrxvzbdyLDLi+L9ehGUrOvzej0mX/SW+1I
	 N/4mXgXsrpArynB0fdH6FeAMQaKxTSp8cQbLBnJkRIPGR7VPWdD1KW9cSLmnWBCmXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vBXNGRea;
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B636B606A332
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B636B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vBXNGRea
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=To6qqPb9mpPp526ipr8dHtMCjYBMQbt2Gl2/fp0sxJI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612761; v=1; x=1797217561;
 b=vBXNGReauGC1+Re8DuLxCraVYd3Jn/K5ke+LgZJ3sGb/VtF24GMwGSFld327mrv9pXvcIMXS
 UiKdiOH51sMjB5X+crev0Oqe68/11fUk3jGRWBv6vuVVvBxF2bxUCcd8wxuChK3BMBVOTDZ4FxF
 cyp5QMFCALQFxl+EUZrYnn2I=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4535992d1131b546;
	Mon, 07 Dec 2026 03:06:01 +0000
X-Mizu-Trace-ID: 4535992d1131b546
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
Subject: [PATCH v7 05/13] cpuset: use partition_disable() for remote partition disablement
Date: Mon,  7 Dec 2026 11:05:01 +0800
Message-Id: <20261207030509.3673785-6-ridong.chen@linux.dev>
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

Now that the partition_disable() helper is available, replace the
existing implementation for remote partition disablement with this
centralized function to unify the disablement logic.

remote_partition_disable() is removed and its callers call
partition_disable() directly. The new partition root state is passed
in by the caller instead of being derived from cs->prs_err, as only the
caller knows which state the partition is going to.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 59 +++++++-----------------------------------
 1 file changed, 9 insertions(+), 50 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 86ca5961c114..cf4716cd2779 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1785,9 +1785,8 @@ static void partition_enable(struct cpuset *cs, struct cpuset *parent,
  * A valid partition gives its CPUs back to its parent (top_cpuset for a
  * remote partition), and the change is propagated down the hierarchy.
  */
-static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
-					     enum prs_errcode prs_err,
-					     struct tmpmasks *tmp)
+static void partition_disable(struct cpuset *cs, int new_prs,
+			      enum prs_errcode prs_err, struct tmpmasks *tmp)
 {
 	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
 	int old_prs = cs->partition_root_state;
@@ -1942,48 +1941,6 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 	return 0;
 }
 
-/*
- * remote_partition_disable - Remove current cpuset from remote partition list
- * @cs: the cpuset to update
- * @tmp: temporary masks
- *
- * The effective_cpus is also updated.
- *
- * cpuset_mutex must be held by the caller.
- */
-static void remote_partition_disable(struct cpuset *cs, struct tmpmasks *tmp)
-{
-	WARN_ON_ONCE(!is_remote_partition(cs));
-	/*
-	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
-	 * which should clear subpartitions_cpus. We should not emit a warning for this
-	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
-	 * may already be cleared when disabling the partition.
-	 */
-	WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
-		     !cpumask_empty(subpartitions_cpus));
-
-	spin_lock_irq(&callback_lock);
-	cs->remote_partition = false;
-	partition_xcpus_del(cs->partition_root_state, NULL, cs->effective_xcpus);
-	if (cs->prs_err)
-		cs->partition_root_state = -cs->partition_root_state;
-	else
-		cs->partition_root_state = PRS_MEMBER;
-
-	/* effective_xcpus may need to be changed */
-	compute_excpus(cs, cs->effective_xcpus);
-	reset_partition_data(cs);
-	spin_unlock_irq(&callback_lock);
-	cpuset_force_rebuild();
-
-	/*
-	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
-	 */
-	cpuset_update_tasks_cpumask(&top_cpuset, tmp->new_cpus);
-	update_sibling_cpumasks(&top_cpuset, NULL, tmp);
-}
-
 /*
  * remote_cpus_update - cpus_exclusive change of remote partition
  * @cs: the cpuset to be updated
@@ -2059,7 +2016,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	return;
 
 invalidate:
-	remote_partition_disable(cs, tmp);
+	partition_disable(cs, -prs, cs->prs_err, tmp);
 }
 
 /**
@@ -2677,7 +2634,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
 
 	if (is_remote_partition(cs)) {
 		if (trialcs->prs_err)
-			remote_partition_disable(cs, tmp);
+			partition_disable(cs, -cs->partition_root_state,
+					  cs->prs_err, tmp);
 		else
 			remote_cpus_update(cs, trialcs->exclusive_cpus,
 					   trialcs->effective_xcpus, tmp);
@@ -3224,7 +3182,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 
 	if (disable_partition) {
 		if (is_remote_partition(cs))
-			remote_partition_disable(cs, &tmpmask);
+			partition_disable(cs, err ? -new_prs : new_prs, err,
+					  &tmpmask);
 		else
 			update_parent_effective_cpumask(cs, partcmd_disable,
 							NULL, &tmpmask);
@@ -4165,8 +4124,8 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
 				       (cpumask_empty(&new_cpus) &&
 					partition_is_populated(cs, NULL)))) {
-		WRITE_ONCE(cs->prs_err, PERR_HOTPLUG);
-		remote_partition_disable(cs, tmp);
+		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
+				  tmp);
 		compute_effective_cpumask(&new_cpus, cs, parent);
 	}
 
-- 
2.34.1

