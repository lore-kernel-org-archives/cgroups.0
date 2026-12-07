Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670312;
	b=tHeZPv32nKu19PniWRSpgauqZz393aunJ3iQSqEVBvHcLcZ18TGBg2uZH5+x5TyG4MFN
	 /6tXc0AIWBOA1inEQBgOi7yGHT6u7x15hZOcJioWV5eb9azdl1qanPbqqrCC83O8Rwddu
	 uimZOh5nEGXFJS4dAa1Gw6FQXAmgX53VSqkzs8l/hM4HbIfyJxuY2hPqjKWvl2/psxfyK
	 D6q+o8T7J0Ng9pFDwMrtkr/FaHovkruGVol1NoWtwZmOceZ6LaORhkblXowv2c/RZjM9F
	 MplNWFx1i1Uzv7psAuK3aQFozWSJ7I+91I68a3q6URUfQg8SAPqG7GUPPDyp1ngtHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
	b=QhrgtPgPl/Xl0bxIMbfD4qDh8uvikYDKLukj0+tLG55LgcviU4f5UsXaHoUYmx7BvmEk
	 2TL07nTGeqZ0Oos0xjvC2EIAH+8qspNEhehKxuGg7DbClsOjozV9M8X0+HyaCGGEuQgdY
	 XE6asb7TlKnjoy7B/k43Xyoq3Djvr5eHQBPsytBBgBHUw/KHyboe6vUU7/gXvL7CMoEUb
	 7rn/cQxby7rmIRGHvdNRed8MMBXYFEuEkUm6FrC/9NmUxeLkSCSXnlutV1wnye1y/fkcO
	 akVZOpvvc4pTHZeR9A7WNboOYuJXRMCoM3xeCBX1UzAw7itSbwhtVL/2Ev36CXmd7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=POSYUtTi;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF8B606A335
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 19:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF8B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=POSYUtTi
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b10d24345dso30241297b3.3
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 11:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670310; x=1797275110; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=POSYUtTi02YeaXHZPe/H2Oh3qBu0svIHWw0XAT9LrHPw495eD5bF4yXOWjCOzOFZvh
         JgAeMEqZS6rctZOjocKtsXPLZbp6gVqSWalQpoTLRhB2zQGVVQ6Xc5//QCTiQd0ntRxy
         9t9VwwU/QZsKoINvrzdAPxdEZF9fH/N3i6/pM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670310; x=1797275110;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=DMZikGJvynJZc9Ro3YYiviIvcnEvf7VIaxiQ9cbyQyw1Krqqn7Fxv0JR5Xd5SPX8xV
         GZ74qMcqEEbXX/2O1cEUtPbBNXX12plym9H6q3aft7elcEkKHxNpWkUS3SSW4bX6IQmp
         JLVvAzuU6KREgul7FnUzh6x90kMTHnsNyIgHK6YTGadlyY5bXl5ZXBcQNosCB0/Ml4x0
         JWL6gBQd0na7XYqeDM3GVGTzIfAxr+lqywlglcxthbN07+FWOwBdr0pNbpppSWqI6pMS
         pYZ58GiYnZIeJwHfnTO0SVp2pd5AEU760UpTD1noyQqJF1BL/TTGaVrFB6DLYN1+qEuw
         jpnQ==
X-Forwarded-Encrypted: i=1; AL+hErEyB4iAzwbwNFmzkaYHNWSApaAcxn10RcKRJ6RIE1woj3LZewaqvFpQ8sblycJjnHYXhDoPcu8H@vger.kernel.org
X-Gm-Message-State: AB4q+uGNiHpQr79FUgj+R+8hE812AAok9lX5mKoOTM8zMZCyv/shpewq
	mWnILx/jMRwUXqRGWYnPqMhX+EbDFfU3hEzNnuV/MP6S6I4X2w1tVd51fvsUt9MqFww=
X-Gm-Gg: AZFdTZfZlNUpUybppimnEfdO8cakSlr5R/+CQvdJESWxItrp9TSFgCb+VrZAznZWfsI
	gfAWSoBXEPWxanxDXxoEQqeb3gXfXDoscqJX3jx7lkr8HBNqCDWUTR/vHCsNu8YRNekenJkO/lj
	PY3nraw4ssDVm4FOkm8AtvnHzLuZOc2WsSGuLHFH4UUranhzuP1AK+q7zLjOJj3jYLjYnQwx8y6
	GSQFdRmJzudC2YNeoWBtU7BjvZht1Jv8bt5YlGULaKFBxwfRoAXuNkIDwWnVzWuRM+WYXn3Y0rk
	qKr1t2NNA1v6R5F7lZarep82JxHx+JOuCiBLwyiOyHUbQLSiGoOBd2Np6hoCg+wdYp+zR5y27DP
	J+xX8X06afkramMNoor3/E9TeGlmH88i1q3kryEDAulABfYIZaNIDUnLNgF8w5ezhUTavaqFjNd
	f2VIHc1S2Jj07c0PWDchaYBR5UMwiBGAV9EEDA5ledQVvdq1CGgLG8VZovJIBCfkH5kE5o2DPkS
	W3xbk0ao8SgqK/8UqhZ2sxpdnspB+rlDMt+c2ipjSeK23ztzxZBg/SCYBKhnoqg8sEqMgvqWzOZ
	hxiwkmCijPE3B274VJYxqGP6PjeQkuxkpW7NFUO+J/HpA08FSKPUFrrkWl6ufq6NEITJjl4fkwi
	9e1tpeZbShXCgSTw2a5cjwa+rCMrmzonBvOISl6+z5iR0Aj1DTpIP4SH1401Yi5ljqBkQc6M2Yp
	j6HZCn07M072y0kx5QHAt8sSyPBjtx0GgPO33QxRWHQ+KCO1AY8y2+3NyJFWe4shRVbGrnD5IWN
	TcrKTRAjfTg/14d+AQ9f8Lds2hDyiCRy/1QEqsTlqId
