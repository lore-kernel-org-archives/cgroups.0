Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659834;
	b=pDKWyi27xK3TMa5xyyzhz418+JhlzJAOze4jJf2wE5OeXVuCX9vgutuqXA8T0JPdE0bZ
	 pBAt1+ng7TUk8sVyDnJvgu+v6zaIDj+nik9tR/TRpqcj525xJPF0jIITgz1w3V++ElReT
	 Y46RsxEHqMU9yjqgtbOfGuK4upa+xW7V8tsTTwXjc5D7pPxE7i7lP/g0aMeWbyr07AHAC
	 bo1JuADbCCuTjmC7C/1esFQOgd/DGGAhdulkLDph7DESGmGErQlAGyex5BNuYTwd8Pw1Q
	 hlgNjw6sTsWjePGi7AlJD069dCvGNjgtWlmeofg9id9B8dQD/G2/bdD+zndVXF08XMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659834;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OForhDC0uezubNUNWj7UA3pPhgMZPGPbSVjKiSQ8QJk=;
	b=zkvLpF2WQLnG3OcyM8JJyAyE53zMM2l/ogqvOBKvokkgAxMxLWNfy5j32ONQRXlibaD+
	 W/HCcYAJEcUn58qj1ZcWjIB/0AFBHN2/n8omJZAX/VlpfFRD2FibxU00nyBci+NGO5Hlb
	 7H/vva9xWlgum0ff+0xHRd9ORTGh37Aw6yldJ/BW+9rHifPTMfLgGAWdvahMRklH6Ids0
	 eobUSHak5vruPJlxmPjMkGEogXLtvcU1WeeRiSkaZtEbF2HeKf7HogbDdPWrdIdwcC4xW
	 aUI0+DXA//uLZ1G3CZYgWHkddEW+uTAgTyFYh3OPyP2aW0aFg/QvwcjY2I2817XHFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DzSChm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9BF606A31F;
	Wed, 30 Dec 2026 19:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DzSChm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA23A1F000DB;
	Wed, 30 Dec 2026 19:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659834;
	bh=OForhDC0uezubNUNWj7UA3pPhgMZPGPbSVjKiSQ8QJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g+DzSChmltwJTDVB3UlQNW1AC9cDgJmkA+9AAdINFOYQAWrv2sn1a3bWXJdTmWlQ5
	 NoK+QXiFziTGDtCwU8M23a5reEXZUJ1yDTaE9iKNMRXCmsM5yKsxFf4eYF5kyv80/6
	 eUaDdDmRV1GNYXcsLQzyG7ijSpkoStZ5AXaARIBQOu1KvBFBuJqQoVBC4hQEKHqW+Y
	 lodFuS+/7K0a0YPOFzg+TLKXYFVX1gbd6yB7B5IBSokzDSIlLnwE5jVppDgvs73qO9
	 2LUdq60BDCJrFmO9voixoufBB3jG1N+6nFUMeD9fwGpQfzBkg4e44VGbtIZWo+ouzz
	 wvd2Zza0d8ToQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:17 +0200
Subject: [PATCH 03/39] mm/page_alloc: don't export
 alloc_contig_frozen_pages_noprof() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-3-2b0dde337b57@kernel.org>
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

No in-tree module has ever used alloc_contig_frozen_pages_noprof().

Remove EXPORT_SYMBOL(alloc_contig_frozen_pages_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 12f668e4bb23e..4d2ba75020551 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7773,7 +7773,6 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 	}
 	return NULL;
 }
-EXPORT_SYMBOL(alloc_contig_frozen_pages_noprof);
 
 /**
  * alloc_contig_pages() -- tries to find and allocate contiguous range of pages

-- 
2.53.0

