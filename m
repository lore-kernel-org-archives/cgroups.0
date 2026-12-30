Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660123;
	b=iQvziaU6q1wJMiSn7aWyI87dGVq/AHp79foTUE2gAwdNQz5MzLgejf/TmZLr28f5kCp3
	 H3Me+V4LXIVzhoQAb7jjI5ugl7t4AGcaaZnaoY+bXeP6ziqCFk2zcH5izT+fyHKQat+U6
	 kJF2O3TDIxOTcInp89Z1206pn4HZuVnA8rfNGi/ECJ0g7T+v7m/ZG6MKYV3O+7SkqvkV+
	 0pSjuUCFYZIRBvgJA8GIjjD3YnaNjh2xblkiaBtAHWyLZrUshjqtLa8/EzE0P/j1jPKOU
	 WjbGv4193hlgy2/NeFJZc8GQoatetcmFmibCUBNd5QTvNJ5zSkR8GFF8xU4aeW/sBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660123;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=qjaNerF6Km3HyzDkkV5lgLpmp6HyscFwj9g8I+5I2cE=;
	b=EgZ+Cvf4jvg/miWBmysZG5+HWMhUzU8cwvxXw5I9WSwunnRqV9GHCXRk9O17tdogLxCo
	 wCLD9zork0vMGKJGr0Lkx0+wPC2w65YJzHKyIeP4NTjBRCDNCHRv3/jQ+aRidfgZNDeQ6
	 SDzsG3G6xNi0oxTV78S4HI2U2gvTCDv4wvYr8KjvY9pAwGsJlhf7PvDjH4Qg85X5fyduu
	 eH5eVBRg+TdrjxlZTpQ6UfYEpFYTHaGvNhwvb6BVm2bQkXdlwmie64PgMTGf5lBKx9bFO
	 KDBkWzUqSrNq/z4q8ghEEi0wHYsr1unyuUzGSKZLkzQkfWQmuu+uPw/Ea45CkFdAkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeSHjiIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C2F606A683;
	Wed, 30 Dec 2026 19:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeSHjiIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142C51F000DA;
	Wed, 30 Dec 2026 19:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660122;
	bh=qjaNerF6Km3HyzDkkV5lgLpmp6HyscFwj9g8I+5I2cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WeSHjiIsMq867/JROGowhCtAK0jOCzZtl12m66ZBFpXhoJwQKQIHPDtJ4ce+4ZrQ1
	 FvZMhT0Rt/yY0KBT6jyq3nJXE307vHx86t0xSK3f3xaKfSL18WDIepOVWqlt7N19f4
	 d/w2ep35Mzp4z/DkYdQi5PXhdgiPLgE2DFLGovXWbCJELDTnxTOGlqULkv77ykUGPz
	 HZ8IdtAsajjZqBRbR6K4lDCxp+6fPqZVsEJWMON27JRmDYPnPqi6SfnDTaeOF1d6CK
	 G3Z+Ga1rTbMbhs3B/AlShpMjIRZ+m8jtouMmS3BWWY8RNEMrD5HNjDax7ynerSwuDk
	 nMmzg9lVSNXyA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:52 +0200
Subject: [PATCH 38/39] mm/vma: move mmap_action_prepare() to the VMA header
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
Message-Id: <20261230-mm-drop-unused-exports-v1-38-2b0dde337b57@kernel.org>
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

Only mm/util.c and mm/vma.c use mmap_action_prepare(). Move its
prototype to mm/vma.h, which both already see. Keep it available for
both MMU and NOMMU builds.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mm.h | 2 --
 mm/vma.h           | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 2ee8f4b6ed2fb..aca2d7c2658c9 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4922,8 +4922,6 @@ void mmap_action_map_discontig_kernel_pages(struct vm_area_desc *desc,
 	action->map_kernel_discontig.ops = ops;
 }
 
-int mmap_action_prepare(struct vm_area_desc *desc);
-
 static inline void
 discontig_kernel_map_abort(struct discontig_kernel_page_state *state)
 {
diff --git a/mm/vma.h b/mm/vma.h
index 2ae1478db3110..8930b15be5139 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -817,6 +817,7 @@ struct vm_area_struct *vm_area_alloc(struct mm_struct *mm);
 struct vm_area_struct *vm_area_dup(struct vm_area_struct *orig);
 void vm_area_free(struct vm_area_struct *vma);
 
+int mmap_action_prepare(struct vm_area_desc *desc);
 int mmap_action_complete(struct vm_area_struct *vma,
 			 struct mmap_action *action, bool is_compat);
 

-- 
2.53.0

