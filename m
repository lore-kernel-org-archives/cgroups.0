Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660090;
	b=Dq6DpxqsMuKpEdoOkyVMvsAmSATEEEi310GJLN4fCG/5sWNP6iPRO9emsXWs2jU8OjDn
	 3B/BWZ0jb7onZCTn8P2tZ3N7lYQVJAmxSCO8BEvLhoMxLP4xLJfut7Zs3UYyDGHxVjKwK
	 LGeqqCPsUKPX710y2XrKfRWit9wGwFdsWRPR6fXM1N7/Wj1z3RmDHQQnx4VYLJM+N8o5q
	 jGql6waz5R82vE6O15jxurFQZzqH+4qFOlgfc5kBh1sgHnqoRKaeV1Dk3u8p+aBXtRSDi
	 OfPYUTIerAnTfBjyZC0zRBDrXJnlGbR8mqJSTOeJLVIzGuzA1WeNiyDo/kW4XP1yN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660090;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=rGg/fpaGKZ/5RnlEsUXpq9/YJhWl67ptv012nw2/4Pc=;
	b=Dot64k3E9TNvMTH6/RAv1pmI8LnFjV5Z25e6KfcmmMnzvb0gNfB51Y9e9z5Ae8CVHqCp
	 kbsTmRmHYwPUGj/Gkx/QYQO14d4Os7fOMbLZcFjWXkDCDCbwUlNLjPM8d1Z9yA8uv6GDS
	 Qq14g8yISQuwpSCazM2jRZw1CWxvsCkFYAwagH/Prso3eJeKaJb/hwPpmQ/rDtVLnQN7G
	 Qf9jnuF41MHYVQXpj9dQ+Ulrh58LnrgOOekKfxi4RVh/YgAA6y+zdUdyYGway9DmRaK3M
	 a3hWa74M6qCgRrMthJ1U5/fJ2fEU6ZqRWnNWgl0z0Ghuqq0tqLvbUzB3LoQoij7sGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMu8x15H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47453606A697;
	Wed, 30 Dec 2026 19:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMu8x15H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259641F000DB;
	Wed, 30 Dec 2026 19:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660089;
	bh=rGg/fpaGKZ/5RnlEsUXpq9/YJhWl67ptv012nw2/4Pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IMu8x15HxvCfhJmzrP31cE96mD9zQqYcv5BLPLvOOkJ/1O/fsLBrNcHp/l10Ww5Ad
	 k82Vj2FmBSpCCZCjUC9jVm2Om4+ofNfT+s4LURAtL6Rf9qQPNhAF4i6EIAF3yUD5LL
	 pLQdeaZ3Gr6RVE9+O0gx+QuwF/ak8j36zUE0rQMrlV3NVr3FPQz8uyMVYKcYJ46S4X
	 /WUdizXj1oOPKrL77LfbcQBOPajK8VdGLbnqr7Vr0vLGxg2rDrhnHs/R8tScoZqLrJ
	 JpqysdxtJ1iIqyLu8Dm4Pjs1iV/gC+0kz0oBXujOojjKeOWsj7C/pPIH6+nhlcWa33
	 S1s2P2ZzYajow==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:48 +0200
Subject: [PATCH 34/39] mm/shmem: don't export shmem_mapping() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-34-2b0dde337b57@kernel.org>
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

shmem_mapping() was exported for udmabuf via shmem_file(), but
CONFIG_UDMABUF was already bool. There have been no in-tree modular users.

Remove EXPORT_SYMBOL_GPL(shmem_mapping).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/shmem.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 7eca9d89e8c3f..2248485515fd6 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -286,7 +286,6 @@ bool shmem_mapping(const struct address_space *mapping)
 {
 	return mapping->a_ops == &shmem_aops;
 }
-EXPORT_SYMBOL_GPL(shmem_mapping);
 
 bool vma_is_anon_shmem(const struct vm_area_struct *vma)
 {

-- 
2.53.0

