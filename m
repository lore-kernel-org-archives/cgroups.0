Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587243;
	b=gQS8V2GPfuAUU53XkrvjZVxR6d6WQq14ctea1V7ZIUZ39k61/u/5DTIVS87m+386OAJD
	 TjN5P/5uyexoLJkgOZf/SKK6rae5dxS0xP4niIrJN5sjofb8Ko9jyyc0lGWOeXD1IgYqK
	 grQMxH1mK8CVVIZjOnTfuMZenKNKJV0pyJHSqTvIJyW+EqA8YCaNjJ+3nUZZuGYr+3NnR
	 n7TqVMFSN8WNPo4RkzmIGyJlvxegPALnGzXVxQZW094VKdVZdDwXvCIaPvtQ72rHQ/olz
	 k2bnSU+ddYozzjEvRtaVf7EiSXMyID1yb7hC7GLrDDFxwRsCiYRN1EPVai+q73dAx8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	b=tF2ASNGVlgw2Ggs4cUxonHoN6Eky7mOrh7ibYxt/R4xT1ujYZkO1JLRJYQfWYNJl/fvL
	 bVJbEsCHSptVlvFB2z4Yjh7zl9Ki72xY5VZoyF56xk3Je6kriO1uFv+waoj9I82lrrV4w
	 wI3z/1V4zQiFfCAmGByeTZy+k8ir+abQmCgusG9qSQYQn0eYNl+JGmNKD9HxP9kj0uScx
	 tniS4A6RdTFWorWPY7YjwiN/ed3+15ciCCjQrfqm7TlbjaumCpe/1j3GdlF0vsV58Tn9F
	 Wa8/uBYX5+2H0BmjRPLhZLPWukSHQ34hffREn9C2u+hK90+Ax/AKina5VKK+e+oY9Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3TLUBpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B76606A32F;
	Fri, 18 Dec 2026 09:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3TLUBpp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797587242;
	b=uEmZvKqKXSPXWbhn4WIXW+Xjsr5WedsMtZhOAmaXMQ68JNhr92JHoXXfJ7Z6c4LqokCp
	 div0R081CnMugwvip72bNL5NoPByJW4lJChULcZ0MLQgc8SKehLhFrKZtHFC8dE2jH0wc
	 NXvaAzr5l5S4fMJzqCIF1opL+wbahMdjzyf6/AyI6aBFVv1WP9qQRJdvLSwiKn4oGxVTY
	 +SwYLfzDUHUR/+JxmPvKZXCE6wf4q5aNP0f3jHz39YaAX4fO6hIImlrBoHPJgWigFl35o
	 auoS6eLvYmt6O1v/4rhc5vpjrmMMucJVAD+wWNMy5S77kR53DqEjezTWVYl56GCH8ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	b=Q6ESW6hvy70PBGnVdXp0maNcvD0cFRpb0rJ1F+PDoGiBa+Xa7hJ2ghowZL4xT7SZyKLH
	 9Gn0tqOHg6asrxyqsyszwwj0m0e9LYLmAaod+n2rB6Jc+GHeC9/jWhbD3jikdfAY0w0Lo
	 eVNOwVg5MeFHpIHCxSOnnyjUjv6bNGorZNQVJwx8Lsts2n9UD48zH4vp98sNKS7AyJ9O3
	 eNOWA19pOmYFezaDMQdPYKX3+59Vsd8OqeghYSG4JmDVTcrzh6cjUpYbj8X8/djpklQTt
	 isvjgXOZQMnOSZzaHnWiBuEdz+hKPcIyJ3vJI0/zwD0sQmEEKg7eM3xV6tX/g+/ZTOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D064C1F000D9;
	Fri, 18 Dec 2026 09:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587242;
	bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I3TLUBpphzEmgagEcrW2XDYfEwfUn5n5VIrmxBSRuduI6gQ5eL+dRTkn75KWdA6Rt
	 wpzc021wTTUWNmygcvJX3MClQgx3q7QDED56iG9+89Y3dOavbrTo/hIoaNfHKiNzQe
	 LYe1dT6Zjkc0Q+c0zrOhsEgP2Xd1yqY9FzoFh1ms+FJ4KVs4ZYIHcgMZtgYWZlavKO
	 mgcpIwxSoDcrvoocgXetPzUuYkoLSla3bRSAujxlP8v5uJetIE6tUg8nghQBlY2ejk
	 NDxkrKOvofuCl9IewsbSnzsL3UftjD4O5wXQ6OTmBF/ZIWQOYHbwwmGF8tpS5NAAeH
	 Ho/2wCkKZPZtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D8EE551F5;
	Fri, 18 Dec 2026 09:47:21 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 18 Dec 2026 18:47:21 +0900
