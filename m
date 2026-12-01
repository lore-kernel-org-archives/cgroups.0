Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156387;
	b=F96Ml5ZBMZ6Zh67IS3NO7qUiYun0nhUJEqPo5YxoqjrxpOliAkclqEFYlMvQWS6T/2u0
	 NyNUepcZ54b9hFmROaDGWRT0Wc0AnR/WVe2FxiddOIhAs1hm0enLnuPEDn0kBt+2ce9JD
	 o5h8vR2anDldtbrMbqZkPXku6DFAf2Kfw1hoaUs51iwhtsHYvQdfsV6/5yn/QoUkONiZp
	 7FI8A3AAvY+Vu35EaJBn3HhZMLCTMMARoCNpEeYyfbmLd6m6BoASt5gn/j47Rtt47yLwX
	 tvOrjo763bY07VDM5nRo/uPoxZYoGVcwpjkuvY5b+KuXJUvcWL8p+HgSdqLni1u7v0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	b=YXloXq5JasoXAx5o5HVozOj9WQ6GYnlDbTiHagRjU4KJeEKbt0q2Pl69NTuD+uBte9ru
	 KZ2UM7NSuMwE+GhAQeTPQgxh3P3oHWPeuQJjrXGhan9Tymx1VNZ3yVIZCDQvriAOZEyim
	 S+eUR9KJVGhK1mCxWwcJe6sBHoP0jtlmXHRg2zF9JzWiAgKuQms+7hnB7wgOY5HKOaf1J
	 ThGTuIGjfW2cXOU0WqMTEXSXjqg7E4GyqwoDLaZDlDeyx4YcK+kAEBtKCeriWc6wrAEbw
	 gSv7Rfx0Ypbz9DwxUOinZYKtlYRS5siy2k8sV9YmyfiCGGdfUcq1+Ceozl85DQuN/5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzFPzp1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCDA606A33E;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzFPzp1w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156387;
	b=xlWohW+qwgQt0Ry4Ebn3sWO2BYVWmwafMppAViAY3tUF/hYd/GWFAFrg9yf5B8YtrUC4
	 cH48bT0Vm9JBkM6/HbO7NifUM6X12+mNU/bIBpF9nLRT3yxBJmHfb3aJiEQL6wMPC88gS
	 NCs8ZzVqpnpnL79sv0RUoEBLQOo0pav+bJpXONF3xX8RluMjKgc9SDy+ulBtQ8X1dmrOX
	 OXIcbYTx6ULPZYKsAELGVnzmNQI/BS+ra95YVjxQ6l+O5/lAvmQTiBx/NxS3PgS7NLHbJ
	 /RmuR8uFxd8Lgxi0b7eVW+GLJhQ6iEcgE8TxcuFWFGWOezOtTALgyi4ibIpUTIHBOpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	b=awE8mazt8rqytwc/UP4dDjCbino8z0Nbggf33VE656SI7VxFWEsYKA+wxDRrpiC4LaFg
	 igHF62kCB1Ed0AYGtiz1Xn7fTB8nUoScFM1b/Ce0HOorNNAi2HldMUqR+GCAhnR5sxjuj
	 A5NuGxOGd38uuUKLdCVe5+XDWy1ZsU1L+TYJPCq2mDNXuc4cKX8ZZs/HOK+uEza0BP1VT
	 4+2wVBKMHQAplc3xqDp80LpWFPSoSYUaIGOdlCBc+DSs6twgKksePvJj+bJs/cmfEciCB
	 CqQ7GGywjSixmeCoySTDjcZfy6Wi48lvt+zlP7AIPVgj8p24PtZv2di2lcdyXaVKi6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CEAC1F00931;
	Tue,  1 Dec 2026 20:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156387;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gzFPzp1wIpTRNGGM75JefD5NTgFg+33FbZkMgruc9Auj3lzXgRBn1J6ko/NcHu/Yy
	 vT2XmSZYxVGEc53RZE/OzNapesupouSThE5jQFFzVpz7WKiD8qFA0KCSDPbuB1r322
	 sKXpZqhl9mzn36iYZs+kB/BXWj2nv0bWLt5k58MGE7trFYN9BrEUFVm5gzyfGc6sfx
	 gegjUKwB3TAm3nwHSqkm3OFLmtissPjdd+Qx7rqRnVn7c8xTszcy9xz+E3dnmOIU9M
	 z6jkwYQCQDJvO0s1hwYhDlkwWl7o8q9pbF90I/cekyjH3Y+rMPHdhfVRKITedCRvpq
	 TfutyCVqXu2bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EEC24F0C3;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:52 +0800
Subject: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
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
Message-Id: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=1115;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ij+uw66SCwkILtC9f3LGsPHu7vXRtdA4Wh/ijadEuac=;
 b=vZ77+/WY4CwAgMJTrCGMF79RI1ss8kh3MeXv+dJi3R705+qAFcX0FkdIRKiotHmuZvj7XvPeC
 KDT1ca4T8RBC8ajlv9KFmtTdFdm7zRG8oPVpGtavigAH/194izJCuir
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
corrupts the folio's refs count. That flag is now
bit 0 of the count (LRU_REFS_FLAGS).

Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
also clears PG_young.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/damon/paddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b9d83e64a588..4104b8eb76f6 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
+		/* The region is cold, better drop the hotness info. */
+		folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		if (folio_test_unevictable(folio))

-- 
2.56.1


