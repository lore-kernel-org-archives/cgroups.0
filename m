Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659966;
	b=Zo8MAsoraGdNlhMnGmsX9wCRgeekNXcesUAcKxGqhBH3RF2EFR8By6lAmONRbS+nzrFw
	 xtPdZBoo/kHQZlvgpoeLZGfjGk7XIglm24H5J0x4g0NtqVvLUEnXmquaDBW2BxNDuRaJz
	 s+Bn4Lm/6HRzGrBMSIwLmbflQmqM0CfZ5vTzD/uwRgjYF1MAkmoxCxRHvadPqMg7IJVL1
	 sEooEBc5XbdgaropVe+enjjdzizrXlRuHqppp91n1JAw4tTp+C32CIj6WwgNDOpatrKjT
	 wrXmIvGF1wRw1DBqvZGKj3VQvmVRUlJMGdF3XZouLjOJUxR+VzdjMHL3Ys9mknNb0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659966;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=wouxF8R3zEXpGFcOopq302xwk9PD0I3+rohwPpPVtfY=;
	b=vh+EgKo+QOAq2/MOxfpStN8yixECPGS53aSOKj2i/WekSTh1SYJ3rw6OfO+ID9e9IgPH
	 E8geT430hAYGS02DIBQFe7jknQiWbxywvxj4bo+o3KJSfbhpMkFV/F8ZNxds2vmk95SdX
	 rA9xn7PJTmSJKChjeN/Ky/PXgwq5rFPimB+meZaT+AHrGbEwTD6X9fBdWqxUe3jPm8CTR
	 s5d5z2sGLIyhe+lCuDTWYuOJ8mlwoqhaRoUUuFOTzNJjnf2aS3HTLVYwtlcsV1ykcKiu+
	 oNNuZPZUs0GO/0bpDAM0egjR7Sth3hV94dB+cUrPzOLRv7STd1XxT6Ir4ecR864/BnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7loY7bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC0F606A31F;
	Wed, 30 Dec 2026 19:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7loY7bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA1A1F000DA;
	Wed, 30 Dec 2026 19:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659966;
	bh=wouxF8R3zEXpGFcOopq302xwk9PD0I3+rohwPpPVtfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P7loY7bllQvflFhUWJs/Gc7L2rhmzRWsG7QxUO2tVzxMinbcauEu96grl5Jvkho8P
	 Qi/UOitHdfvQKD4X/dzMrP7g2Buyqclthby6bw8uZRHFQDVSZspOJhdX4Vn6oGfzjQ
	 doaqMkntsMAjoOI9JA+jmLVc2P5h+i8S9cxNDzZKav1506ryRaEIu/8mPFh8bp8Zog
	 XOQzBtJNcCcQv9UC1EJz7ccd3xsPx+nkn/pNecLsttsAPhYfnqRNFb7rIIBbnN3k48
	 C/DCPdF+h69FvaZHa4fILHHg+zj2OagN2AtVrFOvSLY+uHa1lVN/gIYA8tcWrmu8mb
	 x4w5eaMPyzo6Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:33 +0200
Subject: [PATCH 19/39] mm/debug: don't export dump_vmg() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-19-2b0dde337b57@kernel.org>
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

No in-tree module has ever used dump_vmg().

Remove EXPORT_SYMBOL(dump_vmg).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/debug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/debug.c b/mm/debug.c
index e021af9c2487c..75d6bb2edeac6 100644
--- a/mm/debug.c
+++ b/mm/debug.c
@@ -302,7 +302,6 @@ void dump_vmg(const struct vma_merge_struct *vmg, const char *reason)
 	}
 #endif
 }
-EXPORT_SYMBOL(dump_vmg);
 
 static bool page_init_poisoning __read_mostly = true;
 

-- 
2.53.0

