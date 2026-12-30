Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659884;
	b=NCAznGNQ592N5Dur2fschGu3vDQHqADI+4Y08FwDDnD1tGXR8nePC1R+2UJGnITODHU1
	 5V0tkc9HAnZphUt1N8x80s5oGqPvLSl/qtN9QP7t2mS5LvBa9mqg2Nk+91MN7/omS7jBy
	 fFm2MMyVQS+/wcn0hfYdvK1y6mILFUH2ehA8xWUpt6Vky5VJG2FLpAqcx0Eonp8PRgmXh
	 SrMVSsLt0KBpLeOUivzSKy5kndMmWW0N4dT+L6T2wMBWP2OAgF5/7M/e6bIDm+M6q8by9
	 M+utFB4i95PNvkRKho9BgYOYHjYJtblwLxWA5k0bXBGkqk+JHGAwgjEs3i4xKrR86HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659884;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=xqbr15z1qy4zlg3AmDbti4Z5fGC/IJQRL7AofLTHGuw=;
	b=lC7TvDEQkTwHU1jccsHb7l5Tu4TVLM7bX7zDx+1sPR4pYJR0tycsSb9KxJPypSbEuOnA
	 X8SQ4K5WlDIz6OLe4cjYTYlorbXhiDfsCO4K7KYvm5cRYPB0ITMz//cT7eK6CUSkzd34L
	 bCB2m+nbZ3lZLYcLTpwxnGo2J5BNrDqdAhfKBzXohSEU1yYOpi2Q2zsfuyhhrEIWyLNvT
	 tjnpNt9mMNpMvXtjbNFy/Tes8S+ewmS+SwIQpQCI2e9dnI35RLcez1cG7zKSGA343orRS
	 zpuJuf4vmrpcNhUtbXarMkImx60SDgt0io8U6sLv7CzxF8UPGsPBiwl/z4V7CEjJInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrSove4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECE2606A31F;
	Wed, 30 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrSove4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C6D1F000DB;
	Wed, 30 Dec 2026 19:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659884;
	bh=xqbr15z1qy4zlg3AmDbti4Z5fGC/IJQRL7AofLTHGuw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VrSove4jNV9fsYwSnlrgRo98yXkJO51i3cbFFmfmba9uwbTx5N5BWRlhEhvHExbGR
	 q3YMK6cJbAJhSa5aJCVWLoEPBeg5NcP0pTA92g8SzLvFszTkqadOHzO1os2KjIc+ZB
	 rq0J3s2dvL/J/fbatuFxheN6dZtssjyDaCD2wOD3OjKfH4oipmt+mgMDeQ+1IQm4xH
	 n0IMCbuwkK3z+rQIzDoDDi71ybyq8cEMmH+wyjxlRGgZl6XJgFoCYzecnyTpnIBG60
	 RMOzD2HGDJqcFA5D/4zdZDDl0N6BKBHdKYfBsjiSetb3lT5OXmT3SNbhJBbaeT4xPz
	 YDKrT0nlSt/Uw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:23 +0200
Subject: [PATCH 09/39] slab: don't export kmem_cache_charge() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-9-2b0dde337b57@kernel.org>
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

No in-tree module has ever used kmem_cache_charge().

Remove EXPORT_SYMBOL(kmem_cache_charge).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slub.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8d172fc..65196001f08b0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5138,7 +5138,6 @@ bool kmem_cache_charge(void *objp, gfp_t gfpflags)
 
 	return memcg_slab_post_charge(objp, gfpflags);
 }
-EXPORT_SYMBOL(kmem_cache_charge);
 
 /**
  * kmem_cache_alloc_node - Allocate an object on the specified node

-- 
2.53.0

