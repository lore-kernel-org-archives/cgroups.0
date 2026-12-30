Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659925;
	b=BkvkFQXGTb9+dsVYEwTr0zzfhgxh5+ZmH2G36XJePV9hGphA8Iih76xVJAy+qedaXsxi
	 idGkAhj2PziCbRYXRbY/Xc8W2xDKjzmgTgJp2b9QFIu2eKjzmCVjOvTTYhifVNVJ8oAbQ
	 BNEFPQ2UJclB9UNv0r4teZ4uGJVQyO9KIqGFv49JWu7FH2fJVbCEO6wq9VMM/IjBKm8lx
	 YlMlaQUo2xIOvonznPxE3sZ8s97D/UuneTYOsLC+PsnmlT4GUqXg59i0SFsPoYLWl1RTy
	 w2KLR/19uXZ7kPxwoim0qEwt7rEuOdnhxFDERuIcQz/igz1Kq2F9HdUJr1cuKbZD6jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659925;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9gKv+5JuGAUQjaMblYxXF5xlFraF24joTJf8BxgSoMU=;
	b=eINzjsFp4YL1OJZXkYWlenh3ii8IVaVKQA2rOLFmToKFISKdbTLyxBP5AA69wByHWBK6
	 1jWMw/Y0M41Movo6sHw1SAKRPYTe/6EZrOv+M6QKEVcnU2G4b6kRpan40tScd8sdXNcAg
	 hGZyJanWebelKJ80CPFCCMYXchgFwIamUZ8zPBFiIpBu+xaHdjRPNuEeSNjt4RowFx8oK
	 REUPczoAmHR7QekkN+nS7q/hu5prZ1837L96JMvQAeCLkyv1k6pAvT1ky2lWgTM1EnB9I
	 bhA/GomUj7ACeOKfkwq1XnO/803CSZYpVrBc7zrpNCoDF89/gPQcw7fcBSV6FRYvBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCTvh50f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587F7606A31F;
	Wed, 30 Dec 2026 19:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCTvh50f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732981F000DA;
	Wed, 30 Dec 2026 19:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659925;
	bh=9gKv+5JuGAUQjaMblYxXF5xlFraF24joTJf8BxgSoMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eCTvh50f/TtkJPpEG9b2dFlyb2fVzIlsDgiP+QtyWlXcqMrk7qFU5AR3n7ygzt/ws
	 dKmHYxpeUCjUz/TEoKgYH8kQH7dD2cDJApxltF0riItwHOxIK8oeHz+k5rlhnMJojA
	 EFmMmpg+4HwNkJBx6hgGAxCwOi7S5NbAY+jN8ifjtGrUvMB9hEaYQJ0pt2+IZRd08q
	 nocWiUeGwJjszKadAXWNV6W+94cMdDOogJNXbf/C2k03bw7/T1rZmzBHo8HsIgTqkS
	 3o6NZTBZkcvlWDgTZW+vbBTF7Ujytz+X7L4tJvZ6f2sMU6GZ4WArZHzTZt7U9RVFuk
	 EtZUhHERe6KSQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:28 +0200
Subject: [PATCH 14/39] mm/filemap: don't export page_cache_prev_miss() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-14-2b0dde337b57@kernel.org>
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

No in-tree module has ever used page_cache_prev_miss().

Remove EXPORT_SYMBOL(page_cache_prev_miss).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/filemap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index f1b083d825ce6..2606f61b6c330 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1912,7 +1912,6 @@ pgoff_t page_cache_prev_miss(struct address_space *mapping,
 	/* Return start of the range - 1 when no hole is found */
 	return xas.xa_index - 1;
 }
-EXPORT_SYMBOL(page_cache_prev_miss);
 
 /*
  * Lockless page cache protocol:

-- 
2.53.0

