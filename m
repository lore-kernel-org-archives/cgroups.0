Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317431;
	b=dqF4HCgS/aZ/QFXWmM75W0y6JIZofzbYRqDvTqh6lJemmvHVv08dgSro1TPAUZvS23Gb
	 +ObA7O66ZIRofM+6rpQssqokcwmDVo9dAlWbK441ezNcFbxC2JAAFySjUbz/jmAzYAiWC
	 MA1GuDNqztayqq9KrBmLHPbNOBxzaDQ0fczhJ0IRc1Qd58Kalxg1ZODeUshqowLnCmG13
	 iKUFfSsSi4KfRrYO2ERVoNZf+jfKkgEpehmCQBr7D4oKJ/ndzb1OgdAdtWGm0OYpqUEap
	 wqnNsPig/AMHkJMh+FPjc1w4XYX6E936jr+hKipjnOejd8AWBp6ocbYGHKpHTrDLHQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317431;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	b=2yd/XkVSXTc24zWPlBoY3YRQY4niKsBoiYikylXTDdt1M32KPFLwfdEpbVKevz7f7Xxb
	 MPtHzUdGf91aa3wtYh2Rh2iLkD8AGdX9DHUh/Xn8wizQBR5W7R6QtoMx00+zHlArG7W4p
	 sHyZOL/pdGA86KS55SVTmax6aBR4/Lhq6WR5RQeIKm41G4qnczE0M/gc0bZaTovFIYZDF
	 KfPMVbnHKRy1h6cRg8DvbMYEj5zDrgz4DI4VO7YINDUFFl+GaToRGaJvlV7AK/Vz4bCYs
	 SxBB6BP1+JuLHPGxrNRXzGHgkSCqEgQin02aSaLmqM0/gX2Eg0bbrdHQT2Ug9zuxXnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lOLN/IC3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E38D606A686;
	Thu,  3 Dec 2026 17:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOLN/IC3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317430;
	b=QjXPYqwpq6WJ+SMpfbXAdfhBc5pEj3UfspYOLya4drCvprKBtKsP1KSTQg4f/vabnitO
	 7HIrO3rmY51SG671oPNh1Uu17sGltm+P/tgl0uA8nQeT9Uo9fWA0BjyVzh3atS3ydgk8W
	 oBrTfZT29qxP8qp692u091Q/vadjOxqLj+GIeC46MYY4Yt/fsLZBfRNfM39PuIRDX0mT4
	 9HThmYwzfS3XglN5em0+/OrRLmiATFMuEU+jnLT6OzKdRt+YT56Z4007YxBcJ/rOWyXYB
	 C+9fFCIgVKIM2NiqFzWF7Ehr9w9/jUmzmJukJ91OYYlxewUXgxKMBuS2uRch97ZR5ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317430;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	b=I8qQt5vJxI1DrIuMpRlwqGbhqKWV3viJ6/Q0sOIEgih26oeWcvqCqtuyYvLsRI3Eqb86
	 fwDnjylgERk5lZ5Q+27XmyfLA0i+W47bHeMVM7X8g7qA+Wv+vFBIvmpteNlNkiHXcl8BX
	 WVYaMYZxEZ13trHyEsS+FNra2CWxdnt5V88njxN4th5RSFJA0xLVY/XxtqNLX+oM1YLPq
	 bd5/mBQK9YqH9NOQWWEqwjK1Ru1N0L3Qc4asuAZ2ola8WwnMVGj3pNb8E23ho+2zFEMVt
	 VOPjniXkIR6/TcAtBSTL4piGB3D1hfMhT+hVl4a7ZKt4ZsW8lTpFusBIWDmpb3SlXnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 21BF01F00893;
	Thu,  3 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317430;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lOLN/IC3Io83fZgIIjS49W15zdKjEda+goMFw1nO7WodWFh0tRSFJ5RPt4tD4PJrU
	 h4Xz4sCKQMe+yYOrUpDN/clwgfmuDBmngb/wRZ80Jr9ohszX284sxZ7qgGJq1YBBs4
	 6WmGdGM/7npu+krqdgO17xnt/aKiCYACBTdZDYgyI07YpX+KUeA5mvtjDU2uAOFfOM
	 BrEOMM7QIf1CSrZtt0OKPoMTbWDj+raWQs/Q06d2Tvj1Zbb6oWKIoa19DYJE+UxIVz
	 ZxhJpqxJutC73/hrDyLLUC4hqHtsxYqavCcyimQE6PvYIoqRCILWi9fMFHD9QxJQwL
	 qVbzQEfxvZN3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 942534FA73;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:46 +0800
Subject: [PATCH v8 15/19] mm: factor out folio_mark_accessed_vma()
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
Message-Id: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=2672;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=Dk6IwJTgw4jZHeNJh1d5I2ZEUvXpKD4gvUU+B+ZplcE=;
 b=SCWVClF4CphlBefXny52T/IDzNgjVS8weYUb+pQxckvQCfG1oMeq+sF9iWYFn2+Hgb2BcOq2i
 4849tSoX6PoCJedNkPeqEh6eHcVGK5hxTYSw0fa1FhlLtW7lys+FEyD
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://lore.kernel.org/linux-mm/awXABa3dYhEN0YEt@KASONG-MC4/ [1]
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++++++++++
 mm/huge_memory.c          |  5 ++---
 mm/memory.c               |  4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 799082111e8a..11fb6001d795 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -792,6 +792,18 @@ static inline bool vma_has_recency(const struct vm_area_struct *vma)
 
 	return true;
 }
+
+/*
+ * Mark a folio accessed if the VMA has recency: accesses to a VM_SEQ_READ,
+ * VM_RAND_READ or FMODE_NOREUSE mapping do not predict reuse, so bumping
+ * the folio's LRU refs for them may even hurt the performance.
+ */
+static inline void folio_mark_accessed_vma(struct folio *folio,
+					   const struct vm_area_struct *vma)
+{
+	if (likely(vma_has_recency(vma)))
+		folio_mark_accessed(folio);
+}
 #endif
 
 /**
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 129e37e2db3e..415df65c14bd 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2525,9 +2525,8 @@ static void zap_huge_pmd_folio(struct mmu_gather *tlb, struct vm_area_struct *vm
 			    mapping_can_writeback(vma->vm_file->f_mapping))
 				delay_rmap = tlb_can_delay_rmap();
 		}
-		if (is_present && pmd_young(pmdval) &&
-		    likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (is_present && pmd_young(pmdval))
+			folio_mark_accessed_vma(folio, vma);
 	}
 
 	if (!is_present && !is_device_private)
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..94b0b1921f54 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1762,8 +1762,8 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 				*force_flush = true;
 			}
 		}
-		if (pte_young(ptent) && likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (pte_young(ptent))
+			folio_mark_accessed_vma(folio, vma);
 		rss[mm_counter(folio)] -= nr;
 	} else {
 		/* We don't need up-to-date accessed/dirty bits. */

-- 
2.56.1


