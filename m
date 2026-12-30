Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660040;
	b=s5UIDNiWKgxF7HZB9SOIoON/aO6Dqmszhn4mFFU99jlWWxOQ580N8k4RFlG/xpbZ88c/
	 ah5pcNinfrtcN5jYrl1lv/+hFIywGVv+X6S+pwUD5F6SEG7OtaCsAng/qlNYfnrIwFk+W
	 l+Q0T+RzarLYZBXB9NcJfamhiaRjRHCHojxZnggN8ZIhzmszN5sWICd6/7KeuSjMhZBuE
	 CNZa3hw1Qa/FJAYWYEGqSinep7dBvNskGKOC47BqDqZlqH9Yij4UYtWvVLvFBqEkgcqRQ
	 1UcLVVl5OU9tROFCcAbnI8TO7qqkT8LKusLYPSXe/CsSqeAqERLcfqzxqw6YXxBqr2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660040;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=mI11IN+89Uf88Zi5MVDBDuWxXfoRiEum44A4/yCbpqY=;
	b=3Th/FtKjxPo/dFWtpkU3CxQ6Y09Wz21FC4hn0AaI63WnkoBoNavxphO8ykY2k8b1OjIJ
	 UYu4hkqjB+ynVaaW51AJXfupDEhsj3X+xXLQuYPvu+NPqTMhMwtXBPJf6Kg03i7ORFrhE
	 iAfggSeFPl9zYvUIItNWxbdndbWa3GPeRpevXLNP4LDHmI4YyJKZWEs6b3adtQgTV1I3u
	 20JB2dCRm3YpcIHo1kjXk4iKScJX5j4Tp31A+/829PhXqP+lvONXC07JcJdNUoEVkQjV2
	 fryehv9V139DlRZXxKVrDKuneLl51iTJRtamcWCgDZX3boZi9a75wgzZlB8VuS4hb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN449NFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99679606A31F;
	Wed, 30 Dec 2026 19:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN449NFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C9C1F000DA;
	Wed, 30 Dec 2026 19:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660040;
	bh=mI11IN+89Uf88Zi5MVDBDuWxXfoRiEum44A4/yCbpqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aN449NFBJdU/AkA0lQ82oDyq8Gnr/mzU8cVG0dhw5iFqDAZQg7qV2ZylZ9jE7Lw0Z
	 pXx8ONgXp3gjkfNSWjLvUEjSEFlw/EcDSk/d715wizkIqyiUc4FnoYhWHvB1COvVPq
	 2Atyo4RHkiNbFxisQXS5wzuqcc0vZGfd8UuT17f7XYiJzKrOgABZCNkTwND4bcm0yT
	 gLB4EUxBVKkoBeAquOsfMlOUaMC7slPmNV5gh4z4fdJGyY8wVLhy40PDf0mcpaSkJB
	 vmMRwHcHeOjGxE1FucnJHx/JVZBJwPmTB+ydyqTBZBaBc0WgliP519XjmaMxpNCZg2
	 sEhgGk01Mnuog==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:42 +0200
Subject: [PATCH 28/39] mm/mempolicy: don't export nearest_node_nodemask()
 to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-28-2b0dde337b57@kernel.org>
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

No in-tree module has ever used nearest_node_nodemask().

Remove EXPORT_SYMBOL_GPL(nearest_node_nodemask).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempolicy.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 367ea9bd82a86..d3264a83fcf10 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -389,7 +389,6 @@ int nearest_node_nodemask(int node, nodemask_t *mask)
 
 	return min_node;
 }
-EXPORT_SYMBOL_GPL(nearest_node_nodemask);
 
 struct mempolicy *get_task_policy(struct task_struct *p)
 {

-- 
2.53.0

