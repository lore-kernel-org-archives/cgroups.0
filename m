Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317424;
	b=h4jFTvTGI8SOenyqV0XYirqFIJymU8PHlaIRwjNNsi2CD8Tl19JRZy2l0vx1SgEm1a61
	 8Ql9TEmwmahk0vjuKE7QmhDcRkA51/SjSJJ3FhqA3eSnV+3P3TO1mUQxY0C8eCAdgrSjo
	 CNhz6s61G7Al6FoKNskmxtaWTTmiBWR991MJ9wg0LsEeH7lzxmdlZQeZX+tXmEPLrp64f
	 dxTdSV7ucsWX838s6Fg6ub+uzBTcnQG4LqPIF/Z3EkRW3X6iDsRD84gkAB36m8Zgi61WA
	 q+snjxPAhZYro91heIiIurN0m8lpaT5SZvirHHrrj0qY1d6x/NVg9EiL2TwN8GQRFhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=SAGIzdbI3OmVCZo0SYz5Bu0ws7x78U7H9uJNdU+Wre/PZkFGl8wGpGk/+ztfnLWsiXzt
	 Lp/jgyWigv4NSaa8zwflW+jDdOrf7P6ClU5CQ6kSeVzIl+bw/RPc5bfG6fNE7PcWKpkE2
	 Klv6lKqpFnuo8tFEw9YXF0fjj1BtIHEYTDffJIEK6J8JOKNSQC1lEjK8jSdzVwtR82iob
	 sYHthzKL3noXFYgIkWLOPX05werHAmorbeQdEygfNNWIMujNTcA4CJ+ul/kJivMUXIaAK
	 jqW5ivX5lxCzVIWk+8WT6jqeDd3mK00AHEiV8JVngI0NZvZh3pfEnjfOeYTXC4oeqkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEVcb5XZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88509606A69F;
	Thu,  3 Dec 2026 17:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEVcb5XZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317424;
	b=wY6/WeRt6b82laRKgR/Wh9VLfaqm0pRFhOoNjsWiFZw1eUwUHwzio+NjYZ2xYUguC9Ss
	 iuiR36iQkxUlN7TompbyVCZPzfnKoXjDXrwpbTl0xjYVkApL+K22CPNtkb0f5owXp88EN
	 9gSrumrpUXJO1rMCsZy6Qzu1x+f0cx+HhgLyqvk/6YEEN4BDcWoosYGSVZM13L/HVtTO2
	 WuFpeqA6HzBWGaCcJ6MayuVP1LJVy06fOK/QVM1WLMkvDzbF/uVvqp8CLIJeIFv6u2px4
	 Tt/N1FXhxRKIqiGfTXZ5sfG73aT5YH8yJNtc4qHkbt7P/0paZc/aV7w2UsvAMNlhZ0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=RUDbwuNFFptN5Iisggg/iMkv2NGaPMLxQTH6jB0jIibZd/Znga7z2uLPjdPIfhDLLLFK
	 cV+Sbul6kdm5f9T3ll2SDxx6rk9MiDxdQaXqSlHM0YimPEXymPek43s50A2C/Ojd/GkTW
	 TI4Fr7Q016/Rs1a0IkdDwcxH3wb3Xl+0hR+z41qrKnNwWmVucdG5m8lsaIbqjNeT2jMyl
	 2SH+/Iiucckv0IHtl9maE63VvP9f/4LYYuSWLY6m0ULman+O/eJkutGGJLWbLHDdSTJ1i
	 kJxZFU9kpa7wd2Cj3Y7znRbRgKr1d7/1kMG2/ahKXPBksXkj0zIl0XjhalPl3qDaQsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36ADC1F00A1E;
	Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317424;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jEVcb5XZnXEb9Ts7fXyrYjvrrMXHwflrfkLjpOHRs0U5F2uqSz/ggcN8kaIvFhUkA
	 jtHiIw8JYPCzpZAujILdx/QQSu+giTqS5FvD9CerARDe0TxtyDcIB/uyqowggbIK9U
	 D3Wk3A9GkOsdgMg25W+YwCgUv66DbeNnbUya2fCuR54UYS+Jfzm9O/f91yYKnxdwrl
	 Ph8pbS2Nrw8E5YkLOvy6tmrcr1wsOSodVVT+l2qHeaaKsllmLKo+Lc1MiURNrL3Zgn
	 1Xuea5BbNFFZZ6sM18lv2soXdYAegYEVRqfNAI3Y3a3g4irkfGmEXUsYhLzYvXWBbY
	 gDb+//IZ4wFWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E9CC4FA6B;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:44 +0800
Subject: [PATCH v8 13/19] mm/khugepaged: convert to LRU refs based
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
Message-Id: <20261204-mglru-fg-v8-13-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1413;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=cQAcnNasFU01mvUvCF9GvuMPL667mUAjek+BDTy8wbQ=;
 b=KW5fcrZMsjEH+zG5qByDnd6B97KlQRhP9Gg050g4Sk2RYJjDBl2BfLPlhSPI2r6oyngNa39+N
 hdxQd3HjDM8BScomuRQP/NUnTkTLGaSrGl0OrTm2rflG8CpCM6zxqW+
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


