Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659851;
	b=vYuIsAv46JDsLFqDv4maIaH0X/iC/pDwMXRjwgVCCXeyQfwBBoO59Ewg0IZ1e2u+v4ME
	 eygTnAhogRmMb9ORtWmN2UCIqDnZ8ZD0R7upMnDPauEpsTpTTgfUs4n2Q0YPD0F1bptTG
	 ADcmP54WbIBzVyFbe+qg7cH8z1sBEXCbPo9458v6i084XBfVEGkOQrWUKnODhMSwX7Fui
	 97f3zE8TNGvHTMMA2WhSDjUwaoKMyxBcQkEFG3EbPmAXjRsPbzXfJirwa/V7FFpZTNiBH
	 kf1hGvye1sSuPEt7hfQLzis+lYDZA4gZCPcoQfj65xzN1D3IzrEHBdaBhqJfAeOSioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659851;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=lJkv847jhSh2jCFhZJmY3eIT+JjoeyY4imp864TcozM=;
	b=3c/c7qtvzaGJZWcqXDnyiD0McKS8HWjcYrb1WmtCOCmuFaR5LGzXA+5eN3CkZEp2werw
	 nmpnoOl0dLOKZMp4XpAnBRHRKLVEUnTyuRwhLevEKAP0h0nbp5JNYMbIyE2zQ9QD2IMuD
	 ZP4VyzOakd+eblDbIUckAG8wMfHRw8WmVnddxPAi4drPx626G2ChEiDRldj2WTuXGqbTf
	 eJLasww4luFD48WxCMUjwYK8N7TafKPNRZugTQd0OphSLsvcYPISQyaXSDGKatO8CrdPC
	 v4dsE9LbVWUkskVieCZg8IvQihEYzwue2eD17zq4a4ef8LaKRyhX6+Fa3+5LFpi2Tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmCZ0RD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99371606A684;
	Wed, 30 Dec 2026 19:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmCZ0RD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9B11F000DA;
	Wed, 30 Dec 2026 19:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659851;
	bh=lJkv847jhSh2jCFhZJmY3eIT+JjoeyY4imp864TcozM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PmCZ0RD8wW/+PeaiwFPnki6P/im02iRSIZoKpW5qqKYcfed2TgvIKBAztWHKvtpLK
	 Nl5k7ISwGTsy+adTGMtQE2r5xxf5CiGkm10Q42kM4R82IucHFrlVRqGpx4fQ5azFyt
	 1wIt17opdk01otgNKtpYKn+tFgMsEXhni2xF+yPN6ZwSMZMu8FwQMKXRsqZc6K5dTb
	 pth7k3C1GX0PIszE/Mx7ZnoaNHZDUbuTzMACPxoxV70ENVGd1oQk0QolSsQg3Iz2Ak
	 l1yV/hEurSu0PUW4lCRhGmXAYll8r/XOn4u9yPpCK9CtUkKBBKQ7631kflDSKcRGX5
	 8EnqELpFJcLbw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:19 +0200
Subject: [PATCH 05/39] mm/page_alloc: don't export
 alloc_contig_frozen_range_noprof() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-5-2b0dde337b57@kernel.org>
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

No in-tree module has ever used alloc_contig_frozen_range_noprof().

Remove EXPORT_SYMBOL(alloc_contig_frozen_range_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 4d2ba75020551..3a74f7959fca6 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7592,7 +7592,6 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 	undo_isolate_page_range(start, end);
 	return ret;
 }
-EXPORT_SYMBOL(alloc_contig_frozen_range_noprof);
 
 /**
  * alloc_contig_range() -- tries to allocate given range of pages

-- 
2.53.0

