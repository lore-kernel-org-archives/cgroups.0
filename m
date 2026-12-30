Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659900;
	b=d2tjeBP8xPy/8n1woFgrxC+SAtqiX7t3OE2+uoiBDckw/oDTyY6C70TKQhrh94hl4u2G
	 hi6xrWkUcxPfJus82MDmOoa5SOE4t3QlNoRKIkyjTmb/EJTeb4/QMVK1uKJ2BMJCZs61B
	 052l4inIQUeNPWVYOgZ5XMhA8aWADsLuQpbkm4hQ1bhHqz7eWoSyUdwrN76DVRFwZMHDw
	 Kx1kqHVMpL13aJDI8DzMlBguXtYICBH2E7TAGCmGXhdQjxoxbNE1Vy+UMlCongYvV9lzJ
	 QXlCZdEODD5oIj9bYEZby1stQfz90clw8Ym1YaN2H+tAdTqDOylInOSBxNxsMexfRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659900;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=4hRAewsLtlGjySPU9D+C5ABg966ugiPeIflv//tPARQ=;
	b=3To3zyzPjtf47mzEYltWYAoEug96i1YOa5st0UMxxG2wotjGlJkY9rH6jnX3s0KfKeSH
	 3VZsOAxYXi9PECFp4KPxOKw9HBM7BFOptLS5OM7xrw1OKysPvbTFUOMN5BAE5hWRJ9UE7
	 4LMQG2FMAItGoSC02xTLdmkorD4eqU+gy5PZWy59rbMICtBX0JKr+f6wFbB4aeOION4zl
	 qhhWCjzjcH6xVK2EuNSOW03m+u224olPErm0lgPs8B+7dNhbTWKetQReED3DnjHVgjY5F
	 9cqfm2SDWcpi6KoeH6sKvWC4MwQUXLeU0uHTw8QBvOCMaAQ2+pAjQoMIfCVgr+DZ9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQLzBXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A144B606A31F;
	Wed, 30 Dec 2026 19:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQLzBXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0821F000DA;
	Wed, 30 Dec 2026 19:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659900;
	bh=4hRAewsLtlGjySPU9D+C5ABg966ugiPeIflv//tPARQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LGQLzBXVOyzlYZaPGqFFBm3656YwMZQ3YdRIgH/LrRxtaANRpvh1zegTBfuJfKfds
	 D9UD1oQlj9fsWAoSc/yYfOjmqcH5Sjdq1tj828nyGOfYKJ5IRlTdiksoR2qH6cR3kj
	 mVHoyqRe+rx1oYJxOTqM63T1WFvzFZG7fQV5PBTOC42RSjPMwv2PAZXZDmSG9TL7RU
	 W545jiuMMzhHVg8QnQwwGp1cnb2XCOKuEMOd5XEpxoxXA63zLY8qnbSQW5ZN5FFs0Z
	 f/PCrCQMV4YJ3ly3votkCqhJC31C3S38pgNuKvfeo6fte8u5WbX80FvJIfkAjcks8C
	 nmCOrB21Azpkw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:25 +0200
Subject: [PATCH 11/39] slab: don't export kvfree_atomic() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-11-2b0dde337b57@kernel.org>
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

Neither kvfree_atomic() nor its cleanup wrapper has ever been used by
an in-tree module.

Remove EXPORT_SYMBOL(kvfree_atomic).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slub.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 65196001f08b0..a48838ca3dad4 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7278,7 +7278,6 @@ void kvfree_atomic(const void *addr)
 	else
 		kfree(addr);
 }
-EXPORT_SYMBOL(kvfree_atomic);
 
 /**
  * kvfree_sensitive - Free a data object containing sensitive information.

-- 
2.53.0

