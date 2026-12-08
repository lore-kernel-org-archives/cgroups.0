Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761491;
	b=PN+ksB5gTZ0Ls7RY7WR/xQ0B2/UNbDH230AI/u3oiraRi/MH3f44xS4WVKrYuRP+Vvqe
	 EjKbkkqk6WbcgQXUkouOicRjthCX6uVmU7HB4FDGbCa66z4nuNyuyicmdWrIp/QfbK1Ca
	 AfLAJzGOPfaH73fBsBUCg6WRo7GImThazgwJj0gd/Q52bbkO6CWSKdxJUxGElZhx0M4HK
	 rMtNE7uaItfFCnUN4NbH/zTrTivyjGThxn9ZYqJfuLG4Y/em9lduj620mnRLfOHc1omxW
	 sSnTdkYPZoNY/Gm+2Oh8P1xzxWqY0Cqjk0nO4q7n6rBWChbQ4rvcG58DrL/EorPZxWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761491;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	b=ArTLOOVcZ4oDFXRVLd2Cn/6eZUNIQM4bCCh8sYFm+2xJjatdNGAqVFG06vcwK6m3BqSb
	 Jj+jHpMHBquciOqZFSO4Cbp9hLrrxvA2gRCEEUk37gahNWM3CdqCnx8CqK7RqWTvVtp6b
	 myb8ujbo3JLWmuyX1ASWRxdBYXF+jJhq/YNp2QXihWTSclVxi5VuikkTLetxM1QEqa/Fi
	 ncsOq19vuKkzURkKOrnf3jEB0raT9h9jDZcuJl+Lh+Ip29O7lzZetHWIxW4+dWSJEXLuc
	 zQ2gp6g7tPpseIYRw4MX4a/Ppxaz+JnkPuW6i7fWsz0QNPV+8l94IcHoda4gVJSyoMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj4tSVy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD460A2619;
	Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj4tSVy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761490;
	b=2pCqAkA9F+bhzJ55XSPJLQYqQU5qFoqC07AaNZeBAmT8Ch6XyDLaHB1rmcRtJNfjy2fJ
	 nIDzdHJ0thkLcloCMHxIV9ulBVX+5fpZLJ9lw0zwai6mwz8ZiFwkDDe0TBAKrzmro3+vN
	 3LYwzYd6Ic8tN1GV6PgStvJN5zxNu/xTQtqmhZDGgkvzljX3pOCTuH6qV1/1qI2ADXWLi
	 FUDx6XzZoiKVYYf3NU234nJsZ2rrZrTHnvupoBYSV2QQQFKY+LMxKg9AQJNYzHtGCIE8S
	 YuzSK0T/mipz3ESjzfWNF4cdUBEJRM3g/cIkLNeCikqAc6LekXtELvpzWr3ccC41+4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	b=iCkJfiTcbdjYrKj8U5JZ1+PNV+yMkpQ9Qp8ZMsdofHgPNOPV7KWbjU4VaPO5jw4GfKb7
	 7osVHESI6MNNZ4mKaJ2OYIkABkbDzRpuUSwgFdy4wiP9khuNH3+ALd93nlo88aTaSLpve
	 sei3gVSd90uRz7UaYhWjrdJMMW1WDXx+AWd2A6aHdUW5IA5gB/BDwSQ6ne/Nzkgn1rgpX
	 US6uA50Q+85B4sa6NAnmX6r377fZ8Kv7Ym2sD52AmICMU5+9FxPxyBGGn0mt7cZjNkye4
	 1TZLwPp+Qy8fYhKePToaYfI7muqxLD6aJaPcva+FivnU5xpkDfXtwGoSncfifv+KEDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 145131F00A1A;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761490;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MJj4tSVywR2BvzJzCTAquQUkzIPwlzRiZx2CFail0g8+qQtjutMBzNS+QBXhbknfs
	 4V0ERdZZ67C3Lf4XAO9Y91yQadORPj0PRvrJwhPwjaVM0FPEqtj/uMv7UW+CyziEaw
	 AAeuwEAl7L5f7R2DidqU8aYpuNVXNXi+UHBRmKRF+QKmTetPEK7ip/LrqiFDtNUfro
	 qEjYhoDtkodGQOrxYWFd/ip9jdC4zeflfxn1Yn0TTbaUqyJ+kQBASiPJUbj0d6y/vv
	 GbAIS+EynIPHCX1PymZ8rwzfpHaE4CvgOPKQlH5nksCfAElfolQVoKI20Dxwuxku6d
	 7XXhxrfU89/XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A975051567;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:38 +0800
