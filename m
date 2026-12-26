Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280778;
	b=jmmvE4ZyrAEZfVB1d6JJ5plawjLK/SDfGID+r5j6uw5Wrw6eHzNZDAJllsUx5O0RRteL
	 3QEKJqQgV4D4ZUgIBTtT1pi+tTrI4I2h32gf9pRyqKByLEibQTP+gaZZjBVGBfjN8AIwz
	 /yCaRan5dR6xqzuNflyUqZDSeCiCWWUZS5/nNv8bfrATTmCKE7IFqeyi1bF0jmYH+NdAZ
	 qzVnn6UWGC120tL6B3NTCcLmkVBEOSQFae8IPXvzC20rE51PHt2fF2YwzP4SnkWnunW2d
	 P9qfmCr0qCxsLb5GjJbbrElX6jtuK6NTNZA/foIOIg6sAASjHbRVSQJMnj1nby6NPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rKh0sbHgcDzbdRn8uICafsvkLgSmCLiiVVM3po3+7kw=;
	b=iLG+FFP2zDQBv2i/zA2IDslETAp/PL6Y1hI/2TSNNA5yGBNNWYhmhxfXLJB5C+hVtF1U
	 UgGEgy8mmFn+aJizmZf8upEE7G7wWnX2FrGuov5HBGjb17Bq0BP+lBMVvoicCijU2Dynz
	 /37i28ZJ1OTaFYrsJic5PJu+nSZiVtoSroDuddcKB0+KATBa/SDOX11gHm/3zEZzr9d7e
	 qJNvur5IJzET44NIFDYgy/rl2nkHG1hs81Vf2M/556SQSuyV3Kl9zTv4YEwzA1OgztSDD
	 /uOXUydv4zEh0so0rWkMJbTGKc+NqgRJRWs+ydzeo4fF+zM6DCNz/qsApMQTjAjJ8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ewl8L7sp;
	arc=none smtp.remote-ip=95.215.58.241
Received: from out-241.mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37E3606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ewl8L7sp
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DfPmuK8Vg6K9RnUBL+JP9XwOvg8zTkc5Yh3dhc9jHBs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280775; v=1; x=1798885575;
 b=Ewl8L7spvMV/DaQ+hBcrGWz619ZsHyQwB4wSpTy7ZfGfcy4hL1KVJK8PZChHMZihm0rhUkP1
 laN4UQho9KxcqDD8H0yqapQEaeXDBmMylEalyThPDfTn1iLpq+D6EQh3bo79OYprXWv/T062FOj
 ZZawb/GBbmA39bWe/Q0U1teo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fa409845f5ab2fe;
	Sat, 26 Dec 2026 10:26:15 +0000
X-Mizu-Trace-ID: 4fa409845f5ab2fe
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
Subject: [PATCH 2/6] cgroup/cpuset: use static scratch masks in update_cpumask()
Date: Sat, 26 Dec 2026 18:25:40 +0800
Message-Id: <20261226102544.2971509-3-ridong.chen@linux.dev>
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

update_cpumask() allocates and frees its own tmpmasks on every write to
cpuset.cpus. Use the shared partition tmpmasks instead, avoiding the
runtime allocation and the -ENOMEM path.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index e32f4bee62b0..ae3b92baf9dd 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2535,7 +2535,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 			  const char *buf)
 {
 	int retval;
-	struct tmpmasks tmp;
+	struct tmpmasks *tmp;
 	bool force = false;
 	int old_prs = cs->partition_root_state;
 
@@ -2554,8 +2554,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (retval < 0)
 		return retval;
 
-	if (alloc_tmpmasks(&tmp))
-		return -ENOMEM;
+	tmp = get_partition_tmpmasks();
 
 	/*
 	 * Check all the descendants in update_cpumasks_hier() if
@@ -2563,7 +2562,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	 */
 	force = !cpumask_equal(cs->effective_xcpus, trialcs->effective_xcpus);
 
-	partition_cpus_change(cs, trialcs, &tmp);
+	partition_cpus_change(cs, trialcs, tmp);
 
 	spin_lock_irq(&callback_lock);
 	cpumask_copy(cs->cpus_allowed, trialcs->cpus_allowed);
@@ -2576,13 +2575,12 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	spin_unlock_irq(&callback_lock);
 
 	/* effective_cpus/effective_xcpus will be updated here */
-	update_cpumasks_hier(cs, &tmp, force);
+	update_cpumasks_hier(cs, tmp, force);
 
 	/* Update CS_SCHED_LOAD_BALANCE and/or sched_domains, if necessary */
 	if (cs->partition_root_state)
 		update_partition_sd_lb(cs, old_prs);
 
-	free_tmpmasks(&tmp);
 	return retval;
 }
 
-- 
2.34.1

