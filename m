Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280798;
	b=eRcyeoFb7ipgfm115wFQ+UxNwPUbDd3THhvKgVl5H0M5mWGdXyxBoR1hfBTkBJmnGWa1
	 ESHl7cZJL/INki9xahK8CJWR/oNArUuHpKV+ISrqai60fwN2+pNrMcMeLnMlo+zb3kpq6
	 f92DyCyFzPqWkmkWVZ6xICoVRQzW8hU50hMeCoNygahAhpoBdp+Dy7GlZXKDHrXgL9mO4
	 RwYAecgslcdZMfqVVMi2+t1Tl+x5up/XOfXyiL67ozkzR8mubSAH7+U030qase1JjziJj
	 2JNOEFIW0RCHT6Ezv9uskXtVPA4gT/QenvIUPRaGsQEkmlwv2lHq43OhBMFuuS05wKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280798;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=guPlVLRmDuHO28pIPfbuWRILFXz9JrenZFTkEGzihF4=;
	b=a89GzMqyheNQjt+HE9v26vtkIxyu9uhTmL50/BqOZ2eAzRvke6CuUSbDd8OIK41QkLJ+
	 IkQ0RGOT4Yh8hDURJbfqNYB1/oZ3qDHpU7P8R9LPcE4sKFdvkWpibYJ6INHuQUYarh4Kl
	 XNnIiG8Q7yk6HhLyAXVWUwjN16NvbEsfnV4Huf+9lj0EDLZoPD0v80qz16PCLHEx5ZYuh
	 o1WMUkZl1Q98gP90Up9ofNFCWhYcsnHIzlnEMdIwKjnT5rV8kz7DX6RyIqWfPvOTXdoaD
	 NmXySIf3XhFMmkXuUlgl6uSWhqlV/QeMc1CLZIWc8gUSH04Tx9cPai4x2Gl1/zQvbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oJz2rEB8;
	arc=none smtp.remote-ip=95.215.58.251
Received: from out-251.mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFA5606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oJz2rEB8
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XZv+focwyeDTRaQUKe1nGt2QG/yG62jUlDr1wQORpYc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280795; v=1; x=1798885595;
 b=oJz2rEB8+KtClpmDDbEl4a35sk/P7KPSq5zKNkvFgl1/InAWjLoHDPiDTX6iChyPJCMNvMD2
 7AkL/vnJe4jIXUhmk7cyeSpyw7bJlDaQzLSmX8giillnVj7qCtvWpAfiE1a9GL1u9zLTvSFuvLd
 CXPXy4AbVvg+9XcP/RD/4LTk=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1bc5ba2c9d170e44;
	Sat, 26 Dec 2026 10:26:35 +0000
X-Mizu-Trace-ID: 1bc5ba2c9d170e44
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
Subject: [PATCH 5/6] cgroup/cpuset: reuse cpuset_scratch_mask in housekeeping check
Date: Sat, 26 Dec 2026 18:25:43 +0800
Message-Id: <20261226102544.2971509-6-ridong.chen@linux.dev>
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

prstate_housekeeping_conflict() allocates and frees a cpumask on every
call. Reuse the existing static cpuset_scratch_mask instead, which is
protected by the same cpuset_mutex and is not used by any nested path.
An allocation failure no longer turns into PERR_HKEEPING.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 3d0a3c518ac3..d7077be909f9 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -121,8 +121,9 @@ static DEFINE_MUTEX(cpuset_top_mutex);
 static DEFINE_MUTEX(cpuset_mutex);
 
 /*
- * Scratch mask for task attachment and sched domain generation. Each user
- * must initialize the mask and hold cpuset_mutex for its entire use.
+ * Scratch mask for task attachment, sched domain generation and partition
+ * housekeeping checks. Each user must initialize the mask and hold
+ * cpuset_mutex for its entire use.
  */
 static cpumask_var_t cpuset_scratch_mask;
 
@@ -606,6 +607,12 @@ static inline int alloc_tmpmasks(struct tmpmasks *tmp)
 	return alloc_cpumasks(pmask, ARRAY_SIZE(pmask));
 }
 
+static struct cpumask *get_cpuset_scratch_mask(void)
+{
+	lockdep_assert_cpuset_lock_held();
+	return cpuset_scratch_mask;
+}
+
 static struct tmpmasks *get_partition_tmpmasks(void)
 {
 	struct tmpmasks *tmp = &partition_tmpmasks;
@@ -1330,7 +1337,7 @@ static void partition_xcpus_del(int old_prs, struct cpuset *parent,
 static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_prs,
 				struct cpumask *new_cpus, struct cpumask *del_cpus)
 {
-	cpumask_var_t full_hk_cpus;
+	struct cpumask *full_hk_cpus = get_cpuset_scratch_mask();
 	int prs_err = PERR_NONE;
 
 	WARN_ON_ONCE(parent_prs <= 0);
@@ -1380,9 +1387,6 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
 	if (parent_prs == PRS_ISOLATED)
 		swap(new_cpus, del_cpus);
 
-	if (!alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL))
-		return PERR_HKEEPING;
-
 	/*
 	 * Check if del_cpus may contain a CPU that can become an active
 	 * housekeeping CPU again.
@@ -1406,7 +1410,6 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
 	if (!cpumask_weight_andnot(full_hk_cpus, new_cpus))
 		prs_err = PERR_HKEEPING;
 out:
-	free_cpumask_var(full_hk_cpus);
 	return prs_err;
 }
 
-- 
2.34.1

