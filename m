Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704232;
	b=UHpSzV63PssyU6ffQD574s9dlWE9reJqQpysvLpKsuL+i0mwUggoQlgFl8HS/ITwgseB
	 E+7+MauKCGVRj3HTNiy4D+fQ9Sp3j0va2IO3LN4Pi5Sqd3LPYWvvaxmxYNvwLDteYGhAt
	 itv7PyhJsNwzbvlGM+OaKIpWxeN9+Z6pKyjwYpzLgA0KWDEEiEmETixUtC2A9hMmSD7GN
	 X6NhdebwPl+6MZFv97gkIokvkFxOi8ZY/ddt+sZHV2D/KEknnwnEQTKMXUXKsBWGDmTBs
	 ps7VTQ7jU0Us1GcmDMsDDk738VEjb9MipXx9E/c5zjyuuls0O5IstqoLzgkETXGcB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
	b=icYVSJxeSAPmZ604p0ydYr0G+4sIDlSjMD2b0oCDfhy/Tru+XL/J2J935Ef78/Z/KTJi
	 gVn/jcSJoDIcgdmpfjFPP3VZ5PU7xGFMyXnNRSWUg+Nb42wleifGuFQsXEE2cCFgzOg8H
	 /qLPuko6Ut/lq8fBNBkOHBWcN7WaC8uEmlm3QydyYbKlGS00r1HpRT4uTu+4qKQAy/HWb
	 TTTINVLg4ogNxYnoBxMHxiX8toQjXgpOzeTmlMjbQEVn6kw8E2vmZC4b80i3iBthAW7Jc
	 QERjcteFElbhqMtb7GJrjIwFn6FOWm/5GaUFdUS8qla6VoyOHX4g8u3RuH5uXZEO4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U7Z+lyEN;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BE9606A686
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 04:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BE9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U7Z+lyEN
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b10d24345dso33819427b3.3
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 20:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704230; x=1797309030; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
        b=U7Z+lyENyK3qwYTWlcY+r36PHdkmnFyeNpuzzQacI95UUPeDG3vcUx1ZlZGDhTRRNy
         PAA5+XoBJrmBJWixH9DWPsjOme0Q6SxvQ7lb+QLIOzw8MbtGcLcpYRdlvVQpVhCmjjee
         llU28ZZFKPpY224l9QQCVEkJ7GD3gAsXnvXfU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704230; x=1797309030;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
        b=l6RHz3Bk09U5qa8SQdovZxak+6qoUFrCQzg9sBafPTpGqnxcGK+UOgC0/a6lXk7v60
         vBuZlyekvGHd6ox9u71zvcsXjkK3bWZIBW0BIIjUp8CKamfsNs3hTDTLLdCfayxNy0Jf
         3accGhjnG9ncPRmm3aa/xl8p0SDNqn9sX7D353tPFO9z4nyP5/B4k4Qy9solTHgiMj4f
         wWZaleyNfTevhcjzRByzFwYUSRMwAYmqoTQJcbHhcCu4rSjTcaZqe7dzhiYZDP9yoQoD
         4Bbn8xKiCQfyvwixZYJGVqg1vsuSAb14w7ahCn6LMjhDnIKVMxUJJB/u6X2Q5iV453MQ
         Bh3Q==
X-Forwarded-Encrypted: i=1; AL+hErGlFQCYB4kHGF+WA7yHEZvunws6Jta9+36mi++9WH8SoHG0LuzF5uGgFmaG90LHeVQYx0MW8oy7@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOc5QJhHPSPoacfYUNABqGruBYGT+UFA7NKXYmmW6bSEhGEqE
	0TV0YJ5b8bYgILVKySHXC4RLayRTC+jkZaf2XTCi2v6jmSeO/w85I95bPe8BoQNX1JQ=