X-Received: by 2002:a05:690c:686:b0:8b5:ce8a:286b with SMTP id 00721157ae682-8b66063458cmr55060927b3.11.1796670310423;
        Mon, 07 Dec 2026 11:05:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm49269497b3.4.2026.12.07.11.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:09 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:08 -0800
Message-ID: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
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

A kmem page that is freed with put_page(), such as a pipe buffer, is
uncharged by mem_cgroup_uncharge() in __folio_put().

uncharge_folio() has a branch of its own for such pages, and
uncharge_batch() then uncharges the page counters directly from the
current point to the root of the hierarchy, whereas other kmem pages are
uncharged through the (much more efficient) per-CPU charge stock. By
comparison in our case put_page() uncharges one folio at a time (so
there's nothing to batch), and tasks in the same cgroup unhelpfully
contend counters on each page being freed.

Let's improve this by handing kmem folios to
__memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

A couple of things worth noting:

1. These pages no longer count as cgroup v1 page events or call
   memcg1_oom_recover() when they are uncharged. But that said, no other
   kmem or slab uncharge does that anyway, so...
2. The root's counters are also no longer uncharged for a page whose
   objcg was reparented to the root, which is how every other kmem
   uncharge behaved previously anyway.

Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
pipe with write() and emptying it with read() in a four level deep
cgroup (numbers in MiB/s):

                              before  after  root cgroup
    64K pipe, 1 task            8800   9526        11011
    1M pipe, 1 task             7052   7758         8527
    64K pipe, 4 tasks           5999   9597
    1M pipe, 4 tasks            4822   7426

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b2bbc1c0fef8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5529,7 +5529,6 @@ struct uncharge_gather {
 	struct obj_cgroup *objcg;
 	unsigned long nr_memory;
 	unsigned long pgpgout;
-	unsigned long nr_kmem;
 };
 
 static inline void uncharge_gather_clear(struct uncharge_gather *ug)
@@ -5545,10 +5544,6 @@ static void uncharge_batch(const struct uncharge_gather *ug)
 	memcg = obj_cgroup_memcg(ug->objcg);
 	if (ug->nr_memory) {
 		memcg_uncharge(memcg, ug->nr_memory);
-		if (ug->nr_kmem) {
-			mod_memcg_state(memcg, MEMCG_KMEM, -ug->nr_kmem);
-			memcg1_account_kmem(memcg, -ug->nr_kmem);
-		}
 		memcg1_oom_recover(memcg);
 	}
 
@@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 	if (!objcg)
 		return;
 
+	if (folio_memcg_kmem(folio)) {
+		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
+		return;
+	}
+
 	if (ug->objcg != objcg) {
 		if (ug->objcg) {
 			uncharge_batch(ug);
@@ -5588,17 +5588,12 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 
 	nr_pages = folio_nr_pages(folio);
 
-	if (folio_memcg_kmem(folio)) {
+	/* LRU pages aren't accounted at the root level */
+	if (!obj_cgroup_is_root(objcg))
 		ug->nr_memory += nr_pages;
-		ug->nr_kmem += nr_pages;
-	} else {
-		/* LRU pages aren't accounted at the root level */
-		if (!obj_cgroup_is_root(objcg))
-			ug->nr_memory += nr_pages;
-		ug->pgpgout++;
+	ug->pgpgout++;
 
-		WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
-	}
+	WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
 
 	folio->memcg_data = 0;
 	obj_cgroup_put(objcg);
@@ -5614,7 +5609,8 @@ void __mem_cgroup_uncharge(struct folio *folio)
 
 	uncharge_gather_clear(&ug);
 	uncharge_folio(folio, &ug);
-	uncharge_batch(&ug);
+	if (ug.objcg)
+		uncharge_batch(&ug);
 }
 
 void __mem_cgroup_uncharge_folios(struct folio_batch *folios)
-- 
2.56.1

