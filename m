Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317404;
	b=3/s8iVDbbwl863+mCMo1U4xPlWqF95ijvhw8T6ab0s4v/Lbqrz/PMqCxNsN/uzLZaQxx
	 XqeSe5lRS+kisvQtz/nZmjhk/erfxKwRAliWnYvfQhC4VJpoLw8Fwx//34rxfIWqRLAFc
	 gjxw+/V/9/Pmax6V5b8jgDUa/C6+MhcjH4S1w6FEV5jY++l0BikosiCuvvaGSEDQGQQwt
	 iVxaEHLf2rPQ7PfVRSe+72dVGjYWthGkgV8NyR0tCG44zTkdmPbpT0nS1Y70Bx3vUyx7M
	 CbK64/qqf1YlOwe1chOn8GcBuEKxTrM9mxAytqgiC3eaF79M2hw8zkQKpSjTxDNoLyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=xfmR6ML+8CARZktSLF6zc9siLutqDlvrVNA8nRLYVKvjklJIT0TjKnrTJS6Wt0uI0WKT
	 zg2/ZYI0fJ99OoKdlxrNC99R8TMCxcenpF2cOzU5CowYzNmTlDltEBHsosExIktP3rRdL
	 TjPEfrI0/KYQISP/ukQDibOkXJJ74sropwokmTr5dyhZL//LrK/Iad4e4+hRcvj2Q9zI5
	 a+51crl3YITEnyQ2WIHYa8Akf49vzOba2FRK1gqaRS2Xp1X5SsPoDQzjCl6JMQIDJk+wA
	 Dbk5OdpSPneTnKDo8CX6NhEnTGm2w9O5E7E2KecPpoAouxO39+fH6d4TnPlYKAlufwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMNMroxG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E44606A32C;
	Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMNMroxG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317404;
	b=sdpsidQ7bfH2B1WvFZZRXuFHZCEchI4oXkV1nbNR4N4UqRq2wBmsUPbAScKArgUUyvl9
	 PR+qKdQelgyycARGpcUZHuhHgLUcLT9BRaRqvU2eqcqauqcMbCcv2BEI8moycozZw7sTd
	 d3l05Ja0u1aTddwijXLIvr14qQo0tmvNJQyB8enYcGZwWN7WvvYPUiuInBeXRgRGLl6wl
	 b15klJdvAb4fq3mB57h7BmAHrtl9b4CwzUlU5wNY+9Z8a8I9fQubCSRW+8xFObcJuhjb/
	 Xo0AU+ejDGAbn8h6K3thrXDFBf7l40jCZCj9teyOMyPM+dh6IU9KF9KYtdSxh9L9aYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=USXgPG8mPhLMAopxRozrD5rrkqOxvu8EWGvCCy5vJ3gC8ehT7xi1tBRiSn5iu/m+ybMK
	 f44EDlekgTBFOVBf6g8Vydh3IzfE3oOf5nzAyzribsZpy3fXDQBM+CaNARD4SZIkZx4Ge
	 Wzlj+jx22XObwncjeT6+AW0/XLgz1MwHmrVS2YH0sxGOgHtRYtf60NNUF4oN/x8uH8WD0
	 p/8sgfrA44mqDYAzDHxbwSxiDMaZ7M79bTAjrsBcrWx2WqQ7dKjXWft7GXfUgYxJgxyYT
	 bptbs/GX6gM3quPaxmt4J3J+SHjdDmafiCM6xw3/mY8/BEJ9qymq6dyICyjYh7P/EGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77DDA1F000C1;
	Thu,  3 Dec 2026 17:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317403;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PMNMroxGVzo//HJ4T5XND0Ie/26OncaIsU6s48JsKMp33pyQtRDRHu70CQLAY+yAO
	 O7SMus0LiOpDEOT/q1eXlyzt5fKXCqsMQaTP+MEzULqvB1FQHPPayp0XIJUdqfNY6q
	 USQthE7yiLnxPtWrNK2XekTZ+hEKSeuZaU/gKm6iF084366xZ6v39cO27FbVsOIqip
	 6TQTkVeMU3ENkre06WwWSZkPOK0P+efonbVwjK/4xKhbWFldqWmSBAoWk5o40k+Hp0
	 x4aiQ6IE+OK5S7QEQpi2GTc/zdP6DUBg78cTWY9PMpSksZ7KYUJuk6oXRNAdPuzNFt
	 iWwayEJ9WM7Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15DAF4FA67;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:43 +0800
Subject: [PATCH v8 12/19] mm/damon: convert to LRU refs based operations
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
Message-Id: <20261204-mglru-fg-v8-12-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ODJlx3vsP8ey0v9cSX99V9xQMozqErB4W2w9lOG+HiA=;
 b=KAzS6oBD4QzGM5w9meIm0m0odPAqwDY8qfuOevDFfDEa037d+BZN3H2UMqlgSCVmOKF5h5EcE
 WbT3TwQ/RPjAja1xk9Upimf7GUS9GmU3iBxCBSbfBzjTmj2bud+xSSL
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

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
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


