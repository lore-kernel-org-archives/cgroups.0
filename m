Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692270;
	b=rv9j1O83cg8FPS1uERd2gfWNFUAYZhxuSayMoedv1zYAoOC/+I8+pwVBYuhsqPKyiklu
	 7D+msaqhAR/auFj9MQPTKosH9FdcgU73gvISySDf3m+WGzsTkk6gzSD7QiWQ3nk6tVFt0
	 H4gZtSsiXwcsZxL3AfuTb1kwMgIL1OXhe9mfJAaYPzdmY+CxE8pwZfT0ltpR08Uw4Y9WA
	 YzPyQnN2ts9jkDTkC4bdRICQRTMEX9v4m8eb4M40Den1vu70PjghZcqhGFURzpfLJRFS2
	 TeOCNpa963iVxhcfLVOQcJrc/p0/ck7p/Orf0aVXbT7TkVWXufqxcUbzMLaFDZZI3bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	b=ozkoW1Pw05+Hy87CS2w03x1ZNSU1gwX30KrL4QvrENBbACLjN3QbGDKTEsphKzCR/vwG
	 8b0oMrdEPCRvWwhCwL88MocQZ4V+c/c6mRuKEv/MlHtNgA2bfmeYlQkyBbKULAIourI5k
	 uUS08fmLW3wRygZBajd052aW6zNc0E0zs/Cd1plcJPRY1erSxCAqfChPTMDRiJxYW0g3n
	 zIkQzYkbRGudkUuG2osk/ihlfzx23Az8Fbjw9blenyVe+S1HLb8S+7w4Sl1kNbPUzJmBr
	 y7THRU2OEbEWWXwtAgWNObRbWMKBH/15NPZ0Id463w9tsGh1M7NY8t3bL9wF36WNVbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXbOdaz0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C49606A31D;
	Tue,  8 Dec 2026 01:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXbOdaz0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692270;
	b=l7cLNCLOCdveESFV5eNwYAbqexQHcHsKkdTS4CGO1Eh5vtJI/SNL1KYPk0KBUicrQPY9
	 4RvXQD6iJiLWi9LLsXn4aXirU83zKfNmklfOIfNnIT/1659Iti48zeJrRIE4J8i0ilLtz
	 0qJDZgdaxk9UBUbVp2EIq8zJFc66VUOHxccc3cz2skeWwbQ8MypujbIuv5vV3EjpNtNUK
	 PVd8cbkUyKzoKew+KqeobiXYzGF0G0Se/2rgIcUwUeibJnc96D5rGwrIaiaVdDm36Si6u
	 4hUrE8t2aRAr0kfyXldfVwE6OeSQLlI3x6nAKuaNBpCcoXwIxkIz7Ly+uhs68tPxtAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692270;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	b=d1Qey+/pz7dGUdFER6miPfFJ9o04/uI5zbMFFUDCfKm0cUL+W2U844y72fwLpY1Y6OZh
	 P/JbQ5d56fdq4v5lXIqUWvZngJYSM1mlXdGLoqcXSYmzmcsEtTXyepjqEsO9k1jnMmiFh
	 HYJhtgZq8IPa7qqeNPB5kG/azTpqhhywNRun/Mwpg7uxm+huoZYiKasi3Zl0HZW285ul8
	 YgYuwd9XPm38Y90eX6JOlFvawBHXJVWyuaL1WY9EiDYOTIS7UkS0B6fHMigR0MxHDBe7k
	 Y71YSNaVnrpPs7zNUd6WQ8fQ2i2qe9Btuo2FrcG4hIYLe83ntsR6V9JmLahyWehwPKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E304C1F0092B;
	Tue,  8 Dec 2026 01:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692270;
	bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZXbOdaz0TEBaoSAWIkyxb+hprapua+Jz/wJ9UbsHwi+kX8Xn0gZ+F1I+TcoWrDU4g
	 6A+qJHKEzECQ2VJN8zNUsZZIzWFi8uFb+43FC/gF7bqysV1+nXlHC6ukVw2ZjRZt+D
	 W8efc2QWQnqlZ7mrQXFPjMwM1tcr2L1Ctv8Vqd63tbHpKfAx/STKshgrZdZE2vPwQ2
	 Dq0VK1D0UkeFwOcjCawuMvgRhStFfLK1iPZ7LMNXH/+6U6cp4B4ta9bJ06t/x2cSQD
	 n+jDOMCCbzbqqA9fyj4YNVMrhf4J54wFS6LgheVbOnMQN5Oj+uj+6IzN1B3JTeg/8v
	 JPKtiLIEevJdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F4C250FD5;
	Tue,  8 Dec 2026 01:11:09 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Tue, 08 Dec 2026 10:11:09 +0900
