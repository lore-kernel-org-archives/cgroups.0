Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659917;
	b=vd0vmFZR2pmrUXUKUAQOg2tCYMo8UkgliFwbP6asG/PKrArFfa7Z7LTMcZ5lG6x5+tU5
	 zMSbb/CIspmqkM360neXc4+iz+zUJbuFKRRuswy/1EKHHLtnkFnyA1jR5cL/fInp7QdnZ
	 4wj8o1p/EfyIuS+KEE40uWTXx93/zHFmfB0U82y9FOPe+UwSvEi98MKj5Pft32NccnVnB
	 b+sfLIfg8db4e/d0xWGux7vfgaryLRHB3QRqzcDY9FftItjfnmyI8x3VGgtHfwsn7YF/1
	 j6lkADUl1YuGfhG1XHr7EzWdAqUKtjFxSj7FA6PMkjb1tU9LulyHFhURncgo4XQqfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659917;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=S+8/OLj6i9723/81ZCJbicofHoVz19Rsz3XjPFcMTKg=;
	b=KWCp2scjwdTSkhyjWZd6/bc10Q3BfDwzuSg9w4p894WxeUFMpkwKrYigKns2Ncz6ruGv
	 D/9FP9+jUjWWYGd3jmXFl/ms6fGnnrlIfDFZ/77siRm3EiWH7sksaxm8+Pc43ludcbPl+
	 OSIqRNWnvjo7EgJTODpYVi/tXNYqwVF61n7LPsVvf1QFpbBL9uIm65i+oKH2vO2LJtCQC
	 aeYonz10PYsi3/qIFNf/TFSyGQN5uAg49zdrhje5xxJ4N4M6cMSRhdXN2J0wqXjiBVk3z
	 xWiUcn7tYC7LdaLk6QmVQNV8H/mnQ7EGqmtJEhavdPM9gq3BdqCfjqmeIPA11EGGNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hENegfHs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB8E606A683;
	Wed, 30 Dec 2026 19:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hENegfHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394121F000DA;
	Wed, 30 Dec 2026 19:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659917;
	bh=S+8/OLj6i9723/81ZCJbicofHoVz19Rsz3XjPFcMTKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hENegfHsBu+9GiE+LlmEAma9GrYZR4XNTn7m0Qi8ooTf8GU0388T3ucxC1reb0wus
	 HGTWKi57NDArKXrkCmnAr3ieQvORhc3VhAdh1kFm6RqNb0ybn+GHIaWb7WPisSNMrP
	 uUcwuPplWPf0eDgiP1CiC3fpOUZ0SCtJrxx8P2s+lU6wmqRXzv+617VzMFtMzxMnJ+
	 gldVfcVV/4MZ90+ibFWLVndakqZp6/lbPETpIdZTc/P+QzuVYak2Vi/IOOBpDwqdgU
	 54zwPSXZAxJqvgZRmBqOIKSMtGCtLlMTeiLyJ5pKwzNV3uVofHrdM4Jafw66dsRJdF
	 JeDVk6xEaSvTQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:27 +0200
Subject: [PATCH 13/39] mm/filemap: don't export kiocb_invalidate_pages() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-13-2b0dde337b57@kernel.org>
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

Netfs was the last modular caller of kiocb_invalidate_pages(). It stopped
calling the helper in commit 74e797d79cf13 ("mm: Provide a means of
invalidation without using launder_folio").

The OCFS2 reference is a comment about the failure path in built-in iomap,
not a call from the OCFS2 module.

Remove EXPORT_SYMBOL_GPL(kiocb_invalidate_pages).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/filemap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index e23d36b6145ba..f1b083d825ce6 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2998,7 +2998,6 @@ int kiocb_invalidate_pages(struct kiocb *iocb, size_t count)
 					iocb->ki_pos + count - 1,
 					iocb->ki_flags & IOCB_NOWAIT);
 }
-EXPORT_SYMBOL_GPL(kiocb_invalidate_pages);
 
 /**
  * generic_file_read_iter - generic filesystem read routine

-- 
2.53.0

