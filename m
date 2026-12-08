Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757939;
	b=OIUQziFPkCJID0aE9jAGeOemJgFreTmAq6t/gjHewXv1I0Zm5AsSKIrk4DzKSzEY6QCr
	 6WIygtNB1UzNs6tnHirZYW69OKCwjOl28ictdMIJED/S7S5aJFePXs9rTITiegwZ2E4//
	 rK0q2H7fNCoOrCsOazxHHx6JZ61ZOQwvvYEdbxpncuezlp80GrzAygxrQGniaQWiW3OhP
	 wY+4YgWLnaGXOsXhJp9mFATVlvm5zAlJBd3qM3GDvY1LTVwUgCPILaVhLzsxfgrKOFkj3
	 KnCPffSuW7LQPIygBcfLkiUg7L9qyKjzp8Rb8tCRSm/iBa4tEU0w7zU34cEsTTE/qvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757939;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	b=e7dmMGOqFRucJbk/H8Yi08uOWror5kMasZPIn3Yh/wu9aEDyTV7rqTn9VvhHncTQ5ien
	 KSM1rG5iaeydCwO8btIb7NOQpAyHv/3pkn5WF8tj/rChcf7UxVYaMi2RdY7ZaLbgbsSJ0
	 +Alc88vef5arSxNoJ/PQCO71FcLWtvPs3P0WWPPBMxIqmBx2JFbAoZZqXTqEYAGWn/UMM
	 BEwKzkrhNKKszLYMoYa/m/wozkRBOG9OnH8dsUGOwbO2F6L5BNUILL3axdusOcJFANYWC
	 72jVT39cc4MuOqd90+5RIlzmiriz8M1CEnLNOHWuzOtyOXfzmFAN6813RW3RO0HAkdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qaz6vETw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3468606A690;
	Tue,  8 Dec 2026 19:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qaz6vETw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757939;
	b=1aDSnJf04aQuetPOQ76Hb6MUz+/liAHtk3+azngAo6crAa6Lcyrdqt+39cFy4uvM0IvD
	 Sf5zxKxdZIWjAe1oOi/282Aa9905edg6mag6ABVaOElc+wutUD08OvTPeu/wkU7GQy/Ua
	 zlnfWmwlLYzOxVzElLdzJaXkh4S/ADJrI2ZA7WFedwJdqW64C5mn6OhMTy0CwKm1pHEEk
	 sRDqxH1uftOwN/Yuh7mTyd9TDAQFkKjEsEKcHs0+F7nQfy9E12FrIm/ZwmTRJRWtUxrWT
	 glB5L9z79cNiotg93TDile0X13UwWL1BQ4MHLOs5RT3nAMrsNrPS+N9yZEYvH8tPmhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757939;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	b=eyqpz+02TGhxafAf74kLAWE3tZWHIrOTMMA7BkeY2xdzXVuQ4ENoIr/l3pguQzeRDx67
	 hPkxD1fU/fCghxAREZX47sIidIF3arMpQh4PGMc6rCLgFPk6dFBjsybfMB5Rki28bEw37
	 kmEgkC6OhJ+sL5Bp6rcKJ/MjguXp3tjoqOpfF9ZHJ9fTw/9GI/9QRJ06SwKS5qTJylcqw
	 oXn2HaWxvlVIsUe7Jlg/Q+7QKhLVSD18QV8CPDlS7FI0fiaoBO7hmtyLcxZvYq8HUqt8h
	 rS7d4C6cTekGyJczR0y0tYWhq1rhMZ7i59+rc5/4Hzxfa76g2TcbhtKgg9mzTD3mujw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E7A31F00A06;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757939;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qaz6vETwy9SroCIy2EwmET41SMpC+AonaEFHoycUnqYCPTEPm6BYMotSsC4q69sMN
	 xPBcu//HukmGgWxTHGfvNeNV1jlFSrczDnHgvLqudJwT63TbDbncSsGwAGZ0JAlPxZ
	 M4frCYa59qTbHKX/k/Mn49lgwyLnWT0blxwN+3G2Fk4drAXu+wwl44WYvQWOCoNFpk
	 yRXu2sy5rooWUqBHqaB4NvW4Cub3e8+bOvtPToeGKlWCNv3Rvihf9rMNzoiNOyQEoQ
	 T+reTG1Is0bFa5vUpk6PMEZxxsBKZsGMPuLoPM7n7D/PXsUI47/ZE3wh9ZRcr7z138
	 eT6CwnDj658KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B08251501;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:20 +0800
