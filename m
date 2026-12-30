Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660114;
	b=JgE8GEIYn0s9hD3kyZvr+bvjnYy6NIzvMS17gQkYrzEhEzDbIPpf5FfdBoZbJhs7mHG1
	 0o5nX4ZEyxU0/pbUi+mfuYWlvLgwkryV7K4kUj/4b3pTGxABU7pwVFWjjBrAvSF1q+39H
	 nvjFyU+kwfkxCxRYmgb5NSg7AdXMxpKqAo2YOR9isTtLrVyf2NbJOl3qri8jNtzw5JMZW
	 umP65gIqKLoqa3PvFZPA6Bx0jqbrqT2Pajm4E0a/ccJXWjbAO8YcTLrXEAOLvp+XSK4KY
	 HrZnOLGztJe8HtdPBbEe68o9jGAoBIFRBghI0xcZ6+AD2Tjrfnih4KMDLBjyvLsm98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660114;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=h/XlNdesk9l1Sbukcgs+Yd8ihZ2QqYyUbKNY9Lk1uT8=;
	b=Kk/A1SyRE0JL22XoJICwYnhW01Cwz3bCXMtt8wA8bMkoVYCImHIvlYg/ZWbTtNA/zzU/
	 YQ5zLgGEU6nQMiOPELvzU2z+8eqJ1IeZtG+wd7Vo3rVwrJUkvSgOe1+hcgX0bcdL4LxcI
	 B5E0zwGKSGFn02Bc8oboc9U125qbHbz1r1ARBGKx1ib/3EfD3uybj2mNrtCjbsJVJXb0O
	 kNuXysjZx19xuDnYR7fj7EWkZl+zcy9nK6Sc16+gdPLoA/T95Vu6sRZRfBv4Drg0HLWQz
	 fE7gPQlzDARyZ9GV0Firj6TePPp1DQ5P1KQcrLVCHx54zsPRrY8f1mQIWfphSqyG/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyOAOg0u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B9606A31F;
	Wed, 30 Dec 2026 19:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyOAOg0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00661F000DE;
	Wed, 30 Dec 2026 19:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660114;
	bh=h/XlNdesk9l1Sbukcgs+Yd8ihZ2QqYyUbKNY9Lk1uT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TyOAOg0uMyO6qOg56+3sj+ibjNyUmgGB5nhbEW8b44epsWN/pLvHFUqZ2+BuG0pna
	 VWUihnRXSshTBGI6fKCLB+j9wzZZkizVQmMpsc7CDWUCPLTjyrIRDtL1PSKn3Rtufl
	 KUQ4E/dWY0/rOMumrSgq1VdGo1vu8GzwTwnNhWekKW4BmvRw5T9QeZq7grTGaQM2g4
	 sKbzMi77YbWB/xibXrH9Ct3ujDPI4A1wYRxAgFJLMNAkAX3ZHvZSpqS/vy/ILzHmy0
	 y/nZP/h73/SYdRnE1j8YMbBy9S/CnW3foD1oPoQn3sovAjSMRXqi4zuJdSiiIDwrJN
	 xX24NO/E3TYgw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:51 +0200
Subject: [PATCH 37/39] mm/vma: don't export mmap_action_complete() to
 modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-37-2b0dde337b57@kernel.org>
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

No in-tree module has ever used mmap_action_complete().

Remove EXPORT_SYMBOL(mmap_action_complete).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 009d8ff85b1b7..563d88d1e202a 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1597,7 +1597,6 @@ int mmap_action_complete(struct vm_area_struct *vma,
 
 	return mmap_action_finish(vma, action, err, is_compat);
 }
-EXPORT_SYMBOL(mmap_action_complete);
 #else
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
@@ -1639,7 +1638,6 @@ int mmap_action_complete(struct vm_area_struct *vma,
 
 	return mmap_action_finish(vma, action, err, is_compat);
 }
-EXPORT_SYMBOL(mmap_action_complete);
 #endif
 
 #ifdef CONFIG_MMU

-- 
2.53.0