X-Gm-Gg: AZFdTZcfqMub2srucE36sM/Cuw7P2u9uUAwFgOMOGrsl3VOZ6sZTi86+DtpiEcu4Qvc
	rauCIKq4sr9r4f1zViRlEX4XA9+hTK+r2Kh40C2neYeX5ras507g9Cf5MstqDrEq11/daRRDnp5
	UiX/nzq483bJY3ev3BnfAPiZdOfGpQ0j+bvuUeIaW+jyemvoI9JMxB6EpVX4g/YEx+SM3hMdEAd
	qXdrpSHETD1lUnHvupHxh+vwInANT9bP7lX2LCRJH53ycQgq2PlF4zeMU5q8mOLO6Nxy0c2oa5B
	rnb/D1mlFzxNb0CmaUjZy6c/dOs6g6rrHs47Wwlm0MaTxgRn9/fP/FUxZwIG+3TLDj2Co5czFYx
	mzuKfU6rPWtQtTw6tPUm8Z7DRPfQ6ACU1y+uookX06HDs4zkLc0nA6W9DNL4lGXWS9lWz0xGbi3
	6+QJAKNhDpxBbuwHXKwMUD98rkw0rQ0DYcYLkIryMK9HFeHeMjO2bORLxN1hxzoYmfP1D/tIxI5
	iQLb33qUIoKaJ1faEuOhgrFhgVh2AT1DBnH+otmecVueCeEUVEsDSpPaeN5wzRcQ657YQyU6Klf
	wA1Rkshr5+fF0o7yz6QsrhNkMvdqZoEUPSrjrA3NjtbN7N/1MJ6njpQkQl8zzm1enVelyNBH/0J
	tfodhJ4NBXaINc1UrB6Vmc6xV9svB3xLaQ4yWQjpjtLdroR6Szj9U5Mba9sUQqlfBhr42KTswEn
	aBEPHxEgGhd82Jrdd3JKRJ893FaHWEQ7DrgMvRdyVDFvoRVzCdAIWB1YC56DA80m7wAxiK4DRsc
	HifSGzvgUeaYP/8U5K6QZeBg8z3A+QIw3+hrpU2HJr7
X-Received: by 2002:a05:690c:9c06:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b659db0c96mr60974507b3.4.1796704230466;
        Mon, 07 Dec 2026 20:30:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm54730667b3.11.2026.12.07.20.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:30:29 -0800 (PST)
Date: Mon, 07 Dec 2026 20:30:26 -0800
Message-ID: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>,
    Vlastimil Babka <vbabka@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Brendan Jackman <brendan.jackman@linux.dev>,
    Zi Yan <ziy@nvidia.com>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    axboe@kernel.dk,
    urezki@gmail.com,
    willy@infradead.org,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I ran into this while looking at adding charging for copy_splice_read().
io_uring regions and the vfio migration drivers (mlx5 and virtio)
already pass __GFP_ACCOUNT to alloc_pages_bulk(), so there's some demand
for this beyond splice, it seems.

Let's allocate the batch as usual and charge it afterwards with one
obj_cgroup_charge().

The batch charge reclaims if it has to, but it doesn't retry, call the
OOM killer or force the charge. When it fails, the pages are charged one
at a time with the caller's gfp instead, as they are now, and those that
still can't be charged are freed. So a cgroup that is at its limit with
nothing to reclaim sees the same reclaim and OOM behaviour as before.

A couple of things worth noting:

1. Since the pages are allocated before they are charged, an accounted
   request gets at most 512 pages per call. That bounds what a caller
   can hold before its cgroup is charged for it. It also keeps callers
   that were held to one page per call from now dilly dallying under the
   pcp lock.
2. The pages to charge have to be next to each other in the array.

Here are numbers with gcc 16.2.1 on an i9-14900HX in a four level deep
cgroup. The splice rows have a test patch that makes copy_splice_read()
pass __GFP_ACCOUNT and top up a short batch one page at a time:

                                           before  after  not charged
    16 pages allocated and freed, ns/page     139     47           38
    splice through a 64K pipe, MiB/s        22267  26773        29488
    same in the root cgroup, MiB/s          24495  28995        29134

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on mm-new with "memcg: speed up memcg_kmem_charge_page()
and friends" [0] applied, and the numbers above were measured on it.
That series charges kmem pages through the objcg stock and lets the
stock hold whole pages.

