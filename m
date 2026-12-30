Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660131;
	b=NRI68clNRseaM5y2c1zc1K9DxcvBtpb3mVxqNxzN2CtIlipF6YXnyS668H49dT6s1g5U
	 YMx6JXYobESVmiTwLtYg60PslQQfTJGzCOhwglBn8uZBIX5rDpLq3GJfup1/7gyvOwMfF
	 ZSgKW6AwjkBCeMmfg+6N4G+xTip2C3cpWTKwhuXFO3DrtjTY1dJy/ec0UffHtfsQhvt21
	 PDUdD27wxfwYMRoLewwBAH8cxkU8Rxf+/BwhrF+3mGSEdTZe4RKGQ/PBY7OV0I16MWR/C
	 09jiu0Gk2kgOKvbQ1n0oCJv5p5K5CQsLCraGff9+vpEh4oHhADSRwx5DBiAG0s6+maw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660131;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=xRWs/0fhu6i24op0r3NYfKqCOP1lc1sc3V/k+MtWOSE=;
	b=I74uNQNWOU69iojqQrRTDixbo5EJFdgnM9m5SVzf2dFWNyE6Xm6b/dnioMY/RYE8sbCn
	 rKTwr0qu3Wg2xSEe3ZX5DavGpcbVQkid+iTtFVT3bEZZGiMfsC0JjRjsD8cYVNIldsy8I
	 dynS2cFwvtJ7xJXoO9egNub9paKrgfyBCS8FUFLBn2IcKavUyCqDZ8Viq8IcQ41JPouUu
	 lVLpWvjumWsuXBDAsiNkj0xzHCnXP0SmuKvaRE0EsRi8dy6wQ+CukUZoZny6/01aokp9S
	 G5vVSZKQtwEA/jNOaNY3M33LPMS4Axvjv+6yeyvwUoi8diBOdRi/9ailfDpErfNufdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbjSoRwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694B9606A31F;
	Wed, 30 Dec 2026 19:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbjSoRwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7C41F000E7;
	Wed, 30 Dec 2026 19:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660131;
	bh=xRWs/0fhu6i24op0r3NYfKqCOP1lc1sc3V/k+MtWOSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CbjSoRwAab1HVIT72Cfk6FlFBT2k8dti1cUM8r2N4qAVcVo87/NA/gH/azeXrq1lt
	 iM36pybXocj/fLHfQuG+jfI+LILODbjTJKKEtNspNKdipkT8aGucY9Vw3ATRsK1AS/
	 Xk5LgMy81D9E2OC5GRhkV7Vc/L+j4gmiaVXXO7MoZ6FDXnrdodqe+HOG32jVbJCUp/
	 +NrqTftbh2/YVl+agDaS8dLlo02RGqLzb5ntFlD+WMz00R+A9AT1kYJeNxVALIxU9d
	 F3oopV70ofIlljmJpk4hb+UL523YjNAfVUpBi/Yp6cQN3PxFS1C6R4smKYlzoiXUP4
	 0bISVS2En6gjg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:53 +0200
Subject: [PATCH 39/39] mm/vma: don't export mmap_action_prepare() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-39-2b0dde337b57@kernel.org>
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

No in-tree module has ever used mmap_action_prepare().

Remove EXPORT_SYMBOL(mmap_action_prepare).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 563d88d1e202a..9f56a29b5032f 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1557,7 +1557,6 @@ int mmap_action_prepare(struct vm_area_desc *desc)
 	WARN_ON_ONCE(1);
 	return -EINVAL;
 }
-EXPORT_SYMBOL(mmap_action_prepare);
 
 /**
  * mmap_action_complete - Execute VMA descriptor action.
@@ -1614,7 +1613,6 @@ int mmap_action_prepare(struct vm_area_desc *desc)
 
 	return 0;
 }
-EXPORT_SYMBOL(mmap_action_prepare);
 
 int mmap_action_complete(struct vm_area_struct *vma,
 			 struct mmap_action *action,

-- 
2.53.0

