Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659942;
	b=l7Mm1AhW+0pJEhSHOCCbchu0OuY2fOXLsQb5CsqiIH3C5FqfuLIPwzD9vasgqhyeIPqu
	 yXhS1XEMV0sa2JHSRWrl+Sa8t0v2exwtVBfbufbFfa9X15mkwvpfnNlYizkfNYVY3rHws
	 M/Ceymw5306hTYfQzyeOUSXZKLOX1kgK6Ehyw+6XHXhgQ2ebOjoVhwluKfP5ooKWFFGYK
	 rzDkLOKhOufdg5sYefAzy6DxNEHJ4Pjk2HCwoentc19IFgXdUUqlLubaqnrd75a1e29ix
	 +fsqiHqZ/0+b+b4XwcyWHtqm5ZWyRRf4CzJoziE3eap2uPUBQpM7jj1s4N6WnH5IPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659942;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=PSyh/zCZ7NDa+9Tm71R/DG0twT4iE/7n7DwE0G5u58w=;
	b=uZjPwTgFei5eCsAUD7uhdzel7avWYV47xaFFpuq2rOWukCv70MRmBuAQiFyozOLI4WjK
	 NbkptQdhnZWyFHtSw9Fv5TxGt+GetPH/GZmDE/K5Q31mUXRyfHMkmSKRy4DcLwX5C6meo
	 K/lvv4UvPgOBw+GBm6R7nIbGzfE7DF/AnueUb2qkPjzhc5kjRtY4ovj1a4WvhsKeEqLIU
	 sdpw7H2bpGRq7uyT0kkba9/qxFxYv16pXFzzwoXsmV1UMt5WvSSnPmPCIG8mEzHCLcuYM
	 X0zBsIXZsxuZR25hGI+gRHbVV/f7SjvlVUb5DCH0I1P3di+gFoIKLF8bQVVZIWWT+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiZU+YPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F670606A31F;
	Wed, 30 Dec 2026 19:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiZU+YPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E500D1F000DB;
	Wed, 30 Dec 2026 19:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659941;
	bh=PSyh/zCZ7NDa+9Tm71R/DG0twT4iE/7n7DwE0G5u58w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XiZU+YPcNlVb5ARTMfRw4rQbCX5PXPbfCaVMbFRyRGVJ24DYHckwSoZXZsOMXaPwD
	 lYP7sQ/7GC7GGT8FNcu0tZ/WKk87OfRTAOyBijeG2C6d653x7HbWn6a/Ba6h0G3tri
	 hCKFO3iVliCTrJQKq0fa2ACwgHHRhoRlqUYpTgaYOF5TixfVGNvnwfMbZtLo9SrT5y
	 LSDaDhbyvm3qEbbuibiNVxOmOEAqDv3qcSdSA/naPWE0OV0hB3Qt5q/AUtNNZ4nwT9
	 srMmoqKPKjGN/ArFY8HfSK0LeqPFhifKmLdO85BOnbWQc89ulbjYKAQ9JFVHbaodIC
	 zqKjsR492GQig==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:30 +0200
Subject: [PATCH 16/39] mm/gup: make fault_in_writeable() static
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
Message-Id: <20261230-mm-drop-unused-exports-v1-16-2b0dde337b57@kernel.org>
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

Commit f2c61db29f277 ("Remove bcachefs core code") removed the last
modular user of fault_in_writeable().

Its only caller now is fault_in_subpage_writeable() in mm/gup.c.

Make fault_in_writeable() static and remove its export and public
declaration.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/pagemap.h | 1 -
 mm/gup.c                | 3 +--
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index ce9e56454bbf9..725be392781dd 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1282,7 +1282,6 @@ int folio_wait_private_2_killable(struct folio *folio);
 /*
  * Fault in userspace address range.
  */
-size_t fault_in_writeable(char __user *uaddr, size_t size);
 size_t fault_in_subpage_writeable(char __user *uaddr, size_t size);
 size_t fault_in_safe_writeable(const char __user *uaddr, size_t size);
 size_t fault_in_readable(const char __user *uaddr, size_t size);
diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a397..841c300b7d200 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2157,7 +2157,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
  * Returns the number of bytes not faulted in (like copy_to_user() and
  * copy_from_user()).
  */
-size_t fault_in_writeable(char __user *uaddr, size_t size)
+static size_t fault_in_writeable(char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
 	unsigned long end, cur;
@@ -2181,7 +2181,6 @@ size_t fault_in_writeable(char __user *uaddr, size_t size)
 		return size - (cur - start);
 	return 0;
 }
-EXPORT_SYMBOL(fault_in_writeable);
 
 /**
  * fault_in_subpage_writeable - fault in an address range for writing

-- 
2.53.0

