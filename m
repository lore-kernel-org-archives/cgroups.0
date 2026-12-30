Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660073;
	b=Hxmi4VZeOjtj8yLMuUQzAenhsKrBDpSILPgxdDdhTy8/ICuKuq6UaiLHJt9mkpA62gq0
	 0VpEllKQZlIayNwQyCbKKQH4Tvhna7Y2b3KK0wvvO33KlRHfKSzMD7Eay0T6ZgBGqBf/Z
	 C9zYqMwdnT5vXFhCCmL68PtmK0A3DMn+uINZLHuTXLWYl0k+1EPWlIROTE4/ZmQngr0gy
	 3VPD0u/BxjjwkkR37gUg5VDAeH5N06uqZaQmk/N6tbs6jFDbL6PK3YoEDFLVYh+yrQQzY
	 Nw09SHlq2J5RDfnqovxhSzS/MZU9yiXHmvMEfxpQlTZ9al33D6IL8yGObH1mTcS0jAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=RVpDjDOZEIxX9py5aVacP4ZNGamUMUXyOhA0ijJ+GUQ=;
	b=XOaDHQ5AS9kTlg6eN+srEby1Tv5Fyi5QsHmVOUytIMTBQ+xHuAX0ToblIs1mXIFw/+pb
	 ATL7F8SAfE3v1WPI5uNmMQoTDdtJ8IvPf9lZJktytRriAcHOqUB74+t2fe+E282JEsuyL
	 hjvljpEm5Zgvp/iZj8IocG4b0Tkx1pFzoCGQN/WaFvM6k0L75djkxI9bxFepREAHGfiIn
	 iQe5mElETifAuOl274NJuePrqkhcVXIHRJGQ3q/X2qdGlYzBtQsxI6Is+FVW1zPd3ItJ9
	 3GYEDA/i6guflTRox6jtQkiLHmhMJ2ZlOw7Lyz1Lqyi2KZxV3KbNqO1WAFVQ8m9orEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nuCQyD/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DF6606A31F;
	Wed, 30 Dec 2026 19:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuCQyD/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A397D1F000DA;
	Wed, 30 Dec 2026 19:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660073;
	bh=RVpDjDOZEIxX9py5aVacP4ZNGamUMUXyOhA0ijJ+GUQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nuCQyD/4xALMg/NuoE78Gmm+4VvyCP4p0vW4K/YdhNVzdrQwBAhbInF272iS/ZnwL
	 qR1PyHDaR6Ta+YIxj5Du8AW0N0rolQsaK2QlFOaNfS8G8ch2Dn/xABc6CEn0Mk3igs
	 rlFOna20qN3+5FhV9wJ1dUBHCHZEEMXpzq7ZwuSZDqr2CKivDuqx6chTIk+/G7xiNy
	 yfDwUHSzbGP1nz/1Vj4ikQnGKmPlqdbhgPB+vbbXcnUxhcsz0JzR6YGQ8dTFPQXG52
	 ipUUUEL9JqfoYd6vzx2r5diY0ZxDnEGbzQTzN3MVV6i4tTesC1llZ5xLHMw6RwmBtL
	 9w7S5cqLcinyg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:46 +0200
Subject: [PATCH 32/39] mm/migrate: don't export folio_migrate_flags() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-32-2b0dde337b57@kernel.org>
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

No in-tree module has ever used folio_migrate_flags().

Remove EXPORT_SYMBOL(folio_migrate_flags).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/migrate.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19ae..f4d0742a721f3 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -915,7 +915,6 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 
 	mem_cgroup_migrate(folio, newfolio);
 }
-EXPORT_SYMBOL(folio_migrate_flags);
 
 /************************************************************
  *                    Migration functions

-- 
2.53.0

