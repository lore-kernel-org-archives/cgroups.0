Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280804;
	b=cMkwiYEa1k3dIlX942fMgEL/b3lgxTQoVuNDeqPri+BLARsD4BnthMiOTrUOUUU9TGP8
	 Uga4I/j36QN568OvUF+a0bVoLUDUzhPA8YE0QFV0t7rEf+ZM74ZZmmkZFnNVxxqO1OdMB
	 Q3KN6apllppoi2UE9AJ1g5uSPEg32oU3TrI+Zsveam4SPTGmBwLQRs3Zlr0lXO2FEHvjH
	 PuiMgW6cmWLreXCqj89UBDU/JT8taweX3cRkbz7eGZzrrlQM3rHPmfviVqKMr46LdR+st
	 JaDBh3L+xoazZtlWACmJo9h2Co6c126eA9i2q+ePcWM90ICQLqICVbz6JcaRccTL1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280804;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vF9vg8sOliuv3HmZGxxH2prhhaAEimXzwD7KgILVvik=;
	b=SMJnLfbrv4H9Hb25r+zJfTE6aDlvG8YBNiSp0fxRM2fTZ9lC/mqozhL0W7qjAR+7IMY9
	 4LBVyeFDTdL/oFIr4QVfPjhNDCH/1l7PcTGB02L/DeveHnphWXSIGK/U1fT4V5uPkXmPQ
	 BFjdiN0VuXsWFwcQnBpzjj1+C4sekKImhfSl/qyL9ipH8QQfViAttD6YRKFnIMrQ8XhRv
	 IOVIp8AJ8Eqgng4FxPnCkwfC/ScPh4Ft6QyB16BkEJ9WeAyDW/cKmfRxg1z2NEsqckLDX
	 mms50u4GospOV5W4MT1DvpQkTrOboVoij0+wfPNsdPBnu+t5+QF32L9HzUmu2SXNK0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BM4fck3O;
	arc=none smtp.remote-ip=95.215.58.2
Received: from out-2.mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2214606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2214606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BM4fck3O
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gy8/driZEBjCMGfun/VrAgSKis3zP1qj/A9Bmt8U7MQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280802; v=1; x=1798885602;
 b=BM4fck3OpiD0E1L1oaNhJ8cVeeyGE1hJChCd4tl81aNhSJOxqmDKPMdbSzj5gNESXM8kZ0kg
 xZiCkixH6ppXiCBjP7wjtc2mqy46AZAKCfGJJzJYq61iVR1z7eICzKddhlUg/aNK2bKE454KkVU
 9qB5PhFyR0bUZWG7Lbw29dos=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7b0d40ea4fa5a8f8;
	Sat, 26 Dec 2026 10:26:41 +0000
X-Mizu-Trace-ID: 7b0d40ea4fa5a8f8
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
Subject: [PATCH 6/6] cgroup/cpuset: use get_cpuset_scratch_mask() in remaining users
Date: Sat, 26 Dec 2026 18:25:44 +0800
Message-Id: <20261226102544.2971509-7-ridong.chen@linux.dev>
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

Use the helper to get the shared scratch mask in generate_sched_domains()
and cpuset_attach_task().

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index d7077be909f9..eedf87283377 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -911,7 +911,7 @@ static int generate_sched_domains(cpumask_var_t **domains,
 
 	/* Each CPU can belong to only one load-balancing partition. */
 	if (ndoms > 1) {
-		struct cpumask *seen = cpuset_scratch_mask;
+		struct cpumask *seen = get_cpuset_scratch_mask();
 
 		cpumask_copy(seen, csa[0]->effective_cpus);
 		for (i = 1; i < ndoms; i++) {
@@ -3307,9 +3307,11 @@ static void cpuset_cancel_attach(struct cgroup_taskset *tset)
 
 static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 {
+	struct cpumask *cpuset_scratch_mask;
 	struct mm_struct *mm;
 
 	lockdep_assert_cpuset_lock_held();
+	cpuset_scratch_mask = get_cpuset_scratch_mask();
 
 	if (cs != &top_cpuset)
 		guarantee_active_cpus(task, cpuset_scratch_mask);
-- 
2.34.1

