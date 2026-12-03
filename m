Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317405;
	b=SnrqUOY3TDGXpuTj1JV1eLNzYg3IFEfyvlD68ge+fgbVOvMha6qQJBuZSrHdegz6fXjo
	 Zta6ndV8GDyNAPHmYLUPx7iTU0hb4ANWVQh0TCUGi1Yh/7imZdG4eRwjksVmhv5C5uMi0
	 jW1zCT5CZaC6gFVTQG1VOisE6CuGUS7E14C7g1xedU+voV77omV8Dvx5B6wNTT9TMCLAD
	 G0HiyRu4aC00zZ5spGOp7IxWkRGc+477eFYzj0GxU6dVhU6PxDkYE+KzroYKCrI7vFWsU
	 CnOItUaHpfx3SMrNTlJGJYSDYe/ddNABhsjAuKm/1rFiqPhAVzFa80AIc0IbRT3X+0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317405;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	b=bcW1w6yoAXDP4V7LuaPjdNyT4nU7QrwyDI/nPe5LtLrZx64pIDGMzfgpWpQET7IBBL4Q
	 dFQiaH7joY83VLyAE/DPBwyBopcRB946JXoql4DFfstJJHsjaAWjR1067Y0Hmb32uH6rH
	 vbAYefHGF9FshABRpBB8vgR6KglSmSKBGN3u3HJKjFQMNMRUUcB4YN9X3Bi0K7Ylgbscg
	 QniJzZsRYMOM3yJQyFu0nN8EOQ7rfBwU9tLQzNnskB1S92TOR0kI78jWz+Qqnxa453H6r
	 KZCTwuWKV+zqwBn8KAGXd0FfpU2r/tK5rId+A/dCGqDxvsRdhBl1z/WIOP7SaLGaLwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NImf5t8r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A923606A336;
	Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NImf5t8r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317404;
	b=ZxLRBVO5BJ7f6bhQo0EbIT/p7us1x5R65pd7ldZR1GS04KVcZUS1nzlfJkJNsvb1unaq
	 6trlVuNTO1SPDaal+GJAGRkgqlD+4nYLEMHRwSUgkMfBodVgq/IOys4aagIhb6r9zLArQ
	 fIGQ7Gy8ENdGKDGHnI2hQdtLxNjvJoRV/jAOptJAQH5kWJIlCdxGsSHAUW36D4AgxebiI
	 yogBQmINhcbCQL/wekXN3BvxC/MCi26WBiau9g5OyN58/yYmm0o/im3NU9p9Xi5VfVyFD
	 EIl9l2HcQRCh+bGyrZ1QHGkwz95gde2iUwMZI8cDjW1EX0R/jGOqjuOtIWDBjiChSig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	b=f7T4spoQc7xvVLABNc3QZH4q/4AAZKBWlwOKeLzQ26rP0PnWO4CEeVElQFTS8E6jVWTK
	 EX2NTgVpBQdPvwdEoRTpO5Ko5lpjhFxh/ERi/8i7QaX7pZCT8epBkgxZ1YPzgBijo0tnz
	 Fzgy0AmYGRW+2UsY0x3yZIXGsnMW4waGl4uRxgMNL+q1ZbWEFuRXJMheFWklZXdlIY1eV
	 APdg08XCTmhfgCUWEisQY63T+KEHrwwwT2NlEsRch8A/6wOa6crVP/3/K9uNXPq/fbqmm
	 xINn+10xlkCKmth39q9A9CBS92g2XuIYNv0Lal5klJj+/hkVjJGs0eeTT5j5TqxTMTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B84E01F0089F;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317404;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NImf5t8r+FBgbVc4OkknKey58eY+tvUObmrIFoHrCPPZG6gV1Uf+CBxGu28EEKFnT
	 RX8fzN3Mhqeg9SXY7UIQUSvnvhWzlSXXudVlyNuLFKKcPIxaf6s9EDkcPSTw/8Epfs
	 ufbjN/fdVfe0T+isnTQVi5DF4STUG+pVySKF8F0xrIbRkNO0ERAH9NsMaJqoQbt3g1
	 EO0R7mHiz2VAAJtyORyxbWqf47mMq9sfiM7BHADWpr5sUQQe4YwhSjVRduKn6K0MbT
	 GPeI13ID+WFANKRaUYC/3JpLbfMNoCK4fONbTIrGWNoTiC+gLzmUf/B4AW4a6z2lfm
	 YCy0kVbUGzlWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8757F4FA5B;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:40 +0800
Subject: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out of
 lru_gen_update_size()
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
Message-Id: <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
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
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=3393;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ZkjnWDstrPoJ5wCKwup+U28KC9KXMquq9C2rFRog23M=;
 b=n+cuMtZCdT6pkKWiYksdcZZaUl5sDGyXddDbhcmpQKntQRacx5vwXe/z/+XdtJXKsM1sF7C1u
 0QM6jI/dDbeCvhBNXbWNvhRbjzeSKmYSjM8lfZ4dP2cqf399dDB7fRz
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Pure code shuffle, no behavior change.  lru_gen_update_size() now only
updates the per-generation counters plus the promotion move; the
addition and deletion active/inactive accounting move to
lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
and can apply the active-window test directly.

The unevictable case is untouched: unevictable folios never enter
lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
before.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 1749cbddf125..e88229aeb641 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -344,21 +344,9 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 	if (new_gen >= 0)
 		atomic_long_add(delta, &lrugen->nr_pages[new_gen][type][zone]);
 
-	/* addition */
-	if (old_gen < 0) {
-		if (lru_gen_is_active(lruvec, new_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, delta);
+	/* return now if not a promotion */
+	if (old_gen < 0 || new_gen < 0)
 		return;
-	}
-
-	/* deletion */
-	if (new_gen < 0) {
-		if (lru_gen_is_active(lruvec, old_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, -delta);
-		return;
-	}
 
 	/* promotion */
 	if (!lru_gen_is_active(lruvec, old_gen) && lru_gen_is_active(lruvec, new_gen)) {
@@ -416,6 +404,8 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	int gen = folio_lru_gen(folio);
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	BUILD_BUG_ON(BIT(LRU_GEN_WIDTH - 1) != MAX_NR_GENS);
@@ -433,6 +423,10 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	set_mask_bits(folio_flags(folio, 0), LRU_GEN_MASK | BIT(PG_active), flags);
 
 	lru_gen_update_size(lruvec, folio, -1, gen);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, delta);
+
 	/* for folio_rotate_reclaimable() */
 	if (tail)
 		list_add_tail(&folio->lru, &lrugen->folios[gen][type][zone]);
@@ -446,6 +440,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 {
 	unsigned long flags;
 	int gen = folio_lru_gen(folio);
+	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
 
 	if (gen < 0)
 		return false;
@@ -459,6 +456,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
 
 	lru_gen_update_size(lruvec, folio, gen, -1);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, -delta);
 	list_del(&folio->lru);
 
 	return true;

-- 
2.56.1


