Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660007;
	b=KjEfSeIR/4sa7nEtRkvZdyaYrzr6gC6n7F8PASMul6YpqQg5y9Bmb6Mnd2YOCVxz5xmf
	 XW09rOHSbQFmD1J2Z03QV/BxvmkURZATHG7S9jVb9WXmCihHrwRM5XVveqxIZ699xDvjg
	 oMuRj9HsSW5t+VQ7fCletlH4QvOB6wQoI9G6lSfmy924eKfcXs2pG8Qz+aFe8CANcQVCT
	 dsU66crOb1LPSk7IVoQoKbDQ2rrh14w34G+XVWKyzHlTs1T8Xab4QMUEfPpkQThINgdh+
	 ScH9eK5G5xijZkFwGlBcc2IcDdDvi6QTUk4XdoK0n9nBFYAyW21fLfyvzYqYGvY/01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660007;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=4r464x7A57sK+gfynzubQvZO5CjKgrkWPSOgBiYXzcY=;
	b=qfJ0sWGJRjyx4k8rxN2bWb/TiX6mr/pdSsyMyHUB1VpK+9LXzb5FHNjBiRUAdqIb4gX8
	 ZNKRNvghrEpTH1KdlqZc+O2wbjKY0j80EkighKh2ZzSAOR9sqISaq2wzdCScuudEnv9bp
	 iR1bExgT2FRyle9newZuQDOsE6YiCCKuXg17up44Uz1JH1PZEUQOgjNV/tqsuXNaK96xi
	 h38Mf5u8KGoghqQBp558mj3cmVCDO2dGERyI7+/NZ/6QXtYKeGx+oAa19LX4pxVFoRGBS
	 MMsLoZHFlUVWCcyvZRn0K0wMwHi7W4zC1D2fLJECkZlqMKmyYGfZI4JgZXxQ9DHX9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baa2+pes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5A3606A31F;
	Wed, 30 Dec 2026 19:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baa2+pes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C472C1F000DA;
	Wed, 30 Dec 2026 19:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660007;
	bh=4r464x7A57sK+gfynzubQvZO5CjKgrkWPSOgBiYXzcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Baa2+pes3jHwyYALFXGE0MBCifvS6mX+HdzNLtsjMWHunX47qh3INLXxP/Nm2tA75
	 x3tTXCi1+1LJ0vjEqB9LtaAcgzxZKZ1KpPsXtdT6SlYkLqbYPcWs9J3G5WvAqOmhHo
	 E5mWt4pT18eBRmlbY7U1z/Sexxla9jmjfCEK3vAQ3Aft0bFYkOJY+Nwhs5ENHAyziI
	 L6B2lFWDSlu0io4ECKO0dQbfIc5ZD8DXzg6aVCczWjrN+ahA4KjosY4XRgzu6hhhqp
	 rPjht2YQxTuGbw37ce/ZkFtR7kURSvqMvH0G2UpbApknn5tb30Lr4b8xVcVaWcVlMo
	 u3ft1gTtXvg/Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:38 +0200
Subject: [PATCH 24/39] mm/memory-tiers: make alloc_memory_type() static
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
Message-Id: <20261230-mm-drop-unused-exports-v1-24-2b0dde337b57@kernel.org>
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

Commit a72a30af550c0 ("memory tier: dax/kmem: introduce an abstract layer
for finding, allocating, and putting memory types") switched the DAX
kmem driver, the last modular user, to mt_find_alloc_memory_type().

The only caller now is in mm/memory-tiers.c.

Make alloc_memory_type() static and remove its export, public
declaration and !NUMA stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memory-tiers.h | 8 --------
 mm/memory-tiers.c            | 3 +--
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/include/linux/memory-tiers.h b/include/linux/memory-tiers.h
index 7999c58629eeb..a9c3507ff0ad6 100644
--- a/include/linux/memory-tiers.h
+++ b/include/linux/memory-tiers.h
@@ -39,7 +39,6 @@ struct access_coordinate;
 extern bool numa_demotion_enabled;
 extern struct memory_dev_type *default_dram_type;
 extern nodemask_t default_dram_nodes;
-struct memory_dev_type *alloc_memory_type(int adistance);
 void put_memory_type(struct memory_dev_type *memtype);
 void init_node_memory_type(int node, struct memory_dev_type *default_type);
 void clear_node_memory_type(int node, struct memory_dev_type *memtype);
@@ -78,13 +77,6 @@ static inline bool node_is_toptier(int node)
 #define numa_demotion_enabled	false
 #define default_dram_type	NULL
 #define default_dram_nodes	NODE_MASK_NONE
-/*
- * CONFIG_NUMA implementation returns non NULL error.
- */
-static inline struct memory_dev_type *alloc_memory_type(int adistance)
-{
-	return NULL;
-}
 
 static inline void put_memory_type(struct memory_dev_type *memtype)
 {
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 7fc56a8c66518..409fa4505cfbe 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -615,7 +615,7 @@ static void release_memtype(struct kref *kref)
 	kfree(memtype);
 }
 
-struct memory_dev_type *alloc_memory_type(int adistance)
+static struct memory_dev_type *alloc_memory_type(int adistance)
 {
 	struct memory_dev_type *memtype;
 
@@ -629,7 +629,6 @@ struct memory_dev_type *alloc_memory_type(int adistance)
 	kref_init(&memtype->kref);
 	return memtype;
 }
-EXPORT_SYMBOL_GPL(alloc_memory_type);
 
 void put_memory_type(struct memory_dev_type *memtype)
 {

-- 
2.53.0

