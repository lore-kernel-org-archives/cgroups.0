Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659810;
	b=s2JdcFn6ms42dq1t1UznOJ3axOwjJvorev+XltRwVXnZCNeRa6l3EUcgom54FbYUD4L3
	 H0udfLZ4weZd3J1qtAPPCtplg/XAxNWZ/SSXifM42yDfLaUSBce24mVuX/vj5sSpA7E9d
	 FQwJ4uY7NRxR7PezXrm3eQDfEFAwvhtyY8NBUH7Zx6t/glksH/V+eLa/mkSorrwgG3THS
	 HmbTB8GGMEBFjeCHZMYF0UvmsbDDJv+vxwICkEGA802ah0vTJuntPi0bKx0YzJ1QCuZOu
	 S56aOwW2ZrwATdPTosb4N0nbe8ltQQaPhDLeMY8ysJZGKvm6dJe5qcota0CGnWLyzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659810;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=n8XnO30gubKoeGQByw1qne3ktZc+m4DMY0dpVGnfbqQ=;
	b=RXaNRFUzdZLmS27ao4RkHvR/KZ7OxpuNpEUYICvHZwHxpO9sSTyd657o9c1OVWZgnuTs
	 KVgVujD8bCmLM0q5Roxo5ivZrFReAgEfKfOCh2+rIL4e8KSm9TtUMpeaqrl+vWEseNSKa
	 R+IHnNdXSyDTboIBH+2lobhXS9lekKPfQxuDKutsiMIYQRnqgiwNWvcu95Bz4VaOYjT+1
	 f7LI5WFCSW/gnGJG7BRBS0JKmu8Lxv3VhMUl+aoGXtHB8swiOpr+4GgANpI4rXjVXWMXk
	 EdlmTAgRhyvT1nggV8W0UEsO1wZ18xrZFV3epgPJF0VwZ8AP5CPuhAiixLHk0OBdZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmaLYsOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608DA606A31F;
	Wed, 30 Dec 2026 19:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmaLYsOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B56F1F000DA;
	Wed, 30 Dec 2026 19:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659809;
	bh=n8XnO30gubKoeGQByw1qne3ktZc+m4DMY0dpVGnfbqQ=;
	h=From:Subject:Date:To:Cc;
	b=mmaLYsOgSxWL+DjM1c+puGNEt0NaOSs3XTJhcUykmywDiuGHkWVajclFFHrEn6pid
	 jZn2mlHEBaIr7mV40PqzqFVR0YyGnz2mxKP4reRq6aYsqPwjVIl59KK2qE8tiDusxP
	 EKqhG7QCFGWwFYL4lG6IFl1+CcPPo7IHTRhIXgoe+9ccwTpeyfJx5FRDeL5kl3/+Zz
	 1ifJsEoF+IWqEGYkdYTUo/MNOhTIlrf1xVkvPqpdJ1EGOmdSqZwF9J6RqyjN5fkQwp
	 CWgjDN5Za59nbc1DB9yRY/yzUjMIwLJOrlA5cxwPpLGDYt5AkFhK1wmKvb+mccrUlP
	 2NvUTWZYs8rzA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 00/39] mm: end-of-year tidy: drop unused exports
Date: Wed, 30 Dec 2026 21:43:14 +0200
Message-Id: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwqDQBAFryK9ThNHiSG5SnAxn1Y7MDPSrUEQ7
 54xWdbjVe2gJEwKz2oHoQ8r51TAXCrwk00jIYfC0NRNZ5q2xhgxSJ5xTatSQNrmLIvi3dyMG0L
 bPZyFIs9CA2+/8Kv/s67uTX45a+fDWSV0YpOfzikLj5yu0epCAsfxBQEXhMqaAAAA
X-Change-ID: 20261230-mm-drop-unused-exports-7151bfd369ba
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

After looking at Paul's patch [1] that restored CONFIG_BPF_SYSCALL guards
for copy_remote_vm_str() I asked an LLM to check for exported symbols that
are not used by in-tree module.

It found some :)

And while on it, I made several functions private to mm and several other
functions static.

[1] https://lore.kernel.org/all/20261230113900.536865-1-pmenzel@molgen.mpg.de

