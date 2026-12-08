Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761491;
	b=ZQjZpf+eEdpGdIX70aBClvtxW3kBh5+guHsJWvb+3QccGW/ncda1t12NDafhq5je4ItE
	 c0OLdICL9bd9w242y5MKW2EbwgOwsnhCvRHxl5Sjai2SQCabAaMNINKYaV5qQkEeWxGnq
	 CJEZQtXmpmOzyRvL9LI2FAtYezbCkTQ9WStcTpyW+eW8OKEDDpxnxooGYEsjth0pl6/nQ
	 rO6CnXFnXdXC/h1Ywr/GG8E52OVYVUoYYwVcKz89YrEsDCqNVAJ1RjwYcHskHJgWYTRfL
	 ChhQTa5puB8Gr/3w4GCqMThlVWUJFLvg2TFt9irrLzPUwFkJa/JdL9PDZGYyCesVjFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761491;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=q9B4twJyW0r5euL30/3B6yoVVM6DP6ch8wKIlISmyxf14QS2b3FbATVzC1I6vsdPkpGS
	 /W/uL85S9tfdDcnnyA0isrjuVRiKd0p8twYIciCMBYPsPo5PX6l+rCxL0MnFmzD2Wk1lF
	 QrUFUHoDinHzhSLmFIazSqAPa03YWB4F155vEpe7tOK7UTATof0ZyauUUNzHHTRXVdYdz
	 tdjN2Hcc5kiv8nJLhh4nSYktpg+aPT+82j2sTs+6IjB8VKXE7qqSOT4/T6c4tnly9uHzk
	 ZEy6FTXx6BGEN9OigTG/vQlkmcacLg4+qZe7hmuYGjWXhoq58RLwblNdeI278u4eslA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTFkYUHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9846606A691;
	Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTFkYUHh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761491;
	b=FgFURPp7MeCrG1zOdcqSUdV+/qqRS3ZMLlYLeGUEaHKTZR4QTFCS0CIAJR35q1eaJq0i
	 6at0lx2AushnLTs7S/zRtjIOiVI7+Tv2/Fpnt151tqNZWgDkyEYelUV+7SePp/tsCzWJc
	 YyTvZsssHv6sI8JcQsN0v/JBFKrkHhPTmJLsmjTR8kXZz586NGeef8kV3IP2b1oLHEJte
	 YUuzLG3LSodCm+cOdaKQswgOpLik10eVZ/5I+suW6Rpxc/vYssYqYivos2DtuVQB8Q3m3
	 a0hNtbaI+awVOwq8l4sjzpy3N7B3ixM/Izp4Q7DKxCafkmypq2q8sY8+kSoGvvMWAFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761491;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=Z4MTJ1CmXYP2Z/M+uOt5ZEfQwNJP2E04EsasGvekxc3GNktEFtKyq7dO4Zy0nR7R6cvF
	 /wst/8zzjF1QtfRMI4mZL5xCL+iLviclCU7kE0WiuwmJ0CXzoafE+z2+A9n8Yd76h325G
	 WKuctYPCtEhVMMiNkqXinVkFMxZCKf02a/TpJsfptWpb6PCiQbeSpBZOlL5+S2c7IMCoX
	 IeOSbVJniQHgILKJtecitQGcIcs/1G/eXMqM5dWJm5NaRMBgWuGgUqqF/Bc/FNE+ZrO6g
	 mAN3HROBD30IM6rtd6g2FYpvjUWntUGkWkztW9ITVD0CC4uaeoB4sDQ4JznXoyirxQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 272BA1F00A2D;
	Tue,  8 Dec 2026 20:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761491;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XTFkYUHhL4iVAuzsMaBW/8DUtjcHdBUhmPXL2ByvC2fXLl89bpZGchB5XNO/Um03W
	 RgKOCtjVOmZICmLzD1rPnKaMlgguXx/1XA2pV1CaEN6j2e5PRjuF/U9d4mI3YTDJYp
	 iaAz2QhGSciOTQFEF//y/QthgrrBmLjEKACEC/EgxqCmOulHVqoMO6l+S2h3DaJRTO
	 d4YLabi786SmOeJqT7VeteQ/0vkDCid1rXZn/FI0UZs6HPlAbDrr73D4u7wx8De5mM
	 YMw7DGP5TkuL28HmlLaV/CNnu3cxMdVyRysjljrWCYBb6/OKgBVooyHFTZ6z+eDmbH
	 2tt+z5rTlvlkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E92951577;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:42 +0800
Subject: [PATCH v9 12/19] mm/damon: convert to LRU refs based operations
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
Message-Id: <20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=JCVKYHgYCgfJ0ZBrHWk1aUWpcVlYTfDqdfVNPXPgeik=;
 b=0ZNXxWCN9qtbMg9V1lELZFHPO3/U5sxOokKclPimYfcbpMZ4iDMjtm+JvQ+SrQyKKDNiL1H2X
 WVpg3bduVbuDP5wSOiojU1GkQSazcowOiyhS1n6Vpw3fACt17TsDHxk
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
index 550170c21d43..d392c83fb5ac 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -293,8 +293,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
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


