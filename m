Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006901;
	b=xBO/MFxNckYflo8CKTt+pTli2TJrN17+jd9UpX3DjUyeujpKaIf0jm4J30rMDv+2luwq
	 uf8s/oj7MWxEc5ZlYwsyefxRGTZHLx6r/+S17L5u00jbwu4veL5KDjlb3MNPTuId6Lw2K
	 Zq7scBCP3a4ixg0TP1gbzL8Zmcg1mJ7OegqkZ/8O6CZkZkENqubLT9p/iGL/sAJ9KQalv
	 APmFBAy9QB5D4TLxjL7yD5DsL04mRyYQBC170EGg+3QyEZ0o+3qkwl79cJkG/GWsDptAx
	 +A9/t6WvTN2W96YtMZTsdTQxNz+kdT2bEPW3zPIb/wgDERi5zCpZoK3igi6Y6kLgZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
	b=VkqesEupYP1Bdf1KuBp4urzncmXY+1XtUQQlwFiEfKYIuBZuQgt2mu6QnMKTn/QcCp8O
	 HTeg+PZNlKiujNvpiHKmmSCjzj0hMT0On63PGlieqOSv2Nxbhg+aySbcXMXfrx54k4Uxz
	 SfA8pXzUN/wp3LMVCxBkIfpjrtttQzBnB4q7Fwa6mu4hwHIp4bDzmj/lG1rulecqZPhX+
	 PDVUip2RfR1wHgwP4+X2+iw/zw/aRmsKCwKiH+TwT8mIJFZ/tomYi+Uk9qezkXbaLsWYM
	 QMAcUsEmzIHQPUeRvYBJ0R3JbnA3Gc4aeadORSUqlAs7Ogilpzq+m31o4SiOQPSVI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h3ZkVu/H";
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BE6606A6A1
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BE6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3ZkVu/H
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-563a0462094so549477b6e.1
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006900; x=1797611700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=h3ZkVu/HDqmYEqGRMsuN6hQsdU9UNdYcMU3U/gwAIUaszeOkG5vBz9PrkNpvi+wWbW
         TbZSisUX7Cp4Aw7i0UUJKq4LbOS4IbOgZVZIvY7qNXBGxMbf/ivMKYP8jTI2U896zIvt
         HNh5/klxtFUTyQtJfCp8k+3tza13dhRq9lbmOS+mBwmTAqDn0VeVqXKo5Gy8cAXJ4pLh
         MT8W4+9EFtlfbebrOVYi4MztYAUpPoEFE3PG8zl4n1qJp/HuPR1n00v+3c2BIT5oof6d
         aBJZTAC1oVeDrvgedv56vUewqtE173Rs6AkangGMuLNeHz7z6QmUAhhslQk/7LoCyMDl
         jGOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006900; x=1797611700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=Od6gCjPyYED/XIiQomDnD1g91q6+NlsGOuezQnLSO3p8fvYM7D7mGbAF74HWaAxlCe
         RidY1ygOo9wKEy1KFsEu1hJ4MT/PGqJWqcPjd02UdYZz0Vat136MHyoqoOGcUDtRBJTL
         0K12taDfIAOtncYmo7OlnnRUDBaruK25a0fNkKT2C+SVuTsWsa7QsenY6pAZtWfUET1d
         GdQqqJ0SapEZiDJRfEx8CH/1YnAVATQuDINR8cxuNKDqQAMdM/pGVsMfynKn1AM7hH8B
         CEvBsemuK9b9siNJYmEHlA/qCqRAWPt1hGWhIFMe5nXxdtSlVoyDPcCl6nBoFZCiLQwQ
         HOaQ==
X-Forwarded-Encrypted: i=1; AL+hErH2XpPpQ7fiphqgVHCStABv0Toh3+sn3MXDzH/WOVfTQ1f6OFsyr1mgo3DDAPp9C/yFzcvLRCBR@vger.kernel.org
X-Gm-Message-State: APuU4Z91zs6wLgKHXLWVVcJ/Kp62EnnRXkwDDThgmM7VRg0d6cM/KgTt
	4sHTer/4ykzoWZ6l59UMKjFpv8n5DbenAhD6AqVjn5I5Or90f6Yoie3k
