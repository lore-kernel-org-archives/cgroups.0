Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335220;
	b=3DBQho8fWfmk+0hLkYpCnbHI/nubstAiHZb1jQhilV/4/QZVjZJaNaKU3R4wUJAaop/h
	 APKchNbTSVZisB8Vl2lD3M91rM/9PLgWzRxL3QZW4/bLLrQFFCtc5TXNwX2BCors9Tjx1
	 i1tcl28ISC5Y2GEmHO/C1g9Z7MX/Qp8jH0CLQJTe77BHlAAFnFPw7izvs+heBOdltVycY
	 uGDYUSXcZmopEExOn+VHmkJWCTw/2cEDigw2Dyzk4D/623pjW0MTfiPhSe1skzCkaUwro
	 rKTpGoF7a2cN90XEvsFLdqWlvGx8zc+TfMFdjHMvoQBCvWy2LgB2ULeR+LSuljNwRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fsj4ssZKA791hjrXJ5AeKjVlIj/lK4V9bPoG18xPtZA=;
	b=P20RX/WSvxQk2gVsTukJ4z0D6XMLWhCRi/1dJ9w7yPknGg9zWzXEzarJzZGmBLs4OX9o
	 HMA5e+hOIoIS2MIvq5n6GVWNnaDjiRzzBgE1UjFAWPv4k3ItCqopXvPUyybkoBZuCkD5V
	 37m01OYkOpZqAPjqAbgx81iIk7qYbDupHsNZIqngFe4A7hK+gdszF9O0nyGUmhLiZLsQN
	 VDb/C8dFzA/VHVdxC3tsAjk4ntZZRHYElLuG2biZGx5yoS7eM707bGmO82Am8WRm36ULv
	 Wc+Lu9G7+oPOy3tNc1+9PLhfcmIQRN8feaKjuTLc68yBysgHo/WU1PeBkIARuwLzm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfBSu4sD;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43D2606A692
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43D2606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfBSu4sD
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b595601695so2925327b3.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335219; x=1796940019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fsj4ssZKA791hjrXJ5AeKjVlIj/lK4V9bPoG18xPtZA=;
        b=cfBSu4sD4QgjhW4hoaY+TOYKNtisy3hpFYX76ApTYSF/4hw75afFf1SCyKnRO6ykP8
         Kl5awuSLAektBRRGBWj6+WmbqJsYEsyRNBxsGXag6c8itvxt8IxEChcXFWdIbOOK6UTK
         MLvKcHdsm7rq8QQihSXmtd+9GgcSxgd4OC8gpht3l2VfRBZ5x4VoLOqLrpy+PWGV9nXm
         /hJfU3m7XewVnJu1IJanJYzAcqAALtDXByZhtEAYAsJuULyxYjjMujpAuxqwhDUSKcMN
         CHKfmPvJnSfhhe8bsu2GDjFgKfzJzX6UuKBfdPeTmLL3CN7D8xad1Hnr2/maPsZYZjDr
         EOjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335219; x=1796940019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fsj4ssZKA791hjrXJ5AeKjVlIj/lK4V9bPoG18xPtZA=;
        b=1ZTtmAnlCfMg8fwAEyVZmV2m8HlCtzsjaXWI4MCtVG4JppJ7OeTXFw6a1LI0akMyy4
         nrcs0f6T6froJ/sOmaxEyAsK+9KXekjo6IEdtl8mhsAXKG131rkY6WoG7oPzpJ/CDPxm
         cZN2yJLmCg/ejd0tAg+thCPXQ62LLmSajPdJPtR4X3eZop0FOhiIicA1TwXfnHEgz28W
         Ii4y881FNiJAES6jMI33vYUtup2hvA+MAy8dFTuXTkzZlNGRRIt5jKi4K/6/aOgd6vKO
         32PVHIbTX1+WvAFxabt4lL1KhfQWtmoMq9RpDY5vD3/Sv8gSr4XesEpmO94W14pKxW6r
         Sovw==
