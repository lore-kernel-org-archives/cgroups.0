Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659876;
	b=WLiINUqZ3rymmaXuPN2WRS8aboIQ9mlqe35STo7AL+ddbD7VM/mACfaW/9C/8WvAMwbo
	 NvMB3Qs3YHjuDTCfkoujbHx/i6GbopTg8MK3J82YxJLaC4cGqob2O9FsGMSnqbFagWcDe
	 sexNi1JdlEnFOawkDSpPmlhVS+moCGoVm2Y6GxhcTT+EWju/pASGScV14c/VdtI1GiZY6
	 zR4yL+CErwaeyL7ggHL4ZijRp8KM1IGbLEj5LnQHWV5yUrb9wWdbjRvNB3g8V6fuUdwcz
	 3ybOp84WlXjDWQ7FUKOj+G7TXfPKUYHRvSnp2smctnR1M7QW3bQsxCg9W7u0SdR2IdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659876;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=dP44tfohm5nBB27UpOApH6xV2SjkCgpJVV8GkcNkqcs=;
	b=kTJxjgsPCW47XegAsmChZoSkC1vknfaHXOzjkbhQ74Zet8J8/xRgGd71XEmE3XTFfZky
	 rbFBU5qtr5PLGafpuqRSInYnmlgVLXgVew31XUrbakWw9UB4iJzKCG4UE3lHzYWpWOp0r
	 gCc3JDEFHsL1EEM95V6Go8JyPxfLaaVJpbZvqbuP8eWnUDbNv38EebkSx3Oc8Fp2wjPdN
	 AomXg48gaUl5UvACtPzp8iDAcSGAv7OUMvUXjMfvjAxSX6ETp/+eRT5wM4tzADbNXMxLo
	 2YvMm16ZNnu/tXmF5JfCROGifzfiE1A0w1irGYgsOj0EEVjgbGfFj4cp/ftf8sldCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVsRu26u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C13606A31F;
	Wed, 30 Dec 2026 19:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVsRu26u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109571F000DB;
	Wed, 30 Dec 2026 19:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659875;
	bh=dP44tfohm5nBB27UpOApH6xV2SjkCgpJVV8GkcNkqcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XVsRu26uegeAljgLa6A6VKZ8ZeMeEDDBSjmPuese83JbJeG6RNIZvubaXpc6F5lyO
	 KLdIbQeImSjbGMmHawahuIw2plCur54ooyRv8aA6IHSSGlsHV98gQ647Vs5EDKdDfE
	 gQjGIMghivl6HFJm79p3valwbvaC+ZeO3C1EYV9ZH8p30/UICXXY4QYJrXQcDrj1lV
	 h6PFisq+YaKpUm++RiQBIAXGKDVWZuamrDwGnBR2KZeboLN1hz7I2yOu19KtJaT5fD
	 IjVmBao4Pd6/3CikTwYcTtrDdNTeuF8RpII+/LPl7dBk25r2MBqNCtHz4kNIArTCGh
	 riIYA5FqDOvFw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:22 +0200
Subject: [PATCH 08/39] slab: don't export kmem_buckets_create() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-8-2b0dde337b57@kernel.org>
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

No in-tree module has ever used kmem_buckets_create().

Remove EXPORT_SYMBOL(kmem_buckets_create).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slab_common.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index d4f1649c36bc1..aa173e8a4c99c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -537,7 +537,6 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	return NULL;
 }
-EXPORT_SYMBOL(kmem_buckets_create);
 
 /*
  * For a given kmem_cache, kmem_cache_destroy() should only be called

-- 
2.53.0

