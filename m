Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761493;
	b=otf703oo/GooxKrrWWc5GmnmB9O4soPHmFMevDcTtvEjT8ConlWPVmYIHDE4yXjMqM0J
	 oDJhOP1FuhFuPMa4VDqVKNLpun2nLoH45WRhKr98rxTPJt2ZcioeJGElh/Npixl0TCPE6
	 ZXD1puGXW0do2o9qhJLCaf6ulZd+Gkc/87HJwjbu/v1BSSzu0Lt0RucMsayTmzschx4ad
	 2L6zRbv2HN3ZaTgbpCGkQ96d8KijmVDKhr0Ly0qNDsVTDh9pJxH6RKjFHNWWX9JxR/kYq
	 mnsw2NlIcPT0IMZWsdAm8S/Oabh0qq7IQvDWodX6fu+Ft7wSAx81uvFzLS4++eXW4Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	b=rOTL/awPhoDIOIn/LQL48Cbbz+MEfBBGvCmosGxVH1GUeQibD2CsVpOAHUWA20CoQCGb
	 tRZ2XdHcQkSM/NVdcWZG8TDHaBvxWBeM37oJNFT/jZtOxShFR1YWr67eXLkRnqL0/LnKW
	 v3Aj/37FEBFTjezwcqB32Tpsxv25NiANsPUwVpZ+k/GKhP/9fOXNbvVIG8+t5gTc7JpkT
	 UE51w+MySWuD95BtOZSGUUyPu0FjwmPOwRtgbHmRSZixVxGiw8Z38O3+aByYOpjxUVIZC
	 qPIRcDJaJo/Ldqe2rVVh09zeCXDR/O3Yi2IfVJPPGrv/AXPerEjRQDrnRyqa1KlO2Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjFy7ItB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DE3606A687;
	Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjFy7ItB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761493;
	b=Gh3VddINCK3/FAGCX6NhHSl1wvPZhBBv8LVRQ37jERQ0A9DriFig2D9sKOU7tE4eAWMz
	 Cn4RvnBpXYid0p2pQe+4T9wNBLyplYNLJBcvb0EY0foLiy5KMtESlSpw3C6oTSDUTQ6Sd
	 C/4F+WxEmKElMI88J7fsFzBZWqv9M5CPeE13Md2oxDHvg4hpUEuqbNyEFkBoJ7DaJoda0
	 evoVb0Widwv0fw8ldVrIH9Ux/foEZl3TtV2yVJHWUuQ8yaqDwgZBfcbd/3iGytS60HGtZ
	 P4Poeg9zWae6dBrjbTv71wG5Wa49OiGMT7m1c9N8d5qlCZ6tCPjq+PUrPzaJB/OOz/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	b=0ev/bMGRTB06p0UJ3ob4OAfmS07MuJ7FqulYXeKermZmAOO7GSzVcPDcAymGOYSnWxBk
	 xmBkHkeXP3xhs1/2huwlKArkLA1Hrh/kZCC51Hbvms6Lx13g41NhmaO4DcWNUSIvHhLQx
	 NbYx/olHzFcEbH6A3WkkLPtg7W33CjDYa0gF+RKLovmQbeKubJxeqgioQef39bkAdihPH
	 Gh7QO+s+yzM+BF+ruzy51zC/q3v7KuJF+Cg9JrIi48lo6FwBXYzQQyANuTNHLNFvqZ3vv
	 WinRAKJQHV09MovOmIXsn1fRhNWB0WtC4MkZREaeWNG/vO4hS81mluR2K7bgCJy5dKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBE281F00AD7;
	Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761493;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fjFy7ItBiVjJfy75v8kyenzqVLAGVlBqVLtbnU7UUiNRJiooeSt6aFmzwU1RQh9Qp
	 H3JNslbLGt8QMmeTm4LqrZwk9whPfOBVaL7h2Ak/uvWt8eg+W7ALuvPLLNMIAfn2HA
	 Vt7ABeAHRu8yAfYm5VSv/lMrQuSpKOAdpV/UkGKmy36J4J+UKnr+SsQT2pRyrcj6cc
	 RYQSMWeW0L+YXboLu9t871lk9qysRpSYd77Ph9OVOx0JYQ11c8N7xyMv8xOY4gdPyz
	 er/Sqzw1dBa/2IXkOaIE0lRRXa2byDBw4IVZsVJo+c33fbUgO4U4C2YjYNSNhsMl37
	 ilCXCoAWEFhSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05C0651582;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:45 +0800
Subject: [PATCH v9 15/19] mm: factor out folio_mark_accessed_vma()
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
Message-Id: <20261209-mglru-fg-v9-15-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2672;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=PUrjVo1htCMLxdIAz2Y0t1IO9U9QoX2Is4xdeFrrmWM=;
 b=GjuKEB79XbLKmHQWZFARNEai7NuJtbFGkS502cydf5o7dxcS1Jlvj3Xx23BAvL35vq5VKrtLW
 zcvA36nAn0tDGqyshNFv+qSUsmpmykJJB9H02iugdXsB2GqaEdH09YP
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
index f63999662f77..2d1c5b7df21c 100644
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
index 0a2aa6c69abb..3ecd9cf4b666 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2526,9 +2526,8 @@ static void zap_huge_pmd_folio(struct mmu_gather *tlb, struct vm_area_struct *vm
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