X-Forwarded-Encrypted: i=1; AL+hErFVYsI+taTJj0ViS37hRT1vdloUOOgogj+SGaDK/rNlWpqhEXBaOTGvPO7BZRKSpaO51EprJcU/@vger.kernel.org
X-Gm-Message-State: APuU4Z+iNLgiuoCd9ibhAaWSmR7SMfoWNp2g+3z2KLmELvuJvpRT6xy3
	eXmyzdR4lF8f+Uo230/dSWo6gLeWmVDrBvbxYegWpG140MXUEe4AEErA
X-Gm-Gg: AZFdTZdi5GLh2nCXKVa/D708w3PBzefzcI/diDLVl53OVl42MRYO8YbuTWQdKaSuyY3
	el8w02nrV9KcxdNOp37Q4OsAKob9amzNjXixfD7lNTmdpiKQqj6wt3SVRnB3iyd1YG5fCu1wDYp
	DTQrW2iWU24+tg8QDKuth1j62XajB1t/m2t18N8wET59tDhHa0Xd9+lSZBuR15gt6NfowCZRvd+
	dn93/CXHka2TN28r4Ov2JBv2fxfDqjvO5SHdFQJgtwBtOMkMLsM5HTXf/C9jmDpqCpxiq0QkifD
	st8fO9tqjiilNDz6+TuBXywACylRMffLdwm2nOsOE22t37+koXnRki1NxZ0McScGPNDoXd6LFNE
	BrzeiR5GYWJNlXH9Bedpi71WDz2izePu02P2bioQsGcYKdxV/uXZ9Rn8Mj13rqvpF2kQTj1+lMf
	MVwED8dOIheKMBNNH6h0ZV7FznJk6wQNvqTPdFVWY1l7EwJBoQVRC+oli+Wwak1WpDHSDjxevbU
	BSk4u1KOTvAxvloPA/lxiGVnXvHeVONVH2UxmuAbpnRe9eRrYmelZPkyYepiQTKG0UMvZbL5xkE
	SvvjPM2sawrc6t3AizaJBjv/OKTwY85cs4Vx3vn68YiWYfLcB5Bo72mgSo9UbOn0U1vz0ofSKnC
	DB8140pSVNwKPBI0cK7AltIOt5aLJPAw5/ztRezo=
X-Received: by 2002:a05:690c:443:b0:8b3:6d4e:3f60 with SMTP id 00721157ae682-8b660dbfa85mr969727b3.61.1796335218837;
        Thu, 03 Dec 2026 14:00:18 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:55::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d9a917sm1013587b3.29.2026.12.03.14.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:18 -0800 (PST)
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
Subject: [PATCH v7 04/20] mm/swap: allocate virtual swap slots
Date: Thu,  3 Dec 2026 13:59:54 -0800
Message-ID: <20261203220010.1302207-5-nphamcs@gmail.com>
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

Virtual slots need per-CPU allocation hints for their own device. Add
the virtual allocator and select it from folio_alloc_swap() when vswap
and zswap are enabled and the cgroup permits zswap.

Reuse the cluster allocator while keeping virtual slot usage out of the
physical free-space counter. Avoid reclaiming virtual slots merely
because physical swap is full. Retain direct physical allocation when
virtual allocation fails.

The selector remains gated by vswap_key. Device registration waits for
the physical backend so writeout can fall back to disk when zswap
rejects a folio.

Suggested-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 101 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 93 insertions(+), 8 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 1387c8bb1e97..aa08111bea62 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -131,6 +131,16 @@ static DEFINE_PER_CPU(struct percpu_swap_cluster, percpu_swap_cluster) = {
 	.lock = INIT_LOCAL_LOCK(),
 };
 
