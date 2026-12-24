Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084176;
	b=RIzPRb0CUPNwLlg7G2u8BhMp7qsj8ru92TgBcp2gdB3HqrfjJg5Z04c1K4jYjy0p+05i
	 Jx3k021S8I0Ceg2oCUt1adt3F3cLbAcQIncmuvRPftPw1mYIZUIJkfkeBl93k2uPntAEx
	 ZIsXP8xm1vZ4mrWz4ISmnNluXotCG4rMlTEDi6S6dR7D/eP1g8ELuwr1kDTAwfeRiQ+Ai
	 mpybFNgmldIjTWYTL/zReZW3g61wBlgO2UDw0kvgkuXCACGKOQ+QXSKOCoX6z1VTthx9T
	 A0JR5Iofm5H5RGRyuGefOBWinNpOErOeAT6Da1YfjsCAV9NSH2uhNMz4acJjaFyMyjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084176;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bkEWyLc1frZhMYaPpJ9XpuzQ22EW3erW7Y9JAKslEWM=;
	b=3n6328NKMrqQDiPDvXpwj3JNCHJR0sB2VrEEbVc2/pp8qevkIBesX0+TO401ehhvm7rd
	 6nLtLufE2YWbhNexjgtamAirsO6p+dDUa2tjmG6Gvt2Ho9i8asXPXFghYka9uzBPW+GOM
	 s5jEdwbr27ZY0BaBFdhlGDObHqzz3xsWCYCwut+RZziSpC6Yezao6H/m9rYnRdgPabFi4
	 bIPQPtGuWJczFXQAcqrYPQ/wHCK6jlQGvNjgzvpfpGzSuEltSns9gBebsvxawyxPboVfL
	 k/PVUOKczHM+/W9pIVokS/56Xlu5pPTIUh5t/wAJw7ddEBo2XKNdJDZFsIMmx7dW0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="hj0eYg/p";
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D139606A31A
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 03:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hj0eYg/p
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bkEWyLc1frZhMYaPpJ9XpuzQ22EW3erW7Y9JAKslEWM=;
	b=hj0eYg/pR5R61Q8qz+4sUX6AzGI4UlWUj6ahLlC8520lrFagpPUh3poeAve/Zb4e3yKf9076e
	d/NVYXSULdODRni7vVa6/dGBOySRmos9Hb4xhxp9BR5S8lcPYRZICbdblwdI/zmd6x2ihyA5LJG
	v2CQG9FhiAQBPMM9N9tcjKw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvvvg30Pbz1K97w;
	Thu, 24 Dec 2026 11:47:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 813CA40586;
	Thu, 24 Dec 2026 11:49:20 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 11:49:19 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <hannes@cmpxchg.org>, <mhocko@kernel.org>, <roman.gushchin@linux.dev>,
	<shakeel.butt@linux.dev>, <muchun.song@linux.dev>, <harry@kernel.org>,
	<akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <cgroups@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a NULL memcg
Date: Thu, 24 Dec 2026 11:49:38 +0800
Message-ID: <20261224034938.2193023-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

can_reclaim_anon_pages() duplicates the swap-space check for memcg and
global reclaim, branching on whether the memcg pointer is NULL only to
pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().

Make mem_cgroup_get_nr_swap_pages() return the global swap space when
passed a NULL memcg, and drop the branch. Callers like get_swappiness()
and workingset_refault() already pass a memcg that may be NULL when
memcg accounting is disabled, so this also makes that contract explicit.

Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v2:
 - Drop unnecessary layer of abstraction, and instead make
   mem_cgroup_get_nr_swap_pages() return the global swap space for
   a NULL memcg (Barry Song)
---
 mm/memcontrol.c |  3 +++
 mm/vmscan.c     | 26 ++++++++------------------
 2 files changed, 11 insertions(+), 18 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..199ff69a53ca 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6132,6 +6132,9 @@ long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
 	long nr_swap_pages = get_nr_swap_pages();
 
+	if (!memcg)
+		return nr_swap_pages;
+
 	if (!mem_cgroup_disabled() && !do_memsw_account())
 		nr_swap_pages = min(nr_swap_pages, page_counter_margin(&memcg->swap));
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..c3b2e2736086 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -298,24 +298,14 @@ static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
 					  int nid,
 					  struct scan_control *sc)
 {
-	if (memcg == NULL) {
-		/*
-		 * For non-memcg reclaim, is there space in any swap device?
-		 * And under GFP_NOIO, is there enough swapcached anon to make
-		 * scanning anon worthwhile?
-		 */
-		if (get_nr_swap_pages() > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	} else {
-		/*
-		 * Is the memcg below its swap limit, and under GFP_NOIO does
-		 * it have enough swapcached anon to make scanning worthwhile?
-		 */
-		if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	}
+	/*
+	 * Is there space in any swap device (or, for memcg reclaim, below the
+	 * memcg's swap limit), and under GFP_NOIO does it have enough
+	 * swapcached anon to make scanning worthwhile?
+	 */
+	if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
+	    !reclaimable_anon_is_low(memcg, nid, sc))
+		return true;
 
 	/*
 	 * The page can not be swapped.
-- 
2.34.1

