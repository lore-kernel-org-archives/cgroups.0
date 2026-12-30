Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659999;
	b=lrc3yOeWDMq0LtGnlhsHiE7VugdS6T49ZSAPTU4zakhKYPHD40Xvp2akHZLHJQQQxHdt
	 kFu5/2KPq1Wgh3rZGT5M6mhXoGDR1TY5weMyj9wNWw2r0RMDUjfmdJMLltWIijSULAvm3
	 L42ZgZdQMeQC9jvJGcnpkZ9rGh3I1lTyUWg/CPPhJLl7Aq4aJM1qey8rqpLEuDYYXKLYB
	 ZQSlv3qhB3i6GBBTCsBKlOUhwwkeB8hoBzGBhj4hdLDmG6rePuBkZfwNqa/gZtuESKcm+
	 OhjtrcdiTiNQ/2s2jC4uYMP442doNnJUdm47jPS36iUWHlrz45mQuBubdzzTZRKBhYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659999;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Zo1Q1cB6ivG+IpISKogpF39cZX8+neW4ZcgEnM2Ar/I=;
	b=yFRFdrtshBiFpGjsc5QJ39ZhNy+9Z5Mu897BkCo/edkicr0SBUYZ2GBhLqYGa+Cf2Zzv
	 PfOzrWXGoEkqTfwvbW3Pa3fEhorYglS7oEks6cNs3594JpuMFT9y03ODx/EYZ7ACcdOhH
	 JLlxFfz6BzyE2x0QTDxX1d90mrRJbBxB5bgerr/+QlKWyrJbclG4XZ9LGwDXYKzjVUrS3
	 KsY0MuAKqPgLhF+XFKDiiBaKhCwse0UCMVvMkWsSuhhUt8bV6K8Xw85GuY7i9TAXfvUJC
	 pE9ZxhwP5asU1SnhgGGQ4gLZcL87ZFNM1YC6OvgbC0Kk8b2UseLdw+WS8hPda6JAM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2IqnnBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E58606A684;
	Wed, 30 Dec 2026 19:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2IqnnBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3F61F000E4;
	Wed, 30 Dec 2026 19:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659999;
	bh=Zo1Q1cB6ivG+IpISKogpF39cZX8+neW4ZcgEnM2Ar/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W2IqnnBnnhfYOvYG+nF55oOzCcar23WQwYGjf/M62LOkpiXZ+bMIsyBeEel69EX+S
	 7NVcmSefpsXopcQHiN4kEkSweZgABDoq/7C5nRXV3RHG+w14+JvEJ93QLyf/hF/iuc
	 87F4dN8BvoxEEqqHJfEas4sQhdKANdklqcUsgt5g1uCfkTElJLHVgIF9RVCmrhN4Z9
	 sEBS751IBuFv0PCxYNHsIWds/yhhIdQjN1LobpeXIYBfe6UW+KswShR9tjzYkgodVE
	 B1uywrVc1EQjjS2DofYfodkDCF7GCmvJ66Nu+Uidan326bFWiFX6l2uIZzhboMbTJA
	 EkFLDncaTrNhw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:37 +0200
Subject: [PATCH 23/39] mm/memory: don't export vm_insert_pages() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-23-2b0dde337b57@kernel.org>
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

The AMD XDNA driver was the last modular user of vm_insert_pages(). It
switched to remapping buffer-object pages in commit e32e83a6c5ec0
("accel/amdxdna: Remap BO pages instead of using vm_insert_pages").

Drop the export from both the MMU and NOMMU implementations.

Remove EXPORT_SYMBOL(vm_insert_pages).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memory.c | 1 -
 mm/nommu.c  | 1 -
 2 files changed, 2 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 642cc61cc496d..6ed03dc7428c3 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2673,7 +2673,6 @@ int vm_insert_pages(struct vm_area_struct *vma, unsigned long addr,
 	/* Defer page refcount checking till we're about to map that page. */
 	return insert_pages(vma, addr, pages, num, vma->vm_page_prot);
 }
-EXPORT_SYMBOL(vm_insert_pages);
 
 static void __map_kernel_pages_prepare(struct vm_area_desc *desc)
 {
diff --git a/mm/nommu.c b/mm/nommu.c
index a971c12f27321..0b4de2c93a529 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -353,7 +353,6 @@ int vm_insert_pages(struct vm_area_struct *vma, unsigned long addr,
 {
 	return -EINVAL;
 }
-EXPORT_SYMBOL(vm_insert_pages);
 
 int vm_map_pages(struct vm_area_struct *vma, struct page **pages,
 			unsigned long num)

-- 
2.53.0

