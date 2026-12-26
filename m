Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280784;
	b=L57SNby+E1MIzvAmht8D4Ziy6t7EKt5vsdDj1+SNoGanXGwP9M0E5rM3DLynY13x7XNn
	 4xiiCiIvBzjgB+qe+auw1SLyh5nAgLipXJzThkMtSLDWYaLc11L2mI41icGFoHyEGYc0a
	 RENJXstBzwbHxVh6jZ7LRHKWx5n739nA7xo/D944eb21R6OY+t6Jwy89LIM6FZi9AFYbi
	 YOvFNFVnoKOtnSJ248IQQPRIsjcjFGNN9vCV8VvYt1/v11XO6fc9P0NRZjHtZ9W3bdL0l
	 hDUutDs3EyUMNp518LPStQOEwBv+jzAjHQnTIkiD8fz2VvPXCSXVCvpJTKnCmhcWqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280784;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O7I3sFXcV9fbfiDIlgLOe/CMHavaSIKOXkSxcZMeAxo=;
	b=RZ4qeZYTMgoTQ6/lOKWI9xG7jT5pHVszHIHZhBm6UX5FSa98iugY+NYCHeXQ8m2gCrNC
	 RyMZZKmDF1qoUCgPj3H0zMbdEpAolPTpFd22EgznPMuvWbLl3xScHM9ymWXQUkOegHR2E
	 1kJamosux9NhvRW4XTp3blFFmForTgzWrxSXhk8Pd39kHymRLuVp8Q4n4a7DjtsAXpSU3
	 /QNPMIig/KhvgVMoGHIm39flUIZMUxeLyZtOXr9KrFt7ZE7CkbTG71HM9x9P3XlH/dFMx
	 Rag77DG5kDoGb644z9qm/B0djUNE+cMUT+KYR7P2jJHzx5aGeZKNGgDTLNOwnTMWEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wcqWpsmG;
	arc=none smtp.remote-ip=95.215.58.245
Received: from out-245.mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6346606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6346606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wcqWpsmG
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WVdd1Qe0CegB4cTi2t9EN76ZM4rcYRSD0l26lPETbsE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280782; v=1; x=1798885582;
 b=wcqWpsmGqg8yNaN8AjnEVoYq7oKaQ/mU98x3bBNRzHpJGcnFNQUDf3gmL0pHVImtyJXt5gv2
 aMVKH71XCAiOI6Pr29L1sOUzFeklkDlLl01Mnh6R8jXPSki/mmhubfJ2npAzB8fKQJmpouy3KuU
 TJTmiSjrEzzQ4UktRjm0ebog=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12aa370a4305e7b0;
	Sat, 26 Dec 2026 10:26:21 +0000
X-Mizu-Trace-ID: 12aa370a4305e7b0
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	cgroups@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH 3/6] cgroup/cpuset: use static scratch masks in update_exclusive_cpumask()
Date: Sat, 26 Dec 2026 18:25:41 +0800
Message-Id: <20261226102544.2971509-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226102544.2971509-1-ridong.chen@linux.dev>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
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

update_exclusive_cpumask() allocates and frees its own tmpmasks on every
write to cpuset.cpus.exclusive. Use the shared partition tmpmasks
instead, avoiding the runtime allocation and the -ENOMEM path.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index ae3b92baf9dd..51231f0d595c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2596,7 +2596,7 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 				    const char *buf)
 {
 	int retval;
-	struct tmpmasks tmp;
+	struct tmpmasks *tmp;
 	bool force = false;
 	int old_prs = cs->partition_root_state;
 
@@ -2625,11 +2625,10 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (retval)
 		return retval;
 
-	if (alloc_tmpmasks(&tmp))
-		return -ENOMEM;
+	tmp = get_partition_tmpmasks();
 
 	trialcs->prs_err = PERR_NONE;
-	partition_cpus_change(cs, trialcs, &tmp);
+	partition_cpus_change(cs, trialcs, tmp);
 
 	spin_lock_irq(&callback_lock);
 	cpumask_copy(cs->exclusive_cpus, trialcs->exclusive_cpus);
@@ -2647,13 +2646,12 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	 * is updated.
 	 */
 	if (is_partition_valid(cs) || force)
-		update_cpumasks_hier(cs, &tmp, force);
+		update_cpumasks_hier(cs, tmp, force);
 
 	/* Update CS_SCHED_LOAD_BALANCE and/or sched_domains, if necessary */
 	if (cs->partition_root_state)
 		update_partition_sd_lb(cs, old_prs);
 
-	free_tmpmasks(&tmp);
 	return 0;
 }
 
-- 
2.34.1

