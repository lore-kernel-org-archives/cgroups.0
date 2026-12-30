Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659843;
	b=fLWWowrmH5ZK+TzwrzSU+ZTUMbnbm93q94SjFA71P3HeqgAW9MSdARYsBPsu6aSNcV+Y
	 WvDbbOVILiA4DHdvOmknc+nn/CIgwY7anO4E+6aeKXNfV/gJffqDKsHllTOu5iGbLyD4U
	 LPtJf6YZa7ONoVaQCXauveT6YE4/plXQKbLUmPWdVAu39Uegn2jmIwCJPize5IXL5Dvmi
	 GidAh6lwuUl6uuXWMCLyHGzOfa/f6NBJBB0wlxa+4fCpwUcVD80usWC5FjjAagvk/Gs29
	 Kjo65LvcQPSh0Fy80mQjXMMyBjMseu86j06CShLxbH1BL7ouaLkJmE/fRr2699tGcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659843;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=N7+uFwZ0tzLLLDCapuPgw2QSG/pyo27gpCbBDE6EG1U=;
	b=iYAtBNRmOTsm4oHSSD7iMn5zF+3qywpVH93e/Eb3ZQrb7K14bat1qqbx3bgLhUhmh33Z
	 E1AfoAcDAA2ZKK5c2yWCkQKOF012C/Nu+Xg1C9+4KVi846b76m1vNd08yj7313unkzJ5y
	 w6JF2D1BBp0jCiACSvtOcsmFGTzo8OTUmU0Q/Y5jWpzAHzCfToiRROL0pM4W9lsEYl9fG
	 MzDTH3DgSJp/XxYQXzW/7hSWuERl/mF+HB35LV1jEti1TN1xxxGg/RbvmSuctjN9wPPRI
	 KDQ6i2tkspgvAod4Yj9eHzBo2TEh8npzZEAAUZFQz4KfAfOTfTcbYFNsbavDmH4xO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STtos5CG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072AD606A31F;
	Wed, 30 Dec 2026 19:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STtos5CG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F18C1F000DB;
	Wed, 30 Dec 2026 19:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659842;
	bh=N7+uFwZ0tzLLLDCapuPgw2QSG/pyo27gpCbBDE6EG1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=STtos5CGCe/A3FR5Olt5Y/gPfcYHVrxuidp5VCpfwc6KGz0IiprqDQJV/91Vf0M5R
	 r6B3BHPjUDb4GddT0l+bS62KbQhNo2HuEuIXWhsg3WtnEntslAtW9ujAcVyQEiJux/
	 VyOwuDnqMqAebj5iEpyGRftoOlYVuco4FwbOoXCiSQUAEhRQ7AUa/2BcZXVzc39gO+
	 7hJ/pkSSIQQAxGpq0t0NQ9ayaPpzPVOTud3NHxST3sG6RUU9YJP08RMrnus9eNDzz3
	 yNKR5s4pkjFuE3c/7RyyZRGYwnqo8+h+mG0gMa5ibWmuNmPTq05fPOHim3uMPz9rkl
	 jYRRISpCG3KBw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:18 +0200
Subject: [PATCH 04/39] mm/page_alloc: make alloc_contig_frozen_range()
 private to mm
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
Message-Id: <20261230-mm-drop-unused-exports-v1-4-2b0dde337b57@kernel.org>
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

Only the page allocator and CMA use alloc_contig_frozen_range().

Move the declaration and its allocation-profiling wrapper to
mm/page_alloc.h under CONFIG_CONTIG_ALLOC.

Add the page_alloc.h include to mm/cma.c.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 5 -----
 mm/cma.c            | 1 +
 mm/page_alloc.h     | 5 +++++
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 4d49bb2603224..0863b502a692e 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -388,11 +388,6 @@ typedef unsigned int __bitwise acr_flags_t;
 #define ACR_FLAGS_CMA ((__force acr_flags_t)BIT(0)) // allocate for CMA
 
 /* The below functions must be run on a range from a single zone. */
-int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
-		acr_flags_t alloc_flags, gfp_t gfp_mask);
-#define alloc_contig_frozen_range(...)	\
-	alloc_hooks(alloc_contig_frozen_range_noprof(__VA_ARGS__))
-
 int alloc_contig_range_noprof(unsigned long start, unsigned long end,
 		acr_flags_t alloc_flags, gfp_t gfp_mask);
 #define alloc_contig_range(...)	\
diff --git a/mm/cma.c b/mm/cma.c
index de35cfc023404..239a888eb0c2a 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -36,6 +36,7 @@
 #include "internal.h"
 #include "cma.h"
 #include "mm_init.h"
+#include "page_alloc.h"
 
 struct cma cma_areas[MAX_CMA_AREAS];
 unsigned int cma_area_count;
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 622385eb341f0..9cbec14c1e5b1 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -263,6 +263,11 @@ void free_frozen_pages(struct page *page, unsigned int order);
 void free_unref_folios(struct folio_batch *fbatch);
 
 #ifdef CONFIG_CONTIG_ALLOC
+int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
+				     acr_flags_t alloc_flags, gfp_t gfp_mask);
+#define alloc_contig_frozen_range(...) \
+	alloc_hooks(alloc_contig_frozen_range_noprof(__VA_ARGS__))
+
 struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 					      gfp_t gfp_mask, int nid,
 					      nodemask_t *nodemask);

-- 
2.53.0

