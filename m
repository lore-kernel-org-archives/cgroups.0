Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757939;
	b=VK6axtLSR+0wI8sdP4/55pAjTxWUJbm2q9ac6vKkyCzMDlZud354rf2fbjbSNkGptRYj
	 EAhyUyaS72nhUMNblqRsZh1RyBJow1oUqUCXjop//jFajDD1xSghJNt30DAOGTEWeQF4S
	 NdxIC/1jq5egyDbYa/hfUlv967z2nOYedVm5F3KamBMRaOLs+iqmfmqcvHz2hod+JX7co
	 pVIM/rmKLp0r5657HfDl6Z++HUmAXzNsTTw6KgluCVBRJMBIgxRLAt1j0RMNwlwcXuRsO
	 1sc//dT8aKqJUYENKSuucFlqN4SrbrEySyK8WB9v15c15T7DdzZ48noAC4VK3cbd3fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757939;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdui6zRmAJWO3vaidImFq0u+HZYuFU7/rlDgm1kFZ+U=;
	b=lA1NJuRYALLLBJ8MQ5GnUdEK/erxFLs5EXL9a9H6I3thAVqY5Llkn1zWA6MOzGl6Uy4p
	 suFs3/Fp5KCyXLPHpz4CRcO5Sbprv5HXZjOX8fkUT9L9irorjsjVuIUSILzt1hQWTPEWy
	 7pC4PiWqDr9haN0OmLLu5MbZX3Rf6KIkXatI9E0wkfpxdlK23d4kwij5h2q9ZJEG1szD3
	 4CBNVAxQOzwHBP/puFkSdy3TCsB8WNIkbcXa5R6T2FH298n+/ddpwH+5USoORklrrLy4l
	 iBE6QhXWtovqRMVOYTvlD9N9xj1I3k3Gp26fvtxELlccFYlcFXcRF0gF62a0h/3rJYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQhF9S2s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805CC606A684;
	Tue,  8 Dec 2026 19:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQhF9S2s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757939;
	b=Ei6jxdhDmQYzJF2w0C/94mE0mfSmZxBYye2JAzJTwh9Isd8cs8V8cOCcwLBuhLVWgN4q
	 ZvNPf6vzjPLfzCpXaqkxbhbmJxTIjZNEDGFIfqiEwxDeQZGlp4EMlYsmyh6CMGz18B0lF
	 QoSIYcKLPQhBRlzefB/5pOeranPQygu4Ct4wUUFLPqD3JDWuaPU7tNjrSwrWdX590TJBC
	 4steH4dm1lgGqw3alZZwoRLhrNtDiGLV5RTFmIHhgTNx9qbcx3YKPZlTFh9zFlV+MjuYZ
	 x8C4UCX71qC2rlu6d6hbDyf3mTRW6jyqmTIJS262kLpV0xOdr48FDzwjmU7MtV74fng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757939;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdui6zRmAJWO3vaidImFq0u+HZYuFU7/rlDgm1kFZ+U=;
	b=xF/ZoSWzPa9l6uOLvyTM2F2OlN2ebTXfptbdxRWvC36zXW50nHyefUSLmK86IANFIuUO
	 Q0ZGV9dIC+4+UYDXjbPvJ0AeuCXMSom3kL242dpEM7ZdvZXqLx9gYcxYZUHqDnndFPh04
	 FnEaYymABQgPJfKKhPmosOsCbxbRi7ou9zpY4qxLOQtzPMiUY3+MpVfSdYvriZFUrR8f5
	 jiovv1UZDwholTwvME3bf6jihbISEw7p/MXHM0aVfxsU2W0r4JA/t4fKu+8vWXXucMAml
	 uQpmzoKSzriRdjvJV/NoV4pF+HH+1uCEdUU1mypyM4C6UDtMyN7S3tYzNPFsqKRqvzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 270AB1F00936;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757939;
	bh=fdui6zRmAJWO3vaidImFq0u+HZYuFU7/rlDgm1kFZ+U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BQhF9S2sRoxLitZiaaJHyRxUTH04a+M2vhp3YWZ6uJhvPiLyw9xExAIwQa9kzx1Yf
	 0iPGcekPOj0H2Y4b8SZcIqI5g6wqLjsQrve9CwXjD3F43J64DXpARDfW/xLFVoDaVF
	 DgKpF+HBvaA8jkKNSqur1bIKAMydSF21buIPTCOA+FjQrjL1V8N63Kf0mxvVpqRYyE
	 85KTB2i0oeAVy/a08m7w41MnBaBkmjN1+4nHOGqTxy4oLGtg+sNYuv6XrtdQ9XfPV6
	 bnp2gC4+WGX8FKHq+a4wquXUp8+Gub1VhBsaHM4WjZ7QrgDwPZKh/uxYYhtY13sQw1
	 EN2NwSwNI5SEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8270514F9;
	Tue,  8 Dec 2026 19:25:35 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:18 +0800