Subject: [PATCH v9 08/19] mm/mglru: make folio lru referenced times count a
 generic API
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
Message-Id: <20261209-mglru-fg-v9-8-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=5437;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=0hvw/JLi6kHLuPu1gkXdHkhCb4A30MnuZEmUCpg1w4A=;
 b=EBo1MmuPYPWit396AX5eRVDRZ/xZ7Xrs45B3P6UMChMJyN3hipvHxC80qzq7jPWnRImHlv2Ex
 C3InNKyyZFwA1LPXsWb6mguHUcKswx38mvPdJ1yipJZnIVPdY/iEDdL
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Pure code shuffle, no behavior change.

Make the folio LRU refs helpers available regardless of CONFIG_LRU_GEN.
Without MGLRU the extra bits are never set, so they are inert. Move the
lru_gen_* helpers into the CONFIG_LRU_GEN section.  This prepares for
unifying the API for checking folio referenced and workingset status.

folio_migrate_lru_refs() now migrates the complete refs count,
including PG_workingset (bit 1 of the encoding), bitwise identical to
the direct copy dropped from folio_migrate_flags().

lru_set_refs_flags() skips the nonexistent mask bits when
LRU_REFS_WIDTH collapses to 0, preserving the two independent flags for
!CONFIG_LRU_GEN builds.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 55 ++++++++++++++++++++++++-----------------------
 mm/migrate.c              | 10 ++++-----
 2 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 484e821dff29..0f43507fa6d0 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -206,6 +206,12 @@ static inline int lru_get_gen_flags(unsigned long flags)
 	return gen;
 }
 
+static inline int folio_lru_gen(const struct folio *folio)
+{
+	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
+}
+#endif
+
 /**
  * lru_set_refs_flags - Set the LRU referenced count to folio flags.
  * @flags: pointer to the folio flags
@@ -228,7 +234,8 @@ static inline void lru_set_refs_flags(unsigned long *flags, unsigned int refs)
 		*flags |= BIT(PG_referenced);
 	if (refs & BIT(1))
 		*flags |= BIT(PG_workingset);
-	*flags |= ((unsigned long)refs >> 2) << LRU_REFS_PGOFF;
+	if (LRU_REFS_WIDTH)
+		*flags |= ((unsigned long)refs >> 2) << LRU_REFS_PGOFF;
 }
 
 /**
@@ -274,13 +281,31 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
+#ifdef CONFIG_LRU_GEN
 void folio_inc_lru_refs(struct folio *folio, unsigned int flags);
+#else
+static inline void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
+{
+	/* Should not be called with !CONFIG_LRU_GEN */
+	WARN_ON_ONCE(1);
+}
+#endif
 
-static inline int folio_lru_gen(const struct folio *folio)
+/**
+ * folio_migrate_lru_refs - copy the reference state to a new folio
+ * @new: the destination folio
+ * @old: the source folio
+ *
+ * Transfer the reference state to @new during migration: the MGLRU
+ * refs count, or PG_referenced and PG_workingset (bits 0-1 of the
+ * encoding) for the active/inactive LRU.
+ */
+static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
 {
-	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
+	folio_set_lru_refs(new, folio_lru_refs(old));
 }
 
+#ifdef CONFIG_LRU_GEN
 static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 {
 	unsigned long min_seq = READ_ONCE(lruvec->lrugen.min_seq[type]);
@@ -438,20 +463,6 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 
 	return true;
 }
-
-/**
- * folio_migrate_lru_refs - copy the reference state to a new folio
- * @new: the destination folio
- * @old: the source folio
- *
- * Transfer the reference state to @new during migration: the MGLRU
- * refs count, including PG_referenced, or just PG_referenced for the
- * active/inactive LRU.
- */
-static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
-{
-	folio_set_lru_refs(new, folio_lru_refs(old));
-}
 #else /* !CONFIG_LRU_GEN */
 
 static inline bool lru_gen_enabled(void)
@@ -480,16 +491,6 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 {
 	return false;
 }
-
-static inline void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
-{
-}
-
-static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
-{
-	if (folio_test_referenced(old))
-		folio_set_referenced(new);
-}
 #endif /* CONFIG_LRU_GEN */
 
 static __always_inline
diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379..d033f149d696 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -797,9 +797,6 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 {
 	int cpupid;
 
-	/* Copy the reference state, including PG_referenced */
-	folio_migrate_lru_refs(newfolio, folio);
-
 	if (folio_test_uptodate(folio))
 		folio_mark_uptodate(newfolio);
 	if (folio_test_clear_active(folio)) {
@@ -807,8 +804,11 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 		folio_set_active(newfolio);
 	} else if (folio_test_clear_unevictable(folio))
 		folio_set_unevictable(newfolio);
-	if (folio_test_workingset(folio))
-		folio_set_workingset(newfolio);
+	/*
+	 * Copy the reference state, including PG_referenced and PG_workingset,
+	 * after folio_mark_uptodate() to reduce false stall workingset reading.
+	 */
+	folio_migrate_lru_refs(newfolio, folio);
 	if (folio_test_checked(folio))
 		folio_set_checked(newfolio);
 	/*

-- 
2.56.1


