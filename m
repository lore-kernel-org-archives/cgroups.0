Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659818;
	b=ujrnq3O5uIes+g50ez1PG1ntpnjEONVjvd40o0pVT4Ze+orm27DspWfRc1D7rNQ/lIML
	 gE/M3eRLK65f0jRE/YucbT6i1Vy2pK/nxqOiAN2awbB2WuZ+w+j2M99vNwqLuSDSO5tR7
	 caInIAC/15O2Ir0uKQ5xH8AA2QWL4ZuHnGTlc6s7asKQAgRqZvcHWOAvTuOxVHix9CoCu
	 0Wuo7yNw4Nj7/wXxMqm2egs99T73OKObQz8b0np0BU3Z0ZUJmjXLndpxcCrpYFtuEN+26
	 L2Su6iWJNaawpjRrtU+I2oCuiRUXSvjZJL+sythY+iN6wYFnlxgHIwcZaKVTywgL1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659818;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=LHfcu4CcTE1hk/3kAQwE0mBAAx6oiQuA1ONUr81Xh7U=;
	b=3lusUsZv4eOI2LsdoGvzW8bxgn6yM1tu+E5PvCHfoeX1jvFngfVZiYIr8aKzHnQe+6vL
	 WuvEz2O5ws1foz/U4OCG3qYtXcUjfeOdOpcbdNu7UMjihWU0tV1j9OHB0gL0AZ8e6KxvD
	 7oao4eYiWN6lPQSBOb6uxFj/tai+7dA1PJboaEP1/W361bCMeF2X0/esQH4Z8TBumel8M
	 KqsgPo0gSD9ZmLG9Q+F9nMagcAEKsm8XVqcc1FVMvSOgX6We8jfLe/PrW1PEOhDFJL1WZ
	 TNeQrMsChf0VY4SdSpohk5bQ8Prf4M3bCTnAgogNNUxAH1HOOHAvjAOu8APiuVCgDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBPnH0CL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDC5606A683;
	Wed, 30 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBPnH0CL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687DC1F000DB;
	Wed, 30 Dec 2026 19:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659818;
	bh=LHfcu4CcTE1hk/3kAQwE0mBAAx6oiQuA1ONUr81Xh7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iBPnH0CLNJnvi1a56ys2Hx5q2pDopmwXqZtomlo07TC19OpDJKzWnQ2m0t0d/YqhU
	 TxHL4bgV+oO1Jgpq3oJ8VeRKz//ZIXpoMkFpANOhWToSTTaBAGXhrWOzPZiEUhrohk
	 eS38OkftONXx0Qy9TXQA/TKXw+iq4sDYZShn4+1VuVAfCwLleTW+Uz+xtKQaUNIh9l
	 reSdq7jMwlqFGVn3eAkpIlKBdtnz/YRVRFNLNDqIje0XlmgEJ1XGclhl436FzXCU28
	 YI3xsq092QoAWwrgzeSVzM997RXu8u9/smnxcSJbfRALXKAdLBicGOKu8waGBGEPas
	 zASSNixMSw9xw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:15 +0200
Subject: [PATCH 01/39] mm/page_alloc: don't export
 __alloc_frozen_pages_noprof() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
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

No in-tree module has ever used __alloc_frozen_pages_noprof().

Modules use the exported __alloc_pages_noprof() wrapper.

Remove EXPORT_SYMBOL(__alloc_frozen_pages_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8848e..12f668e4bb23e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5607,7 +5607,6 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 
 	return page;
 }
-EXPORT_SYMBOL(__alloc_frozen_pages_noprof);
 
 struct page *__alloc_pages_noprof(gfp_t gfp, unsigned int order,
 		int preferred_nid, nodemask_t *nodemask, unsigned int alloc_flags)

-- 
2.53.0