Subject: [PATCH RFC 1/9] mm/memcontrol: introduce objcg map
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
Message-Id: <20261209-b4-objcg-map-v1-1-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=25069;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=CCa3+f5wx1GpJYK9dw9Yv+c6d7W5IApcN11pp/akAA0=;
 b=TvO9Zbf8zUmbwwMiCf9qdYGbK+lIzkF0Jq5gYnn8FtUtgp/AynGdIeCT6viNuqAVXq9jqgRkR
 2/W8HKpVEalCLIbDWyZbiFQ0aStcV4Efv13dUpdFOLap7a0a9vJ46FN
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Introduce a compact per-container ownership map (struct objcg_map) for
fixed-size slot containers (64-slot XArray nodes and 512-slot swap
clusters) to associate each slot with a pinned struct obj_cgroup without
packing a private memcg ID into every slot.

A container embeds a zero-initialized tagged __rcu pointer forming a
chain. Each entry is in one of four states:

- Empty (NULL): no records, zero allocation. Can only appear as an empty
  map or the tail terminator of a chain.
- Default node: an inline tagged obj_cgroup pointer covering all unset
  slots with zero allocation. Can only sit at the tail of a chain, and
  clearing all overrides collapses the map back to it automatically.
- Chain node: a bitmap node holding one obj_cgroup reference and a
  per-slot bitmap (fitting in kmalloc-96 for 512-slot swap clusters) for
  each owning memcg. Empty nodes are detached and RCU-freed on clear.
- Array: can only sit alone at the head, replacing the entire chain. When
  too many memcgs share a container (max(8, nbits / 32) chain nodes),
  convert the chain into a flat pointer array on a best-effort basis
  without tapping memory reserves to avoid O(N) lookups and memory bloat,
  keeping any default owner tagged in arr->next and falling back to a
  chain node on allocation failure. Auto-freed when its last override is
  cleared, collapsing back to the default or NULL.

The tail terminator naturally supports two usage modes:

- Sparse mode (NULL tail, no objcg_map_set_default() call): only set
  slots have an owner, unset slots return NULL, and objcg_map_clear()
  returns the previous owner once and NULL thereafter (e.g. swap
  clusters, which need per-slot presence).
- Default-owner mode (seeded via objcg_map_set_default()): unset slots
  inherit the default with zero allocation, only differing slots allocate
  overrides, and objcg_map_clear() returns NULL for default slots (e.g.
  XArray nodes, which track occupancy externally and call
  objcg_map_destroy() once empty).

We rely on callers to clear any previous owner before recording a new one,
so setting or clearing a contiguous slot range stays simple and fast
without resolving cross-node conflicts. And this convention fits very
well with all current planned users.

Writers hold the container spinlock, and readers run under the container
spinlock or RCU. objcg_map_clear() and lockless RCU lookups return an
unpinned pointer valid only for inspection under RCU.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 MAINTAINERS                |   2 +
 include/linux/memcontrol.h |  10 +-
 include/linux/objcg_map.h  | 238 +++++++++++++++++++++++++++++
 mm/Makefile                |   2 +-
 mm/objcg_map.c             | 362 +++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 611 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4..9bdd35494ada 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6874,11 +6874,13 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
+F:	include/linux/objcg_map.h
 F:	include/linux/page_counter.h
 F:	include/trace/events/memcg.h
 F:	mm/memcontrol-v1.c
 F:	mm/memcontrol-v1.h
 F:	mm/memcontrol.c
