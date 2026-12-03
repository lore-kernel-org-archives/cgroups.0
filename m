Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317418;
	b=KrX6a00aZrYOdDf9O/+VkJgZu1IaCis0OwthodSHc4AjHVtVpx2Qwitho6W3tYjLx+SA
	 eQUqO4gCi63E5ZkrHOWNvCreO3JuzSZNroYTxp5uK0xB2dzj/nDXCHyOVKYpxC3Yz55Sn
	 j5+2Nycm9RyiDSvNUCpgNcZ3O1XQOpRx9Auf3+oa8AMZY1VpYfWjZ6ZdUPiVWZr3wVDKy
	 P7fX21gNnAfdbZorjHQDRgoJjjculoQOGKzHxeO1ftnOLRi0jwouqlPUoC2d9IkTTDcYx
	 ziOtlIw/GXS2WegIC2XjbTU0HLui9oYRKNIMVw1Yt4g1R8BiLqygFDszFMNBagF2WDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=wEl0DRW/atQ9eYZYNt+7x2IGcpvlzBb+KbuWLg/uSBCm4mqCob3CA3SkHmKKy/nMoUZJ
	 2265KyWC3M/qWh1iVGVg+bYt0h/LpXxzXsqKeu9FtiAIjsmvSBSQaP2SX7ilmo911Y/M3
	 +JeUnjK8k45/gYV14yZrgkvr8trLCn9AreeYILSDTpaBg6dnqqM/2z9IchKfCDHAuJMeV
	 0/IECuirTyEJasyn6vLOq5JIIioxDKSidwgzpd08jRuUdbJ3n3+vvTtHAo4y8xdwbH8z2
	 OKCi1uQelmGl8WYLW321q99TdRV/tVFuegYdMQSthf9J+Ki7qdWVLOQaaZvHe7XR+0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OpbvLoB/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CE7606A33D;
	Thu,  3 Dec 2026 17:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpbvLoB/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317418;
	b=ePMuYQ37v5QB7p9iKEP6vo1R3q0gEpbkUDKqc1ZCjv13yEAlkznFSykineiPgNH+X8Ft
	 J+o2FCQomc4hNtlqpnfGl7ZDddY3wDQ4IAO4PbUCtgsRl+tqblYYeXVENXGTnDkjCloFA
	 1mp/noeBnVS5iY0MdlT4bKyWJL2buwut8IrMF16y8Uf1FE7bJk7nF32GyzfdtDAHdsckp
	 sfeE6GQFJhvY3Ob2aXWbfduUemG+eJ1CcsOji2rdao7m1Ya+9wvGpzMso4a2GpIEV535T
	 YwIP+M3vNrp7oD/Fej78S5lm7INJNyf+14/axA5f6sluG5fSXeDFcZ/z5NcrURTWZhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317418;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=VGiiny71b+e05ELOfNu/zuGlPOzUEGl/+Bh2Wxqslnwgi+j3cl2IsrX8+ww9qC11Ql8H
	 tr4SdjvZD/v+3aWrNMhZZoJ8T/5ny+vEzFP4kW/5V2BxtAjWBp5wDqTtsQK8S4QONPIbO
	 aH1bRZTjQszFPA+rtvCQusGIndvFFbeah/I+9wgUck9pNh1Ei+h98Du67UuuDqjkD0TMl
	 mdxlJNOhPPPk+F0Z8PRXlR0PAaGpj5bYZImNVY2FTLpP4RveyYBOas3gFm4xDyP4+AXkc
	 UNDrFPO7p2VCtgJdESSU4Wy8RFmA1V8NtXgIZNDxnSwhW57wVJj3VUTFqAJ75KhuZhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7DFA41F0093B;
	Thu,  3 Dec 2026 17:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317418;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OpbvLoB//77F4sjBofvmTgEfwwCbX9HzTRM81haoAL5V5QasI0FZhXyAUo6qZpJza
	 dQm5unB7NzjDWF1tVbARpE/nOykpVuxnJTU5McJwMcA4QUX1i42b5tqAQYo745/dSQ
	 9s4RRUaMUbIFCGBTUeDyCttwwuiBj0Xv3PRbCOy3OEMZa0qx39UJfkJOFHu+f1OhM0
	 JMlgbE1S5uCrRkw7IFumiVkR327D4zKsyyqNyaaGgzvy+PgaWO5BI6jvcvwxbcHVg4
	 0p/xIONdii6CbclauXSy2vELEzdBjLudr0sxTpD7eeriLEZHOvUi9McquzdZOP8fbk
	 ZrhxXcwW9JS4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C026C4FA77;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:47 +0800
Subject: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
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
Message-Id: <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=2344;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=i/gmt9EcEqxHEK7ewYzdubOFG1TOjrAvbiPZYuGGc+E=;
 b=9OBJEMugtHoakiOmwZ+k7bT7wsJ1LtTrA9mj57XCFs9mD/XwJKSUbnQDvX2vZCG61L8L3auBd
 47YHYyo+9/DARi5O8XKSLOwbW7WW7tMbHFwZJ+iHhaWNkWc9drF58D2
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
index 415df65c14bd..e9f9b924e08b 100644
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


