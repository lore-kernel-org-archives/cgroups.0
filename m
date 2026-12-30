Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660016;
	b=B2UCz5HCpIIrAoVccUpdSgUNA+C2hzRNyj6hCh1w9DsFsjxKJutvqaS+JOXY3Qv6JwTI
	 608+cR57UCSTOvumsAbAyEqjJtAu7OrJCEjtPWhreqJeYU3aSL1Sa9G8bht1LK2OTdSFO
	 wHJJrblFdt02LcKT3O6mVqRYNlgVchUcfHUvCo9cHjw9iQinwiupuDjrkCeYfn5LyD4m+
	 /2t4uBDodeIXIRByEszzoDmeUzqF5GfcfcQ4IST2b6UOeK58xSYRqd8neBZ0uO5/+4E1m
	 3/taNm9h6LfKvB6BoqNfNCUj8klOX78bYBqYHMp2m2NiBkWrqZXiclHaXBZdV5lg5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660016;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=vuICvpPxd0yXSyqU89w0AzdxdpviR5Zri+Ph586dSRc=;
	b=MKpPxKaj2WN6ZLlo4HUvVj1Cf/utjEE5vONpZUQJILHDdUCvbVdfi2F/j9mkyKPJMqSR
	 YZ45yED5ffKHHQ/aOUdBDWL9dtCaUzr9yRGS1pSZyN9BbDhboatVI3j/yvuEoQ89x1zJf
	 zu3EZzgGhvsIUv+a/odp2ipK4eKZOcmd74Jo/CkjEGi5sSOYfxOeb4Sm8ziksizPNNdkz
	 TMBLouQoWaIAt+Rn+SIeqD7Z6Ud0nbPnTUQLUtV5pbi2X69+XrMjLjSVhXfWiQ3jz6dtN
	 VU+CDXxTI63UP6lz6SUiPDjicoN8D4YiI7lp/xTseyXio0XPC1fSrpsLY08mQ08AaXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3mLbtsQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2335606A31F;
	Wed, 30 Dec 2026 19:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3mLbtsQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099F01F000DA;
	Wed, 30 Dec 2026 19:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660015;
	bh=vuICvpPxd0yXSyqU89w0AzdxdpviR5Zri+Ph586dSRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Q3mLbtsQFI69FMhg8LUE5+X0YxrtvW90gV8BSSrr49n8aTS/O90tLkGNJBGqTqw7/
	 IA2ILtQV+Q+YEshj6dKeQrgbujV9W3o+nYvLlRAjt3WrkwsfDLLecjw1JxgbgUve/i
	 TFqJDHPmyQ/xYaOA9+phov98i2ObUWdiH6zJRKKFbQLlf/PsgwgqcCSk8z0Ds0z2KV
	 HkLqXUvDrW4QgCUXaOYoM/bFxQ2mLKxZvh4WakEVRsjvYMjUcgW9ffM319xBuohvs1
	 Pql815M3E0YuHBUa2LxQL0Oy+lj8pD3hwtQbJoqaUwMk4c6+qnAjONDU05SFeGPEDD
	 9Hzay3IbXwT2Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:39 +0200
Subject: [PATCH 25/39] mm/memory-tiers: make put_memory_type() static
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
Message-Id: <20261230-mm-drop-unused-exports-v1-25-2b0dde337b57@kernel.org>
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
kmem driver, the last modular user, to mt_put_memory_types().

Both remaining callers are in mm/memory-tiers.c. Make put_memory_type()
static and remove its export, public declaration and !NUMA stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memory-tiers.h | 6 ------
 mm/memory-tiers.c            | 3 +--
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/include/linux/memory-tiers.h b/include/linux/memory-tiers.h
index a9c3507ff0ad6..a5db4a095382a 100644
--- a/include/linux/memory-tiers.h
+++ b/include/linux/memory-tiers.h
@@ -39,7 +39,6 @@ struct access_coordinate;
 extern bool numa_demotion_enabled;
 extern struct memory_dev_type *default_dram_type;
 extern nodemask_t default_dram_nodes;
-void put_memory_type(struct memory_dev_type *memtype);
 void init_node_memory_type(int node, struct memory_dev_type *default_type);
 void clear_node_memory_type(int node, struct memory_dev_type *memtype);
 int register_mt_adistance_algorithm(struct notifier_block *nb);
@@ -78,11 +77,6 @@ static inline bool node_is_toptier(int node)
 #define default_dram_type	NULL
 #define default_dram_nodes	NODE_MASK_NONE
 
-static inline void put_memory_type(struct memory_dev_type *memtype)
-{
-
-}
-
 static inline void init_node_memory_type(int node, struct memory_dev_type *default_type)
 {
 
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 409fa4505cfbe..1a22484e05df1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -630,11 +630,10 @@ static struct memory_dev_type *alloc_memory_type(int adistance)
 	return memtype;
 }
 
-void put_memory_type(struct memory_dev_type *memtype)
+static void put_memory_type(struct memory_dev_type *memtype)
 {
 	kref_put(&memtype->kref, release_memtype);
 }
-EXPORT_SYMBOL_GPL(put_memory_type);
 
 void init_node_memory_type(int node, struct memory_dev_type *memtype)
 {

-- 
2.53.0

