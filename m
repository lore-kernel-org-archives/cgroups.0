Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612768;
	b=QwklvGuD0VSe5xD68J0fYWgW34WUFCqBbucu9SVSGnRascJ37psJlAPyKPjM0vf1cSUT
	 VlSbPVdqOr0BiF8Kb2J3/yVIZq0qk+GmaM3XV95FPpqc8DwRm1EqSu+kHn+QM0zMOiwxY
	 DN/EY/AsCUwsUe7HriWjNOMOhYMjomQQI54z0WJBQ9oGuMnfp86j5GrnvyQ5xZDPNnJjV
	 BoZNYFDiBZxgoHBs/AqjNhgd8y9gDVPS1i3ipX3Zs+d3L/F2GbMP1oAHRLmyIdGR8g5H5
	 fqIL8bq/woKR3fwOO+60VXKQVF3Mk6cEJXZ1/2n2V73NlD9m840KBtGnbJun2EotnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612768;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2RwwUuJQZP/TAxWeDthpw14MHGrlapr9f7tlCcb5lQg=;
	b=F7IaIcclrDX576ahmJTcJiapCLs9Goo/3UosStJrBJHveUemoRALzccZ708GLtZD7b4z
	 62KvIU2pV3+Ux98kQhsF06wkH3H7U/40FO+QhvOHGpVNk0gvrAKgVabHrib6EMh+mw2Ll
	 dDNpP9z0kek7rv6/AH/CGDZYiXVjh7HAgVJYBBQLm8mJzkSKihhbjvOmukSrP5iobuE06
	 1kU8yxTNstkhAles3KXuI0/k9tbI5VML3s0C7TfiLh2RH31ZikmZjrfAJsUbB0vuTTS9s
	 LdLDYzfHwx0BGJBF49HfJWIoy23jISrgJiYrqgYl8weNhGV8eWWW6TV68LU9wTJKpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NaVVdnMV;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11421606A332
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11421606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NaVVdnMV
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gDo+jKIllfGPXtFJwCaZ001WAw9VUFMpjWWsLVuboMw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612767; v=1; x=1797217567;
 b=NaVVdnMVEutimcQVZ06g/EBc1HJ193GP88BwgmzliGtDC5NniS+3PMNCPpXLVMNXj+v6wgg4
 MNwAj0bnPINCMxhOC/7GVV6cIzKyGpSd02waWkkS9guUeLrT8usQJJmbNi6Fg/2dCIKlF570et0
 saRykpatQjYVJSEAenx3NzGo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b668c7603edee6fe;
	Mon, 07 Dec 2026 03:06:05 +0000
X-Mizu-Trace-ID: b668c7603edee6fe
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
Subject: [PATCH v7 06/13] cpuset: use partition_update() for remote partition update
Date: Mon,  7 Dec 2026 11:05:02 +0800
Message-Id: <20261207030509.3673785-7-ridong.chen@linux.dev>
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

Now that the partition_update() helper is available, use it to replace
the existing remote partition update logic. This unifies the update
path through a single centralized function.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 28 ++++++----------------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index cf4716cd2779..8cc1ab94c423 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1850,8 +1850,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
  *
  * Return: true if the effective_cpus of the parent is changed
  */
-static bool __maybe_unused partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
-					    struct cpumask *excpus, struct tmpmasks *tmp)
+static bool partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
+			     struct cpumask *excpus, struct tmpmasks *tmp)
 {
 	bool changed;
 	struct cpuset *parent;
@@ -1954,7 +1954,6 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 			       struct cpumask *excpus, struct tmpmasks *tmp)
 {
-	bool adding, deleting;
 	int prs = cs->partition_root_state;
 
 	if (WARN_ON_ONCE(!is_remote_partition(cs)))
@@ -1967,15 +1966,15 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 		goto invalidate;
 	}
 
-	adding   = cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
-	deleting = cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
 
 	/*
 	 * Additions of remote CPUs is only allowed if those CPUs are
 	 * not allocated to other partitions and there are effective_cpus
 	 * left in the top cpuset.
 	 */
-	if (adding) {
+	if (!cpumask_empty(tmp->addmask)) {
 		enum prs_errcode err = prstate_housekeeping_conflict(prs, PRS_ROOT,
 							excpus, tmp->delmask);
 
@@ -1991,22 +1990,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	}
 
 	cs->remote_partition_updating = true;
-	spin_lock_irq(&callback_lock);
-	if (adding)
-		partition_xcpus_add(prs, NULL, tmp->addmask);
-	if (deleting)
-		partition_xcpus_del(prs, NULL, tmp->delmask);
-	/*
-	 * Need to update effective_xcpus and exclusive_cpus now as
-	 * update_sibling_cpumasks() below may iterate back to the same cs.
-	 */
-	cpumask_copy(cs->effective_xcpus, excpus);
-	if (xcpus)
-		cpumask_copy(cs->exclusive_cpus, xcpus);
-	spin_unlock_irq(&callback_lock);
-	if (adding || deleting)
-		cpuset_force_rebuild();
-
+	partition_update(cs, prs, xcpus, excpus, tmp);
 	/*
 	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
 	 */
-- 
2.34.1