+F:	mm/objcg_map.c
 F:	mm/page_counter.c
 F:	samples/cgroup/*
 F:	tools/testing/selftests/cgroup/memcg_protection.m
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b357..506a8b0174f9 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -814,10 +814,16 @@ static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 	obj_cgroup_get_many(objcg, 1);
 }
 
-static inline void obj_cgroup_put(struct obj_cgroup *objcg)
+static inline void obj_cgroup_put_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
 {
 	if (objcg && !obj_cgroup_is_root(objcg))
-		percpu_ref_put(&objcg->refcnt);
+		percpu_ref_put_many(&objcg->refcnt, nr);
+}
+
+static inline void obj_cgroup_put(struct obj_cgroup *objcg)
+{
+	obj_cgroup_put_many(objcg, 1);
 }
 
 static inline bool mem_cgroup_tryget(struct mem_cgroup *memcg)
diff --git a/include/linux/objcg_map.h b/include/linux/objcg_map.h
new file mode 100644
index 000000000000..3612564d7660
--- /dev/null
+++ b/include/linux/objcg_map.h
@@ -0,0 +1,238 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_OBJCG_MAP_H
+#define _LINUX_OBJCG_MAP_H
+
+#include <linux/gfp_types.h>
+#include <linux/rcupdate.h>
+#include <linux/types.h>
+
+struct obj_cgroup;
+
+/*
+ * Per-container object cgroup ownership map (struct objcg_map).
+ *
+ * Maps each slot [0, nbits) of a fixed-size container (64-slot xa_node or
+ * 512-slot swap cluster) to a pinned struct obj_cgroup using a single pointer
+ * embedded in the container. The low two pointer bits distinguish four states:
+ *
+ *   1) Empty (map->head == NULL):
+ *        map->head = NULL
+ *
+ *   2) Inline default node (bit 0 set, __OBJCG_MAP_DEFAULT):
+ *        map->head = (struct obj_cgroup *) | 1    (stored inline, no alloc)
+ *        No wrapper struct is allocated: the struct obj_cgroup pointer itself
+ *        is tagged inline inside map->head (or in the tail node->next or
+ *        arr->next). Unset slots fall back to this objcg. Prepending an
+ *        override chain node moves this tagged pointer into node->next as the
+ *        tail of (3), and clearing all overrides collapses the chain back to
+ *        (2) automatically.
+ *
+ *   3) Bitmap chain (low bits 00, struct objcg_map_node):
+ *        map->head --> [ node: B | bitmap ]
+ *                           | next
+ *                           v
+ *                      [ node: C | bitmap ] --> NULL or inline default (2)
+ *        Each chain node holds one objcg reference and a bitmap of its slots
+ *        (fitting in kmalloc-96 for 512-slot swap clusters). An empty chain
+ *        node is removed and RCU-freed on clear while leaving node->next
+ *        intact for lockless readers.
+ *
+ *   4) Flat pointer array (bit 1 set, __OBJCG_MAP_ARRAY):
+ *        map->head --> [ array | slots[0..nbits-1] ] --> NULL or default (2)
+ *        Best-effort O(1) fallback promoted once a chain reaches
+ *        max(8, nbits / 32) chain nodes (8 for xa_node, 16 for swap),
+ *        allocated opportunistically without tapping memory reserves and
+ *        falling back to prepending a chain node on failure. Any default
+ *        owner stays tagged inline in arr->next (unset slots fall back to it),
+ *        and clearing the last override RCU-frees the array and collapses back
+ *        to (2) or NULL automatically.
+ *
+ * Two usage modes are supported depending on the tail terminator:
+ *
+ *   - Sparse mode (tail is NULL, no objcg_map_set_default() call): only
+ *     explicitly set slots have an owner. Unset slots read back as NULL, and
+ *     objcg_map_clear() returns the previous owner once and NULL thereafter.
+ *     Used when the caller needs per-slot presence (e.g. swap cluster maps).
+ *   - Default-owner mode (tail is (2), seeded via objcg_map_set_default()):
+ *     unset slots inherit the default owner with zero allocation, only
+ *     differing slots allocate override entries, and objcg_map_clear() returns
+ *     NULL for default slots. Used when the caller tracks slot occupancy
+ *     externally and calls objcg_map_destroy() once empty (e.g. xa_node).
+ *
+ * Embedded maps must be zero-initialized before use. Callers must clear any
+ * previous owner of a slot before recording a new one. Writers hold the
+ * container spinlock, and readers run under the container spinlock or
+ * locklessly under rcu_read_lock().
+ */
+#ifdef CONFIG_MEMCG
+
+/*
+ * Tagged node pointers stored in map->head, node->next, and arr->next.
+ * Low two bits (free on slab-aligned pointers) encode the node kind:
+ *   00 - NULL (empty/tail) or struct objcg_map_node * (bitmap chain node)
+ *   01 - inline default node (struct obj_cgroup * | 1, no wrapper struct)
+ *   10 - struct objcg_map_array * | 2 (flat pointer array, head only)
+ */
+#define __OBJCG_MAP_DEFAULT	0x1UL
+#define __OBJCG_MAP_ARRAY	0x2UL
+#define __OBJCG_MAP_TAG_MASK	(__OBJCG_MAP_DEFAULT | __OBJCG_MAP_ARRAY)
+
+struct objcg_map {
+	void __rcu *head;
+};
+
+int __objcg_map_set(struct objcg_map *map, unsigned int start,
+		    unsigned int nr, struct obj_cgroup *objcg,
+		    unsigned int nbits, gfp_t gfp);
+struct obj_cgroup *__objcg_map_clear(struct objcg_map *map, unsigned int start,
+				     unsigned int nr, unsigned int nbits);
+struct obj_cgroup *__objcg_map_get(void *head, unsigned int bit);
+void __objcg_map_destroy(struct objcg_map *map, unsigned int nbits);
+
+/**
+ * objcg_map_set_default() - Set an inline default owner on an empty map.
+ * @map: Empty ownership map (container spinlock held).
+ * @objcg: Default object cgroup (non-NULL, a reference is taken).
+ *
+ * Opts @map into default-owner mode: @objcg is tagged inline inside map->head
+ * with no node allocation, unset slots inherit @objcg, and objcg_map_clear()
+ * returns NULL for default slots. Callers must track slot occupancy externally
+ * and release @objcg via objcg_map_destroy() once no tracked slots remain.
+ */
+void objcg_map_set_default(struct objcg_map *map, struct obj_cgroup *objcg);
+
+static inline bool __objcg_map_node_is_default(const void *node)
+{
+	return (unsigned long)node & __OBJCG_MAP_DEFAULT;
+}
+
+/* Also accepts NULL, returning NULL. */
+static inline struct obj_cgroup *__objcg_map_node_as_default(void *node)
+{
+	return (struct obj_cgroup *)((unsigned long)node & ~__OBJCG_MAP_DEFAULT);
+}
+
+static inline void *__objcg_map_node_mk_default(struct obj_cgroup *objcg)
+{
+	return (void *)((unsigned long)objcg | __OBJCG_MAP_DEFAULT);
+}
+
+static inline bool objcg_map_empty(const struct objcg_map *map)
+{
+	return !rcu_access_pointer(map->head);
+}
+
+/**
+ * objcg_map_set() - Record an owner across a contiguous slot range.
+ * @map: Ownership map (container spinlock held).
+ * @start: First slot index.
+ * @nr: Number of contiguous slots.
+ * @objcg: Owning object cgroup to record (non-NULL).
+ * @nbits: Total slot capacity of the container.
+ * @gfp: Allocation flags if a chain node must be allocated.
+ *
+ * Caller must clear any previous owner of [@start, @start + @nr) first, as
+ * objcg_map_set() does not resolve conflicting bits across chain nodes.
+ *
+ * Return: 0 on success, or -ENOMEM on allocation failure (@map unchanged).
+ */
+static inline int objcg_map_set(struct objcg_map *map, unsigned int start,
+				unsigned int nr, struct obj_cgroup *objcg,
+				unsigned int nbits, gfp_t gfp)
+{
+	void *head = rcu_access_pointer(map->head);
+
+	if (head != __objcg_map_node_mk_default(objcg))
+		return __objcg_map_set(map, start, nr, objcg, nbits, gfp);
+	return 0;
+}
+
+/**
+ * objcg_map_clear() - Clear ownership across a contiguous slot range.
+ * @map: Ownership map (container spinlock held).
+ * @start: First slot index.
+ * @nr: Number of contiguous slots.
+ * @nbits: Total slot capacity of the container.
+ *
+ * All slots in [@start, @start + @nr) must share the same recorded owner
+ * (or all have no non-default owner recorded).
+ *
+ * Return: Previous non-default owner, or NULL. The returned pointer is
+ * unpinned (the map may have dropped the last reference and queued it for
+ * RCU freeing), so callers must only inspect it under RCU and must not
+ * take or drop a reference on it.
+ */
+static inline struct obj_cgroup *objcg_map_clear(struct objcg_map *map,
+						 unsigned int start,
+						 unsigned int nr,
+						 unsigned int nbits)
+{
+	void *head = rcu_access_pointer(map->head);
+
+	if (head && !__objcg_map_node_is_default(head))
+		return __objcg_map_clear(map, start, nr, nbits);
+	return NULL;
+}
+
+/**
+ * objcg_map_destroy() - Tear down a map and release all references.
+ * @map: Ownership map (container spinlock held or exclusively owned).
+ * @nbits: Total slot capacity of the container.
+ */
+static inline void objcg_map_destroy(struct objcg_map *map, unsigned int nbits)
+{
+	if (!objcg_map_empty(map))
+		__objcg_map_destroy(map, nbits);
+}
+
+/**
+ * objcg_map_get() - Look up the object cgroup owning a slot.
+ * @map: Ownership map (container spinlock or rcu_read_lock() held).
+ * @bit: Slot index.
+ *
+ * Return: Owning object cgroup, or NULL if unrecorded. Callers must not
+ * drop a reference on it, and lockless RCU readers must not take one either
+ * as a concurrent clear may already have dropped the last reference.
+ */
+static inline struct obj_cgroup *objcg_map_get(const struct objcg_map *map, unsigned int bit)
+{
+	void *head = rcu_dereference_all(map->head);
+
+	if (__objcg_map_node_is_default(head))
+		return __objcg_map_node_as_default(head);
+	if (head)
+		return __objcg_map_get(head, bit);
+	return NULL;
+}
+
+#else /* !CONFIG_MEMCG */
+
+struct objcg_map {};
+
+static inline void objcg_map_set_default(struct objcg_map *map, struct obj_cgroup *objcg) {}
+static inline bool objcg_map_empty(const struct objcg_map *map) { return true; }
+static inline void objcg_map_destroy(struct objcg_map *map, unsigned int nbits) {}
+
+static inline int objcg_map_set(struct objcg_map *map, unsigned int start,
+				unsigned int nr, struct obj_cgroup *objcg,
+				unsigned int nbits, gfp_t gfp)
+{
+	return 0;
+}
+
+static inline struct obj_cgroup *objcg_map_clear(struct objcg_map *map,
+						 unsigned int start,
+						 unsigned int nr,
+						 unsigned int nbits)
+{
+	return NULL;
+}
+
+static inline struct obj_cgroup *objcg_map_get(const struct objcg_map *map, unsigned int bit)
+{
+	return NULL;
+}
+
+#endif /* CONFIG_MEMCG */
+
+#endif /* _LINUX_OBJCG_MAP_H */
diff --git a/mm/Makefile b/mm/Makefile
index f49994e61b03..47426749953c 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -104,7 +104,7 @@ obj-$(CONFIG_TRANSPARENT_HUGEPAGE) += huge_memory.o khugepaged.o
 obj-$(CONFIG_PAGE_COUNTER) += page_counter.o
 obj-$(CONFIG_LIVEUPDATE_MEMFD) += memfd_luo.o
 obj-$(CONFIG_MEMCG_V1) += memcontrol-v1.o