Subject: [PATCH RFC 3/9] lib/xarray: track per-slot objcg owners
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
Message-Id: <20261209-b4-objcg-map-v1-3-a896dc7ca970@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=9321;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=zGX9DGUInmGpJDVrEFdnFXlwaczq7MS+o2exeRibcBs=;
 b=a8z8buU+oW0HCZNdvj1jyCYdY574CIbD+afa1P4Qb7CZsPxXC/oHZDidbIinA+Em4N0ClwcMf
 BVS7eOIKkrwBWs8CAfD+5rRdLjsG6sfQFDjZrrkP02H0L37KcfNkLi9
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

In preparation for dropping memcg and node IDs from page cache shadow
entries, embed struct objcg_map in struct xa_node (576 to 584 bytes under
CONFIG_MEMCG), with the following routines:

- xas_set_objcg() sets or clears the owner across the cursor range
  (using caller-supplied gfp flags and returning -ENOMEM on allocation
  failure so callers decide how to handle OOM), and xas_get_objcg() reads
  the owner under xa_lock or RCU. Root entries without an xa_node
  currently always stay unowned.
- xa_node_clear_objcg() clears the node's objcg map (needed to drop an
  inline default owner once a node no longer holds value entries, e.g.
  mapping->i_pages via xa_update).
- xas_store() clears overwritten non-node slots after publishing the new
  entry, xas_split()/xas_try_split() propagate owners to child nodes and
  clear replaced parent ranges, xas_shrink() retains a node whose lone
  slot 0 entry still has a non-empty objcg_map, and xa_node_free()
  destroys the map on teardown.

Tools headers are also adjusted due to build dependencies.

No behaviour change yet. Users are converted in the following patches.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 MAINTAINERS                            |  1 +
 include/linux/xarray.h                 | 66 ++++++++++++++++++++++++++++++++++
 lib/xarray.c                           | 31 ++++++++++++++++
 tools/testing/shared/linux/objcg_map.h |  2 ++
 tools/testing/shared/shared.mk         |  1 +
 5 files changed, 101 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9bdd35494ada..2f68046b7a98 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6887,6 +6887,7 @@ F:	tools/testing/selftests/cgroup/memcg_protection.m
 F:	tools/testing/selftests/cgroup/test_hugetlb_memcg.c
 F:	tools/testing/selftests/cgroup/test_kmem.c
 F:	tools/testing/selftests/cgroup/test_memcontrol.c
+F:	tools/testing/shared/linux/objcg_map.h
 
 COREBOOT CFR FIRMWARE ATTRIBUTES DRIVER
 M:	Sean Rhodes <sean@starlabs.systems>
diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..96800c128afa 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -17,6 +17,7 @@
 #include <linux/kconfig.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
+#include <linux/objcg_map.h>
 #include <linux/rcupdate.h>
 #include <linux/sched/mm.h>
 #include <linux/spinlock.h>
@@ -1181,6 +1182,7 @@ struct xa_node {
 		unsigned long	tags[XA_MAX_MARKS][XA_MARK_LONGS];
 		unsigned long	marks[XA_MAX_MARKS][XA_MARK_LONGS];
 	};
+	struct objcg_map	objcg_map;	/* Slot owners */
 };
 
 void xa_dump(const struct xarray *);
@@ -1541,6 +1543,70 @@ static inline bool xas_retry(struct xa_state *xas, const void *entry)
 
 void *xas_load(struct xa_state *);
 void *xas_store(struct xa_state *, void *entry);
