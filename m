Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660065;
	b=kdsLfLI6V0XY52djxu5MsTnF4wmR+vTc55JXN1T45ztQHsty54PM/xnylODvbT506dQq
	 fJlcBrRMXYObPWGImNyZJ3CSn5tXQMwE71kp89y+NIgc1423YMVW4rzb7/2aCpBR9YR1i
	 LNnYLm8kPsjzKupCZbMWEeEP/wtZfSDDo0CO3UDdR6+XO44OkgHIxUWPV6N2IIEPW3rEp
	 bsCkWOGag1zkdtVuQsOCj171rXTW8Su4B+ScglGIeM9ij77oasWdwO3qBhhV1CAUNpZVz
	 9CxC8fbNBY/7M/1f/MsdkpV+nuS00fTR4meQL4GtxQ990vMqkXhHRPzrjJ2i4m5+tkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660065;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=PT/wbfVWhlbQbl5mIflAneArbSLF3EWdNFTa51Wvxio=;
	b=JGVoiSNAS6nJBsQup6AarCrJOmW3hq4U5RkOLfCgytVoPHRq598hwXUg0FPliqCCSNfQ
	 bXqmaQ9q5BEBiQBcaaY3+wpxKPe8sUZRlHryqU2vIaB0zoyRkoWU470fG0A+WvTwKon57
	 wxIz4DQzr6zbmvxBUS7H70SyJuBRwBYsR5BUb9qlbdv5jsLu0ofTPQyC3cs/vzTkyoPZW
	 /+geQiy+nrmgB1Xe7qEpOqAlrbXoKEQHVLBO2EcB1tqblf25rq8Z3nY9f9SucgfdPoKsK
	 yh+xbzB7cq8aphaJlGaGL2Y2itwXANMaN8w2rlAncrWwYruD1D7vucx/tGLh9oIuHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kPSTcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9153B606A31F;
	Wed, 30 Dec 2026 19:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kPSTcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC701F000DC;
	Wed, 30 Dec 2026 19:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660065;
	bh=PT/wbfVWhlbQbl5mIflAneArbSLF3EWdNFTa51Wvxio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h9kPSTcXmkR+y+b0uhCx2scdMbhjt/mvwQZB3W4D6mlNHvOmtg0OYdlx1gyeOX9ts
	 fCh/TLX0jo5DUYH5mw35y10lNmDDqJyXqYlUdsPq8q/mb7P3OShBTcYgrWhXx9oolw
	 pZ+GHfI608sEweuaba86ldUKbpVGMLJmoy+cDOquW0n3i8HKj9xdYnUh/mCEHvSceI
	 c4Sa1Eyidfq/nJo3DeyzG/k087KnprbL6Ekd5gHUXpWbBX/YB5QFufVo6y6rvA8O6F
	 vP4nAVh/Y/SggLJ4wjglwiOs03hxNVaNXO6yP9LhfBgOHvQkrEq65WZq4oQRn3WIHd
	 lsrwHo8ztVIWg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:45 +0200
Subject: [PATCH 31/39] mm/migrate: don't export folio_mc_copy() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-31-2b0dde337b57@kernel.org>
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

No in-tree module has ever used folio_mc_copy().

Remove EXPORT_SYMBOL(folio_mc_copy).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..5e40f83966c69 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -789,7 +789,6 @@ int folio_mc_copy(struct folio *dst, struct folio *src)
 
 	return 0;
 }
-EXPORT_SYMBOL(folio_mc_copy);
 
 int sysctl_overcommit_memory __read_mostly = OVERCOMMIT_GUESS;
 static int sysctl_overcommit_ratio __read_mostly = 50;

-- 
2.53.0

