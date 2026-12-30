Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659933;
	b=VEl4jPOKIKoVNSrKZwAgn7H69c/cDwlEAMKIWCdpNLg++Aa9pDJGIy/z2J+8yA56hdm1
	 aihXUCGhcatygakiSUn6R7i7aVCUikKC/T4Jwo2Z4NHcW8umvInx6NJUaoeRdAvqq3IEP
	 gJ+t72HYTcn8uEp4hV5lAJMqmyQZyUPMDosab922pldDuwX12kYH6nY7LuHcfnYnbIhRS
	 oYWt9qR88JDavi+DZMtI8DwAc0+XWI4mFyDJX5MYcAo3wrC9qa5It0AWuAKVGj9KEA+rZ
	 nUu4JLKwGRwRhMfdnTVUpYYBG3IEg4OEDknrvdBpx0vYCiSmAI4hSjz2iW9fj5HYUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659933;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=jvsHI0lhIzkP1PUUbRt6wTuxccEd94mUl06Kh3SbuRs=;
	b=kG0rVI4dVR7Pyn4PMBAc8QaD26QTUWDIaCjp9HKcrQ71OweCK/x6m4Qz61w6Xy1y4Ivt
	 tJFPvAT+S8l3O7Y98gNgCE2xa24dFuI07HWhHLi1DAlfIdMA352/kvMdlIGqznCpK4UiZ
	 0Oe9dkrSiFbTSFNK005y+TVp2iGeCzdUgg2Q8d76bitVQ9XHjFdZIiX7PfCTCNUbiXOWT
	 ORskJUifq44up5dLski7kYyNrLiNyzNEfaFSbJWsOaPmEoa2h8lqIXY1qGWbFoUkK07wV
	 0CJLHyeHLxCF6YD7/QZVtJlxi+fghAFx+Ula+8MBXuSQgax+4eeRItw2uuHq4r7OWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVKBvk84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB3E606A31F;
	Wed, 30 Dec 2026 19:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVKBvk84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF4F1F000DA;
	Wed, 30 Dec 2026 19:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659933;
	bh=jvsHI0lhIzkP1PUUbRt6wTuxccEd94mUl06Kh3SbuRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nVKBvk84WCrCdhNSgkBCBVtY/C0CvpPxlMScDkqIVnh6yBgY/AOCFb0zMlBDaPi4s
	 y2PANf1lO8Qk33Kr6MOvcf1ti5T3br+5W6qsMBUsgn8jQVfaH3ztgHhLt5b0vZVEAT
	 jIP8Zt7nVg2RyuhZfw0YlL8Oeq08WbToCDi3ueHDL1b3QXuclBoEVVKqalmn97Om9Y
	 MafOFZBZ055ArheQKiW3B/oCTSWbZgwj4sFWgNO9h3LxE57shJnIWs+ILxRnAyGeoo
	 rrQjfBQmhpkW9lDjDSQvn7SUo0Pg2Zlrqw/5iQ/p1EsDGjZYTiZRCMtLIF8d1zpqgL
	 uFzl00CW0fFUQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:29 +0200
Subject: [PATCH 15/39] mm/filemap: remove unused replace_page_cache_folio()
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
Message-Id: <20261230-mm-drop-unused-exports-v1-15-2b0dde337b57@kernel.org>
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

replace_page_cache_folio() has had no callers since commit 80beb226de50b
("fuse: don't move pipe buffers into the page cache") removed the last
call.

Remove the function, its export and its declaration.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/pagemap.h |  1 -
 mm/filemap.c            | 50 -------------------------------------------------
 2 files changed, 51 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc8..ce9e56454bbf9 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1293,7 +1293,6 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		pgoff_t index, gfp_t gfp);
 void filemap_remove_folio(struct folio *folio);
 void __filemap_remove_folio(struct folio *folio, void *shadow);
-void replace_page_cache_folio(struct folio *old, struct folio *new);
 void delete_from_page_cache_batch(struct address_space *mapping,
 				  struct folio_batch *fbatch);
 bool filemap_release_folio(struct folio *folio, gfp_t gfp);
diff --git a/mm/filemap.c b/mm/filemap.c
index 2606f61b6c330..1145bf20a0267 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -799,56 +799,6 @@ int file_write_and_wait_range(struct file *file, loff_t lstart, loff_t lend)
 }
 EXPORT_SYMBOL(file_write_and_wait_range);
 
-/**
- * replace_page_cache_folio - replace a pagecache folio with a new one
- * @old:	folio to be replaced
- * @new:	folio to replace with
- *
- * This function replaces a folio in the pagecache with a new one.  On
- * success it acquires the pagecache reference for the new folio and
- * drops it for the old folio.  Both the old and new folios must be
- * locked.  This function does not add the new folio to the LRU, the
- * caller must do that.
- *
- * The remove + add is atomic.  This function cannot fail.
- */
-void replace_page_cache_folio(struct folio *old, struct folio *new)
-{
-	struct address_space *mapping = old->mapping;
-	void (*free_folio)(struct folio *) = mapping->a_ops->free_folio;
-	pgoff_t offset = old->index;
-	XA_STATE(xas, &mapping->i_pages, offset);
-
-	VM_BUG_ON_FOLIO(!folio_test_locked(old), old);
-	VM_BUG_ON_FOLIO(!folio_test_locked(new), new);
-	VM_BUG_ON_FOLIO(new->mapping, new);
-
-	folio_get(new);
-	new->mapping = mapping;
-	new->index = offset;
-
-	mem_cgroup_replace_folio(old, new);
-
-	xas_lock_irq(&xas);
-	xas_store(&xas, new);
-
-	old->mapping = NULL;
-	/* hugetlb pages do not participate in page cache accounting. */
-	if (!folio_test_hugetlb(old))
-		lruvec_stat_sub_folio(old, NR_FILE_PAGES);
-	if (!folio_test_hugetlb(new))
-		lruvec_stat_add_folio(new, NR_FILE_PAGES);
-	if (folio_test_swapbacked(old))
-		lruvec_stat_sub_folio(old, NR_SHMEM);
-	if (folio_test_swapbacked(new))
-		lruvec_stat_add_folio(new, NR_SHMEM);
-	xas_unlock_irq(&xas);
-	if (free_folio)
-		free_folio(old);
-	folio_put(old);
-}
-EXPORT_SYMBOL_GPL(replace_page_cache_folio);
-
 noinline int __filemap_add_folio(struct address_space *mapping,
 		struct folio *folio, pgoff_t index, gfp_t gfp, void **shadowp)
 {

-- 
2.53.0

