Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659958;
	b=SbK7Of3inGJefn4Ha5QJKrowDmCuc7gysxT3VuFjC/b3nieUpCbXEBwFZMHdk74+i4cL
	 O/NDuKFXWgRWwMRbX99R33nKaVGtYZsPSNgVcYUBVW/LJx0UIQ5+lRi/b394NwKiqWXaE
	 Lnvb6U48djdij0rPYSfvxFaAXywquXIYjQWrJ+XvDzF00+IrcFkae6V51rlFehK+2Bh/C
	 3ZrWHqFLNPK976inGX0CDaVZG+HGd0zBVhLMGP2Wk9LbOMi0TWUFkYthirfmtkyzYWpGC
	 P/trWhUYzoCWK8ImyriPesrqCGPS96+d9SiGpT98l7RseHON6Mkyj7I1tXZ27GqNQFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=MT/eCxrBnELhuqrbarWGAGAZfGDnWN6U4JOl2wM6xVE=;
	b=ZK8oN82oVNAu59lgqJPbGeyCbR/SlvunmCuw5Btb5WgthoCcP40PTQPTNHQnhANepEnp
	 lTiKoUWtMKL/Dw58G7692UbopxPt0t2CITiQM8wEv7mqLx8XLBb+tCqmONKc0BmbtnxTu
	 A518h+ls/ojbEV2LNFj1H2Z6fxW1DPoJik1lIulhuAGu5yQSWs/j1Mo9L5EszyZoh3MrF
	 pVuVjS05uo36tzn0idZ0icWlSNdJXBIDUW+TUNzi4cZBmshaJhdhFvO7bWXhkA4+2EaQ0
	 Isrv8YEnNdDiiR6EbnjuebCqd+PtnecrcWmKG2Lt4mSja6Y29X8BtRHHFMr/cI2vepw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjBlejPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48511606A31F;
	Wed, 30 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjBlejPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627861F000DA;
	Wed, 30 Dec 2026 19:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659958;
	bh=MT/eCxrBnELhuqrbarWGAGAZfGDnWN6U4JOl2wM6xVE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZjBlejPMmJ3tCGo9UwkVGX8CwJVTXiKukYq6RpFgSXI9vREvalOyjeUJITNgI6VrE
	 Imwzz29rQG2oKa3vnNkqRoEiWHtJClt7EzXB/APxuMvkpEbqgKivf15sMzKMc9VrRh
	 URA8m8C+R7ZI8iEoCZSH5DQ3Av4FtG+J8Mo686Zex/G/X3bHUFTEVxIrzZl5dB/APi
	 H5uznangacTiHOSAvVottMOISNiOiRTdLd9O8cBVVXkGJWjh2M/n16RgmaizenVebJ
	 oVBA6KZmakGXepED7ZumgLDjs75oQxQblvFoSa4kH3YwQ/1Xf6pLuhdaoYgzRs5NYr
	 15K6vEuvAvjzw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:32 +0200
Subject: [PATCH 18/39] mm/debug: move dump_vmg() to the VMA headers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-18-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev

Only the VMA merge code calls dump_vmg(), via VM_WARN_ON_VMG().

Declare dump_vmg() with the VMA merge state in mm/vma.h.

Move the warning macro to mm/vma_internal.h, keeping both
CONFIG_DEBUG_VM variants.

The userspace VMA tests already supply their own macro.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mmdebug.h | 12 ------------
 mm/vma.h                |  2 ++
 mm/vma_internal.h       | 14 ++++++++++++++
 3 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
index ab60ffba08f5f..9b47622b8bc11 100644
--- a/include/linux/mmdebug.h
+++ b/include/linux/mmdebug.h
@@ -9,12 +9,10 @@ struct page;
 struct vm_area_struct;
 struct mm_struct;
 struct vma_iterator;
-struct vma_merge_struct;
 
 void dump_page(const struct page *page, const char *reason);
 void dump_vma(const struct vm_area_struct *vma);
 void dump_mm(const struct mm_struct *mm);
-void dump_vmg(const struct vma_merge_struct *vmg, const char *reason);
 void vma_iter_dump_tree(const struct vma_iterator *vmi);
 
 #ifdef CONFIG_DEBUG_VM
@@ -109,15 +107,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 	}								\
 	unlikely(__ret_warn_once);					\
 })
-#define VM_WARN_ON_VMG(cond, vmg)		({			\
-	int __ret_warn = !!(cond);					\
-									\
-	if (unlikely(__ret_warn)) {					\
-		dump_vmg(vmg, "VM_WARN_ON_VMG(" __stringify(cond)")");	\
-		WARN_ON(1);						\
-	}								\
-	unlikely(__ret_warn);						\
-})
 
 #define VM_WARN_ON(cond) (void)WARN_ON(cond)
 #define VM_WARN_ON_ONCE(cond) (void)WARN_ON_ONCE(cond)
@@ -137,7 +126,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 #define VM_WARN_ON_ONCE_FOLIO(cond, folio)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ON_ONCE_MM(cond, mm)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ON_ONCE_VMA(cond, vma)  BUILD_BUG_ON_INVALID(cond)
-#define VM_WARN_ON_VMG(cond, vmg)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ONCE(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #endif /* CONFIG_DEBUG_VM */
diff --git a/mm/vma.h b/mm/vma.h
index 0dacecb7ba27e..f6168ad29490d 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -169,6 +169,8 @@ struct vma_merge_struct {
 
 };
 
+void dump_vmg(const struct vma_merge_struct *vmg, const char *reason);
+
 struct unmap_desc {
 	struct  ma_state *mas;        /* the maple state point to the first vma */
 	struct vm_area_struct *first; /* The first vma */
diff --git a/mm/vma_internal.h b/mm/vma_internal.h
index 4f73f0a4db796..e654babae135f 100644
--- a/mm/vma_internal.h
+++ b/mm/vma_internal.h
@@ -52,4 +52,18 @@
 
 #include "internal.h"
 
+#ifdef CONFIG_DEBUG_VM
+#define VM_WARN_ON_VMG(cond, vmg)		({			\
+	int __ret_warn = !!(cond);					\
+									\
+	if (unlikely(__ret_warn)) {					\
+		dump_vmg(vmg, "VM_WARN_ON_VMG(" __stringify(cond)")");	\
+		WARN_ON(1);						\
+	}								\
+	unlikely(__ret_warn);						\
+})
+#else
+#define VM_WARN_ON_VMG(cond, vmg)  BUILD_BUG_ON_INVALID(cond)
+#endif
+
 #endif	/* __MM_VMA_INTERNAL_H */

-- 
2.53.0

