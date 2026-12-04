Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405977;
	b=Ysd3vr4btA8QD2hrpss2ot8WDA3oTv7IS4Z4uDR252rdjRBaWWhjVaNmerbaLIsj8flV
	 JzD4iOYaVpoHyXvhkPaBdvhrm9DONR7cdEco8epl9X45tkgB/nLXzY7QF3BpegYFzHEg7
	 FBDSr+X9geG9cURtHVgGGpeEVonuV6NJd23Cg78VbsX2HNbPaA/U8LHXMXsypnBOlo6Yo
	 O+k9vdZv8yBGKSkeF5/bdZYmYxqnp7K+0giyuFTND1okOD+PN23a7gfE2qRouFZF4vkTF
	 Lvr5RHUq7JRIF4QRmkZSPm4gfQ1L2EW1TEBmuAPFn3PMBhLW/PeoA77VvTTr9e3U9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
	b=ZMBl3lKzOdomxoB44dFhEzDia+zjqqLUlWNUNrNPoC9QqHALG//jVqrKP7NuIH89N35o
	 l4q2wqVwBLW0pav/8eNC+bhtInsSwD1gynksW7y/aXgeZE7NoNoIqhsptoN3ql2aVAuSc
	 ULbScBpGniY5b2YAvDJqTeuxGOcFsduF57AedSB8HKmvBuKIeshjfPBJLHJaFZbF6yRP5
	 AV0jluaPN7VRabzfpo00WSkvMmT7EM2PwRn++6AlGbiX1nyhORugnI4VE7NlAEKf5qt51
	 rApo6fWYg4hUScLfI48pG92CGuCSNc2CeXmxFRueFqRmuaqZWHa5guE/NMbHw/HfBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b="i/+0i+c3";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B9A606A32D
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 17:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=i/+0i+c3
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9814467b3.2
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 09:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796405976; x=1797010776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
        b=i/+0i+c3P+VAtiEA4HonFQ/ibVcYxyn5G2/4XGl8k/x5Sl/l5r3rxxxhLkM0pHD9ee
         IeTNkSp7awv6yr2k8bfCqmlTTna6dtL4XbaLtmk4+b2zLXEEziqreVWBPmb6iReGuBKR
         y2GFuD4mhoCVEceIPBs13J9IoSkXa2hYFRCSFJjGAWdr8NtPX+wpFiq5VmijbN8aVY05
         6s3SmDrYYr5Yg6Lq8BolzbUCL/nWUrOmEA18N0PopiSH2nZqz1QbG99BzvVe78WItsm3
         aGH92dEtFQjlPKqUh/sco9BpwWAHxQNsCG/f65+j/k4TvWOGN4AD5SyZ9Dpod9r1A4yO
         XiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405976; x=1797010776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
        b=fA4FUZVhCXC8u1v5bdJUsElCwPx1JK6s+WYY8cAk9NMIxEjW0ffkruM0uuYUdgySr0
         2+aFJ5IE/45rsrmPk3MvQB4El8h0V+qg2vXLQnt2arvrXWph2YHs/Tf7T3EwXhy6W5Ur
         9hcE2Ts0YWD36XdCxShRnLdolV6038xsTeGBZ70y550hWbIs53a1WUNH+dVRQB2IQ4F4
         OMyOUC6gxulGyKPw1PjmgRRthZr+YJpA+91rZFajsoVtcw8XaqjSP8oy06C65uvktwcU
         shObVmi5HuBE5ho2kLfdNtadjqwSIG4wXsfuC08/SAmj852wCGWuIn8sbzNHFB1tMG0/
         6fNA==
X-Forwarded-Encrypted: i=1; AL+hErGS/Bxm2Rh0ZbhjgV01PBrs+zYIyJ7bew/5+04sZscrD+iiDHXvxl7sylHW3AST/a9HlfwUYufj@vger.kernel.org
X-Gm-Message-State: AB4q+uGI+Mqo1JfZ2pcAFyiUmbThOMNMu/T/vUClFXKH8/pBoKEXRs6m
	XseM+aqE2VSB9zlwfHWzrHD+GLDtu8iIdTw6Cy6ik4RqH/VU2l2AJy0UYRslxZVeq7E=