---
Mike Rapoport (Microsoft) (39):
      mm/page_alloc: don't export __alloc_frozen_pages_noprof() to modules
      mm/page_alloc: make alloc_contig_frozen_pages() private to mm
      mm/page_alloc: don't export alloc_contig_frozen_pages_noprof() to modules
      mm/page_alloc: make alloc_contig_frozen_range() private to mm
      mm/page_alloc: don't export alloc_contig_frozen_range_noprof() to modules
      mm/page_alloc: make free_contig_frozen_range() private to mm
      mm/page_alloc: don't export free_contig_frozen_range() to modules
      slab: don't export kmem_buckets_create() to modules
      slab: don't export kmem_cache_charge() to modules
      slab: don't export kmem_dump_obj() to modules
      slab: don't export kvfree_atomic() to modules
      mm/filemap: don't export add_to_page_cache_lru() to modules
      mm/filemap: don't export kiocb_invalidate_pages() to modules
      mm/filemap: don't export page_cache_prev_miss() to modules
      mm/filemap: remove unused replace_page_cache_folio()
      mm/gup: make fault_in_writeable() static
      mm/debug: don't export dump_mm() to modules
      mm/debug: move dump_vmg() to the VMA headers
      mm/debug: don't export dump_vmg() to modules
      kmsan: remove unused kmsan_poison_memory()
      mm/lru: don't export folio_add_lru() to modules
      mm/memcontrol: don't export get_mem_cgroup_from_mm() to modules
      mm/memory: don't export vm_insert_pages() to modules
      mm/memory-tiers: make alloc_memory_type() static
      mm/memory-tiers: make put_memory_type() static
      mm/memory_hotplug: don't export try_offline_node() to modules
      mm/mempolicy: don't export get_task_policy() to modules
      mm/mempolicy: don't export nearest_node_nodemask() to modules
      mempool: don't export mempool_free_bulk() to modules
      mm/memremap: don't export get_dev_pagemap() to modules
      mm/migrate: don't export folio_mc_copy() to modules
      mm/migrate: don't export folio_migrate_flags() to modules
      mm/migrate: don't export folio_migrate_mapping() to modules
      mm/shmem: don't export shmem_mapping() to modules
      mm/util: don't export copy_remote_vm_str() to modules
      mm/vma: move mmap_action_complete() to the VMA header
      mm/vma: don't export mmap_action_complete() to modules
      mm/vma: move mmap_action_prepare() to the VMA header
      mm/vma: don't export mmap_action_prepare() to modules

 include/linux/gfp.h          | 11 ----------
 include/linux/kmsan-checks.h | 16 --------------
 include/linux/memory-tiers.h | 14 ------------
 include/linux/mm.h           |  4 ----
 include/linux/mmdebug.h      | 12 ----------
 include/linux/pagemap.h      |  2 --
 mm/cma.c                     |  1 +
 mm/debug.c                   |  2 --
 mm/filemap.c                 | 52 --------------------------------------------
 mm/folio-compat.c            |  1 -
 mm/folio.c                   |  1 -
 mm/gup.c                     |  3 +--
 mm/kmsan/hooks.c             | 21 ++----------------
 mm/memcontrol.c              |  1 -
 mm/memory-tiers.c            |  6 ++---
 mm/memory.c                  |  1 -
 mm/memory_hotplug.c          |  1 -
 mm/mempolicy.c               |  2 --
 mm/mempool.c                 |  1 -
 mm/memremap.c                |  1 -
 mm/migrate.c                 |  2 --
 mm/nommu.c                   |  1 -
 mm/page_alloc.c              |  4 ----
 mm/page_alloc.h              | 15 +++++++++++++
 mm/shmem.c                   |  1 -
 mm/slab_common.c             |  2 --
 mm/slub.c                    |  2 --
 mm/util.c                    |  6 -----
 mm/vma.h                     |  6 +++++
 mm/vma_internal.h            | 14 ++++++++++++
 30 files changed, 41 insertions(+), 165 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-mm-drop-unused-exports-7151bfd369ba

--
Sincerely yours,
Mike.

