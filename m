Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659950;
	b=dLADbmOg2pHtrCJN8q6GUVdOEy6Zn2TRR8VvpQYuayNejPpmXvDFDWUEXCq0S8Ysue0/
	 DklC9JmsNeBIF9CHzjfvafYx4DNnEcB4U2Ekfyo0/fi5tpV03sk5cOSoFiRd2sEJLNQpn
	 Z7A0f3+QyFUf4JLZDKH9fcEq62/MJIcagEDOQGtmORPhoF14dZd5e2zaVmIl1Ep6Bbt0i
	 nb/J1kz2ryfO3ltV3/tsBjg5o/foh9Hwha3JMw8K4HJB/LjKl5OIGxmF2UpmlIF5pq7Vs
	 nqQNuL2Xeb8RqicwUtTYSnNuuEQLTvWZl3gaKCo1VKmt7kt6dZ9JKQkNkH4BF6V/jvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659950;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2P49dV3kj2RP2qmVMa79xJOgiVdSoGcg4z8Qp4vRfbw=;
	b=o0/FpKUMSRjHZ37iGsUch2PThvtDp0SQvCNmWkXDiL0f3G2YbNASDWc5riPDCi+9wAwJ
	 v7X9UajP7bx+oQLSKSmIlWudLARQZfyA4p/x1cjrkbIxnLWBGOGWP1nUd51QRRgc8wd94
	 kO5CjHCqYCNZ5FOtXdrPumPa7S4S/QRZTP/s0Oe92pYkj5+OK5KSBvLT46dJiWSZUBudR
	 B0eiPZtR/q7WEIp9jLpNs/VxA4StX3cucef9X8+x8bCS1Ve04ewcnywimBoPEvwN4Nfkn
	 o/VpqWWnlaKkXzyDORGqISDp92oGjXRWexHDojXONOgoyTfDEwSKNajVHX7SMvbHq2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Oou/lBCM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8FF606A31F;
	Wed, 30 Dec 2026 19:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oou/lBCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0EB1F000DD;
	Wed, 30 Dec 2026 19:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659949;
	bh=2P49dV3kj2RP2qmVMa79xJOgiVdSoGcg4z8Qp4vRfbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Oou/lBCMIm3YeoWaTQe++uckry13qBAleZncjOFva61j/rZyoyf1E7yqNZ40YyZG0
	 c6aEoV8r020nWCHWqv53xPwQs/k00UWDFTa3/YsoN2FDYy6ugvXFVxqfU2LERl3l1q
	 j08+m0FirJe/cSuMaqW/AnfrzN5U/qMJvngn/fYgQDX7uJBL7OfWML4Q/Lmm9xKjYI
	 CDFjjQz2MB2cOCFIVxlv0+cnCjTtKoo3zf0QSxcWuyWH0o2VMXmsFO5MMMt7Ina1sr
	 ulvtbIkdRzJZsi5nTutMgA09iNQriZRtvDT7aosUkGBK/E5IFiPHgfrSDSHHeQ325W
	 aVeN2UP3vWcAg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:31 +0200
Subject: [PATCH 17/39] mm/debug: don't export dump_mm() to modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-17-2b0dde337b57@kernel.org>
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

The mmap_lock assertions used to call dump_mm() through VM_BUG_ON_MM() and
could be inlined into modules.

The switch to the rwsem helpers in commit ba168b52bf8ec ("mm: use rwsem
assertion macros for mmap_lock") removed the last modular reference to
dump_mm().

Remove EXPORT_SYMBOL(dump_mm).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/debug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/debug.c b/mm/debug.c
index d000878154fec..e021af9c2487c 100644
--- a/mm/debug.c
+++ b/mm/debug.c
@@ -226,7 +226,6 @@ void dump_mm(const struct mm_struct *mm)
 		&mm->def_vma_flags
 	);
 }
-EXPORT_SYMBOL(dump_mm);
 
 void dump_vmg(const struct vma_merge_struct *vmg, const char *reason)
 {

-- 
2.53.0

