Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335217;
	b=2RBrQk2p+RKMyee5/CL9j8XEznfOSdILf1GZWWoO/jWQCIPZjDZ7WyUPOYCzL3i91g92
	 zpZO4Sz8CjottySpVY7KUR/QddOGKMASMx637C8xRHUgcx8BruYJ9Dl+xq6owkVxpW4uN
	 9p5D65v0nFOT/FNfnQMP81/ZMo+3Q2vb+wWzrawrBTvGqtQ8tMejdhRLcOD4+QfSoKW2q
	 kylfhvApqmK5aOfj6fxIFjbbHv6cbPwzjmDx5Zxv6e1uAPqGZn3QzjxD/hLydfA9jwYrg
	 yscutQs4uOfgQHLzf2FoSkRWecEcH+DU7/W0ZFPPN3hZCUuNiYKpKiNt4NRf+WHzVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
	b=K6ge4KMdpr2bQvT7gX0KmLHfp2hfcGA7pqlTKYns3FIvRBUHYwTTTenwAjwdEtlCyxcw
	 p+f4LIAaFTRimlH31OnRfTTR0mWvnonBK+xCoTOIU6CXroJb3/lBRjjop0qKmMGMn+vMW
	 tKN195+CNwq7xJ4zCgCmef0gkX+OwF+gMrUfq9XUQCUsDNZmbpAy7qSivDNfutcuAwD0H
	 RyyPFJY9zlcWjaJtOHZ91QT10c0idrtn0Xx7n3CgVHXz/iODDQd2ZBn79XGajiJnQ7lBf
	 43moZzKSc5ucedt5BrvXzvp76PkD3yYcNb03VMf1e6/PMhiSlmfjNUCYhgRjFgsc9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S42+FAgA;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB8D606A33D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB8D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S42+FAgA
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d543b6b6so1913517b3.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335215; x=1796940015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=S42+FAgAeADvNKlCF2gv8ndvOBdypA2n0panOhvI4XG56gkNS4RTYTyXaCVP9Vvyw+
         23nNsf9thIsDQV9Mc4th1fwQinWEdkQxdEUz8jLza7ueUkDnkr/Nk6Hu28iNY0gySJKm
         v2nfgCgFon8pVXM8MGO0fCI8MGpkU3MDN2fA/VGEDYWACK+1j3jGBTEgPc+4aMcEebae
         n+OVFXcFNDPoYpo9aatwmplzN2IlbAvfeN9LBWnoeDBB9YGS261WPBXSUxpaejDEZyLt
         0Jf119IxaTjo6YC1+LfSzBvp2i6+o8zaaa7T5QFt5aaRvN0odMEziJzO2l9EIBz4+HQs
         OrJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335216; x=1796940016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=iL/hSXE0MeekWJaxITuwd1A/vq0QQe9GgJ8NW1n32FSsuzVEgcqvyIFyo94DkyK+Qi
         kfjJLwlOocedfjNmJSvEZleCACVUzEuIjXsHyB0QF5qXeg9sWQ0w/CTGP+XkSn+/P8om
         pCEcCbzCAsZLGZAjRmovTz36mbv5BhnLfCHpIE15TprNHNjccuW7ec77KWHlCKE2ZUM3
         AOB14Q0xfHMt0IC/81aZ2KTvniBa4MQlS5yIgtPINg0+iPs9+rBwXz/CLTq3VN/e/9pJ
         p1wTRTDC+p8RbEAt4AteTFA6EBZT59/ZmGotTAru13eIl93vNRfOXoypFeH7Jmgq3unl
         s/AA==
X-Forwarded-Encrypted: i=1; AL+hErE54kGgXsWSzsGgydpeBa6/44pMvAAxZ1cykF0LCcgSkrFT5V0OPGcsEPCQxb9Da4k80kMiD7xb@vger.kernel.org
X-Gm-Message-State: APuU4Z9pIzOfcDhQdoXP2RmbqFplzH7VM8hq01nHl4zMNxN+KkVR3MLF
	FfTl8JIgA1dRab6VgmSOZ/SBNiaIe9eST0CfIJA1B/TgvtBj9qPw14I/
