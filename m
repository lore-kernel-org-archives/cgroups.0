Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156362;
	b=Ccxk71WSw91tfLPb6u9aK4RFEg57ETqhO8/+fLTwVEPGtTphMGt5Iz7XpN9Aw0LdIUd/
	 YGqH1yzWt1bahknRsVEMNEeCKepVYFPsMzGlRL/Vtw3GBecbmRB2gDgipKveRLHWgtsB2
	 TmRrbb6Tt95kalvTGprYhBTpvLUAENyM10Ehng798ii+BP2YgZu5D1QCDFFkM2/5ESSYE
	 E4ieECVVGAu/DLbkZHE1kbr/CuexZcRGiqPQNPudHYTKhoFdQF4gjISEZW9qC9c4Xrcnf
	 RTYKXiyo8QurzXu+6o9JJu/MAix8A95K8OEvZvw2zPrO6JSqmDt3qigOrKwPENH0Rbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=kNR/MDQvADsgUQuaVxHXAmy+wl3rMIZq6Rp6bgZrscrMepBLLlcQPGfyG4KlpyKOH5pk
	 NJUIlYDXuXwGDGze7f1jFq/3cCTXlzaEFKBXGTQdeWQfXtFAOYoj+rk9oerkkqNqSyMcq
	 4NyRFEz0bZwCanwJD7NMIdAqLOquseW9IBCQOsC95p1sJSJC9+/+0t77TXptQSYuf62V9
	 GUJFJZR+DDCrpy81sSZrNS1hAqXG2wryv3WiaGVwKCcxbqcAVv2XmkMcsS78uSaTAf+m0
	 Up9fXoU6lBAWRX2VwaXX0IhF/1ZdZQjKp7E/kaEZoOoKfBiv9jefeF1Ok5lAZxQLfGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEF5hczc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77048606A31A;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEF5hczc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156362;
	b=tNxl9thKId+l5pdEUxXeR0apLndy5LgohP1I4uMaJ5E03miw2YodPM0G0Jf4wiGJWKPK
	 RML02tvEuvN9sWvS9LaVcQB0IXcWjNZ5g5dgzPSmVqBSRtgA//P0p2TKvID1VY0S3YbxY
	 F6vcMBa0zrUVmv4Si/7NxPC2pS/2xt+XoqmQ6W0pU4pK0xJFZgUgOct90EgIK4b/JSHY4
	 dNnkOlwOpdivlxXA5o1kDlN2eTMEA7feE/9v4pvKWAYbuVY3b+LHFgj4+JAXSFn//kS5S
	 HgDaRFd7Uxhxe3yBfPO/Mkus+KPi6/NMto1dyXPNn2a8fiIt709F6CDh0RD3XNKtZHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=UVhRsUYmhvXSjfkorFd07MMQuUBMyDt/T5h8WyICTpl9feStin7mV7h49sW2gX0yNucc
	 wqUNC6EOmAYr6L7XtUzbgYwSeIfHxCQSCNVt/fBcnh33cl5g3C5rM42VHQN/oiBOlhZ0y
	 EHgy1oPo39eoK8Oj8H1L4bf0mPuTkax5aOuLuI6K1UqoWOUzye/SKdj+Ym44F1boik6Jo
	 X96qT+3uRvplX6a2Vtn7PpIPKEgWvLBB8MiJuj0tL4m2V1JZQPDaMsmyQ+EzjLpcHi115
	 bRYEFySAyOXGAwgIMoox765B9pA60D/NjbN5+24FqVvZGg/YCd95QHI3sIOjvR6wDew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E02BE1F00899;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156362;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UEF5hczc0yAAPpWqCAVOcjUNALUyrmcABLb1SeM0CUhGVqVRucdp5OL+n8QJmPXhI
	 DQGjqCh1cT8Jdah5EMRxziq3VknRUZnk3C998f+rhySfM52crDhLMA6h7kGbqmpDdZ
	 MfjHsCo064tuFd86ZaRuoBFFNaNjjYC+PpRbcePllcPcOnJXjAL0EPx/Z0rhDWT9t/
	 37AUMgFOt9YJX7xlTmoj7j8ljfAV5rWmmUGe21nobah5Q/y5WhkRuEEv/WjqqY/s3x
	 DwYBhMfqfh6Y9FIT6uk+1kgpcdL99Qs7LZeEUjmHvuFeU2pvB1/ZnRcT18Heu+Hx+I
	 9WS+BlG7yzE+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 667C44F084;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:41 +0800
Subject: [PATCH v7 01/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mglru-fg-v7-1-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=sQT4NGWLqFHguKFN8ep21rIdjyxLNfBsDTxllusN25Q=;
 b=pO2bjRn89ON9wVJxJjljobmVtHEmvceXCXtn7qmQln+ddPGPk7mxbaO42U1FW2LpOzIlWVa3p
 eZ3RiAywCmaCrD6FZSeYr1FcX2j0aJMT0BjwlLrBdGej3kLAWk/ZePV
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com

From: Ridong Chen <chenridong@xiaomi.com>

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: dropped the comment table part, the series rewrites it]
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 27c7bba542bc..c6aa1d4b69fa 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -305,7 +305,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -322,15 +322,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
 	 */
 	if (folio_test_active(folio))
-		gen = MIN_NR_GENS - folio_test_workingset(folio);
+		age = MIN_NR_GENS - folio_test_workingset(folio);
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
-		gen = MIN_NR_GENS;
+		age = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
 
-	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
+	return max(READ_ONCE(lrugen->max_seq) - age + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
 /*

-- 
2.56.1


