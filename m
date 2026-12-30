Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659826;
	b=bfVgVm0geq5GQYeNHNbocVl2yy4B86v3FwpS7WOxZcgu4sMHi9sWVhFGi4isUPvfn6XE
	 hOerWhsBjZ9FeyFKUMfshcsr5PECnG6o88FIWm7ejMxxI4ZNZTyG2MNqm1aWwhHBnXkR0
	 B+sWPQKP7MpSSdEuj9Ue2u3EugeDc4rvSWtSj5nSVcdzluP01KoBAaQHzUeh+jXNHxlZC
	 Xz+TB+oQmqAnHBkKuZD8nu+fho495OKuFAdAVXSJ5jkZ6q8r2/hhJt6OWRduZPF/mab8b
	 bUf60DRiMXvynF4SyDhgr1QVM85PXUuFjP5jZpKcQY9gFz68I8UXDkKbERM5ILZ8z5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659826;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FRXRA2N5uJsyrJsQ1IxaCqMDlb6TuFb2P9dT+EIg9BM=;
	b=u8+MbHQ9AxZqeCrsmeOGFP+vMA/9oGv/fAe/1BT/1ceoj+Al64WazUikGBW9TSSq/GOe
	 /MmyOnSCIkt6qSwTtoEGkHLYJkNrOO7ho4XPiaPgi7JxzjLcqmf0C1AFDNl9aVno3CMWH
	 lCbWTK3A2qbodLo+lU3/8uUp3qYccGL6RwZAhgxPn4MTUUdfTu4LAoxxdvTO9ljsShqwE
	 0aTApMeCtiVjMZei9egfMzia/FiS6xDVf2xvrVcjGYaS0AutxDLhJYY2H18kql+bw9Sgv
	 /tvnH76UH+vcga4yttk4YzKBXiWHs0CNTZKUzpb+h0cjDzpkmas7BpefK8nt6r4tdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCkbnE5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0631606A31F;
	Wed, 30 Dec 2026 19:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCkbnE5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12D61F000DA;
	Wed, 30 Dec 2026 19:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659826;
	bh=FRXRA2N5uJsyrJsQ1IxaCqMDlb6TuFb2P9dT+EIg9BM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hCkbnE5g1CpssB2tfBRqla8FOz6R8S1milGX0FqlOQtsfPK8s/MaH7Non+9U0r1r1
	 s39sZOaYSpWG0S2buPIg0xQ2sNBfXxJM1dkLOr22uEdpKMQ+OjwvUk7Z+orzclVPH/
	 7FDcsmieqQJ5WMtMMwu76PB4ZX8ejdZy/Hw/h94y8vNHLDKf/V679wLg229aTZMQ6B
	 wcNDvu0NEpXURGu+OGFbj4W/IsfjZNpfqCM6lupat2fQzLxCVGE0qFWihYtFAhU4sP
	 QHz0/g94zrkyaEw4njLkWIXhJuvwVRpJ1V5v3bw5rCH5o+En13g/xgegKntjsXuNzs
	 +MyT0Ta88AIcg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:16 +0200
Subject: [PATCH 02/39] mm/page_alloc: make alloc_contig_frozen_pages()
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
Message-Id: <20261230-mm-drop-unused-exports-v1-2-2b0dde337b57@kernel.org>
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

Only the page allocator and hugetlb use alloc_contig_frozen_pages().

Move the declaration and its allocation-profiling wrapper to
mm/page_alloc.h.

Keep the declaration under CONFIG_CONTIG_ALLOC, like the implementation.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 5 -----
 mm/page_alloc.h     | 8 ++++++++
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 63a7654c725fc..4d49bb2603224 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -398,11 +398,6 @@ int alloc_contig_range_noprof(unsigned long start, unsigned long end,
 #define alloc_contig_range(...)	\
 	alloc_hooks(alloc_contig_range_noprof(__VA_ARGS__))
 
-struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
-		gfp_t gfp_mask, int nid, nodemask_t *nodemask);
-#define alloc_contig_frozen_pages(...) \
-	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
-
 struct page *alloc_contig_pages_noprof(unsigned long nr_pages, gfp_t gfp_mask,
 		int nid, nodemask_t *nodemask);
 #define alloc_contig_pages(...)	\
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 5a5a90907ec18..622385eb341f0 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -262,6 +262,14 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order, int nid,
 void free_frozen_pages(struct page *page, unsigned int order);
 void free_unref_folios(struct folio_batch *fbatch);
 
+#ifdef CONFIG_CONTIG_ALLOC
+struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
+					      gfp_t gfp_mask, int nid,
+					      nodemask_t *nodemask);
+#define alloc_contig_frozen_pages(...) \
+	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
+#endif
+
 #ifdef CONFIG_NUMA
 struct page *alloc_frozen_pages_noprof(gfp_t, unsigned int order);
 #else

-- 
2.53.0