+struct percpu_vswap_cluster {
+	unsigned long offset[SWAP_NR_ORDERS];
+	local_lock_t lock;
+};
+
+static DEFINE_PER_CPU(struct percpu_vswap_cluster, percpu_vswap_cluster) = {
+	.offset = { [0 ... SWAP_NR_ORDERS - 1] = SWAP_ENTRY_INVALID },
+	.lock = INIT_LOCAL_LOCK(),
+};
+
 /* May return NULL on invalid type, caller must check for NULL return */
 static struct swap_info_struct *swap_type_to_info(int type)
 {
@@ -236,7 +246,8 @@ static int __try_to_reclaim_swap(struct swap_info_struct *si,
 
 	need_reclaim = ((flags & TTRS_ANYWAY) ||
 			((flags & TTRS_UNMAPPED) && !folio_mapped(folio)) ||
-			((flags & TTRS_FULL) && mem_cgroup_swap_full(folio)));
+			((flags & TTRS_FULL) && mem_cgroup_swap_full(folio) &&
+			 !is_vswap_entry(folio->swap)));
 	if (!need_reclaim || !folio_swapcache_freeable(folio))
 		goto out_unlock;
 
@@ -585,7 +596,9 @@ swap_cluster_populate(struct swap_info_struct *si,
 	/*
 	 * Only cluster isolation from the allocator does table allocation.
 	 * Swap allocator uses percpu clusters and holds the local lock.
+	 * vswap clusters are destroyed rather than freed to si->free_clusters.
 	 */
+	VM_WARN_ON_ONCE(swap_is_vswap(si));
 	lockdep_assert_held(&this_cpu_ptr(&percpu_swap_cluster)->lock);
 	if (!(si->flags & SWP_SOLIDSTATE))
 		lockdep_assert_held(&si->global_cluster_lock);
@@ -986,7 +999,8 @@ static bool cluster_scan_range(struct swap_info_struct *si,
 		if (swp_tb_is_null(swp_tb))
 			continue;
 		if (swp_tb_is_folio(swp_tb) && !__swp_tb_get_count(swp_tb)) {
-			if (!vm_swap_full())
+			/* vswap slots are abundant; never reclaim to reuse one */
+			if (swap_is_vswap(si) || !vm_swap_full())
 				return false;
 			*need_reclaim = true;
 			continue;
@@ -1058,6 +1072,9 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
  */
 static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 {
+	if (swap_is_vswap(si))
+		return false;
+
 	return (si->flags & SWP_PAGE_DISCARD) ||
 	       !(si->flags & SWP_SYNCHRONOUS_IO);
 }
@@ -1105,6 +1122,10 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 out:
 	relocate_cluster(si, ci);
 	swap_cluster_unlock(ci);
+	if (swap_is_vswap(si)) {
+		this_cpu_write(percpu_vswap_cluster.offset[order], next);
+		return found;
+	}
 	if (si->flags & SWP_SOLIDSTATE) {
 		this_cpu_write(percpu_swap_cluster.offset[order], next);
 		this_cpu_write(percpu_swap_cluster.si[order], si);
@@ -1255,7 +1276,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	 * Swapfile is not block device so unable
 	 * to allocate large entries.
 	 */
-	if (order && !(si->flags & SWP_BLKDEV))
+	if (order && !(si->flags & SWP_BLKDEV) && !swap_is_vswap(si))
 		return 0;
 
 	if (!(si->flags & SWP_SOLIDSTATE)) {
@@ -1304,7 +1325,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 	/* Try reclaim full clusters if free and nonfull lists are drained */
-	if (vm_swap_full())
+	if (!swap_is_vswap(si) && vm_swap_full())
 		swap_reclaim_full_clusters(si, false);
 
 	if (order < PMD_ORDER) {
@@ -1465,7 +1486,8 @@ static void swap_range_alloc(struct swap_info_struct *si,
 		if (vm_swap_full())
 			schedule_work(&si->reclaim_work);
 	}
-	atomic_long_sub(nr_entries, &nr_swap_pages);
+	if (!swap_is_vswap(si))
+		atomic_long_sub(nr_entries, &nr_swap_pages);
 }
 
 static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
@@ -1474,7 +1496,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
 
-	zswap_invalidate(si->type, offset, nr_entries);
+	if (!swap_is_vswap(si))
+		zswap_invalidate(si->type, offset, nr_entries);
 
 	if (si->flags & SWP_BLKDEV)
 		swap_slot_free_notify =
@@ -1493,7 +1516,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 	 * only after the above cleanups are done.
 	 */
 	smp_wmb();
-	atomic_long_add(nr_entries, &nr_swap_pages);
+	if (!swap_is_vswap(si))
+		atomic_long_add(nr_entries, &nr_swap_pages);
 	swap_usage_sub(si, nr_entries);
 }
 
@@ -1881,6 +1905,60 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 	return err;
 }
 
+static bool folio_may_vswap(struct folio *folio)
+{
+	struct obj_cgroup *objcg;
+	bool may_zswap;
+
+	if (!vswap_is_enabled() || !zswap_is_enabled())
+		return false;
+
+	/*
+	 * If zswap will not take the folio, writeout has to find a physical
+	 * slot anyway. We are just incurring indirection overhead
+	 * unnecessarily.
+	 */
+	objcg = get_obj_cgroup_from_folio(folio);
+	may_zswap = !objcg || obj_cgroup_may_zswap(objcg);
+	if (objcg)
+		obj_cgroup_put(objcg);
+	return may_zswap;
+}
+
+static bool vswap_alloc(struct folio *folio)
+{
+	unsigned int order = folio_order(folio);
+	struct swap_cluster_info *ci;
+	unsigned long offset;
+
+	local_lock(&percpu_vswap_cluster.lock);
+	offset = this_cpu_read(percpu_vswap_cluster.offset[order]);
+
+	if (offset != SWAP_ENTRY_INVALID) {
+		ci = swap_cluster_lock(vswap_si, offset);
+		if (ci && cluster_is_usable(ci, order)) {
+			if (cluster_is_empty(ci))
+				offset = cluster_offset(vswap_si, ci);
+			alloc_swap_scan_cluster(vswap_si, ci, folio, offset);
+		} else if (ci) {
+			swap_cluster_unlock(ci);
+		}
+	}
+
+	if (!folio_test_swapcache(folio))
+		cluster_alloc_swap_entry(vswap_si, folio);
+
+	if (folio_test_swapcache(folio)) {
+		/* alloc_swap_scan_cluster updated percpu offset already */
+		local_unlock(&percpu_vswap_cluster.lock);
+		return true;
+	}
+
+	this_cpu_write(percpu_vswap_cluster.offset[order], SWAP_ENTRY_INVALID);
+	local_unlock(&percpu_vswap_cluster.lock);
+	return false;
+}
+
 /**
  * folio_alloc_swap - allocate swap space for a folio
  * @folio: folio we want to move to swap
@@ -1897,10 +1975,13 @@ int folio_alloc_swap(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	unsigned int size = 1 << order;
+	bool may_vswap;
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_uptodate(folio), folio);
 
+	may_vswap = folio_may_vswap(folio);
+
 	if (order) {
 		/*
 		 * Reject large allocation when THP_SWAP is disabled. Check below
@@ -1919,12 +2000,16 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
+	if (may_vswap && vswap_alloc(folio))
+		goto done;
+
 again:
 	local_lock(&percpu_swap_cluster.lock);
 	if (!swap_alloc_fast(folio))
 		swap_alloc_slow(folio);
 	local_unlock(&percpu_swap_cluster.lock);
 
+done:
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
 		if (swap_sync_discard())
 			goto again;
@@ -1942,7 +2027,7 @@ int folio_alloc_swap(struct folio *folio)
 	return 0;
 
 failed:
-	if (get_nr_swap_pages() <= 0)
+	if (get_nr_swap_pages() <= 0 && !may_vswap)
 		return -ENOSPC;
 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
 		return -ENOMEM;
-- 
2.53.1-Meta

