Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660106;
	b=3WBrZxooCSTKdfbeAZ30fvfc1p9kVxGgbIbznf1gOrP8LLfuawNvDl4B9ue4xYFRv0zy
	 EKSidOLTRey5s5NlPRRoL4P9wzYSe/JvTPyUpWhCVHkzFmgfGqFqvKelveSvCQYNg7r4N
	 shp1Bqtsn4fWwEDJ9aUUAxVd1FoFZwlQUDk9jW6pJb+o+an8t/zQGdlfjP7ijIsadQ9Sq
	 ZP1JuSz6qzcs83hwTOO6PXrHIdlWj8fKSj0xmwAyW455DfDyJZF2QmE4Gjf+c6cpXpFPU
	 Gr+EygVJbHFV7yQprwUGgzkFUeQVMLKXI/xdsgQwRdKjkDEae6DWM/qmzAd5WIAZU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660106;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=H4Db8Ng9wNuU4mw9luIv6wHsb9kMK2YCnu/LOw0fiWE=;
	b=HJA86n/dNu+ND/XWRN5iB7gNx/QPKj8qHmkNmpVbbw/IRJ6brAIsIeRe7dW/ACkZXYXD
	 rzXPZ+06u2cn3sXhHv3Jr57URK75M1K0p1q+rezw+pKCznGWZlyor/kezHyL9BS8jwyOT
	 13wZa3G5kWxW66BiZASU4Dk5lzir/ay6+y55fPRMqxqW7ymmJYj4h9EaE7451btE9Efx7
	 3fagNR14IrrOVUM2lIc4Ij+j7wXOjaThlnT+nqIsjRBg0T0YuRdoRl08Uzkc65X1+xoYY
	 kTsV8YDi41juZ0QJ1eB310nOFxABU9aFcIebOeB5bEIiw5avH1kPI/Cx06t6MKZu2kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsvR+mYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26F1606A68B;
	Wed, 30 Dec 2026 19:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsvR+mYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972891F000DC;
	Wed, 30 Dec 2026 19:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660106;
	bh=H4Db8Ng9wNuU4mw9luIv6wHsb9kMK2YCnu/LOw0fiWE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DsvR+mYfKoZutEGen8ayZRU/V/MBa1+JMMD9bACfaj80E3POpVXh8I8iMKg2mzFmv
	 qwtN8rM16wv+A85F8M21BdaI3U0LlvGH61GQuE4FJWe/sVvMOVNS9xK5Hrd+KuMdw6
	 qmCCPkM9XamU6yKTdyKJHW18CjYQnXFa1mxTj4EXAKVtNIP/2Rk5PZ2js0jZP/GavZ
	 enGZI/oopeDt5yw6/GUuJj5qe93KAS2RsNBNbw/3X6Qu5jDSzD4eMVrO5FgHgaV7L9
	 e2YrfqrcRwuzm/+6fFOWPYUaub5PKjUri2Sh1ewDKLBZBoT4WruR7BbUuEngeadmkC
	 jbwVrfLdbTdJw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:50 +0200
Subject: [PATCH 36/39] mm/vma: move mmap_action_complete() to the VMA
 header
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
Message-Id: <20261230-mm-drop-unused-exports-v1-36-2b0dde337b57@kernel.org>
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

Only mm/util.c and mm/vma.c use mmap_action_complete(). Move its
prototype to mm/vma.h, which both already see. Keep it available for
both MMU and NOMMU builds.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mm.h | 2 --
 mm/vma.h           | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c95195de03e..2ee8f4b6ed2fb 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4923,8 +4923,6 @@ void mmap_action_map_discontig_kernel_pages(struct vm_area_desc *desc,
 }
 
 int mmap_action_prepare(struct vm_area_desc *desc);
-int mmap_action_complete(struct vm_area_struct *vma,
-			 struct mmap_action *action, bool is_compat);
 
 static inline void
 discontig_kernel_map_abort(struct discontig_kernel_page_state *state)
diff --git a/mm/vma.h b/mm/vma.h
index f6168ad29490d..2ae1478db3110 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -817,6 +817,9 @@ struct vm_area_struct *vm_area_alloc(struct mm_struct *mm);
 struct vm_area_struct *vm_area_dup(struct vm_area_struct *orig);
 void vm_area_free(struct vm_area_struct *vma);
 
+int mmap_action_complete(struct vm_area_struct *vma,
+			 struct mmap_action *action, bool is_compat);
+
 #ifdef CONFIG_MMU
 int mmap_prepare_validate(const struct vm_area_desc *orig_desc,
 			  const struct vm_area_desc *desc);

-- 
2.53.0

