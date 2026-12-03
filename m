Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317405;
	b=08FyF7xH0PMnFtD0/o8BV4O3v81J7XADtUSeWKVcMshlL3lmvM8e45SvfIORzgz2zALX
	 /pJHqrXPE4hJXQHXoLaX4Zu9Q1Kkj5IwiIUiq5fiy4Oc56zkJfCquoU1ZyFjdqQ/rcjTQ
	 mpLG/3rn+iv0ptREswhacQpqYrnDlUtqFDt9Ab9fp1gV0z7K0duwnRIaqPvkyxnZADOyv
	 E/HbjV/SXir79Ejc2XMvAl38UgCrmNvTQOnibh4rq8XKqmb/ZLgFmaRvitjrwcXkYzAj0
	 oRmCNsuJEhm6GATqAky+ScGWzNqxqbDj/TSPquml0iAPwt0mX8boxVJORvu69mduiOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317405;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	b=hhHg4tBK+rAcEJUDVmJDbv1E472RsRh0W/ZZishMqj8xxE7au1GZfL4da07hEa3P+pWi
	 KA8YFEg+ycyfs3sTjSBmdvbi/Lmx5+6MLjCD8EBo4JXIM83iHoQu077vCMJ/FUdZ3rIjA
	 wIFaAQeKicTu7veiohngjLVGWt3YZC6WK2AhPhY98qrtdOlaDMth4xpNu/xkKCZ9nIt35
	 URenAdVQ8RY8ADyDwtt38Vbz+6SjQKiV9TFU4Vj/ZBWL56AHU2FyDDGde2N2oz+4ziLL2
	 WEC4Z17jm2NtGZUU/BL8Cepa8KrHwNME/OC2hP6vR93G7/GDFTwUk5FL7v+fXuOGWzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibw4zXbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A05606A6A6;
	Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibw4zXbJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317405;
	b=OVc61KybcZ2AMYwJ+BTzrj9fi2SMJ3RpryJMsEGxhdnZ8KXTzoHXkhnfqRMwZ7Ua9rhZ
	 nvsyuvzUV47xbZISYGDLxVF0dK4ndzZKO2eAUmfH2P6s21EiGenU7WioN1rSPc8xge9Lf
	 FyQOanFb1KtnQbr07f/oH/L4Rd2dTTtWOwfA3yu3KJ2H9e0Db+P8+aGFBCIPh4TV+5oZa
	 LxEUJ1IRuw0Fa5G7VjeQNU2adE+rxQNqpdpyqLqurXWGWWUmJOAnmD1AlR8SC64IziTKc
	 zdvzztnP6Nj6WmLjZHCO9DlXPXYBN5SncHA/mYpEq6RP4bzlZ3iCGF4eCjgnETRmyXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317405;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	b=m4gt2B1nGSSuMx2nhz6KHrvcNABr8IeTwA1yO1sSqhvRohOaNUikbhvQtutR0P5lJq08
	 c8U5Oxe4cBRb3R1/nIvnGjYvw1qdWXc0Vcp0adE1FpVsofacG483VgTmFuPNldcWMVVLo
	 dY0s3jj8pqlj7LFO5TCJgH/SBZlCpOJFiBKVFH/BUWptQZIwkvR5k16Z3Q+6dw1fPenTe
	 ZULP8wWems6D+MMHPWpQf7hoggJtDWRaNMCwnBpjyyX5WVmiZ9IiZpRoDp4AQPhPaxsZE
	 3H1RKOxIrXMSRvemqC8hG6hxV9uUrYrmZmeqyePAX19QvUjQQS77k3CQVqXtbSQ2P3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDC971F00929;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317405;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ibw4zXbJQvTLIyKrbbKCTqgGVj9/irmGqOvbeJ4oI4+ftfgt6BkFmcYTy6//0vL84
	 bWDq3KBWdWmMCvLTS1lfzF6ocWuzxRva/L+VRYPj/qYuEkTwl326zo28r23OEj1TDw
	 vznJkhJEOYQZIBj3t/tJkO2FRUWFQ1t8pVydlFMLPu70ENunfhZx+hnhfLa7fEDxAC
	 QIjWcsyHnCbIUx5RvVaC9cm0HH/Z388Y+Is1eaawLDwluNWnG5OEd2JUlcOXWDh5jD
	 259g0FT0G8xkbYbAuQjRowTj96boC360ZQ+9KVVw1gfpUqecntuufq4THG/RNQs1y7
	 x83LJDN2Q15rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B30F54FA5F;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:41 +0800
Subject: [PATCH v8 10/19] mm/mglru, gup: mark folios referenced via a fast
 helper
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
Message-Id: <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=5957;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=BH+X1KlVzGfpPx1Q/bUI/67H3LCTwyPtRN98XB7sMpU=;
 b=XTbWJ5cK83D3tviC8rLJBfIRxO9n5XhpqCJoASUVFsZ5OrJMeSP4B/RciR4nU3YQCWc9oR/i1
 kvdzZk3YkdEA6hsvskeGqbhYDPoLoskTlKW9acB/yKhrT/yFLSzc4D4
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Introduce folio_inc_lru_refs_fast(): raise refs from 0 to
LRU_REFS_REFERENCED via cmpxchg, or just set PG_referenced for the
classical LRU as before. No counter update or promotion is needed,
nonzero MGLRU refs are left unchanged.

