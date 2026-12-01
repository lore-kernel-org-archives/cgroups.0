Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156395;
	b=y8KvzrQ0aiM9B9D0t1jnm50ZXAxGHMmjX6C14POCRKYT1mG1GOksawJpP4+rqNbrL19U
	 2BYRET0AYZ3N6o+6BlnyUryBVSjNvWcH5GjcPnmFcz2tQgMYevcUDN8n7o7UEr5tiLzcS
	 YL/JDCGM7HgV+8VBM2Z1ThDeLAQAYWk9EgdAhIDLDX1oEM8OGELBpy6+/yRJIZFuz0EXV
	 2BayvO6sh+SDQSgLEWjlPNkNjMv1FDoq7VkOsPENpIK2za6k4+hmWR7lw2Pc/HercjcYJ
	 Prx5GxhAPvlxzRKabXcpEvnLAQeeoU/ufmszdkZun2+aukVlr+BEwvBaoR8AKSxDITA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	b=pScphUit+a9iyeYn/DkzkqAbKFRhI/B3e3T5kVlviwhvDL/uq3w56iM3avtKLeNMUtxY
	 aiJZcQ2gBhk3lBmcMf4x4fJkZmfzPiIJD65epOiqU3RNuCkteDWM3jJnz/nWYQkqhuSrj
	 yybP6Hh3V0GroWkwdau7dwKA+fdrtMNK9Cb0C7zuTCemL3VBX2DxtmrYE5RLfCIPr7KK+
	 ipkPLF8hlyk4UDzRyLid9YCC71nKe0BbIYwyeOFLPfStKm6RbMvl427on4kjympEShBQJ
	 XoygWCAp1QtCnEdPKXwlYCIZAvzliieNWe2QH4CzY9an0wG6li689FMS0xDuHEUwa8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYJDigzh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF25E606A32D;
	Tue,  1 Dec 2026 20:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYJDigzh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156395;
	b=CobPCH7dbjvwfbTJsmdpxvLySbZJxizhkVPgjiqEuVsK0RR9Ur+gAFaqqsVygWdiInSK
	 3ELOtT2tDHwl3SLC/9iZ+9zrppVZUJkUOKrmTxswDfVv61aQTw+fNNw+WkbTNj88NDI+7
	 azJIla2Sz8sriHF+f8RM42G0VluANdBDDjSMlamg2XnhOlcu2fBftyajaciXjPaX8i0hd
	 jI/G7YD7tqFCvlgYBTGgkq05/QtrtTL0LE5qBwesp9QsQ8SvXmN4v43rS/38ac7qUhXMi
	 QRUxTrdBa8k5Z3wfKjRtgvnF/N51hm5YKQ+82tBDhND4r8Fk0PDHFN/k6oDWrZsDTFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	b=aT/Z5noWlt1aldzovlnDn8CA6zobDPlk71xFrHfqHTLAt6r7z41FeiacdaYpOAlS93dm
	 ft4ODoBEH0wQ8TtHmAh/VRslevqGjyeoSNZichjWFFoLrKOjOjxlqSM6fW2iLqnLni3FZ
	 4OzykFBRbjwHHRtaYLwugGi39N36iZ/Ere5eaHL5EDJZxR+zEunL7t479ydlbUF0tmhNd
	 1EQZcKQ3DEZ7tTT08OhYFxURPFtrqc7bAoVszg7zLCedZWRSIdD2mK9dKZYbRyEkCax72
	 gdL44vBH6UQ2R9hCoJn+m5nbYup8jzVH1gPyG/mfx+K8+q5KhrPVOM96Nj2N3TFWEAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B83231F0092B;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156395;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kYJDigzhfUlV19SWNkozseW/+LUG4g996KGn1L+9sWIMeEEooCIn9q+o+p/I3j81/
	 PJEtGryrNAgv6bCGkqgEWG3r49xj2bw/EsA6cF1OwEKlQiwEUpjYxp4FW8CRcDKJZo
	 9IO+IGLbqB7hvNSwkm7tVwlzID1xVv3v7pEXG25dZhMefBDOFjxSYbw5cRUnsCWk85
	 2EVZGmQdl2yAVL55GJTmKGHSVL2++lWlrjuEvl7vzFvPcvs3udSwMMm8cNxC0wvi09
	 8/e1r9IR4+8/wC0G0aafdUbY43PtNRV5JNb3ToSvqEFX/e5S2CKI3ZksZQcXQD+Wg2
	 7XCsLZWbi3rpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A04D94F0B7;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:49 +0800
Subject: [PATCH v7 09/19] mm/mglru: move add/del LRU size accounting out of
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
Message-Id: <20261202-mglru-fg-v7-9-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=3392;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=2YoMH/WoEsRRUyKUly+QhVuBThJD3SyXULrcKg/oVYU=;
 b=3bPcbqs7CLdjz0f2yPwf68xqk664CIoDvQXY7KChr3Se8znNersuO7zFeUof92ZntMozk7F8a
 vMp/bzhwXV6DUtfHgqVGUm6H0tISC7znxm0VpYuh/0YVidUo1aHcWEM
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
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