X-Gm-Gg: AZFdTZc3b0GIL2sC3PrjhWdIth/TZKasCpQyxy2VKTK0537owdRVqkjIfpJyxCK5gpT
	45uuRT7/ogaI2II+GHDhvkxcVllvMNXZVPKCJ//lY+DDDrs5yD082X7O44BX293zZgmIWRIAcA8
	e8Z7kc9jXWBrqMVqfUgGsYPD8fF7c3FeXmjvEGDH3zoA+JEqbCoo0X6gIjABZZoWMowpYqgeF4b
	JJI/Dgxlm4thbTtzhD91mgzHhlZPj8BRGQbnHhN8BiW0mrE8Yjaz80RKk96Xqzjbi5cuYD+7Tdk
	ExDWl0cxddNBjHG1J9y80CG2qz6ygREzW9M7LD+JtQFMuDCkfivs6ZlG7T9w/riAsak8Yyr8/JA
	Rhj1DN9dKV0pbygPPOhETk5zcfYY+MT88MXWyY7ZUBEs81aWliCODG01Ei2kii7OHiDjT3Gv3DM
	dwSa84QWZ4Tkfp30n3KQCZZAdPKKtslXb3Lbs0RhcGUCEFuff+oa5Tq6OkQhOzWvd1cEFm2IkuP
	kv+oR6ctAVsU975wB8gD2jbuMCng99SgPPmoANAorCi1JAWhdhtBEGC81Xr7FAU03bXKWpPQBOn
	hLaK6y+O9+vRsaOYjo0yoFMnPVguUyooPmgGzINVY6au2Rrb2vV0iJ8mU9Npi5p5/ss4gv183oc
	xBHLdFNb50GnjeBhPe5UAaWz2YA5UNTkvPJuJ
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id 00721157ae682-8b66065bc13mr1120047b3.41.1796335215458;
        Thu, 03 Dec 2026 14:00:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm194709d50.14.2026.12.03.14.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:14 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 02/20] mm, swap: prepare the swap IO path for vswap
Date: Thu,  3 Dec 2026 13:59:52 -0800
Message-ID: <20261203220010.1302207-3-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Swap I/O derives its device and sector from folio->swap. A virtual entry
identifies the folio's slot, so the I/O path needs its selected physical
entry separately.

Pass the physical entry through submission and completion. Check batch
adjacency using the previous folio's entry and size, and carry reclaim's
NOFS restriction for the backend check. Physical folios still supply
their own entry.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/swap.h     |  2 +-
 include/linux/swap_ops.h | 11 ++++---
 mm/page_io.c             | 62 +++++++++++++++++++++-------------------
 mm/swap.h                |  3 +-
 mm/swapfile.c            |  6 ++--
 mm/vmscan.c              |  4 ++-
 mm/zswap.c               |  2 +-
 7 files changed, 49 insertions(+), 41 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index b3849df810f7..26f63356da82 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -412,7 +412,7 @@ extern int __swap_count(swp_entry_t entry);
 extern bool swap_entry_swapped(struct swap_info_struct *si, swp_entry_t entry);
 extern int swp_swapcount(swp_entry_t entry);
 extern struct swap_info_struct *get_swap_device(swp_entry_t entry);
