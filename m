Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761489;
	b=PA2A5r20vFlbmfY1/uMmSirQ0gtEeDrO9H63jOvDyY2DoDkYjoLGyq9RwX0QKZMTvm9A
	 xr0r9ReKxwFau4NNMgML20uzZ5kCrnHzt99Mu3BR7pA0R/fYKXfpdTIafOeXY4sQ3ZQh5
	 NrhnMuzHsyJhe3MMJkitiDObvpnKppPxRtG5qQOqwCpizPZGXPoBgNA7fPFr962XF3+ug
	 pvzMf2lST78APKaJLymK2nTQC6oi0s+PDSPLReLc9RnjiRrIQzZvIn+VTw+spp0EQ6dbY
	 ZpV+7mWLnTv5sOsNuZIczmxANsXWfQxjEPgobP9o89u9kCbj6VuvjvYwz5v9ncZx3rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=c4OucQ8dDtfxqyDmeY6Jhd1jFSKwNtH+OXavNcpZpgx+Zchlki0ORYOnFGEDyJ4EuSw7
	 uR5LUNf/4DsJuE/B0UZtfAoFGtUj+4m6Tt82cd5x/lMc0spi9tXl/FPSI47RYGfB9nQrs
	 /+PS8mteWuOGN2SugYTTxgWDcJd9nCHK1I7JKTvQs02udMbGu91bZ62TL2nSuN6V3WV5G
	 B6wK9sTadxGfNySyZDsk4PzWXAUzd8TXNHeVpYtSoOnZAyuVaaAbzjX8VvmBjcWFAFKbz
	 5Qv45Sr7UwojUa/NMm/BxmfedUdoQwo+Uqi5bkyKpE21MsBzfnV2jX4X21UVwK9UlNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzKmnk0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E85606A6B4;
	Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzKmnk0w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761489;
	b=lF9uEfM9dwgzydSRBFvv8SJ/yz5EwC2ZcYlOVziT35Xi7bWtss4bXAF0xAqgYlYvu59E
	 WT0U3OdrSa+Q+uqrwqRpGWELXSQcxeaYkKO/Zybfv0QDlifSs5y+KnTxnxUaMI8C/h/1t
	 NAtEmg8c4FnGF8bSo0Bu+CwSrWZBKhX8VgXvOWAz3hMnnGkWzjkIkaxksBo9BG5OyBxhp
	 Hi0CsBh+jAZ2FcGa00WpeGP8Vg5Dre9TuyaRSd8YLjklAU1TrRqtPrJ8qsKcnIPIUoPFn
	 CoqOlQWZV5p5tXZOMCgO+JoRvXwfnD8ricrcArIwVM7uWijJiRtjTDJnUIzF+OfUFtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761489;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=MA9L+uoYh73qeMOp7cw+ZUzFDwm84KuDhEAOvv2yC9PVxs3aR5L4PBoSid2SkFMcHQtU
	 5ePNyPnOwY9NzxHbXQJo9wZjciUC5QG8KfhUF3MyYB0lca221CR8RZ6/GWY6zXE2FzoOc
	 IKnfN96UWYC+MBjfyvDfDJ1UpmBcdjvOXwex43D0jGH7oTFvb3ZDEgQTukeuF/XJv2Mte
	 Q4CfcEUA2s4jV/oBgSUzXFYdlkz5AHs+xZ0GN4UsnWbrdadQyy1q5EVgLQ2kU7zUoHhHB
	 JKn6xz+XdqvbqBdQC49mj9a+Jv+52MCSUn8xTOqkVmPmVIM3jd5/XAxlkmyEn0WMeMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D50FC1F00A24;
	Tue,  8 Dec 2026 20:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761489;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OzKmnk0wnF5tJ0bx/ylbmHz7STeRbVHmNuZgxjfUp+GpJK/ETpVfLpl2LBLFMmHd6
	 KvvIHiXSuIwVggmweI3b6qepgB2Nu+WYZDWF3/bNBLbZ4Igmg/HqF1kKUwrhlyw48C
	 PUXwvaGv/8B6qw+E7cZywQh4Acn7oD+kBBmwaI23OPmkEyupGC9B4Vs5T6DUTkkovy
	 czTicOaKmZXlxEtsHYgs3xmQ9wIHTm4oCLoQ/IYXyoFhD3+iDDliZcsdPTEOorlZOY
	 5Vq4zMmCApX5xBNRZ+nETWiUUH7vam8wF7DXwXAEEdgKbHQG5Gd9NN4mLe6XdheYW7
	 jXNuDzLe7p5lA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B3805157A;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:43 +0800
Subject: [PATCH v9 13/19] mm/khugepaged: convert to LRU refs based
 operations for MGLRU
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
Message-Id: <20261209-mglru-fg-v9-13-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=1413;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=cQAcnNasFU01mvUvCF9GvuMPL667mUAjek+BDTy8wbQ=;
 b=Xp4aI2wT2eIhd9D4E3F/gfUEuOKlT7VkQI0S2JoY0lk+gD0FWQFZy+QeYcN5jNR8BcHaYyoex
 23KTh+ElNvFBQtiLuxxZsiLtcul8v2AnPlSLZ0b+FQGfd/OStnmlh5c
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/khugepaged.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c27c967d3b66..9fdbf2f148e2 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);

-- 
2.56.1


