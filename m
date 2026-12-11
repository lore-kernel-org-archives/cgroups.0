Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972773;
	b=DGJz0uPZu0THt1E4Of0l0J0ZLncMv8trMaosvwPhnMnMwBMoQnpr3Ywax0nJQy+skzCd
	 QGzs9s/BN7YvhdpqNQ14gKO2t6aIlBFs1dQ22NN30jBsXYHAGUQ3NvmcCtWYaWnQAnEX3
	 huqK7XWcKocV959/V52NuFEYwuQsoTE48nxQk9yqzMrXdnMX3vSS1kGCwhWlxIaO2+MWI
	 nay0T58eQAf+milNB3Wsg3l6tsMVBO5GkIwP6pTeawKlqUDdc4IA7X81V5FRFMe2i5M4g
	 hqiG6qLUsabRIqJ5NFbcMuN7l0PS1pvBWIBxjyT496UnRi4Pq7Zu8xUxnM0kA72QRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972773;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	b=TKGlMwNOfbouHGojp+Z9GwvvL2zdr7OIJ6HDrOvxN/xkJnXChXBYN3+H4pRFA1KwhPhY
	 +fCRyLSUj6fmrPzWK/0umDyLgIeyqRKq9giCmn07zTyrPyrL+DlCg73czsGmTr0FaxuBL
	 u9hDy2Db0r9GhXBxuiEq2PwbwYjPjwcQr1VaI45hIWf5dMQ0Y8QqMBI1w5kwC9Glhx28U
	 UwQmAnAVOaOkx640EYUgEilA3l/0a4KBhLVBnRGU85IAOFDt+mtpDsiUI2R6JB7OasreS
	 iOn31EngZBbERScJFEdZ/h/AZlM5nvmxnNyWrIAc0hulG4JBF25RmqZo90LrUgBoGjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvzt0cRh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6696075747;
	Fri, 11 Dec 2026 07:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvzt0cRh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972772;
	b=i4NshCBUK/DX65go+e1A8pEa7Q/4MqNfzXOsSRoPU5FqpNfVWyfsRpe1gycFFS3mha4Y
	 1DcDULrrBzYhZ0T5inIEHTzVhiVQxAHv2ochKH/5Cr89QJl3QwYFKvuJ01m0qIok6jIlz
	 paE+tcnUt058s4hNfiXQMWEvGUWIZVihmOU7zs/TyeA+petRPRtoafiyyGuunhqyzgZ4O
	 S55Njr6Mio26mJHBemWDyf762Uyxte/iGkCQ2iBaS14ZvvtW3AKjXkALHAd5122Gx//nD
	 j2ojl1vyq0PbgCAhbV/EjrFXy9PBzNCpu0qDl25mdZgngVcHLcFESaUxj554TwZM9Ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972772;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	b=YhLuTY30Scm1IMltOXSJPpgGk/Wj5yYQeGSh2BU96dMIYY7a9YeL7kopK2OTB0ezT+Em
	 NftEUTyYjYht1GlnZtWtUh/VzKuLDWKx2gcMsNzhV3iTtBSIAmqj3qlN0/YcrMJQmyQxE
	 +udjlxwLABf1IYLwwO5E7KvehuQz5xq8KNPrS3JIcRzd6BNRL6wYlQYa3mv3Wkdns3QdS
	 RDHmfohQfTEaRtw13Meu4BB8zT4jFInR/7YPeUfykiY83zwkzx+E2H115F7/JIUN+TJB6
	 ZH4TDa/qomgw+0mYtx+0oVpcuACvPlo13ifX99SFbHGkE0Jlqr1GvGQ6pw1gAmoi36g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 226721F00A13;
	Fri, 11 Dec 2026 07:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972772;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mvzt0cRhUH79KjV+LaEKSEsVIs67QJxMhc2adQ2MMFSVVSj1CAS92/DNkbO4cg//a
	 jPs7gK8JIKPJaMuWvdwm9lJdPX4KN2YYNsUhjTOWPSHfL/ljld2n+afiwUvvOGO9Nc
	 yK98e8ZX4CjQoBWLxvW+Id1eqROXKhVYyZIRj0f++TDhYO6ab4MZc1WvNKqXb5hy6i
	 9mLHUJsDat1U0W+1PF8RZ8t5s8K01ZJhYnB4U47sf4MTOlxUzY8hG0vZTazr5EyFqd
	 //zHuQQNl3Re8yxUx2iJt+8Pip4JmmWPiDdu4OqywdxKJUIpJN281nO/WtMwux+vYD
	 dTRXAbaaWs+WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 709E6526A7;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:40 -0500
Subject: [PATCH v7 54/65] mm/madvise: restrict reclaim advice to
 reclaim-capable memory
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-54-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2521;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=Ng0xekhCJ0imRLuyF8zlZiX9fpnHQNBdb+o2dEYInu0=;
 b=F3H/ZFnnhymadkXURsO7EXIKMIHy66nmj2I74Idawzwwbapao5giEU7kGoTYf/ClyWD1EvP/R
 lVlTax3E9ykBaP7vXLR/97Lz474k6Yk5SJ24Hh5h71hHJ8ByL8MmT5A
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

MADV_COLD, MADV_PAGEOUT and MADV_FREE reclaim or age folios directly,
bypassing the node filter reclaim uses, so they act only on common
memory.

Add folio_allows_reclaim(), which requires the folio's node to permit
reclaim, and use it instead for those advices, including their
huge-page paths.

No behavior change to common nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/huge_memory.c | 2 +-
 mm/internal.h    | 7 +++++++
 mm/madvise.c     | 6 +++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 6f58bd00de16..fbbe0543dbdb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2455,7 +2455,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 
 	folio = pmd_folio(orig_pmd);
 
-	if (!folio_is_common_memory(folio))
+	if (!folio_allows_reclaim(folio))
 		goto out;
 
 	/*
diff --git a/mm/internal.h b/mm/internal.h
index ac7bc0873ff4..4904aa1e4f98 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -103,6 +103,13 @@ static inline bool page_is_common_memory(struct page *page)
 	return folio_is_common_memory(page_folio(page));
 }
 
+/* May reclaim act on this folio's memory? */
+static inline bool folio_allows_reclaim(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_RECLAIM);
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,
diff --git a/mm/madvise.c b/mm/madvise.c
index fca470f8467b..1d7f5f87eb2b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -444,7 +444,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 		if (!folio)
 			goto huge_unlock;
 
-		if (!folio_is_common_memory(folio))
+		if (!folio_allows_reclaim(folio))
 			goto huge_unlock;
 
 		/* Do not interfere with other mappings of this folio */
@@ -523,7 +523,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			continue;
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_reclaim(folio))
 			continue;
 
 		/*
@@ -778,7 +778,7 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 		}
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_reclaim(folio))
 			continue;
 
 		/*

-- 
2.56.1