-sector_t swap_folio_sector(struct folio *folio);
+sector_t swap_entry_sector(swp_entry_t entry);
 
 /*
  * If there is an existing swap slot reference (swap entry) and the caller
diff --git a/include/linux/swap_ops.h b/include/linux/swap_ops.h
index d57b95931cd9..61c5abf59a7b 100644
--- a/include/linux/swap_ops.h
+++ b/include/linux/swap_ops.h
@@ -12,11 +12,14 @@ struct swap_iocb {
 	struct bio_vec		bvecs[SWAP_CLUSTER_MAX];
 	int			nr_bvecs;
 	int			len;
+	swp_entry_t		entry;	/* first slot in the batch; addresses the IO */
+	swp_entry_t		prev_entry;
 };
 
 struct swap_io_ctx {
 	struct swap_iocb	*sio;
 	struct swap_info_struct	*sis;
+	bool			nofs;
 
 	/*
 	 * Pressure window: opened by swap_read_folio() on the first folio
@@ -40,15 +43,15 @@ struct swap_io_ctx {
 struct swap_ops {
 	unsigned int		flags;
 
-	bool (*can_merge)(struct folio *folio, struct folio *prev_folio,
-			size_t prev_folio_size, int rw);
+	bool (*can_merge)(struct folio *folio, swp_entry_t phys,
+			struct swap_iocb *sio, int rw);
 	void (*submit_write)(struct swap_io_ctx *ctx);
 	void (*submit_read)(struct swap_io_ctx *ctx);
 };
 
 void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter);
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw);
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw);
 int swap_fs_activate(struct swap_info_struct *sis, const struct swap_ops *ops);
 
 #endif /* _MM_SWAP_OPS_H */
diff --git a/mm/page_io.c b/mm/page_io.c
index 62d1a5d42287..062bfce6f0de 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -265,7 +265,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
 
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 	return 0;
 out_unlock:
 	folio_unlock(folio);
@@ -340,36 +340,36 @@ int sio_pool_init(void)
 }
 
 static bool swap_can_merge(struct swap_io_ctx *ctx, struct folio *folio,
-		int rw)
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
-	struct bio_vec *last_bv = &ctx->sio->bvecs[ctx->sio->nr_bvecs - 1];
-	struct folio *prev_folio = bvec_folio(last_bv);
-	size_t prev_folio_size = folio_size(prev_folio);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 
 	if (ctx->sis != sis)
 		return false;
-	return sis->ops->can_merge(folio, prev_folio, prev_folio_size, rw);
+	return sis->ops->can_merge(folio, phys, ctx->sio, rw);
 }
 
-static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
+static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 	struct swap_iocb *sio = ctx->sio;
 
 	/*
 	 * Callers flush a batch this folio can't join before adding it,
 	 * see swap_read_folio() and __swap_writeout().
 	 */
-	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, rw));
+	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, phys, rw));
 
 	if (!sio) {
 		ctx->sis = sis;
 		ctx->sio = sio = mempool_alloc(sio_pool, GFP_NOIO);
 		sio->nr_bvecs = 0;
 		sio->len = 0;
+		sio->entry = phys;
 	}
 	bvec_set_folio(&sio->bvecs[sio->nr_bvecs], folio, folio_size(folio), 0);
+	sio->prev_entry = phys;
 	sio->len += folio_size(folio);
 
 	/*
@@ -388,7 +388,8 @@ static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
 	}
 }
 
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys)
 {
 	VM_BUG_ON_FOLIO(!folio_test_swapcache(folio), folio);
 
@@ -410,9 +411,9 @@ void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	 * swap_read_folio(). But the write path opens no pressure window,
 	 * so there is nothing to order this against.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, WRITE))
+	if (ctx->sio && !swap_can_merge(ctx, folio, phys, WRITE))
 		swap_write_submit(ctx);
-	swap_add_folio(ctx, folio, WRITE);
+	swap_add_folio(ctx, folio, phys, WRITE);
 }
 
 /*
@@ -493,7 +494,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 	 * window opens, so that each batch is billed for its own read
 	 * rather than for the next folio's lookup and decompression.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, READ))
+	if (ctx->sio && !swap_can_merge(ctx, folio, folio->swap, READ))
 		swap_read_submit(ctx);
 
 	/*
@@ -529,7 +530,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 
 	/* We have to read from slower devices. Increase zswap protection. */
 	zswap_folio_swapin(folio);
-	swap_add_folio(ctx, folio, READ);
+	swap_add_folio(ctx, folio, folio->swap, READ);
 
 	/*
 	 * Synchronous devices do the whole read at submission time, submit
@@ -561,8 +562,6 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 	bool failed = ret != sio->len;
 
 	if (failed) {
-		struct folio *folio = bvec_folio(&sio->bvecs[0]);
-
 		/*
 		 * In the case of swap-over-nfs, this can be a temporary failure
 		 * if the system has limited memory for allocating transmit
@@ -570,7 +569,7 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 		 * folio_rotate_reclaimable but rate-limit the messages.
 		 */
 		pr_err_ratelimited("Write error %ld on dio swapfile (%llu)\n",
-				   ret, swap_dev_pos(folio->swap));
+				   ret, swap_dev_pos(sio->entry));
 	}
 
 	swap_write_end(sio, failed);
