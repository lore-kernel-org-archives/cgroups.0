Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761493;
	b=ei0rQLBxArQWw5D/25BK4+HVaw80wYiHcVhWVOs8X9eFENfN9H5bsY9Z0kC8HWEcnSjV
	 O5kg1cD5tZx7ce0P+j53uj4eT0p3AtKqpXj3/FkPre/78xSNThwCmkmPfFlfGpUZX/MH1
	 PzNftKpZwBBTs4h434+yCCPkA0OKCvalvJV8PHNx+uUaKsvZ2rLaIj1AYMvtMSBr/Rura
	 048lDFUw3R3WLh+Ne6qYslpzKUd135Ie3RFZAnY/oDFuYSe7VNe0F5OXf1WFhClMf9UvB
	 HnSfUGIC3ecBqYxmmzv5LMLxwpc/LH7CGtjaWpaCci4ZZun8XpRIDocHzLYq/R0QrMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	b=Jdk4+8P1xkDwDU8mG7jW0gTJOXhqZcCttbiGwxrPbIvBICXkt4iSLdOwI+mgi7uhiRew
	 BOJUpuJqsXI8cL1RBI8TraG7eIyCAvHJA7j5t1Tk8WuQH3JhIVczW9aYAXNIDuy0ATpow
	 UTYYEjqQUKdWm0JhjQRlqV4OHLJwXfoJU1tghkXIKfLyCo+sR8iYB7QKT7R1+/kGGn1fm
	 AoOK3mkWtSOAvzvqopqsQZQ+4bo9QKq2dm9Zq9XsUWIP5wwgrp+Q/ig0lUFdDlHoSe3Us
	 Ybj8CZuNVwJdvjbETahZzsq3jxgrf5iRIxkEBq0CNBSe/1TUIIY/IwDYrIj8l7q0T+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxvBanbU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4688C606A33F;
	Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxvBanbU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761492;
	b=BQSbCsb8Sv4Z8htW/pMgI2qqUTJ8+KyLeDeeIJci0i++GL3YYtsTmqI6KDJnvnUXP0au
	 fniocNv1dSYMfgaO1Kc7jtQALzuLDzuijL0z049rYQqxzqiSCWmzHXEng/1ABWEsDlHU3
	 yKDUHB6rYM8wvemX1qG1vIFx+BR//k8rhaEYClsTUUP/qHD1374z19ck3MlaGuvK0fIgs
	 qroHH7aQMps3o3UdplHP1zK5Fznc/NkCu3JFKpymODwvH+dHhG10AbM8CdK3yfu4AoReV
	 rmiz0eKBgqGnmhxp41OkdduSiFoeAr11w2aAfVAnUXCLL3xO35l2UpOgAIxHzfAo5mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	b=3X6t3ZM17TjBioyApRccIKAlCyEdX3Ccts2Qm5/sA0xOu9JG5NhE62SSCuffaS0oEAfp
	 O99+vyNOrm7HnUyVexPC5S3cDEVLQfDLKBaJGl1MfmEYR1MJ1CHOzDix5GIgP5I42b0C/
	 JMt3dFBEIkgx7LvpnHcAuMwQKev3RsZgCwtp4rFpOdHZn52clC8XOMiL2f+gtaaonnNoP
	 BqFsPHF0DZYM1oUL4ojLCpbhK5H3UAelG+gLAkdo7Q7mpn2xNBy96uJ5uqM6h7BwOz0U/
	 0kMn7hUNuCaRhK0Y573jpq/yz8Yo1qo1knISxxqqHj9w57cD3e3lXPXmUzuEhF0PbOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1646C1F00A1B;
	Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761492;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZxvBanbUSKeIqPzJNV7qiFqLsuCi8UWLezPJ/PJ/L7VaUt81MXftkNPmFAIDZDURP
	 Pg2bu4qwdPUuvVXEPJ/eC88GglTtCFcKSMBc3m9S/eJcpoLl1nGxRQm8z7rYywibK7
	 NPPqZ+egdwsmQvZ2icGG2J4js8rMuDwhnKELk1pEWPjRWN5cD89pmU0tQyX6/1c93R
	 iZnkrJY8S00tcrrfXrFtwDkHr+xSeLN1xMPldcYL7/JLCFYnH3ZR1a6TGdLJzLz8Hx
	 7J5r31nxhi7LwkEeH2ymHTIINkYwsGWolQhbwqpK1X9Yz81CwBLH1FlrRQ9qc6KmVb
	 XvqbGin5P047Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32ED751586;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:46 +0800
Subject: [PATCH v9 16/19] mm/huge_memory: mark folio as accessed more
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
Message-Id: <20261209-mglru-fg-v9-16-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2344;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=O3VTrEJseifLWLTvL10VQeMlG5mRRK+CZD6rKh20cHs=;
 b=nEUEv0YzUJKyhzS567hziGlfuTE1K88sEtkb2Yt5sm9Zi7SFAJRTznSxIy5HAzDBMpb4S1Ut0
 nTX9KtovU1jChCrMVSPZNSczruTFFo3pSyZ0x39r1zEmSZk/gZz4Erf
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

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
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
index 3ecd9cf4b666..975e04121ea2 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3109,8 +3109,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3232,8 +3232,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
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


