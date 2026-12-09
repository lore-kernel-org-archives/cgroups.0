Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821657;
	b=K/6ZqjoqUZN3JsZBCmhBgBZCPc7lsIPfarH4fJ5t5g22Sja4pgw8goalczRHSMLKeY38
	 iCvAY2cxjeDfkdSS9ThniUWq2NINH+lI0lllcaWrohf6H6XMFSL0jeqHqB6K24jZQe9Qo
	 2eRPx5KxJpTCyARaCo1WdtMCwxrbFG4FRoTLyQpSckQ+MWYDyOn363yGvm4gSZLHsJXQz
	 YnoN7YMRI4EmXNZaBE97W23BQnz8Qtf439fr82JVqBekI3jjXzW22b/tBoMpLC/qx0LMT
	 tCD2kzgE7K+lupodoTwdopt0sVNS6TOIF7cyl1mkwSSlD2rK7rdSzIdRszBWxO3nMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eptyI3nh6LirwDIHZOEJWKDml45YCQ/ZYiojafTIn6s=;
	b=EIqgoYAfxzBhzJ2lQpcxAJvApRSVrlLCkdlHyyRhMxbPEY5BwCxJMNTTBwbuVm24NKfu
	 tDOb0jPBWA7ypiA3Mp0n7aUlYO2hPtrbJ0uB5IbvauH3JVXoRcwcQqFHD62kxfLq5X19m
	 +G9P8nSVfoeousW5HriOBHouzV46IYkegJV+oDjpLN5My86Ro5arKmK03mpQfEBiLJ/Gk
	 nQWK/9h/414YVPFShrVKIXmvQhDdfuhIm8mOHU92YwP0o+0wKvhqAtJABwiMuLhrKUBiv
	 jFYplroTVHsEKok2IaHb11X5GBsQRZ+bUE2qsfhdbIEh+liXPZbRxAiJmTHSabhDMIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oqzcnxkc;
	arc=none smtp.remote-ip=95.215.58.12
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99AC606A339
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 13:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99AC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oqzcnxkc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2ep0yzvF25tEOcKXUfVN0m7iW21QFEUZU1WT3qcIGfw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796821654; v=1; x=1797426454;
 b=OqzcnxkcQXNwguo8CAo8W9TwzlCzpzsqLmRGxeVNAcTR0uyTrm1NTXFzoJfMXX6H72S5EhDS
 V7Fddsw+vsCpcX2CLlriDtE82TG6FrtCjzMHjGtTimZkOqRf6TnxmyJyp1ChvMdRE/lnAuBuOhz
 Tp9d+DxkXBHtiv0ueuZ9Dl8c=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 74787cec4e7d8ee9;
	Wed, 09 Dec 2026 13:07:34 +0000
X-Mizu-Trace-ID: 74787cec4e7d8ee9
X-Migadu-Flow: FLOW_OUT
From: Ridong <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] cgroup/cpuset: Use HK_TYPE_DOMAIN_BOOT in prstate_housekeeping_conflict()
Date: Wed,  9 Dec 2026 21:07:17 +0800
Message-Id: <20261209130717.1637884-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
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

Since commit 3bfe47967191 ("cgroup/cpuset: Move
housekeeping_update()/rebuild_sched_domains() together"),
HK_TYPE_DOMAIN is only updated at the end of a cpuset operation, while
isolated_cpus is updated right away.

So in prstate_housekeeping_conflict(), a CPU just released by an
isolated partition is not counted as a housekeeping CPU, and another
isolated partition checked in the same operation may fail with
PERR_HKEEPING.

For example, with nohz_full=0,3-7, P is a root partition with CPUs 1-7,
and its children A and C are isolated partitions with CPU 1 and 2. C is
invalid as no housekeeping CPU is left. Writing 2-7 to
P/cpuset.cpus.exclusive gives CPU 1 back to the top cpuset, but C stays
invalid.

isolated_cpus is already removed in the next line, so use
HK_TYPE_DOMAIN_BOOT instead.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261208112928.753766-1-ridong.chen%40linux.dev?part=12
Fixes: 3bfe47967191 ("cgroup/cpuset: Move housekeeping_update()/rebuild_sched_domains() together")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 32d1773d7dcb..08526fd32482 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1417,8 +1417,12 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
 			goto out;
 	}
 
+	/*
+	 * HK_TYPE_DOMAIN is only updated at the end of a cpuset operation,
+	 * use HK_TYPE_DOMAIN_BOOT with the current isolated_cpus instead.
+	 */
 	cpumask_and(full_hk_cpus, housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
-		    housekeeping_cpumask(HK_TYPE_DOMAIN));
+		    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
 	cpumask_andnot(full_hk_cpus, full_hk_cpus, isolated_cpus);
 	cpumask_and(full_hk_cpus, full_hk_cpus, cpu_active_mask);
 	if (!cpumask_weight_andnot(full_hk_cpus, new_cpus))
-- 
2.34.1

