Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335231;
	b=MJAJyEiWbyJxSKDmibvKd7f5QGrBo9Z2UsM/RX5eLK2k+PQ33SBnn2AU2n5S+jdvBItP
	 ie71nHjqZjGnEetygkUeFvZE0vw2pI76/bTGdNA6slkoCQPwCvyTywRbn7Yex60/UcV+v
	 09mRgxS8UvZImJRz4dA3tZTA1WbsieZzylpPBD73aFuQ0QBnWyBMGTYejON+/eJvlSl+z
	 k6XgR9FKOhWsXPWVPtEHbJ06uRnLC5DMhtli/3eSutQCsAfrHlxCP4Ja+PgGOzxIc7PzL
	 hPUAKqYVRho5PGu09CB6F6UKPNhDvZ/eCFeSm1colgStqgPaFQlu2WpsyFGNDoGdX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
	b=4dhENirizy2Dbe4zqR5GI4DLJ6WoZPAlYcSpmw1I0p+uapR1TFto9HN5dY6alTgBvzOu
	 fxhCA7lop220Xcj8iuIvmdo7Zkd8ONDwxMgqNvGbqCmoZLttpsugcmzjVSCJgVEpm+mhy
	 3KsVi+t4S7g2lVyt3HKXx+zp5Z+HCI1D66WR+FBHIsUybxRxnseYX7Fv3sldXFSAfu+mf
	 UbWMm91yb0UdjAENI9jr8alzbWG+bg5dkAWyXa5tjheOELGJyyMR1EenEJ1jh7D3b1Awc
	 E4wYYab4RDovETg17fz8veP4ObP9zsG2j9AuAbhkUZn7TqVReg80buym0m3D/4rNNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ21X8LC;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDC3606A32D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ21X8LC
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e04eda5aso2067127b3.1
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335230; x=1796940030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
        b=lZ21X8LCX7BGAFZnaB37ZFjLtJVkhgaV+u0CXdkVZgNis4Wek60Lx5WFx8liH4tc60
         E/Na//diQfMYNBENOVwHLWlIUxWgZKDAJnLZqT/G8pvJWYkJ6j2PGm8on8qWApj5wf7J
         4z9oKag57kVfzr3BxSzjnnHUNnas6PVAg6IayGzqLDIxuCiMNvGC9s1YznoISXupSpq3
         Y7AaDV5F1ZfgZrKTJbu9WM7ov6OrICSg5iLO+Ba7NUND9kY9IxHUlHNlV17ByKZ4k6x+
         jRFpMJZMtevljheLSLE5tYT8I/3ThCzm1LdI70qTdlxONbWE3cJbQk+GQnDVIT0QimqR
         axeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335230; x=1796940030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
        b=Af/CXbBi8n6eVXe1nBEE11uBcOVGUyKFpbbSOdHyaRRJuXcxFzLWmn+RINj+dj0ryL
         ENxSzCN/eLzYanBFg/GnPal9NHqOnRkXiXaouDQx4ZP7mM3K2Y6f71mTJlVtNKJt7cZP
         UHzbmfEtVNwxbFa3KVPLO3soM6nras8X+1GmMQE1bPjKYi1+/80b/K+jsAaTJxIyCErP
         YOffP9j7aXJ4/umqGqCShsplu60PNErTA4HAYJOvM7wQgj4XoWdDHqywNVG64S4+fOQ2
         1SkR4I3NomxxJqbGhScYijkUOEPOLWfM2DLJP1+47EYJqpus0Ft6NUfCw1XPKslLsS8X
         pViw==
X-Forwarded-Encrypted: i=1; AL+hErH86pUYTBPbv+RAVZ7Ro6wbJbepShS6VZ2sKWklrQ9cmdSZ5Qz9/RkVX0ZM15mX4Qw/qDXNe16w@vger.kernel.org
X-Gm-Message-State: APuU4Z/Up8jxoX2yKpiDconXMdmU0aujINv5ois6aMQZkthlOvn6+hSJ
	UUxnEMmrVDFOCs6iyqG4n5cS7h6glvPmLE03Qg4tE2L7wRCiS3CCedXn