X-Gm-Gg: AZFdTZcd7JSBmUua4aLFU8tCeYKriu+8srrXOXqiyjcHkl7UoJHeW2RbcgEkfmsPh6w
	TYaPgjDZg9fTqxyk+L32mJx82+qu0K8kPRSJKc2p8AdESAUXa3eauT0NDkRK5Il2czMtf86IAUQ
	+++vnVa0DtKnsCzT9HUiQ+++TxzjapPi1091al7MICIzkyCZ/qEVu4gFRGtj4jl2nzFKW1JQeqi
	EF3QLNXXCAsIWf+Yeg4WvCkGMz2dH29ON9T+zELEdgpjeP63Ah9zpRRH8TurNnxPmbeP/Qrv/NY
	JxNIeTXibQn9K0ob7sux79GpTs3/4/c0DYo8pZp3M9w6eca4QxLB0pdzbIc1/phdfIAOCv9KTnl
	iOICzeXBMhRZvXgNTltpUIxBWk6vMU5u0rFN3VdDDyhUP6KEnDwieKxZxsBl49KoRMp74Wv4lf4
	t8ROCf8r4Pb0BtzMVJ+uIDU9w1cr6OyvvFYGgsO20ltBFcAU6HDD423QX5h+NqGfiiHGLRs+h8Z
	UE7h3T9rHHeizKMNgqsqFo8eYrskLVvGntOabN/nkxC6iy8Bpkf49KswKYsKQP7HSVz/DgB6zDd
	iVHj/EtnYy37auF/OyGjWC+Tq0FDgJQzNoFmfFGrm1bIhHXTKQvSJeQ8dUUq
X-Received: by 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id 5614622812f47-57fc5e791b8mr3329273b6e.6.1797006899827;
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2244828fac.0.2026.12.11.08.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 3/7] mm/page_counter: make page_counter_try_charge() stock-aware
Date: Fri, 11 Dec 2026 08:34:50 -0800
Message-ID: <20261211163455.2088401-4-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

Make page_counter_try_charge() consume stock transparently to callers
while preserving the same semantics as try_charge_memcg's greedy
charge attempt, refill, and !allow_spinning special case.

page_counter_try_charge gets two new parameters, may_batch and
nr_charged.

may_batch is intended to preserve the behavior of !allow_spinning
scenarios in try_charge_memcg, where the goal is to charge as quickly
as possible, without evicting other stock slots or making a greedy
charge to refill the stock.

nr_charged is used to reflect the size of the successful hierarchy
charge, preserving the existing batch-based memory.high accounting
for current->memcg_nr_pages_over_high. As with refill_stock() today,
the full charge is reported even if the excess is later uncharged
because the stock could not accept it. This only affects memory.high
throttling heuristics and never fails a charge.

So this preserves the existing accounting heuristic. Accounting for
credits returned by refill would be a separate behavioral change which
may be addressed in a future follow-up.

As of this patch, no page_counter has stock yet, so there are no
functional changes intended.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  4 +-
 kernel/cgroup/dmem.c         |  2 +-
 mm/hugetlb_cgroup.c          |  2 +-
 mm/memcontrol-v1.c           |  3 +-
 mm/memcontrol.c              |  8 ++--
 mm/page_counter.c            | 85 +++++++++++++++++++++++++++++++-----
 6 files changed, 86 insertions(+), 18 deletions(-)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 9cec5b3aa3842..3be67bee4ceb7 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -105,8 +105,8 @@ long page_counter_margin(const struct page_counter *counter);
 void page_counter_cancel(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail);
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged);
 void page_counter_refill_stock(struct page_counter *counter,
 			       unsigned long nr_pages);
 void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
index d49ed5d4a9237..dd325e9413fb5 100644
--- a/kernel/cgroup/dmem.c
+++ b/kernel/cgroup/dmem.c
@@ -736,7 +736,7 @@ int dmem_cgroup_try_charge(struct dmem_cgroup_region *region, u64 size,
 		goto err;
 	}
 