@@ -642,7 +641,7 @@ static void swap_bdev_submit_write(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_WRITE | REQ_SWAP);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 	bio_associate_blkg_from_folio(bio, bio_first_folio_all(bio));
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
@@ -671,7 +670,7 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_READ);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
 		/*
@@ -689,13 +688,15 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	}
 }
 
-static bool swap_bdev_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+static bool swap_bdev_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	if (swap_folio_sector(folio) !=
-	    swap_folio_sector(prev_folio) + (prev_folio_size >> SECTOR_SHIFT))
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	if (swap_entry_sector(phys) !=
+	    swap_entry_sector(sio->prev_entry) + (last_bv->bv_len >> SECTOR_SHIFT))
 		return false;
-	if (rw == WRITE && !folio_blkg_can_merge(folio, prev_folio))
+	if (rw == WRITE && !folio_blkg_can_merge(folio, bvec_folio(last_bv)))
 		return false;
 	return true;
 }
@@ -711,7 +712,7 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 	struct swap_iocb *sio = ctx->sio;
 
 	init_sync_kiocb(&sio->iocb, ctx->sis->swap_file);
-	sio->iocb.ki_pos = swap_dev_pos(bvec_folio(&sio->bvecs[0])->swap);
+	sio->iocb.ki_pos = swap_dev_pos(sio->entry);
 	if (rw == WRITE)
 		sio->iocb.ki_complete = swap_fs_write_complete;
 	else
@@ -722,11 +723,12 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 }
 EXPORT_SYMBOL_GPL(swap_fs_prepare_rw);
 
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	return swap_dev_pos(folio->swap) ==
-		swap_dev_pos(prev_folio->swap) + prev_folio_size;
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	return swap_dev_pos(phys) == swap_dev_pos(sio->prev_entry) + last_bv->bv_len;
 }
 EXPORT_SYMBOL_GPL(swap_fs_can_merge);
 
diff --git a/mm/swap.h b/mm/swap.h
index 0eaedbedc3d6..95c5be9c8c27 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -320,7 +320,8 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio);
 void swap_read_submit(struct swap_io_ctx *ctx);
 void swap_write_submit(struct swap_io_ctx *ctx);
 int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys);
 
 /* linux/mm/swap_state.c */
 extern struct address_space swap_space __read_mostly;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 818189c82ea9..153e73b96a7a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -330,14 +330,14 @@ offset_to_swap_extent(struct swap_info_struct *sis, unsigned long offset)
 	BUG();
 }
 
-sector_t swap_folio_sector(struct folio *folio)
+sector_t swap_entry_sector(swp_entry_t entry)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
 	struct swap_extent *se;
 	sector_t sector;
 	pgoff_t offset;
 
-	offset = swp_offset(folio->swap);
+	offset = swp_offset(entry);
 	se = offset_to_swap_extent(sis, offset);
 	sector = se->start_block + (offset - se->start_page);
 	return sector << (PAGE_SHIFT - 9);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 99cb209797b4..3ad66f2a16d8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1115,7 +1115,9 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 	unsigned int nr_reclaimed = 0, nr_demoted = 0;
 	unsigned int pgactivate = 0;
 	bool do_demote_pass;
-	struct swap_io_ctx ctx = {};
+	struct swap_io_ctx ctx = {
+		.nofs = !(sc->gfp_mask & __GFP_FS),
+	};
 
 	folio_batch_init(&free_folios);
 	memset(stat, 0, sizeof(*stat));
diff --git a/mm/zswap.c b/mm/zswap.c
index ff3b0ceb10f4..4732d2938f4a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1163,7 +1163,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
-- 
2.53.1-Meta