X-Gm-Gg: AZFdTZeRbWjNew7npTIxPEkYkER7B6fP47VMfWtYQ2rT4KJP/X4BMN3Fw/PusklqYti
	jFQ35KZmAghRJBS4QcwN7Sui7BlSLntozoVOM5a+Bz5uws7arnTnWwdUknMjjApWEvvPpXdLTqF
	47ies3EZsW5HYQutmpeuEI54ZHeywB0BAj1ngdsSS+VpyEvvIHsvLsG6xsHwNnrvKJh7WsYANFE
	6ZbdUwO+/f7OQyVzsojn5jXc+daqlRY+23ZTZfugIQsNg4rIdpt8/uPTpzBF7kCCoqM9Q7Mo90I
	YI5ZzIFZcNPf9hGZIOfjuVICe4T465j+3oFOiTtkQrKHuzN4cdFnbh+k8a219mMkoxOT0FiJhIa
	1Ap5tkeh6b4l85aX8xm7fen57KHf9PidJXzQDirovnRHgYnoRfC8zKUihatcMCi3yieCe+uSWxG
	FP3kENZl9h95hBr3KMtHkJyAkaypBKyCNnx47C+6Le05exC5bp1xsyine6YaEbxzYW/ewhTd4gy
	KTk5VBntBy6BTnibTywq/rTo5nDzAtHXT4tHF+2CibASCIujMIL97tIbp/nu8ye17TTD71kwH5p
	BYMrbWcuz3zGTY7UT7jHi6ZOhLg=
X-Received: by 2002:a05:690c:c87:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b6606629cfmr13186977b3.17.1796405975802;
        Fri, 04 Dec 2026 09:39:35 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086625dsm12844347b3.14.2026.12.04.09.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:39:35 -0800 (PST)
From: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>,
	Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Zi Yan <ziy@nvidia.com>
Subject: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
Date: Fri,  4 Dec 2026 12:39:29 -0500
Message-ID: <20261204173929.2355221-2-hannes@cmpxchg.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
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

From: Chris Mason <mason@kernel.org>

If many child cgroups each create files on many filesystems, they can
consume several times their parent's memory.max in kernel memory that is
not charged to any memory cgroup.

A memcg-aware list_lru needs one struct list_lru_memcg per memory
cgroup, and each superblock has two such list_lrus: its dentry LRU and
its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
cgroup first allocates an object for that list_lru, and stores it in the
XArray lru->xa. The struct stays until the cgroup goes offline or the
list_lru is destroyed, even if the object is freed right away. So N
child cgroups that each create a file on each of M filesystems leave
2 * N * M structs behind, plus the XArray nodes that hold them.

None of this memory is charged: __memcg_list_lru_alloc() masks
__GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.

Charge the structs and the XArray nodes to the cgroup they belong to.
__memcg_list_lru_alloc() makes that cgroup the active memcg for the
duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
the nodes, which the XArray allocates itself, are billed to it rather
than to whichever task is running. This covers every list_lru,
whether the object came from kmem_cache_alloc_lru() or the caller
allocated the lists directly.

The deferred split lists are allocated right after a large folio was
charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
a failed charge fails the way the folio's would, and the fault falls
back to smaller pages instead of invoking the OOM killer.

Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
---
 include/linux/huge_mm.h |  4 ++--
 mm/huge_memory.c        |  7 ++++---
 mm/khugepaged.c         |  2 +-
 mm/list_lru.c           | 21 ++++++++++++++-------
 mm/memory.c             |  2 +-
 mm/migrate_device.c     |  2 +-
 mm/swap_state.c         |  2 +-
 7 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index fac05120ab77..6dd1e2d30f56 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -424,7 +424,7 @@ static inline int split_huge_page(struct page *page)
 	return split_huge_page_to_list_to_order(page, NULL, 0);
 }
 
-int folio_memcg_alloc_deferred(struct folio *folio);
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp);
 
 void deferred_split_folio(struct folio *folio, bool partially_mapped);
 