-	if (!page_counter_try_charge(&pool->cnt, size, &fail)) {
+	if (!page_counter_try_charge(&pool->cnt, size, &fail, false, NULL)) {
 		if (ret_limit_pool) {
 			*ret_limit_pool = container_of(fail, struct dmem_cgroup_pool_state, cnt);
 			css_get(&(*ret_limit_pool)->cs->css);
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad417571..e92bff5e641fc 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -320,7 +320,7 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 
 	if (!page_counter_try_charge(
 		    __hugetlb_cgroup_counter_from_cgroup(h_cg, idx, rsvd),
-		    nr_pages, &counter)) {
+		    nr_pages, &counter, false, NULL)) {
 		ret = -ENOMEM;
 		hugetlb_event(h_cg, idx, HUGETLB_MAX);
 		css_put(&h_cg->css);
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f2868885071..a146e54c6f9f7 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -2193,7 +2193,8 @@ bool memcg1_charge_skmem(struct mem_cgroup *memcg, unsigned int nr_pages,
 {
 	struct page_counter *fail;
 
-	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail)) {
+	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail,
+				    false, NULL)) {
 		memcg->tcpmem_pressure = 0;
 		return true;
 	}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 926511a664130..cef6cc06d48aa 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2862,13 +2862,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter, false,
+				     NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
 		goto reclaim;
 	}
 
-	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+	if (page_counter_try_charge(&memcg->memory, batch, &counter, false, NULL))
 		goto done_restock;
 
 	if (do_memsw_account())
@@ -6093,7 +6094,8 @@ int __mem_cgroup_try_charge_swap(struct folio *folio)
 		private_id = mem_cgroup_private_id_get(memcg, nr_pages);
 
 		if (!mem_cgroup_private_id_is_root(private_id) &&
-		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter)) {
+		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter,
+					     false, NULL)) {
 			memcg_memory_event(memcg, MEMCG_SWAP_MAX);
 			memcg_memory_event(memcg, MEMCG_SWAP_FAIL);
 			mem_cgroup_private_id_put(private_id, nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 4d8c0751a55ad..e1d62f0fc7369 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -154,23 +154,79 @@ static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
 	css_put(counter->stock_css);
 }
 
+/*
+ * Consume the cached charge if enough nr_pages are present, otherwise return
+ * failure. Also return failure for charge requests larger than
+ * PAGE_COUNTER_STOCK_BATCH or if the local lock is already taken.
+ */
+static bool page_counter_consume_stock(struct page_counter *counter,
+				       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	u8 stock_pages;
+	bool ret = false;
+	int i;
+
+	if (!stock || unlikely(nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+			       !local_trylock(&stock->lock)))
+		return false;
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		struct page_counter *cached = pcp_stock->cached[i];
+
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i];
+		if (unlikely(stock_pages < nr_pages))
+			break;
+
+		stock_pages -= nr_pages;
+		WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+		if (unlikely(!stock_pages)) {
+			WRITE_ONCE(pcp_stock->cached[i], NULL);
+			css_put(counter->stock_css);
+		}
+		ret = true;
+		break;
+	}
+	local_unlock(&stock->lock);
+
+	return ret;
+}
+
 /**
- * page_counter_try_charge - try to hierarchically charge pages
+ * page_counter_try_charge - try to hierarchically charge pages using stock
  * @counter: counter
- * @nr_pages: number of pages to charge
- * @fail: points first counter to hit its limit, if any
+ * @nr_pages: number of pages requested
+ * @fail: points to the first counter to hit its limit, if any
+ * @may_batch: whether a stock miss may trigger a batch charge
+ * @nr_charged: optional; set to the hierarchy charge size on success
  *
- * Returns %true on success, or %false and @fail if the counter or one
- * of its ancestors has hit its configured limit.
+ * Return: %true if the request was satisfied. A failed batch charge may update
+ * @fail before an exact retry succeeds.
  */
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail)
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged)
 {
+	unsigned long charge = nr_pages;
 	struct page_counter *c;
 	bool protection = track_protection(counter);
 	bool track_failcnt = counter->track_failcnt;
 
+	if (READ_ONCE(counter->stock) && may_batch)
+		charge = max(nr_pages, PAGE_COUNTER_STOCK_BATCH);
+
+retry:
+	if (page_counter_consume_stock(counter, nr_pages)) {
+		if (nr_charged)
+			*nr_charged = 0;
+		return true;
+	}
+
 	for (c = counter; c; c = c->parent) {
 		long new;
 		/*
@@ -187,9 +243,9 @@ bool page_counter_try_charge(struct page_counter *counter,
 		 * we either see the new limit or the setter sees the
 		 * counter has changed and retries.
 		 */
-		new = atomic_long_add_return(nr_pages, &c->usage);
+		new = atomic_long_add_return(charge, &c->usage);
 		if (new > c->max) {
-			atomic_long_sub(nr_pages, &c->usage);
+			atomic_long_sub(charge, &c->usage);
 			/*
 			 * This is racy, but we can live with some
 			 * inaccuracy in the failcnt which is only used
@@ -210,11 +266,20 @@ bool page_counter_try_charge(struct page_counter *counter,
 				WRITE_ONCE(c->watermark, new);
 		}
 	}
+	if (charge > nr_pages)
+		page_counter_refill_stock(counter, charge - nr_pages);
+	if (nr_charged)
+		*nr_charged = charge;
 	return true;
 
 failed:
 	for (c = counter; c != *fail; c = c->parent)
-		page_counter_cancel(c, nr_pages);
+		page_counter_cancel(c, charge);
+
+	if (charge > nr_pages) {
+		charge = nr_pages;
+		goto retry;
+	}
 
 	return false;
 }
-- 
2.53.1-Meta