-obj-$(CONFIG_MEMCG) += memcontrol.o vmpressure.o
+obj-$(CONFIG_MEMCG) += memcontrol.o vmpressure.o objcg_map.o
 ifdef CONFIG_BPF_SYSCALL
 obj-$(CONFIG_MEMCG) += bpf_memcontrol.o
 endif
diff --git a/mm/objcg_map.c b/mm/objcg_map.c
new file mode 100644
index 000000000000..dd0eed0509c6
--- /dev/null
+++ b/mm/objcg_map.c
@@ -0,0 +1,362 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Object cgroup ownership maps (see include/linux/objcg_map.h).
+ */
+#include <linux/bitmap.h>
+#include <linux/gfp.h>
+#include <linux/memcontrol.h>
+#include <linux/mmdebug.h>
+#include <linux/objcg_map.h>
+#include <linux/rcupdate.h>
+#include <linux/slab.h>
+
+/* Bitmap chain node (low tag bits 00). */
+struct objcg_map_node {
+	struct obj_cgroup *objcg;
+	void __rcu *next;	/* Next bitmap node, inline default, or NULL */
+	struct rcu_head rcu;
+	unsigned long bitmap[];
+};
+
+/* Flat pointer array node (low tag bits 10, head only). */
+struct objcg_map_array {
+	void *next;		/* Tail: NULL or inline default node (immutable) */
+	unsigned int nr_used;
+	struct rcu_head rcu;
+	struct obj_cgroup *slots[];
+};
+
+static inline bool __objcg_map_node_is_array(const void *node)
+{
+	return (unsigned long)node & __OBJCG_MAP_ARRAY;
+}
+
+static inline struct objcg_map_array *__objcg_map_node_as_array(void *node)
+{
+	return (struct objcg_map_array *)((unsigned long)node & ~__OBJCG_MAP_ARRAY);
+}
+
+static inline void *__objcg_map_node_mk_array(struct objcg_map_array *arr)
+{
+	return (void *)((unsigned long)arr | __OBJCG_MAP_ARRAY);
+}
+
+/* Check the modified word first, scanning the full bitmap only when it hits 0. */
+static inline bool objcg_map_node_is_empty(const struct objcg_map_node *node,
+					   unsigned int hint_bit,
+					   unsigned int nbits)
+{
+	if (node->bitmap[BIT_WORD(hint_bit)])
+		return false;
+	if (nbits <= BITS_PER_LONG)
+		return true;
+	return bitmap_empty(node->bitmap, nbits);
+}
+
+static inline unsigned int objcg_map_array_threshold(unsigned int nbits)
+{
+	return max(8U, nbits / 32);
+}
+
+static void objcg_map_node_free(struct objcg_map_node *node)
+{
+	obj_cgroup_put(node->objcg);
+	kfree_rcu(node, rcu);
+}
+
+/* Detach @node without clearing @node->next so lockless readers can finish. */
+static void objcg_map_node_remove(struct objcg_map *map,
+				  struct objcg_map_node *prev,
+				  struct objcg_map_node *node, void *next)
+{
+	if (prev)
+		rcu_assign_pointer(prev->next, next);
+	else
+		rcu_assign_pointer(map->head, next);
+	objcg_map_node_free(node);
+}
+
+/* May run during unlocked exclusive teardown (e.g. container free). */
+static void objcg_map_chain_free(void *head)
+{
+	void *cur = head;
+
+	while (cur && !__objcg_map_node_is_default(cur)) {
+		struct objcg_map_node *node = cur;
+
+		cur = rcu_dereference_raw(node->next);
+		objcg_map_node_free(node);
+	}
+	if (__objcg_map_node_is_default(cur))
+		obj_cgroup_put(__objcg_map_node_as_default(cur));
+}
+
+static struct objcg_map_array *objcg_map_to_array(struct objcg_map *map,
+						  unsigned int nbits, gfp_t gfp)
+{
+	struct objcg_map_array *arr;
+	void *old_head, *cur;
+
+	gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_NOMEMALLOC | (gfp & __GFP_ACCOUNT);
+	arr = kzalloc(struct_size(arr, slots, nbits), gfp);
+	if (!arr)
+		return NULL;
+
+	old_head = rcu_dereference_all(map->head);
+	cur = old_head;
+	while (cur && !__objcg_map_node_is_default(cur)) {
+		struct objcg_map_node *node = cur;
+		unsigned int weight = 0;
+		unsigned long b;
+
+		for_each_set_bit(b, node->bitmap, nbits) {
+			VM_WARN_ON_ONCE(arr->slots[b]);
+			arr->slots[b] = node->objcg;
+			weight++;
+		}
+		VM_WARN_ON_ONCE(!weight);
+		if (weight) {
+			obj_cgroup_get_many(node->objcg, weight);
+			arr->nr_used += weight;
+		}
+		cur = rcu_dereference_all(node->next);
+	}
+
+	if (__objcg_map_node_is_default(cur))
+		obj_cgroup_get(__objcg_map_node_as_default(cur));
+	arr->next = cur;
+
+	rcu_assign_pointer(map->head, __objcg_map_node_mk_array(arr));
+	objcg_map_chain_free(old_head);
+	return arr;
+}
+
+void objcg_map_set_default(struct objcg_map *map, struct obj_cgroup *objcg)
+{
+	VM_WARN_ON_ONCE(!objcg_map_empty(map) || !objcg ||
+			((unsigned long)objcg & __OBJCG_MAP_TAG_MASK));
+	obj_cgroup_get(objcg);
+	rcu_assign_pointer(map->head, __objcg_map_node_mk_default(objcg));
+}
+
+/* Verify range is empty on set, or uniformly owned on clear. */
+static inline void objcg_map_debug_check_range(void *head, unsigned int start,
+					       unsigned int nr,
+					       bool allow_owner)
+{
+	unsigned int i, end = start + nr;
+	void *cur = head;
+	bool seen = false;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_VM))
+		return;
+
+	if (__objcg_map_node_is_array(cur)) {
+		struct objcg_map_array *arr = __objcg_map_node_as_array(cur);
+		struct obj_cgroup *first = allow_owner ? arr->slots[start] : NULL;
+
+		for (i = start; i < end; i++)
+			VM_WARN_ON_ONCE(arr->slots[i] != first);
+		return;
+	}
+
+	while (cur && !__objcg_map_node_is_default(cur)) {
+		struct objcg_map_node *node = cur;
+
+		if (find_next_bit(node->bitmap, end, start) < end) {
+			VM_WARN_ON_ONCE(!allow_owner || seen ||
+					find_next_zero_bit(node->bitmap, end, start) < end);
+			seen = true;
+		}
+		cur = rcu_dereference_all(node->next);
+	}
+}
+
+static int objcg_map_prepend_node(struct objcg_map *map, unsigned int start,
+				  unsigned int nr, struct obj_cgroup *objcg,
+				  unsigned int nbits, gfp_t gfp)
+{
+	struct objcg_map_node *node;
+
+	node = kzalloc(struct_size(node, bitmap, BITS_TO_LONGS(nbits)), gfp);
+	if (!node)
+		return -ENOMEM;
+
+	/* Publish with range set so lockless readers never miss it. */
+	obj_cgroup_get(objcg);
+	node->objcg = objcg;
+	bitmap_set(node->bitmap, start, nr);
+	RCU_INIT_POINTER(node->next, rcu_access_pointer(map->head));
+	rcu_assign_pointer(map->head, node);
+	return 0;
+}
+
+static int objcg_map_set_array(struct objcg_map_array *arr,
+			       unsigned int start, unsigned int nr,
+			       struct obj_cgroup *objcg)
+{
+	unsigned int i;
+
+	if (arr->next == __objcg_map_node_mk_default(objcg))
+		return 0;
+
+	obj_cgroup_get_many(objcg, nr);
+	for (i = start; i < start + nr; i++)
+		WRITE_ONCE(arr->slots[i], objcg);
+	arr->nr_used += nr;
+	return 0;
+}
+
+int __objcg_map_set(struct objcg_map *map, unsigned int start,
+		    unsigned int nr, struct obj_cgroup *objcg,
+		    unsigned int nbits, gfp_t gfp)
+{
+	void *cur = rcu_dereference_all(map->head);
+	unsigned int nr_nodes = 0;
+
+	VM_WARN_ON_ONCE(!nr || start >= nbits || nr > nbits - start || !objcg);
+	objcg_map_debug_check_range(cur, start, nr, false);
+
+	if (__objcg_map_node_is_array(cur))
+		return objcg_map_set_array(__objcg_map_node_as_array(cur), start, nr, objcg);
+
+	while (cur && !__objcg_map_node_is_default(cur)) {
+		struct objcg_map_node *node = cur;
+
+		if (node->objcg == objcg) {
+			bitmap_set(node->bitmap, start, nr);
+			return 0;
+		}
+		nr_nodes++;
+		cur = rcu_dereference_all(node->next);
+	}
+
+	if (cur == __objcg_map_node_mk_default(objcg))
+		return 0;
+
+	if (nr_nodes >= objcg_map_array_threshold(nbits)) {
+		struct objcg_map_array *arr = objcg_map_to_array(map, nbits, gfp);
+
+		if (arr)
+			return objcg_map_set_array(arr, start, nr, objcg);
+	}
+
+	return objcg_map_prepend_node(map, start, nr, objcg, nbits, gfp);
+}
+
+static struct obj_cgroup *objcg_map_clear_array(struct objcg_map *map,
+						struct objcg_map_array *arr,
+						unsigned int start,
+						unsigned int nr)
+{
+	struct obj_cgroup *objcg = arr->slots[start];
+	unsigned int i;
+
+	if (!objcg)
+		return NULL;
+
+	for (i = start; i < start + nr; i++)
+		WRITE_ONCE(arr->slots[i], NULL);
+	obj_cgroup_put_many(objcg, nr);
+	VM_WARN_ON_ONCE(arr->nr_used < nr);
+	arr->nr_used -= nr;
+	if (!arr->nr_used) {
+		rcu_assign_pointer(map->head, arr->next);
+		kfree_rcu(arr, rcu);
+	}
+	return objcg;
+}
+
+struct obj_cgroup *__objcg_map_clear(struct objcg_map *map, unsigned int start,
+				     unsigned int nr, unsigned int nbits)
+{
+	void *cur = rcu_dereference_all(map->head);
+	struct objcg_map_node *prev = NULL;
+
+	VM_WARN_ON_ONCE(!nr || start >= nbits || nr > nbits - start);
+	objcg_map_debug_check_range(cur, start, nr, true);
+
+	if (__objcg_map_node_is_array(cur))
+		return objcg_map_clear_array(map, __objcg_map_node_as_array(cur), start, nr);
+
+	while (cur && !__objcg_map_node_is_default(cur)) {
+		struct objcg_map_node *node = cur;
+		void *next = rcu_dereference_all(node->next);
+
+		if (test_bit(start, node->bitmap)) {
+			struct obj_cgroup *objcg = node->objcg;
+
+			bitmap_clear(node->bitmap, start, nr);
+			if (unlikely(objcg_map_node_is_empty(node, start, nbits)))
+				objcg_map_node_remove(map, prev, node, next);
+			return objcg;
+		}
+		prev = node;
+		cur = next;
+	}
+
+	return NULL;
+}
+
+void __objcg_map_destroy(struct objcg_map *map, unsigned int nbits)
+{
+	/* Exclusive teardown needs no lock or RCU read lock. */
+	void *head = rcu_dereference_raw(map->head);
+
+	RCU_INIT_POINTER(map->head, NULL);
+
+	if (__objcg_map_node_is_array(head)) {
+		struct objcg_map_array *arr = __objcg_map_node_as_array(head);
+		struct obj_cgroup *batch = NULL;
+		unsigned int i, nr = 0, used = 0;
+
+		for (i = 0; i < nbits; i++) {
+			struct obj_cgroup *objcg = arr->slots[i];
+
+			if (objcg)
+				used++;
+			if (objcg == batch) {
+				nr++;
+				continue;
+			}
+			if (batch)
+				obj_cgroup_put_many(batch, nr);
+			batch = objcg;
+			nr = 1;
+		}
+		if (batch)
+			obj_cgroup_put_many(batch, nr);
+		VM_WARN_ON_ONCE(used != arr->nr_used);
+		obj_cgroup_put(__objcg_map_node_as_default(arr->next));
+		kfree_rcu(arr, rcu);
+		return;
+	}
+
+	objcg_map_chain_free(head);
+}
+
+/* Caller already ensured @head is non-NULL and not an inline default node. */
+struct obj_cgroup *__objcg_map_get(void *head, unsigned int bit)
+{
+	void *cur = head;
+
+	VM_WARN_ON_ONCE(!cur || __objcg_map_node_is_default(cur));
+
+	if (__objcg_map_node_is_array(cur)) {
+		struct objcg_map_array *arr = __objcg_map_node_as_array(cur);
+
+		return READ_ONCE(arr->slots[bit]) ?: __objcg_map_node_as_default(arr->next);
+	}
+
+	do {
+		struct objcg_map_node *node = cur;
+
+		if (test_bit(bit, node->bitmap))
+			return node->objcg;
+		cur = rcu_dereference_all(node->next);
+		if (__objcg_map_node_is_default(cur))
+			return __objcg_map_node_as_default(cur);
+	} while (cur);
+
+	return NULL;
+}

-- 
2.56.1