[0]: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

 include/linux/memcontrol.h |  9 +++++++++
 mm/memcontrol.c            | 41 ++++++++++++++++++++++++++++++++++++++
 mm/page_alloc.c            | 28 ++++++++++++++++++++++----
 3 files changed, 74 insertions(+), 4 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b357..f9c6f5654f02 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1800,6 +1800,8 @@ static inline int shrinker_id(struct shrinker *shrinker)
 bool mem_cgroup_kmem_disabled(void);
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order);
 void __memcg_kmem_uncharge_page(struct page *page, int order);
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp);
 
 /*
  * The returned objcg pointer is safe to use without additional
@@ -1899,6 +1901,13 @@ static inline void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 }
 
+static inline unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+						    unsigned int nr_pages,
+						    gfp_t gfp)
+{
+	return nr_pages;
+}
+
 static inline struct obj_cgroup *get_obj_cgroup_from_folio(const struct folio *folio)
 {
 	return NULL;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d47c1d98282e..de6be3856a28 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3375,6 +3375,47 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	obj_cgroup_put(objcg);
 }
 
+/**
+ * __memcg_kmem_charge_bulk: charge an array of order-0 kmem pages
+ * @pages: pages to charge
+ * @nr_pages: number of pages in @pages
+ * @gfp: reclaim mode
+ *
+ * Returns the number of pages that were charged, counted from the start of
+ * @pages. The caller has to free the rest.
+ */
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp)
+{
+	gfp_t batch_gfp = (gfp & ~(__GFP_NOFAIL | __GFP_HIGH)) | __GFP_NORETRY;
+	struct obj_cgroup *objcg;
+	unsigned int i;
+
+	objcg = current_obj_cgroup();
+	if (!objcg || obj_cgroup_is_root(objcg))
+		return nr_pages;
+
+	/* The objcg stock takes the number of bytes as an unsigned int */
+	if (nr_pages <= UINT_MAX >> PAGE_SHIFT &&
+	    !obj_cgroup_charge(objcg, batch_gfp, nr_pages << PAGE_SHIFT)) {
+		obj_cgroup_get_many(objcg, nr_pages);
+		for (i = 0; i < nr_pages; i++)
+			page_set_objcg(pages[i], objcg);
+		return nr_pages;
+	}
+
+	/*
+	 * Mimic the way retries, OOM kills, forced charges, etc work for single
+	 * pages
+	 */
+	for (i = 0; i < nr_pages; i++) {
+		if (__memcg_kmem_charge_page(pages[i], gfp, 0))
+			break;
+	}
+
+	return i;
+}
+
 static struct obj_stock_pcp *trylock_stock(void)
 {
 	if (local_trylock(&obj_stock.lock))
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..51108e1ce179 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 	return true;
 }
 
+/*
+ * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charged once
+ * it is complete, so it can't be arbitrarily large.
+ */
+#define BULK_ACCOUNT_MAX_PAGES	512
+
 /*
  * __alloc_pages_bulk - Allocate a number of order-0 pages to an array
  * @gfp: GFP flags for the allocation
@@ -5222,6 +5228,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
+	bool charge;
 
 	/*
 	 * Skip populated array elements to determine if any pages need
@@ -5238,10 +5245,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	if (unlikely(nr_pages - nr_populated == 0))
 		goto out;
 
-	/* Bulk allocator does not support memcg accounting. */
-	if (memcg_kmem_online() && (gfp & __GFP_ACCOUNT))
-		goto failed;
-
 	/* Use the single page allocator for one page. */
 	if (nr_pages - nr_populated == 1)
 		goto failed;
@@ -5261,6 +5264,10 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
 	gfp = current_gfp_context(gfp);
+	charge = memcg_kmem_online() && (gfp & __GFP_ACCOUNT);
+	if (charge)
+		nr_pages = nr_populated + min(nr_pages - nr_populated,
+					      BULK_ACCOUNT_MAX_PAGES);
 	zonelist_iter_cookie = zonelist_iter_sample();
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
@@ -5326,6 +5333,9 @@ retry_this_zone:
 
 		/* Skip existing pages */
 		if (page_array[nr_populated]) {
+			/* The pages to charge have to be next to each other */
+			if (charge && nr_account)
+				break;
 			nr_populated++;
 			continue;
 		}
@@ -5354,6 +5364,16 @@ retry_this_zone:
 	__count_zid_vm_events(PGALLOC, zone_idx(zone), nr_account);
 	zone_statistics(preferred_zone, zone, nr_account);
 
+	if (charge) {
+		struct page **batch = page_array + nr_populated - nr_account;
+		int nr_charged = __memcg_kmem_charge_bulk(batch, nr_account, gfp);
+
+		while (nr_account-- > nr_charged) {
+			__free_page(page_array[--nr_populated]);
+			page_array[nr_populated] = NULL;
+		}
+	}
+
 out:
 	return nr_populated;
 

base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
prerequisite-patch-id: 213e8c8c84b6de5e90657657d822dff57955777c
prerequisite-patch-id: 1a0f825ce22d567d33d0ec09ede4d81455038425
prerequisite-patch-id: 477d03b4413a66ce16eeae204064778b78383469
prerequisite-patch-id: 8499e9bc1751ff73c8ca923289dee4dad4b0b89b
-- 
2.56.1

