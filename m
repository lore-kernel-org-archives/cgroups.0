Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659991;
	b=zO5CURIQ14WOx0ghDlgLfR0etmXAVyqk2d7vdtS7eW73HJ8lSCXQ9M9Fh8E+Otjl0Bet
	 O938YCqNODEI5g/C+5zUoqrMJbjLBjPUpxlvAUhr99gnBFFUMY1rq1NCgV/DBbwysjoDR
	 S9siVDCD53ZcxKcREQPdzIJyUeEmWvoXzQdDyqBuzZLhEjMz6Xa7OE/ThewW+a0+qYAlh
	 KanJcWbQhtaV6YVVj3aIBD6SvyKwlJhlgZYspA5V/wQawWVzNylROSLpTqMhiDWYcEX5y
	 cGGx5MY4kiqWFjks7Agm7x8CYK6Lpd34f2j+GVkluAkLqb+i3BHX/K+cj8yjYtx0aHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659991;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=phktM2jQ/vzLn5lokyUobhxTs+7Vv/KzNjroFoB+wdw=;
	b=Acu+2llSwBie9BhONGfGZ66JQFSGtKFOgyMuJKHfp5JoZ+3ajs/Fw6ZVV/b9nVaBu8h+
	 X2lwlocmd/TfeDlSYWnuxZ8D9DlCOtbBqOrBv+4TDfGAbSdT2cpRthUGNeAx9bWyiuO/1
	 YJNEzWQk2sQernjDKBviOz4fNin4/xZF5WFTjd+LGUnTZRpQyPzLG27w59hVshbuJCJZm
	 OiHDfPX1DoWlMvIHFKAVkuWUoDt1Uq4CX+fNLULWHYv0KlNLpwOHkJaITct/xMztDzKR+
	 yYE1tQIpT0wj8k7V2hDTRfWQSbWbwCPpMXwelpsc5kTA8hIDISjV8uTRi4zFfsHe4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpYeU7of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37149606A693;
	Wed, 30 Dec 2026 19:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpYeU7of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526871F000DB;
	Wed, 30 Dec 2026 19:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659991;
	bh=phktM2jQ/vzLn5lokyUobhxTs+7Vv/KzNjroFoB+wdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bpYeU7of4XmN28QMb4yXZ9cAJVTB8il8lJbuC2WH0bXXGqhr+Y38peQinf9cfQN40
	 0mbtWUF/RENpt+5yd3UjLCKzap1MHQhj/4fB5qqQgkIbFvG+jQZ69QUeGvXV0xXx/G
	 FT1rnlL5umOEVcfNvxP+lNieGnSn1pK+7fE67Mls4rfoC2I8EO8ReVDHX9ZoEVjP9p
	 T8Ln0exWVaPdHW5spfhuhbnJzfh8D2PHkn68QtkgG/WQAs+UIWvYI70eZjF0IvmHtS
	 6IloATPBOWDYyGwy+9HOPlvFw6VMldjEraGHb3FBAWR7fPYT07RgsdU0Bp+s/8Iol2
	 gRzQFN0RUCenw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:36 +0200
Subject: [PATCH 22/39] mm/memcontrol: don't export get_mem_cgroup_from_mm()
 to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-22-2b0dde337b57@kernel.org>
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

No in-tree module has ever used get_mem_cgroup_from_mm().

Remove EXPORT_SYMBOL(get_mem_cgroup_from_mm).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memcontrol.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c5614..f03941b67e7d3 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1243,7 +1243,6 @@ struct mem_cgroup *get_mem_cgroup_from_mm(struct mm_struct *mm)
 	rcu_read_unlock();
 	return memcg;
 }
-EXPORT_SYMBOL(get_mem_cgroup_from_mm);
 
 /**
  * get_mem_cgroup_from_current - Obtain a reference on current task's memcg.

-- 
2.53.0