@@ -678,7 +678,7 @@ static inline int folio_split(struct folio *folio, unsigned int new_order,
 	return -EINVAL;
 }
 
-static inline int folio_memcg_alloc_deferred(struct folio *folio)
+static inline int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	return 0;
 }
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..329da86c388e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1048,11 +1048,12 @@ static inline void hugepage_exit_sysfs(struct kobject *hugepage_kobj)
 }
 #endif /* CONFIG_SYSFS */
 
-int folio_memcg_alloc_deferred(struct folio *folio)
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	if (mem_cgroup_disabled())
 		return 0;
-	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, GFP_KERNEL);
+	/* The folio's gfp: a failed charge falls back the way the folio's does. */
+	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, gfp);
 }
 
 static int __init thp_shrinker_init(void)
@@ -1366,7 +1367,7 @@ static struct folio *vma_alloc_anon_folio_pmd(struct vm_area_struct *vma,
 		return NULL;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		folio_put(folio);
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 964f78c3856b..00e4270d5ec3 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1273,7 +1273,7 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 	if (result != SCAN_SUCCEED)
 		goto out_nolock;
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, cc->policy.gfp)) {
 		result = SCAN_ALLOC_HUGE_PAGE_FAIL;
 		goto out_nolock;
 	}
diff --git a/mm/list_lru.c b/mm/list_lru.c
index 5d4b660f9fe4..a00cd1f4ceec 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -481,7 +481,7 @@ static struct list_lru_memcg *memcg_init_list_lru_one(struct list_lru *lru, gfp_
 static inline void memcg_init_list_lru(struct list_lru *lru, bool memcg_aware)
 {
 	if (memcg_aware)
-		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ);
+		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
 	lru->memcg_aware = memcg_aware;
 }
 
@@ -591,10 +591,13 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 {
 	unsigned long flags;
 	struct list_lru_memcg *mlru = NULL;
-	struct mem_cgroup *pos, *parent;
+	struct mem_cgroup *pos, *parent, *old_memcg;
 	XA_STATE(xas, &lru->xa, 0);
+	int ret;
 
-	gfp &= GFP_RECLAIM_MASK;
+	/* Charge the heads and the XArray nodes to @memcg, not to current. */
+	gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ACCOUNT;
+	old_memcg = set_active_memcg(memcg);
 	/*
 	 * Because the list_lru can be reparented to the parent cgroup's
 	 * list_lru, we should make sure that this cgroup and all its
@@ -614,8 +617,10 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 
 		if (!mlru) {
 			mlru = memcg_init_list_lru_one(lru, gfp);
-			if (!mlru)
-				return -ENOMEM;
+			if (!mlru) {
+				ret = -ENOMEM;
+				goto out;
+			}
 		}
 		/* Set before the lists are published, and never changed after. */
 		mlru->memcg = pos;
@@ -631,10 +636,12 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 		} while (xas_nomem(&xas, gfp));
 	} while (pos != memcg && !css_is_dying(&pos->css));
 
+	ret = xas_error(&xas);
 	if (unlikely(mlru))
 		kfree(mlru);
-
-	return xas_error(&xas);
+out:
+	set_active_memcg(old_memcg);
+	return ret;
 }
 
 int memcg_list_lru_alloc(struct mem_cgroup *memcg, struct list_lru *lru,
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..74ee41255154 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5486,7 +5486,7 @@ static struct folio *alloc_anon_folio(struct vm_fault *vmf)
 			folio_put(folio);
 			goto next;
 		}
-		if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+		if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 			folio_put(folio);
 			goto fallback;
 		}
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..f39a27e70dff 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -843,7 +843,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 		goto abort;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(HPAGE_PMD_ORDER, MTHP_STAT_ANON_FAULT_FALLBACK);
 		ret = -ENOMEM;
diff --git a/mm/swap_state.c b/mm/swap_state.c
index d9e36c505398..9e0058fe3b5c 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -489,7 +489,7 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+	if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 		spin_lock(&ci->lock);
 		__swap_cache_do_del_folio(ci, folio, entry, shadow);
 		spin_unlock(&ci->lock);
-- 
2.56.1

