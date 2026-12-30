Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659983;
	b=uS1UsPicgsVcPm5nliM1wE/ryHlDq2UDqocK9cFFYOjQMJdUkmMFoAzgHg0IqLvgVk7z
	 z+UCHL4kSsV2x+m7j9w0eGpPBuFZTzQ1zkHTaxsCHiYlhXytTgYaN4R5OEl9kcIr2L4bY
	 RIsFy953P8wHtlbg9kYhVLDmSEBBSJ2OYgcWQ4fimCKxMFm5c34wJk2tq0Xtr1/jfszQb
	 +0Q0G8tgSlS82lfnBYPsw2f4IaH7METw8TReZx8kJEeqIKaLyX9tD9vNjW8wDTgQDA7Bx
	 cEuA+k8QCJ63wvyut8Xdy9t3qshiJ439cDhZbHlHJssyM2/udLe2Ai527ciHSgrm4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659983;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=1Wx69+EIQ2F/IIIyygkNQWUkpvYa5X6eDhSPCLTzwus=;
	b=ntSZg+0O0I7tXaj0kF3fQ4an3z+JynJLzTTTqOUE2oBgRhHKZKtLWo/7iElmauwe56Q2
	 5Selqbh+QK7LXtwzwNjOUSHFIVF+YMjx88o4J5bPljbDYFf4sw1NOIVL99vRXNyyEOAIW
	 Yx7sGK26fVToXErFD+XTWs01n8WnRdUFno3eZS/vIVbgPi7F6kue5kzvbIYrEjSPNupyL
	 ilAWP8fjwrKkiaXRpQpKB7lD0NoFWda2chTZ/jjCgei79MEkqLQRArDQbO2gpCdZ0tmGj
	 hJBgd3k5eorKk19HNI2OQmf238BrEM16qNgTk1vKOETiRxyzl3MySoq1N3Pfj+8yTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibaZDMmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00030606A31F;
	Wed, 30 Dec 2026 19:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibaZDMmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18F991F000DA;
	Wed, 30 Dec 2026 19:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659982;
	bh=1Wx69+EIQ2F/IIIyygkNQWUkpvYa5X6eDhSPCLTzwus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ibaZDMmczdOrzbVK6NermcZbYwWd9zmWaM3kBdSlqlOocjcpRJqmnK9NsONOwwMME
	 1U+cmWAor6/zYVLodxfReVYzn0L7HfUaMRpIFcvedOMzcG6kwfve4x4g2qKNBmiVNn
	 7YWMh+uHpigz/sPvPgfpaHDM4yp8Hni3nSRPm5zr7OSSJZ4Ar3lWbO/v4zUMHUm7Kw
	 hugF6WzwtTLGnSgwegQIYiV25vsOf0m/CYRsmwsq7nGNC6eYNoQyIg0A1Hcy/od87X
	 Q4tMwjCa5AJxkSM8QyGyAfsS3Oivk0393A/mqoBshw0Dhh1nHfxfjDI2jsM94WdoLJ
	 2tWdXp5uFNbiw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:35 +0200
Subject: [PATCH 21/39] mm/lru: don't export folio_add_lru() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-21-2b0dde337b57@kernel.org>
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

FUSE was the last modular user of folio_add_lru(). It stopped calling the
helper in commit 80beb226de50b ("fuse: don't move pipe buffers into the
page cache").

Remove EXPORT_SYMBOL(folio_add_lru).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/folio.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/folio.c b/mm/folio.c
index 9a995c209012b..76ca20fc7685a 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -503,7 +503,6 @@ void folio_add_lru(struct folio *folio)
 
 	folio_batch_add_and_move(folio, lru_add);
 }
-EXPORT_SYMBOL(folio_add_lru);
 
 /**
  * folio_add_lru_vma() - Add a folio to the appropriate LRU list for this VMA.

-- 
2.53.0

