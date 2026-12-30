Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660032;
	b=NfI8lx+7EhPq6yZqjeorHKDQfQgaKl+75GswnnR4DNMGKoHaCwD1PdxS+So26llyRrNy
	 PBed5RXWjL3FvcFgZ/tZ13rFYMNUlJDLUgfMoVeMCMGcDRRdoxfv5B2ydZQjrmrgu55SZ
	 9d1k+n+Y7w0BR2Nzz2JmmxlpT8CmAvCSbl58Hc6ELL1KnHZ2NgxU8UaCIpj4XwgvVHdZt
	 VSK2ETQqxYLfPqn5u1KoDldRrksKzx5LlZPhDxf4lCzAximXtBVdOr5/bXW4kKjkVn857
	 qZl2mms25JnD/5Y8LelgFOtGsbB40LONmkIHW0/t3Ow/7J9DcvgNSUlrMTllvVZViLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660032;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pAgknGmPKmQT289EJIKpWKEF2e7CeOEOw3NUTinel1w=;
	b=viMlI6LcRiBPT64LbRzzdBCBCB0OjSNFcD5fajBXISOnVk2aIVLRGETSn0EFF5OyfIw3
	 MtziUVpxxDz1ZHP0bRHBNtlMR+iY0clLEoPV+B1oXe3SlhvUzsWQDTvpjn39yNKg5vdoi
	 eqPRuk958WUhM739SufpdMEczVAQLhV1ixWpVI8644Pl0jX6XhxGkVLKOogl/uPLnw+d2
	 W/BRwUzCuE6NoYcdggDGL382z5rlJnUKsTOh7XB/sOJSCeO6YPRWHOL3lqNc7ooqN/J51
	 yW4kEtKwKYTr14BpugRbTgj5GgsTJnS/7Wxm4W7OrtXDzgh2p/ls7A+ZG0E6vfXregg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/zd6Vs5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60829606A31F;
	Wed, 30 Dec 2026 19:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/zd6Vs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE931F000DC;
	Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660032;
	bh=pAgknGmPKmQT289EJIKpWKEF2e7CeOEOw3NUTinel1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c/zd6Vs51j3w0RuXLaay5sjOAIUVmDRoAialXxu/0RyAWgAUfsLrymZMEw9NgtmF4
	 mTf5cCDDDHYa0cTCM1mjc2ro9Rwk88J52xX0L+jVVOBQ+FdKDVQP2kFmQHiLTvJLZe
	 eecUyWTqk3jLO6yheyX09/TAetSwR+sVp2jd+dUkVxC5KzGg9FjiXdkgx7w+UPh82B
	 FWnRBk/vGP8SVyL1GRYvbKi3/7TP/Fzh/x29TXvxvsQy4eILaJifDmIHCgpjm/9MxK
	 wePZQpFcC0TRuHDQnKrdctbwm1FYwNjSsCEcn6lpMbfKSiyabZqMhW34Pydjfx31sz
	 VxMPQhrqgrWTw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:41 +0200
Subject: [PATCH 27/39] mm/mempolicy: don't export get_task_policy() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-27-2b0dde337b57@kernel.org>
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

get_task_policy() was exported for KVM in commit f634f10809ec3
("mm/mempolicy: Export memory policy symbols").

The direct call was dropped during review of commit ed1ffa810bd60 ("KVM:
guest_memfd: Enforce NUMA mempolicy using shared policy"). The merged
guest_memfd code reaches the task policy through built-in MM allocation
code, so there has never been an in-tree modular user.

Link: https://lore.kernel.org/all/e9d43abc-bcdb-4f9f-9ad7-5644f714de19@amd.com/

Remove EXPORT_SYMBOL_FOR_MODULES(get_task_policy, "kvm").

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempolicy.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 4e08ab04909c3..367ea9bd82a86 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -409,7 +409,6 @@ struct mempolicy *get_task_policy(struct task_struct *p)
 
 	return &default_policy;
 }
-EXPORT_SYMBOL_FOR_MODULES(get_task_policy, "kvm");
 
 static const struct mempolicy_operations {
 	int (*create)(struct mempolicy *pol, const nodemask_t *nodes);

-- 
2.53.0

