Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659892;
	b=AIAa0zMEVXxDfE6dbXttOXtN9k7yFEbyJcMukHhBiX2qyGyecB3lkHQa6xX9tUwW22TO
	 kQV5zUdrHrNbS8GmRZqp5f4+B6S/AqruiJCQDsFRHcz06pb7G4ArSTvFmKE2QAEDxs3pW
	 dX6AxCItRcWvYHsYsB4jeYJ/H2yXumK0h8kx3kv3MHiQmIlm0upvhYwR3IU5xFU2Oh/WK
	 PBYC1FYX1j41H4bDobCZwsmJFEYOww+fmZPv9NwHziDeeLAyPYavXTd+PUVi8IHJhugNk
	 YOUDnw1N/4xW8nRuToq9p2BJvRUNbHhLAD9qmxrzoKbqNHMAFv9Z71QwPDx4dbfRpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659892;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=8mgsn/wuH1UGaHhXNL2hZdtd9HyDk6XJ0wqf5uEpwig=;
	b=Fl7VUxgqLOPMu3xW1Nv270uIgz4cTI6WhKyQ5y3HKUn0raDesasLQ6KOD2+7nXi1jDLr
	 yziKv6Rw7gY6mFFUW84Pt7W6+WVG4MfT5Vg2a1Nf9VYtv/cmX2k9bFmiJbS1l60v1eMlB
	 ZQUfS9xBIJu4o1q83r5bAaDQfAukScRjGctEYj10QX8gRNFKuU/FXQKJ9dLTMdb65M2Sq
	 4dAiHbLvp0lyLMPWbtq8WnmZjFHfjlZ/Cf66hFN0V6+7to/d1UqRncdiW8tgC9jEDzDfy
	 acXi50PZsAmNAdoXFU5kcSfGVe9Ib9kt3s0gnQqLoyZ+w/rWv6roOQJNm0uhAf47jRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khGnAzdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672E4606A31F;
	Wed, 30 Dec 2026 19:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khGnAzdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812DA1F000DB;
	Wed, 30 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659892;
	bh=8mgsn/wuH1UGaHhXNL2hZdtd9HyDk6XJ0wqf5uEpwig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=khGnAzddB5vNzTBNriTvZqo69V18zDgUn2f4GAm8ldDo7D3qJfMTBrQ73YTIiqUNj
	 XcOZ+OmoypRTB8/6ME5EiemEW6Cpd+qtiT0ihrQKXT5YGZTFFOQE7qg5tuB3g463mo
	 aF1r8xQfnhoK5J7JRlNRatdZVi1it/1y1HaSND3YpxbI69HPELFUSXG0T6EE8miyrt
	 jhfDeoaUqMBpPZ9J0SlVYFecF9Wnow9gN5CA0n3oFu4vC90L2DzPoe7Y2x0nzghWGg
	 V2cwL7OGv6+wnMVbVShhHaKQCnqwTWdh/e15g4Q1yqSgfwy+21lIErxgncqDkcPO2x
	 OX7HcW3i55gfA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:24 +0200
Subject: [PATCH 10/39] slab: don't export kmem_dump_obj() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-10-2b0dde337b57@kernel.org>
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

No in-tree module has ever used kmem_dump_obj(). The rcutorture tests
call the exported mem_dump_obj() wrapper instead.

Remove EXPORT_SYMBOL_GPL(kmem_dump_obj).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slab_common.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index aa173e8a4c99c..be7c24cd0c955 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -733,7 +733,6 @@ bool kmem_dump_obj(void *object)
 
 	return true;
 }
-EXPORT_SYMBOL_GPL(kmem_dump_obj);
 #endif
 
 /* Create a cache during boot when no slab services are available yet */

-- 
2.53.0