The classical path is taken for a folio that is off the gen lists while
MGLRU is off, not on lru_gen_enabled() alone: while MGLRU is being
turned off, a folio can still be on a gen list after the static key
flips, and setting PG_referenced there would bump its refs count.

That check uses lru_get_gen_flags(), so move the helper out of the
CONFIG_LRU_GEN block, it is now built with the option off, where
LRU_GEN_WIDTH is 0 and LRU_GEN_MASK is zero. Keep the decoded value in
an int so the subtraction of the offset-by-one encoding cannot fold to
ULONG_MAX before it happens to avoid -Woverflow error with CONFIG_WERROR.

This helper only aims to be fast, it exists so the gup fast path can
stay a fast path: folio_set_referenced() would corrupt the MGLRU refs
count, of which PG_referenced is bit 0, and folio_inc_lru_refs() is too
heavy, while this one only raises the count to LRU_REFS_REFERENCED and
never moves the folio to another generation, so a cmpxchg is all it
needs. The new helper doesn't account for refs above LRU_REFS_REFERENCED
but that's fine for now as GUP never used that or anything similar for
CLRU either.

Convert the gup fast-path sites. No behavior change for classical LRU,
no regression for MGLRU either. Just prepare for the following changes
by providing a helper that follows the new convention.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 58 ++++++++++++++++++++++++++++++++++-------------
 mm/gup.c                  |  6 ++---
 2 files changed, 45 insertions(+), 19 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e88229aeb641..0f3d1fe0e0f6 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -127,6 +127,22 @@ static __always_inline enum lru_list folio_lru_list(const struct folio *folio)
 #define MIN_SEQ_UNBOUNDED	0UL
 #define MAX_SEQ_UNBOUNDED	ULONG_MAX
 
+/**
+ * lru_get_gen_flags - Return the LRU generation number from folio flags.
+ * @flags: folio flags
+ *
+ * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
+ * -1 if the flags indicate the folio is off the list (e.g., isolated).
+ */
+static inline int lru_get_gen_flags(unsigned long flags)
+{
+	int gen = (int)((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF);
+
+	/* The gen is stored offset by one, so zero means off-list */
+	VM_WARN_ON_ONCE(gen > MAX_NR_GENS);
+	return gen - 1;
+}
+
 #ifdef CONFIG_LRU_GEN
 
 static inline bool lru_gen_switching(void)
@@ -190,22 +206,6 @@ static inline void lru_set_gen_flags(unsigned long *flags, int gen)
 	*flags |= (gen + 1UL) << LRU_GEN_PGOFF;
 }
 
-/**
- * lru_get_gen_flags - Return the LRU generation number from folio flags.
- * @flags: folio flags
- *
- * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
- * -1 if the flags indicate the folio is off the list (e.g., isolated).
- */
-static inline int lru_get_gen_flags(unsigned long flags)
-{
-	int gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
-
-	/* Exclude the legal -1 from the unsigned MAX_NR_GENS comparison */
-	VM_WARN_ON_ONCE(gen != -1 && gen >= MAX_NR_GENS);
-	return gen;
-}
-
 static inline int folio_lru_gen(const struct folio *folio)
 {
 	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
@@ -493,6 +493,32 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 }
 #endif /* CONFIG_LRU_GEN */
 
+/**
+ * folio_inc_lru_refs_fast - Bump folio refs count without promotion.
+ * @folio: the folio
+ *
+ * Raise refs from 0 to LRU_REFS_REFERENCED and leave hotter folios
+ * untouched. For a folio off the gen lists with MGLRU off, a plain
+ * PG_referenced set. This replaces folio_set_referenced(), which corrupts
+ * the MGLRU refs count, for paths that must stay cheap like GUP-fast: no
+ * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
+ * everywhere else.
+ */
+static inline void folio_inc_lru_refs_fast(struct folio *folio)
+{
+	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+
+	do {
+		if (old_flags & BIT(PG_referenced))
+			break;
+		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
+			if (old_flags & LRU_REFS_FLAGS)
+				break;
+		}
+		new_flags = old_flags | BIT(PG_referenced);
+	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {
diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8..da04bebfff43 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2921,7 +2921,7 @@ static unsigned long gup_fast_pte_range(pmd_t pmd, pmd_t *pmdp,
 			gup_put_folio(folio, 1, flags);
 			goto pte_unmap;
 		}
-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 		pages[nr_pages] = page;
 		nr_pages++;
 	} while (ptep++, addr += PAGE_SIZE, addr != end);
@@ -2990,7 +2990,7 @@ static unsigned long gup_fast_pmd_leaf(pmd_t orig, pmd_t *pmdp,
 
 	for (i = 0; i < nr_pages; i++)
 		*(pages++) = page++;
-	folio_set_referenced(folio);
+	folio_inc_lru_refs_fast(folio);
 	return nr_pages;
 }
 
@@ -3032,7 +3032,7 @@ static unsigned long gup_fast_pud_leaf(pud_t orig, pud_t *pudp,
 
 	for (i = 0; i < nr_pages; i++)
 		*(pages++) = page++;
-	folio_set_referenced(folio);
+	folio_inc_lru_refs_fast(folio);
 	return nr_pages;
 }
 

-- 
2.56.1


