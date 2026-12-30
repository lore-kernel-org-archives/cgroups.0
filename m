Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659859;
	b=kSpkB+i3epxKvX3055qTuV6X8KM9fiLYy0vb1iXvc2kHPIsPW0vST+zSSDnHZJR1wmSp
	 kUJSy7AjuhJjsJcR8kl+9s5FjAbs260BfFkYD/5/eEYSE2XhUTAbaUONDwjOlno7xSSsA
	 E/sqGxVUHAgkP5O4wsRGKy1HRJqhu4ERGDMedbPgh2M5nRMpqHAC6EtjSTNOlB9RcMb/1
	 xK2J+Ykkj2/iUln3rBixGuoMJwdR3YGEHfjkhc+LLUh0e3nR/BINMyThhQ/3dnd8joa13
	 QjrW1/tBBgOAmIZxTBeBihaLC4dwFO7KVQvVawCn0mehau/2cZkjsqUTarqH/+Im+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659859;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Wp5DTzfumVmMgoPC2Vxa3uZ7IRjs8uXfuKbzTH2T8Eg=;
	b=3B8Dpjt8eqklRwCympsvQZGTTADAOf7QYKsJdcFyizt6Ufe+0w9RwebhaPBNzt5uE8El
	 ibDlrIRyn1Qqz4MABpJaF06nJ+6SxTndbq0fVmcBMHecy1tPDXDZhCKdIKstuol9PaHVd
	 zZaG+Js9DXXmZpFcQZvs06ZyssIcJf/AUcjdQUXz7iKT91fyav8baAi8IgD9GmINW9RBW
	 Ozo/vntzuvlATOLH771ik+A/r8s1fozLe9DZCBMhxcyD5OoIulF/qKmz1qkmYghQy/Eu+
	 L8ayXvPRLfnKTnzVKIG4EuTfF7AN+X0rhz03ZtutOZIcMdMkzSGYfoXoonSWnxDKzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPmotXZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F3606A683;
	Wed, 30 Dec 2026 19:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPmotXZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936901F000DB;
	Wed, 30 Dec 2026 19:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659859;
	bh=Wp5DTzfumVmMgoPC2Vxa3uZ7IRjs8uXfuKbzTH2T8Eg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPmotXZfMPvOGlVWaHPNn7c/AsmX+C3h5r1t8+/diLK7SzC+EqThrFZ1vucGuf94n
	 PoH9/hlrS8bw7mgzragmmv9ZqIWfv5eDKiy26sjBPTKhRc5QxG2aMCOfn44+nTNEuP
	 34haVP/EGNMZY7O2FV3zkGonT+Ow6PNidbCTq3XNOx0iudsGWpWGt1PcIHZMSOqXqJ
	 aHtwoakSMPtYIYhQYRXkdktdM2W8QWim5uM5v8weN4ILk+OlugYAnQtAMf0PetPi7o
	 Oi8dTKDqPRX5LWQ8HF2ht56eOoRZn0Lq1JIFWkVPXZWqMoL2G0kc8F7gmxj+SiVioM
	 Pd6nr3aNQTLeQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:20 +0200
Subject: [PATCH 06/39] mm/page_alloc: make free_contig_frozen_range()
 private to mm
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
Message-Id: <20261230-mm-drop-unused-exports-v1-6-2b0dde337b57@kernel.org>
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

Only CMA calls free_contig_frozen_range(). Declare it in mm/page_alloc.h
with the other frozen contiguous page helpers under CONFIG_CONTIG_ALLOC.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 1 -
 mm/page_alloc.h     | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 0863b502a692e..5c36aaec28718 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -398,7 +398,6 @@ struct page *alloc_contig_pages_noprof(unsigned long nr_pages, gfp_t gfp_mask,
 #define alloc_contig_pages(...)	\
 	alloc_hooks(alloc_contig_pages_noprof(__VA_ARGS__))
 
-void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages);
 void free_contig_range(unsigned long pfn, unsigned long nr_pages);
 #endif
 
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 9cbec14c1e5b1..f5df1bebac5c8 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -273,6 +273,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 					      nodemask_t *nodemask);
 #define alloc_contig_frozen_pages(...) \
 	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
+
+void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages);
 #endif
 
 #ifdef CONFIG_NUMA

-- 
2.53.0