Subject: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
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
Message-Id: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
X-B4-Tracking: v=1; b=H4sIACxZF2sC/x3MQQqAIBBA0avErBNMKKSrRAsbJxsSFaUIpLsnL
 d/i/wqFMlOBuauQ6ebCMTQMfQd4mOBIsG0GJdU0KKnFmYwjdDleSRjvIwoa7TZtI6pdI7QuZdr
 5+Z/L+r4f64biAWMAAAA=
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796692268; l=6152;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=XfPSO/9D/2FqqFJc2ZzYWOZud2Pv3eGadVkuniQymRU=;
 b=HZS/hIMQd7cKeOeRU0EzwusauJHooOXFomKvCzfRAingXrDUhVEqiZjZonrAkN1LxiZt+jeEw
 SPXiElxEJx5AruWMXj77Y4Xta97Co9swVk1/BUlXThE9QBb4FxUBnc5
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer. Reading /proc/kpagecgroup as root then oopses.
print_page_owner_memcg() can oops the same way.

A PageTail() recheck after the load misses a folio that is freed
again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
instead, so the reader gets no memcg. Make _nr_pages an unsigned long
to keep the bit in bit 0 of memcg_data on 64-bit big endian.
page_owner tests the same bit to print "Slab cache page", so also
check PageSlab() there.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested on x86_64 with KASAN (mm-new) in an 8-vCPU QEMU guest: six
threads read /proc/kpagecgroup at head + 1 of PFNs where another
thread keeps faulting THPs in and unmapping them. Base oopsed in 4 of
4 runs of 300 s, this patch in none. With a test-only udelay(200)
before the memcg_data load, base oopsed after 0.23 s and this patch
ran 300 s without one. Not tested on big endian.

The huge_memory.c hunk updates a comment from "mm/huge_memory: set
memcg_data before a split page leaves the folio". With this patch,
that patch and "mm/page_owner: also check PageTail before reading
memcg_data" only make a split report the memcg (by code reading).
---
 include/linux/memcontrol.h |  6 +++++-
 include/linux/mm.h         |  2 +-
 include/linux/mm_types.h   | 14 +++++++++++++-
 mm/huge_memory.c           |  2 +-
 mm/internal.h              |  2 +-
 mm/page_owner.c            |  6 ++++--
 6 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b3..2ac07098ab 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -365,7 +365,11 @@ struct mem_cgroup {
 extern struct mem_cgroup *root_mem_cgroup;
 
 enum page_memcg_data_flags {
-	/* page->memcg_data is a pointer to an slabobj_ext vector */
+	/*
+	 * page->memcg_data is a pointer to an slabobj_ext vector. The first
+	 * tail page of a large folio also has this bit set, in _nr_pages,
+	 * and holds no pointer.
+	 */
 	MEMCG_DATA_OBJEXTS = (1UL << 0),
 	/* page has been accounted as a non-slab kernel page */
 	MEMCG_DATA_KMEM = (1UL << 1),
diff --git a/include/linux/mm.h b/include/linux/mm.h
index abd427c136..7f03468a11 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1913,7 +1913,7 @@ static inline unsigned int folio_large_order(const struct folio *folio)
 #ifdef NR_PAGES_IN_LARGE_FOLIO
 static inline unsigned long folio_large_nr_pages(const struct folio *folio)
 {
-	return folio->_nr_pages;
+	return folio->_nr_pages & ~1UL;
 }
 #else
 static inline unsigned long folio_large_nr_pages(const struct folio *folio)
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce..026f8de2b7 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -462,7 +462,14 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
-			unsigned int _nr_pages;
+			/*
+			 * Overlays memcg_data, which lockless PFN walkers
+			 * read when they see this page as a folio.
+			 * folio_set_order() sets bit 0, MEMCG_DATA_OBJEXTS,
+			 * so they find no objcg pointer. unsigned long keeps
+			 * it in bit 0 of memcg_data on big endian too.
+			 */
+			unsigned long _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
 		};
@@ -524,6 +531,11 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+static_assert(sizeof_field(struct folio, _nr_pages) ==
+	      sizeof_field(struct page, memcg_data));
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) ==			\
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3..2b19b56080 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3860,7 +3860,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * clear_compound_head() makes new_folio visible as a folio to
 		 * lockless, reference-free PFN walkers. In the first tail page,
 		 * memcg_data overlays folio->_nr_pages. Set it before clearing
-		 * compound_head so readers cannot mistake _nr_pages for an objcg.
+		 * compound_head so readers get the folio's memcg, not none.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744..df0a04e920 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -785,7 +785,7 @@ static inline void folio_set_order(struct folio *folio, unsigned int order)
 
 	folio->_flags_1 = (folio->_flags_1 & ~0xffUL) | order;
 #ifdef NR_PAGES_IN_LARGE_FOLIO
-	folio->_nr_pages = 1U << order;
+	folio->_nr_pages = (1UL << order) | 1;
 #endif
 }
 
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4c040a06f3..d249c2fc4c 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -575,9 +575,11 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
 
+	/* MEMCG_DATA_OBJEXTS is also set in a first tail page's _nr_pages */
 	if (memcg_data & MEMCG_DATA_OBJEXTS) {
-		ret += scnprintf(kbuf + ret, count - ret,
-				"Slab cache page\n");
+		if (PageSlab(page))
+			ret += scnprintf(kbuf + ret, count - ret,
+					"Slab cache page\n");
 		goto out_unlock;
 	}
 

---
base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


