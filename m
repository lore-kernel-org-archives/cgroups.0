Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660049;
	b=dPyuIYBQPX77t3bkfmBj/HYwii4jUJYsfs/2VCkCtRmty2p+cmNF8LQYSKJsxlrB0ZPb
	 lsQqw+YizCR3tLNl38yTMJQrShwxQbgw0CLd6Ta/lpAFh0OvJVs8RANWop91fmPX2/XSg
	 uf7JUSQhWOV6SvCd6vtKUG3iLC1xnWia5yhsoVhGC1zzGxA5P2+5LCPCTTkPFaLbpDvr2
	 pwRxNps58axlj5hK1d8ASrT8Gxth3w5dsmwHiOx7aNayKzcD3nKJCiPElrgxDBPH2Tt8f
	 3SbpNtCwazsNWzHOoKLV3YYGFU1Z/ndxhlvoSwY8bThCtuJygPWqsUdpCtim5rLcvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660049;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=XKEot27FuwF0rhesOcOQSRkUkRjUHlDZSy7IE7QVYas=;
	b=l7PRWCKSAkzCc7ifsWJDiYREsh2N3JbJb3iqX++faO58PaN2W7waMCFpWlpqqGUhIVA/
	 iREeENoVj0gEyQEBEKlzAJOSLZtskhDufTD7wSkmYslHilZBLLZp2Jf8ZyFmpSpvxv56j
	 n3sG1aA7YOK2V1v29KTLzpmoHBaDAgDO3iGcJBJNjR4BI/msO9O7lORChqFxKrx1b9ir7
	 DftKgqWR/+w+NI9WDH8U35UmDCDSQ9MyrL4pSwyrjaerIt4p3vTS69au6D4779tfOELNK
	 fd+6y4ttwYXdqkunlgkNmuFLaRJu1Se0MgFlBc+t8svVf4xb56XIDgT4x6Ft3PkUKqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSShdN1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA65606A31F;
	Wed, 30 Dec 2026 19:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSShdN1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9B01F000DA;
	Wed, 30 Dec 2026 19:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660048;
	bh=XKEot27FuwF0rhesOcOQSRkUkRjUHlDZSy7IE7QVYas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oSShdN1l8Cl34EokO6ScXVW0iMYS5z1M9lg5CSquJUpkQaf4usLgEtw8QhQ2n5xQa
	 1thQjciaJtEknAnwfVTTMifRXU3dLvvSG7gGbsp48kDpXAanQ3VCy2T8fnpgRpbwbG
	 2ceXobtr9cRendR50iNoUTFtkbvdR9D3MIe0xYZePQhdfUnoUSMZNICsW0c1PLW0fm
	 wnS5y6knWtratx3JCfunRQm5K6EbfmOQ3+31gxw74fKVIP2jGDRySx1H+nLcefgJTX
	 w7le5C5CPNFBjkzoxpI+ofdhD1u6eq9wRuZlgoQunv0xt9vWsyy1BaxGJ55xN1ojeW
	 iw7G2z1H4hNOQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:43 +0200
Subject: [PATCH 29/39] mempool: don't export mempool_free_bulk() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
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

No in-tree module has ever used mempool_free_bulk().

Remove EXPORT_SYMBOL_GPL(mempool_free_bulk).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempool.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempool.c b/mm/mempool.c
index 6c9f89c3f48ed..0709bb227a91f 100644
--- a/mm/mempool.c
+++ b/mm/mempool.c
@@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, void **elems,
 
 	return freed;
 }
-EXPORT_SYMBOL_GPL(mempool_free_bulk);
 
 /**
  * mempool_free - return an element to the pool.

-- 
2.53.0