Subject: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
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
Message-Id: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
X-B4-Tracking: v=1; b=H4sIACgBJWsC/4XN0Q6CIBSA4VdxXEcDTMGueo/WBRwRWSoOktWc7
 x56VavVdm7+s53vzChob3VAx2xGXkcbrBtSHHYZglYORmNbp0aMsJIyIvB1lEaD8W4asew6B1g
 XtSpVAawRgNLd6HVj75t5vqRubbg5/9heRLpuf2mRYoqFpjxNKXgNpyD7MA1mD65HqxfZX4Mlg
 5SyUpI0nBD1aeSvRvXNyJNRCUJFLinlIN6NZVmeZGcM9zwBAAA=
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
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Sashiko <sashiko-bot@kernel.org>, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587240; l=9161;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=r2tnHlhH0xvRmLg0L6uOKv3yAemY589MmMf3ZbVQZZk=;
 b=y9ZNfPHOdIWiAK96hbTJW1tiyhJGk7KS7Tqa7JIyrnzUyJIucj4rIuMEHKUjteMwQ3a6/11DQ
 SPpWkaVe87oChzWfgw63pp4LbnLBkE0PTdrX1BASyhfHJ5KyKm8b8iG
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Reading /proc/kpagecgroup can oops when a large folio is allocated at
the same time. Reading the page_owner debugfs file can oops in the
same way. Both need root.

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer.

A PageTail() recheck after the load misses a page that becomes a tail
and stops being one in between. Instead, decode the loaded value in both
readers with memcg_data_lockless_objcg(). It returns NULL for every
value _nr_pages can take. On 64-bit big endian it also returns NULL for
an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
For example, s390 maps memory at address 0 by default, so with more
than 8 GiB an objcg can sit there. Non-kmem folios charged to that
objcg then read as uncharged, and the hwpoison memcg filter skips them.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Suggested-by: Zi Yan <ziy@nvidia.com>
Suggested-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested on x86_64 with KASAN (mm-new): six threads read
/proc/kpagecgroup at head + 1 of THPs that are faulted in and
unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
of 4. With a test-only udelay(200) before the load, base oopsed
after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
i386, not run on big endian. The allocation race was run only
through /proc/kpagecgroup.

The decode is from Zi's reply. He wrote it with an LLM and tested
it on arm64. A folio reference would miss charged large kmalloc
pages: they are frozen, so folio_try_get() fails on them (David and
Lance on v3).

"mm/huge_memory: set memcg_data before a split page leaves the
folio" and "mm/page_owner: also check PageTail before reading
memcg_data" are still needed so that a split reports the memcg.
This patch updates a comment the first one added.

Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
so a backport to 6.15 through 7.0 needs a different decode. 7.1
through 7.3 also need commit 877c1d0059ca ("mm: memcontrol: make
obj_cgroup_memcg() handle NULL objcg").

Changes in v4:
- Start the _nr_pages range in memcg_data_lockless_objcg() at 2, as
  Lance suggested. This changes the result only on 64-bit big
  endian, where an objcg at a power of two below 2 << 32 no longer
  reads as uncharged. Update the comments and the commit message to
  match.
- Keep Zi's Reviewed-by from v3. The lower bound is the only
  functional change since then.
- Rebase onto mm-new and test again.

Changes in v3:
- Decode memcg_data in the two readers instead of setting bit 0 of
  _nr_pages, as Zi suggested.

Changes in v2:
- Subject and opening paragraph as Andrew suggested; drop Cc: stable.
---
 include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
 include/linux/mm_types.h   | 10 ++++++++++
 mm/huge_memory.c           |  3 ++-
 mm/memcontrol.c            |  4 +++-
 mm/page_owner.c            |  2 +-
 5 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e5850697755..bc7d41c841c 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -15,6 +15,7 @@
 #include <linux/hardirq.h>
 #include <linux/jump_label.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/page_counter.h>
 #include <linux/vmpressure.h>
 #include <linux/eventfd.h>
@@ -24,6 +25,7 @@
 #include <linux/page-flags.h>
 #include <linux/shrinker.h>
 #include <linux/irq_work_types.h>
+#include <asm/byteorder.h>
 
 struct mem_cgroup;
 struct obj_cgroup;
@@ -504,6 +506,49 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
 	return obj_cgroup_memcg(objcg);
 }
 
