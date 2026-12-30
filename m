Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659908;
	b=i/kZWRVUOcSmVzaNi3pozVyp3t2e9PMTyH/zlcL56GNduUo/Invma+R10H0Oc5bWcFM9
	 omMhCR78TwVIyc0x1aphQf7KNcew6YKBhZpr5RMvpvHVcrHFRY0lfUwLdttbATojl8yeZ
	 c6EqPjY3NDz572K9PCtT723WhcxGjLnk/2vVoksY91Sn9XSE4VGezvggblY+30VUx62NL
	 iJEAonJuM20ZVpcN4kVcREdP2835zA1u6jexlk7pqMSwisQBjGmIWVuYWLzZr5aUTd6J4
	 52DXr38/+r29Wc3RtOrB05DEBIjCIXP1Jb3MRlyluV7J0hfxx+8amMnL2rz6VuSKCbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659908;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=CjE1ZUSiYyy2SpT0C0C2E/D8FjjpT1H+CxXk3ncFyYo=;
	b=ulOeBqOKoyGSv1Asnp62ONIhYGGmeItxXMVRF0ZY/LfuBNEpOX8cMM0i+dW7xuzl6g/e
	 8hgNBVZ5XcLZoveXC4N0aDI5DUJ1b+6u+pCPjj49r0J+Uf8mcUnsm2zlYQTZJJdcP2Eob
	 rU/PYm9vBw/1yLb9yHneE9NhStQ4+D7v7K0pKdpjCevPv0IN0S1wV27PjIUHlyvPkVB07
	 RyXbeuWwCFHZbp14YjVqdAYWUmz/k22jPH4Fb8rM7LZifnCgnBAZqpRQhl1W6oHV7XXJ2
	 QmwEInQ735AVCesL+E5fzS/CtV0GycqOMdYdrVe8s26FQfH5lLOEkfXiHt85iec+F6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz0lnC8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6BC606A683;
	Wed, 30 Dec 2026 19:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz0lnC8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40711F000DA;
	Wed, 30 Dec 2026 19:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659908;
	bh=CjE1ZUSiYyy2SpT0C0C2E/D8FjjpT1H+CxXk3ncFyYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hz0lnC8TQKAMuTduFNH4sX7PvtiiTh3LQgnT4boxoKwTm7cnAe8ggvqNPRpN0HxRr
	 JzP/uXQVut3SHiY4ScV99AJWJeEQgNmhyJ0LEXm8tYdFxpDM24YgllTjkOeof2jf0e
	 znfgn/L+wl3ASV0c+Kk+/gXN6b0ww52diirsaI5SUtX5PcK5ok2pGexVt0lVP06+vO
	 A/G4nX3cG2nOx+w5opSYi9GIVc9kfiCjPp2mby0PCf1yl8P6QDn9BOv3z1h516xINb
	 C5k3Y+vA5w8DnQDaCz7Z52m5/wCYruk9n5yx7efBLgkjqXwIHwPS5UClYtOIeI9S5v
	 l58SXoC3zuAbA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:26 +0200
Subject: [PATCH 12/39] mm/filemap: don't export add_to_page_cache_lru() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-12-2b0dde337b57@kernel.org>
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

SquashFS was the last modular user of add_to_page_cache_lru(). It switched
to filemap_add_folio() in commit c9e3fb050e9cb ("squashfs: use folios in
squashfs_bio_read_cached()").

The remaining caller is NOMMU ramfs, which is always built in.

Remove EXPORT_SYMBOL(add_to_page_cache_lru).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/folio-compat.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/folio-compat.c b/mm/folio-compat.c
index 13d4d39e18961..90c4e5681f651 100644
--- a/mm/folio-compat.c
+++ b/mm/folio-compat.c
@@ -54,7 +54,6 @@ int add_to_page_cache_lru(struct page *page, struct address_space *mapping,
 {
 	return filemap_add_folio(mapping, page_folio(page), index, gfp);
 }
-EXPORT_SYMBOL(add_to_page_cache_lru);
 
 noinline
 struct page *pagecache_get_page(struct address_space *mapping, pgoff_t index,

-- 
2.53.0

