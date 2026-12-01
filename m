Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156399;
	b=iRa9dHl7VLCHExCGLILOk1RPemYWOQlABSj5r0YCgS530FN7OCNhEz78J1xF3M45El/b
	 gHqNgbyhCNO0e0j4LdZOFWx+Uc92rhSv2Vby8HhwGae2/JIm8no55CliuT9SM464ei8jn
	 6nrhiBcCJdwXQ3YoIuxjV77zbIoDvAdU9xt5zxnufS21QIbmstsdmdjH+rQCvpIULiYcO
	 X73eOhcOH4eWvuGXeMYVGM/HZ1rR07+sbWhCz5ozvNOYbMB4i55VdzM183LMesnmzfW9k
	 rxXP49NlyHOFr/0+r4cZaLnGzimUXjrWVFtZvv4zG5IM2AiMb3Ubi+d5OWEcYDa+Mlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=MhJlyQfSkA9In1UolFVZb/VuHr11qTEoUjNmP+slY+rGb1ACP+yTAPPwQNz6mFl6egde
	 3vidS3/YdEDNGQjrm3XKTu9bfWry3a5EaVLnmZUXk2HcFdwPxwpCHU60bQeEjobPu0eBZ
	 /M6WSDKOBiDy+jCyHdH2IvUbh3f8llhMHkpdLDBaG5V/PWHqAr5rc+ndnlXTH19UsoC/D
	 tvYziL8VrKFdINb1mJmalpCoqT8zjl1qJh83mOvLgIgwsDfTnBhQe2m2mGuuTMyroBUsu
	 sZotR8XfkSArngrmNWVHePKiMM0uMV9GIpKbU2e57iwgpVNX78HzoAWotOT5mJWphJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNwEpqwH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0600460A3801;
	Tue,  1 Dec 2026 20:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNwEpqwH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156398;
	b=1tmr4ZVzV24XtROEMcbTqsU4r9v3G4+aDtuvLtoGvQI/peIxY2DB52dJhn0f15gBXP1n
	 igEpulKktAndqgsDqMZ5yuXuuh7DubRpZz7+w0IOMjOJnb9FMKUXjIh8IycH0z/HNlkPc
	 +jXtgzqb2OhN/4EuQhncQWBJf5lHxm3WXWISf9u0OfAFdW/mbHwBZ5fz55fTyxTM4W8Xi
	 dm4uRxg4FDHR7hZVzTQNK2Tb9mK666chMFhKQl5QGEAfSLPVjLocsr8YQS+L2eKt4Dwgi
	 J6u+ydW9Qd3N4Wd9wnjOTWpGOXQW+X58GW9B/ETEU5L/qVCH5uTD8t9hGNHQzBgrjRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156398;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	b=of2oIJKLME8FNk8BcwYwBx5+Zn+KXHOTmzjiSQzm/trEMjxb12HgcWl/t7G6JDOOz72s
	 Vbw14e2OL6yUZ4jcOF+nUVtNG9I4FkxLv6A3tnrybun8AG28ooWy3JCPSS/pHPnfQZQH/
	 53rQM63pZAPGpZ8L8UbIp4N2A3DYPGs7KYmfodmVI5VJbJwYDB0tCXtql33QWGalGHS0g
	 7pgnsfx67uX3YrZCy+NKyTeWEmAZa7skDO/UoMlqfjXoOu1fzNDgGb+b+NT2gDRiy0JZu
	 gQ+cc75UsuDOvSOwGnHOinSI545Oczsj5QWzwfVkVOkRPVjR+XUVDrrbzbzw56UYXFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9071F00926;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156398;
	bh=1J45cczzBjOu7gP5DjRgN28S7iq+O7rU9mDQ+J+0+uw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aNwEpqwHySfgnCUMB/s2wyClgCJvzGmDdRsmXKNB7nEop260qa59hVCmjFxJoFdlM
	 CApB+84QaSscW9d1RzcTS2Y71RABxp+DKhAWQ0M8erKkQ92E37VyHqM07azonN4YRQ
	 xNAUQPnjzQqH1hkdNpYOL9UfYM6DmRwNGLNC3rZ6+kV/zU8kvNUKA9I3xkyFhxs7MF
	 fzkJ9ZjXRFr6HiL129Qdg2wzDe0fBRwvgzbXsfWRHRnWLQElITgLhThjxnfvJGjVp4
	 z5MpdN1utitvOP8LZ4Ti9y/dscZgcNL9sDJ46r76UJqfqWoHNJ1CTNuKmnNaGQBnZ3
	 652xzXY/Xd7nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF88F4F0D1;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:56 +0800
Subject: [PATCH v7 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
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
Message-Id: <20261202-mglru-fg-v7-16-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2343;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=9CLt9iLw7SH+cKPJ11VJ0FnylHCqZNlcuXuK+ieLD9s=;
 b=mnfBBdix1p2HmhaCwu5ge1zxCJi2SLWvPu+xYDa80j/B73EWdAQW5tQZyXf4WhgeAkv0EdbY+
 ZYmxi8iboyGCZ0fVrpbaDDRmpvtznffw7Nn7LpxVBjl+C8GTsZS1Xjc
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/huge_memory.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 7c535d3bc501..fc4ae1efed17 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);

-- 
2.56.1