X-Gm-Gg: AZFdTZfaQOXSrJI/hiBcA9Iv6pIkCWRlGQW/C4t4qQ9GssjpGjR2cYGZgU0SJ8v8I/d
	TTZldZwva638keNrXMolORmAnJPE6oc5Q2tr+6SkJumydQesyLAL5CpDA67IPiW80KU2F1327gr
	f0P/C4bHi5LqGzskXLOCeTwW25QM345E02a5VyPZjTBUeBCDtOmjAHi4E5M10GFolzlmvxSDGbR
	MvI2HZyBMpqZo6q6mNa8cXDsO8Wa/0i4Bq3gEaPUKeZ/We8UZsioS1QcfPGyUd8yNJxh+YsFX9D
	Ja79EOt1LBrey9HQsNfhG9cxZRoZPQkx1pWBl/KrgT7PLNsw0xDHszP1DwkCzt3plrbaZ4Joek5
	e8JeZ1Dbr1W7lgmRWDO5xQDB9nsImcdWLY+I+rGE8l0oQvv5lYJ/GhgaWbn5JaFNhkQ3f9Ec+Jq
	H59VJ9mM0KZhThiRl+PopmTanx1HMY4lPcPJO0ztMRyioWQeADcHV0ZSTvLYPphYjQQTfPC11fE
	RsfNXn+EGaKOAdd6hpYqsiROS11iINIW1tAbY0i9bv8cXh7QXs//GNNr0Iu+XM5xYWReUhBlgLl
	Chwzz+WM3rLlh0LdhoBNI6Fu0YocbLQ2skwGEVVfu8phEMge+n+ISq0jQiFa24OGTS5BSUKTWO9
	DNB83aZIDc353V03mPFh5+sVeUnVZmN+S1siTIEAZxygn2ixVgp8A75hmhg==
X-Received: by 2002:a05:690c:4885:b0:8b3:1f74:c59d with SMTP id 00721157ae682-8b660e13888mr1652007b3.48.1796335229638;
        Thu, 03 Dec 2026 14:00:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:9::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dfde4dsm957967b3.40.2026.12.03.14.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:28 -0800 (PST)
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
Subject: [PATCH v7 09/20] mm, swap: enable THP swapin for vswap entries
Date: Thu,  3 Dec 2026 13:59:59 -0800
Message-ID: <20261203220010.1302207-10-nphamcs@gmail.com>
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

Swap a large anon folio back in as a unit when its vswap entries share a
contiguous run of physical swap slots on a synchronous IO device,
instead of always falling back to order-0 faults.

A zswap-backed or mixed-backing batch is still refused, and the fault
retries at a smaller order. Limit the order mask to one swap cluster.

Require block-device backing: adjacent regular-file slots can cover
different extents, while a large folio is read with one bio.

Link: https://lore.kernel.org/all/sashiko-outbox-181079@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/memory.c     | 10 ++++++----
 mm/swap_state.c | 38 ++++++++++++++++++++++++++++++--------
 mm/zswap.c      |  6 +++++-
 3 files changed, 41 insertions(+), 13 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 3eb1841530bb..ae9d5e69622f 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4924,9 +4924,10 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	 * lack handling for such cases, so fallback to swapping in order-0
 	 * folio.
 	 *
-	 * THP swapin for vswap is not supported yet either.
+	 * Vswap entries are checked later, under the cluster lock in
+	 * __swap_cache_add_check().
 	 */
-	if (is_vswap_entry(entry) || !zswap_never_enabled())
+	if (!is_vswap_entry(entry) && !zswap_never_enabled())
 		return 0;
 
 	/*
@@ -4934,7 +4935,7 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	 * is read with one bio. The flag is set in swapon() and stays, so the
 	 * race is benign.
 	 */