+
+/**
+ * xas_set_objcg() - Set the objcg owning the slot at @xas.
+ * @xas: XArray operation state (positioned at the target slot).
+ * @objcg: Owning object cgroup, or NULL to clear.
+ * @gfp: Allocation flags if a chain node must be allocated.
+ *
+ * May store @objcg as an inline node-wide default, which callers tracking
+ * value entries clear via xa_node_clear_objcg() once nr_values hits zero.
+ * A root entry without an xa_node stays unowned.
+ *
+ * Context: Caller must hold the xa_lock.
+ * Return: 0 on success, or -ENOMEM on allocation failure.
+ */
+static inline int xas_set_objcg(const struct xa_state *xas,
+				struct obj_cgroup *objcg, gfp_t gfp)
+{
+	struct xa_node *node = xas->xa_node;
+	struct objcg_map *map;
+	unsigned int nr;
+
+	if (!IS_ENABLED(CONFIG_MEMCG) || !xas_is_node(xas))
+		return 0;
+
+	map = &node->objcg_map;
+	nr = xas->xa_sibs + 1;
+	if (objcg && objcg_map_empty(map) && node->nr_values == nr &&
+	    xa_is_value(xa_entry_locked(xas->xa, node, xas->xa_offset))) {
+		objcg_map_set_default(map, objcg);
+		return 0;
+	}
+	objcg_map_clear(map, xas->xa_offset, nr, XA_CHUNK_SIZE);
+	if (!objcg)
+		return 0;
+	return objcg_map_set(map, xas->xa_offset, nr, objcg, XA_CHUNK_SIZE, gfp);
+}
+
+/**
+ * xa_node_clear_objcg() - Destroy the objcg map on an xa_node.
+ * @node: XArray node.
+ *
+ * Context: Caller must hold the xa_lock.
+ */
+static inline void xa_node_clear_objcg(struct xa_node *node)
+{
+	objcg_map_destroy(&node->objcg_map, XA_CHUNK_SIZE);
+}
+
+/**
+ * xas_get_objcg() - Get the cgroup owning the slot at the current cursor.
+ * @xas: XArray operation state.
+ *
+ * Context: Any context. The caller must hold xa_lock or rcu_read_lock(),
+ * and the returned pointer is valid only while that lock is held.
+ * Return: The owning object cgroup, or NULL if none is recorded. If a
+ * default owner is set on the node, unset slots return that default.
+ */
+static inline struct obj_cgroup *xas_get_objcg(const struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_MEMCG) && xas_is_node(xas))
+		return objcg_map_get(&xas->xa_node->objcg_map, xas->xa_offset);
+	return NULL;
+}
+
 void *xas_find(struct xa_state *, unsigned long max);
 void *xas_find_conflict(struct xa_state *);
 
diff --git a/lib/xarray.c b/lib/xarray.c
index 8c09f6c6cd8f..58a1a4d32b89 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -253,9 +253,20 @@ EXPORT_SYMBOL_GPL(xas_load);
 
 #define XA_RCU_FREE	((struct xarray *)1)
 
+/* Populate a split child node's objcg_map with the parent slot's owner. */
+static inline void node_copy_objcg(struct xa_node *node, unsigned int offset,
+				   struct xa_node *child)
+{
+	struct obj_cgroup *objcg = objcg_map_get(&node->objcg_map, offset);
+
+	if (objcg)
+		objcg_map_set_default(&child->objcg_map, objcg);
+}
+
 static void xa_node_free(struct xa_node *node)
 {
 	XA_NODE_BUG_ON(node, !list_empty(&node->private_list));
+	objcg_map_destroy(&node->objcg_map, XA_CHUNK_SIZE);
 	node->array = XA_RCU_FREE;
 	call_rcu(&node->rcu_head, radix_tree_node_rcu_free);
 }
