Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317392;
	b=tyAudPdYs8YCZdMM7OvT+SzmuZZ2pg3NGoX+e7os9T7es3XkhF6mApDhRbcBqoHsi9BT
	 bjf4Uuv3tTMLSxrBkDF8YGGZW0YSBjS2AMGQk5eKDP3aTRRcXSSAtdtL7w1WuV5uXaKXj
	 Jj/8qk8XUxH9c2b3RoOITS2ZUMQqQEI5iD2oSUxULwCT8w+C/iRxV5YpKuXSyhrNhxeHY
	 vSX+kEfDLzMllYtLFGxkqLAipw3HdSDVm6+lKEg/31pzMr5yBf1bqNv8yvzEH8DGGw+br
	 rhDEXUComHawd2yoj+sVdQTWJ0St4ZOO62ktBX6Q2jutqXGdODSiu5Ql+6OhuDsqoTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317392;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=biiz57uX6l1DZ7e26N5iB9UHj5sFmISQ8RpB6rNEKnBkOVmevTkQLUbV6+1yf1spYSOA
	 v2GKvnfYFzZ485EATa+k5TU7NXkcH4YcVCy8f4U02JjMT9KH/VsgUKttwj3ajg0Ts3sSy
	 kRuU63gPeke6xV6CIdCJ+ZrS/AMSBPw3H9xNokj9zqqbMCDI6w/m2h/9bJoEK1Lz3nDUA
	 apkWk3dHDKnUbH7ZqzfLAnTVwpMS8t8Aqw4Kjc9Yiw0QhXa+pdQ6KPRiDFDihUTfTv7QF
	 TMSYqiezJPrJym+7hdGcArZAHxNOuJ4CHpqEA2bitCajiJH4Lj+/gi8jo1AoXQnoP/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW4QE2sg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891AD606A334;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW4QE2sg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317391;
	b=MAoca0Oj84i7EpEIrj0vwJOyGCMNg5EPgWY7UIQBVhKJgD36n+OO/fjloPCtBLPV3YDV
	 9ski63UU+LhBmiVKkiQ1wT6Fcmh/By+uuDH2I9pmlz3BgOc6RcJPhFNQ5LF+oSd1+qrOb
	 T/r/U+dgI35r1tTwA8l1CP2LSZGDVVFQhb5AplhZqGQPh/JxXS0QtTTbICloRp0Lg3CRW
	 7OIPRq77WM0kPivTuDrPAj45PCedMCG/6UQwXCOZWdxl6wyOc1XGbdNTJPoZTXd9Xl0uM
	 sez6qvOoKkOQkHtCw7cxHWtGzTnYondQPmD1F04VMQq2a8XcPZbJubCRQbI/sDyk8Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317391;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=gEPRsgC3N62YO75FsZv1ZQuiFpbxWLeVPTi5EkuYEec3E03xJ5Asn1v/SeS1X4JWBTZc
	 jCQxcPyXMahUTRsFMF7R+sWrIYzgfSqVNDyya+nOg/6fA8c7D2IyzkdIeMxfvJ+PIyZlS
	 bAamh/lmWBB1p8UbG0r+LuUIVuCEzXdBh6jHFFcfd6LwZrjSfPnlZsbJZwGJ7AEFi7HA4
	 al5uOOe+t7VScXY8+WgtJ/7IN6eDH8DPXj+t97XVQKcz7/PxAPU7qfne91/oorKNexhpe
	 4kla4FMBnBY9+yifQ8984lULptB8/ckRCXQC2KMjV3IVWS7i2ntz2KC5ZDg/03Ymg9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 088131F00932;
	Thu,  3 Dec 2026 17:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317391;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DW4QE2sgrXu1NaIzAMIkIIrUbINfoGHDfXsZY3i/A0Pob4sN4zmlOd7pQQ95pnDGl
	 Yq/yEX/ZG2j/CKV8ULTg5Sj1BV/7mmdM/Ugy6rU3qKKlSWKuyBc5bj3uLHf0gENpwa
	 zRHRt1w5uFeZRolg8YtJEp+kkpWzQM4rJHD7AhJESjUliv9kO5C6wf7aIYWZPwkY9u
	 gfkisHxdiyYteJR2IPeAe5B2BIifyfUQqc/C25seZmIaiQubW22M8IpeQcwtItfuMj
	 6RdvKBaNEHxJFjBZnK0pwezSRVG8om6eIRTIGuZruaLRblGxBjLhrMHWMJWm4ktv7C
	 NVYoiRFftk2Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACD544FA47;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:35 +0800
Subject: [PATCH v8 04/19] mm/mglru: rename the generation offset in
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
Message-Id: <20261204-mglru-fg-v8-4-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=j9hVMTxtPoZhyRqrKh1wNgN5F0akVAhzMG1d5NLPrNc=;
 b=/Rh8AbJ2bYo/jX/Hbu01bPZ0Lo6NKXlVjOeKaQkbfBKHhFeHCw8smAimSPmUVJKDqmZ3zDCtk
 GpqckpzQz4nDj3Lg5zuV0ondTMMiPDb9vXxeRRSRVnVDBbvmy3pl7Xu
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
index 02a09a2aaf6c..b68b971d5a25 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -322,7 +322,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -339,15 +339,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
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