-	if (!data_race(si->flags & SWP_BLKDEV))
+	if (!is_vswap_entry(entry) && !data_race(si->flags & SWP_BLKDEV))
 		return 0;
 
 	/*
@@ -5250,7 +5251,8 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 	 * large folio is fully applicable before use.
 	 */
 	if (!swap_cache_folio_mappable(folio, nr_pages)) {
-		swap_cache_del_folio(folio);
+		if (!is_vswap_entry(entry) || !folio_test_dirty(folio))
+			swap_cache_del_folio(folio);
 		goto out_nomap;
 	}
 
diff --git a/mm/swap_state.c b/mm/swap_state.c
index ae41730bc806..ee3d8fa5c1f3 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -174,6 +174,9 @@ static int __swap_cache_add_check(struct swap_cluster_info *ci,
 	unsigned int ci_off, ci_end;
 	unsigned long old_tb;
 	bool is_zero;
+	struct swap_cluster_info_dynamic *ci_dyn;
+	enum vswap_backing_type type;
+	int ret;
 
 	lockdep_assert_held(&ci->lock);
 
@@ -207,11 +210,29 @@ static int __swap_cache_add_check(struct swap_cluster_info *ci,
 		return 0;
 
 	/*
-	 * Reject a vswap batch so __swap_cache_alloc_folio falls back to
-	 * order 0.
+	 * For a vswap entry batch, reject if the backing is not THP-amenable
+	 * (e.g. uniformly ZSWAP, or mixed). The order-fallback loop in
+	 * __swap_cache_alloc_folio will retry with a smaller order on -EBUSY.
 	 */
-	if (is_vswap_entry(targ_entry))
-		return -EBUSY;
+	if (is_vswap_entry(targ_entry)) {
+		ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
+		ret = __vswap_check_backing(ci_dyn, round_down(ci_off, nr),
+					    nr, &type);
+		if (ret != nr || type == VSWAP_ZSWAP)
+			return -EBUSY;
+		if (type == VSWAP_SWAPFILE) {
+			struct swap_info_struct *si;
+			swp_entry_t phys;
+			unsigned long vt;
+
+			vt = __vtable_get(ci_dyn, round_down(ci_off, nr));
+			phys = vtable_to_phys(vt);
+			si = __swap_entry_to_info(phys);
+			/* Swapfile extents can end inside a large folio. */
+			if (!data_race(si->flags & SWP_BLKDEV))
+				return -EBUSY;
+		}
+	}
 
 	is_zero = __swap_table_test_zero(ci, ci_off);
 	ci_off = round_down(ci_off, nr);
@@ -560,12 +581,13 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 	int order, err;
 	struct folio *ret;
 
-	order = highest_order(orders);
-
-	/* orders must be non-zero, and must not exceed cluster size. */
-	if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER))
+	/* A swapcache folio cannot span multiple swap clusters. */
+	orders &= GENMASK(ilog2(SWAPFILE_CLUSTER), 0);
+	if (WARN_ON_ONCE(!orders))
 		return ERR_PTR(-EINVAL);
 
+	order = highest_order(orders);
+
 	do {
 		ret = __swap_cache_alloc(targ_entry, gfp, order,
 					 vmf, mpol, ilx);
diff --git a/mm/zswap.c b/mm/zswap.c
index be68ffa1f554..25d4c3f7785a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1801,9 +1801,13 @@ int zswap_load(struct folio *folio)
 	 * range on the backing device, so scan the range rather than rejecting
 	 * it outright. The caller has pinned every slot, so zswap cannot start
 	 * a store or a writeback into the range while we look.
+	 *
+	 * A vswap batch is checked when the folio enters the swap cache, and
+	 * its backing cannot change after that.
 	 */
 	if (folio_test_large(folio)) {
-		if (WARN_ON_ONCE(zswap_is_present(swp,
+		if (WARN_ON_ONCE(!swap_is_vswap(si) &&
+				 zswap_is_present(swp,
 						  folio_nr_pages(folio)))) {
 			folio_unlock(folio);
 			return -EIO;
-- 
2.53.1-Meta