@@ -460,6 +471,9 @@ static void xas_shrink(struct xa_state *xas)
 			break;
 		if (!xa_is_node(entry) && node->shift)
 			break;
+		/* Keep the node so slot 0 does not lose its owner. */
+		if (!xa_is_node(entry) && !objcg_map_empty(&node->objcg_map))
+			break;
 		if (xa_zero_busy(xa))
 			entry = xa_zero_to_null(entry);
 		xas->xa_node = XAS_BOUNDS;
@@ -835,6 +849,9 @@ void *xas_store(struct xa_state *xas, void *entry)
 			xas_free_nodes(xas, xa_to_node(next));
 		if (!node)
 			break;
+		/* Clear ownership of replaced entry and its siblings. */
+		if (first && !xa_is_node(first))
+			objcg_map_clear(&node->objcg_map, offset, 1, XA_CHUNK_SIZE);
 		count += !next - !entry;
 		values += !xa_is_value(first) - !value;
 		if (entry) {
@@ -1120,6 +1137,9 @@ void xas_split(struct xa_state *xas, void *entry, unsigned int order)
 			RCU_INIT_POINTER(child->parent, node);
 			node_set_marks(node, offset, child, xas->xa_sibs,
 					marks);
+			/* Inherit parent owner before publishing child. */
+			if (curr && entry)
+				node_copy_objcg(node, offset, child);
 			rcu_assign_pointer(node->slots[offset],
 					xa_mk_node(child));
 			if (xa_is_value(curr))
@@ -1139,6 +1159,10 @@ void xas_split(struct xa_state *xas, void *entry, unsigned int order)
 	} while (offset-- > xas->xa_offset);
 
 	node->nr_values += values;
+	/* Drop parent owners moved to child nodes or cleared to NULL. */
+	if (curr && (xas->xa_shift < node->shift || !entry))
+		objcg_map_clear(&node->objcg_map, xas->xa_offset, sibs + 1,
+				XA_CHUNK_SIZE);
 	xas_update(xas, node);
 }
 EXPORT_SYMBOL_GPL(xas_split);
@@ -1240,6 +1264,9 @@ void xas_try_split(struct xa_state *xas, void *entry, unsigned int order)
 		RCU_INIT_POINTER(child->parent, node);
 		node_set_marks(node, offset, child, xas->xa_sibs,
 				marks);
+		/* Inherit parent owner before publishing child. */
+		if (curr && entry)
+			node_copy_objcg(node, offset, child);
 		rcu_assign_pointer(node->slots[offset],
 				xa_mk_node(child));
 		if (xa_is_value(curr))
@@ -1261,6 +1288,10 @@ void xas_try_split(struct xa_state *xas, void *entry, unsigned int order)
 	}
 
 	node->nr_values += values;
+	/* Drop parent owners moved to child nodes or cleared to NULL. */
+	if (curr && (xas->xa_shift < node->shift || !entry))
+		objcg_map_clear(&node->objcg_map, xas->xa_offset, sibs + 1,
+				XA_CHUNK_SIZE);
 	xas_update(xas, node);
 }
 EXPORT_SYMBOL_GPL(xas_try_split);
diff --git a/tools/testing/shared/linux/objcg_map.h b/tools/testing/shared/linux/objcg_map.h
new file mode 100644
index 000000000000..9c3c9c8d7451
--- /dev/null
+++ b/tools/testing/shared/linux/objcg_map.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#include "../../../../include/linux/objcg_map.h"
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 5bcdf26c8a9d..9f76d9bbc217 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -15,6 +15,7 @@ SHARED_DEPS = Makefile ../shared/shared.mk ../shared/*.h generated/map-shift.h \
 	../../include/linux/*.h \
 	../../include/asm/*.h \
 	../../arch/$(SRCARCH)/include/asm/*.h \
+	../../../include/linux/objcg_map.h \
 	../../../include/linux/xarray.h \
 	../../../include/linux/maple_tree.h \
 	../../../include/linux/radix-tree.h \

-- 
2.56.1


