Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660081;
	b=YCLz9lx8Lg0aalGy2/3qSyxcWcP0W8RVOgstMySp/ydh96oy2Xn+tyX2/cP7abFXgHoP
	 LTxQbfiCB42eBp5KD4y1mTuyMwd9A7B9/ZXb9Wlkd3HEgM7JwIZBvT1P8C8buP+D2TtGd
	 F+tgtHCLW/qwelpwKTEb1b86HVYO82MB6sAuBZWHA2a7ZyOKUELPPRE1NASKjJwaNmhIS
	 YwvTks4tJMhcDL1rKAuakjs0x7xhjdy2dZx/mQGPhR87fSGqOe+1FzF6a1EsIX8AEwxlX
	 viMvl/ykEirBCOBX/eR2lH4Q1D8M89ZZHwK8onmZlX9AsSaziirQ2QpXDRAM470jZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660081;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=WPHGwiNlRCX85c3222J0eVAIwiuKATDF/wgLDUN0eNA=;
	b=Va7I128/orpmqyuDV/SphkHjFTlh7VVYhkqNAHgdzeSGBMjuUzDhOiYfCgkyaGfrkMO9
	 UE+BlXAJ3qlbvb6PieMAOUX9kJdP0J+h2mjvPWnJsU9h86ahCF1nIcO8RGqgB9VDrRpnX
	 yLc/toU1pXLPLEqzirEIZT5hCh7FuzU/jD/SHHggnrxj4uUFAjJCjXGSGCsV+YL70QqVE
	 XS3Ts7AnqKlOrpat/26CvCi0KEoPbZx6GfaCKTTg1qAA7Li8DaydNkArRFxnHB2QyuQoh
	 JJfKwrjewH7SzVbThCgOJ355sMs99A9lBFKZPrBnAEvHq3/UIi/tVtmHrbxuDtQe6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOmVqcVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E4E606A683;
	Wed, 30 Dec 2026 19:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOmVqcVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC731F000DA;
	Wed, 30 Dec 2026 19:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660081;
	bh=WPHGwiNlRCX85c3222J0eVAIwiuKATDF/wgLDUN0eNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GOmVqcVNaJ5ZuDSKDx4SUEkyxoQZ93i7Wv7JXJpohTx4i/6yxAZ2VWLtXuGfen/Yc
	 yLmSzgqJ1No1tKn+JwEIaRi1JNZESC/yIsF1FqGDBbjI8iRJR+1ZLZMDD/+yXqm5n3
	 0aGUDhB/cxnQhiCPnd53Or7TTmLy0nWSFn+w1mER7qA8dgEPWpOiIlr5xU0YBXjZhz
	 8gVRNAhn0efEtU44P5TlwxhZEOJpB225HRtpZYoFEyZpHiZh6J7x9R3QzFYc1U9uMj
	 y+atyOiorg/uqVX4YRvR/T3oAOQe4E2QXnZQ+8d39e6+x6KeTjJ4/hId7AduZNbON5
	 YnHfmKblyqc5g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:47 +0200
Subject: [PATCH 33/39] mm/migrate: don't export folio_migrate_mapping() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-33-2b0dde337b57@kernel.org>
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

No in-tree module has ever used folio_migrate_mapping().

Remove EXPORT_SYMBOL(folio_migrate_mapping).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/migrate.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index f4d0742a721f3..398ac52f4eef9 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -785,7 +785,6 @@ int folio_migrate_mapping(struct address_space *mapping,
 
 	return __folio_migrate_mapping(mapping, newfolio, folio, expected_count);
 }
-EXPORT_SYMBOL(folio_migrate_mapping);
 
 /*
  * The expected number of remaining references is the same as that

-- 
2.53.0