+/* Where folio->_nr_pages sits in the memcg_data word that it overlays */
+#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
+#define MEMCG_DATA_NR_PAGES_SHIFT	32
+#else
+#define MEMCG_DATA_NR_PAGES_SHIFT	0
+#endif
+
+/**
+ * memcg_data_lockless_objcg - decode memcg_data read without a reference
+ * @memcg_data: page->memcg_data, read with READ_ONCE()
+ *
+ * A PFN walker that holds no reference can take the first tail page of a
+ * large folio for a folio. There memcg_data overlays folio->_nr_pages,
+ * which is 0 or a power of two from 2 to MAX_FOLIO_NR_PAGES, and the rest
+ * of the word is zero. A recheck after the load does not help: the page
+ * can become a tail page and stop being one again in between.
+ *
+ * So decide from the value: return NULL for such a page count. A real
+ * memcg_data is 0, has MEMCG_DATA_OBJEXTS set, or holds an objcg address,
+ * which lies above that range on 32-bit and 64-bit little endian. On
+ * 64-bit big endian the count sits in the upper half, and an objcg at a
+ * power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32 reads as
+ * uncharged.
+ *
+ * The caller must load @memcg_data and use the result inside one RCU
+ * read-side critical section.
+ *
+ * Return: the objcg that @memcg_data points to, or NULL.
+ */
+static inline struct obj_cgroup *
+memcg_data_lockless_objcg(unsigned long memcg_data)
+{
+	if (memcg_data & MEMCG_DATA_OBJEXTS)
+		return NULL;
+
+	if (is_power_of_2(memcg_data) &&
+	    memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&
+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
+		return NULL;
+
+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+}
+
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct obj_cgroup *objcg)
 {
 	struct mem_cgroup *memcg;
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f..b424a02002d 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -463,6 +463,13 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
+			/*
+			 * Overlays memcg_data, which PFN walkers that hold
+			 * no reference may read. memcg_data_lockless_objcg()
+			 * relies on this being 0 or a power of two from 2 to
+			 * MAX_FOLIO_NR_PAGES, and on the rest of that word
+			 * staying zero.
+			 */
 			unsigned int _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
@@ -525,6 +532,9 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) ==			\
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5c5201d5901..3c6ba47b804 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3861,7 +3861,8 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * clear_compound_head() makes new_folio visible as a folio to
 		 * lockless, reference-free PFN walkers. In the first tail page,
 		 * memcg_data overlays folio->_nr_pages. Set it before clearing
-		 * compound_head so readers cannot mistake _nr_pages for an objcg.
+		 * compound_head so readers see the folio's memcg rather
+		 * than no memcg.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339..47f1374716a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -368,6 +368,7 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_folio(const struct folio *fo
 ino_t page_cgroup_ino(const struct page *page)
 {
 	const struct folio *folio;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	unsigned long ino = 0;
 
@@ -379,7 +380,8 @@ ino_t page_cgroup_ino(const struct page *page)
 	 * page_folio(). Pairs with smp_wmb() in __split_folio_to_order().
 	 */
 	smp_rmb();
-	memcg = folio_memcg_check(folio);
+	objcg = memcg_data_lockless_objcg(READ_ONCE(folio->memcg_data));
+	memcg = obj_cgroup_memcg(objcg);
 
 	while (memcg && !css_is_online(&memcg->css))
 		memcg = parent_mem_cgroup(memcg);
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4c040a06f31..f602691be37 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -581,7 +581,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 		goto out_unlock;
 	}
 
-	objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	objcg = memcg_data_lockless_objcg(memcg_data);
 	memcg = obj_cgroup_memcg(objcg);
 	if (!memcg)
 		goto out_unlock;

---
base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


