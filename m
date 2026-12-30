Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659867;
	b=3CLtb+1tJCZFPSuYW1doKb16oAment5MDe6Bep6QCA7EUqYalD+0U/WfEaq3jHzyaox2
	 +Q47T8Xrhl9Bmy9JRVE9AAq3Q+xby8Px+aoKzWAUjhakPER03mXVfeEKhR62K/EpdS5jx
	 4mMYASszAzp3Qo2Fn0H9n4XKrk/SqJTpQw+ikclRV3Xc+4wqE0L3IEpwONYfqbUMINnX8
	 aYoDsOf7NnfRFggpHfj50XTRTK9sS9NNtLP5Q6JTXXquTMhtbACJyO779cmAbs8mFDCim
	 s3dqD/sVbfz750+gxyZMUW2GVJj9xyKOzlGgUHEofDpHLnPbZB9+8B2zf+/y/OlEQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659867;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=cJrRGD7fJ2JWsGruL0B33xvy+yqBIj0d4h8srhLHNf4=;
	b=oTh1k7DqjkHmrrPma4XkCZa/rPJa05Z8r2rtRKLnBGpB9cAtTYqGxYEpg5oq8bwb5rfB
	 4fNnaCmsnFOcYKmiKkq1BjmuVr7OjvuPcHdUdZDDeVUm1w9ArVE9zf2TTAdLvvkgD5jRB
	 pRhuYRomHArvmsxLOxyTRkoi6LRPnHPSu9/q+awc9APdF/Gh3+2W7gPmmYmlMwrgX6GGn
	 nloUS4zh8T3ZL6R98+Wr3dbla5oNIcnwDQPNHY4MWKOCUFIhMqXy0DHzpiJuM1lsiTNEL
	 9FZZXTtq9D3YOuBolXQwpwQiV/9XJW6Hun4GgcC82ATPOQ1EZA8XStDnjBdufgwGMHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N71b5/UE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B153F606A683;
	Wed, 30 Dec 2026 19:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N71b5/UE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC14B1F000DA;
	Wed, 30 Dec 2026 19:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659867;
	bh=cJrRGD7fJ2JWsGruL0B33xvy+yqBIj0d4h8srhLHNf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N71b5/UEaFjQz8hSOhyDxpC1fROu9I1WO8NI6uTh4Xp8hNg+s5UBjv7FEDDKqDoYb
	 D/fHnzJBBQgIqHU7X2WMll/+mJuR8q/2/pVfOeYBSFtg7vkYWO8eswSK9yscvMwQKi
	 QtnbRnYOuWjXKQkAjzM3YZ8PYTymhsgvscaiOvPQDF9M153I3tnr7BVV/AGzcjd6+7
	 CMNFQQObUagj9rWCn8EKU9LcFWW756r6sz0tJAfLN8BtUdcoCgPJWDwhgdLJrFNiiF
	 R6oTSRU2AdRz7Jz5bOzI4PDW69GmF5KUZH+/AG7TrBsfv1M8FA8p7FUtba/k7cntXM
	 TRo7zfygMzFSA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:21 +0200
Subject: [PATCH 07/39] mm/page_alloc: don't export
 free_contig_frozen_range() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-7-2b0dde337b57@kernel.org>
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

No in-tree module has ever used free_contig_frozen_range().

Remove EXPORT_SYMBOL(free_contig_frozen_range).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 3a74f7959fca6..cc504c2f96823 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7829,7 +7829,6 @@ void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages)
 
 	__free_contig_frozen_range(pfn, nr_pages);
 }
-EXPORT_SYMBOL(free_contig_frozen_range);
 
 /**
  * free_contig_range() -- free the contiguous range of pages

-- 
2.53.0

