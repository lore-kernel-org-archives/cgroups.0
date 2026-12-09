Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778613;
	b=KKCm4SqBrP5Vxx2sBYGBspPUFjchA2XprksWM4LNTf+ULLh6wdWNEPDit8C03Fqz7YtO
	 ua6UOoWKQhs9O5VSALJkEtJ9NuAGdhYtgBZrnAlD2A473VBxIYxV2dd/k5aFytqDCgdYU
	 SSsxhRTX2s6OjD7Tw4uoKnPiqX57ect2Pfy000N+mXW9I77/wbxbPSj6jq/Y25HVsCiWe
	 uQiyvzM782xL+SFEuACKuSgqtPRQ6FsjZfQt3MAYSX7xXiX2+/aPqzQ3wZ815NRhqI9I3
	 H8qCxOXJAREEXdeq6hvjwGwYpOrWtw12ixNFKyV8BFzJ9oYB2uqkP8Yj2mESHuqcx/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
	b=czn1Jv4x27ZyYnLTUPE6qGV+I0ULnLrnQYWJcwwrNr+vpVoFjb+fSuknbvxUdCNoSZ+w
	 nMiUTWnZrXVJNWLV8MoFXT6aj1rf5Bj4i+yAq4ijrWejT1xJM7bYz+jCrRMgmEf9EI5Yf
	 oU9qTByheoDemsgO7ifuf1ERQwvglIaKK8UyHHYzoP2wmxhnYh4Xlb5hCeRQwA6i/fX4J
	 3Y0XFsEJ35qvPRNjQ9H4ZCElo8ZYABuxdLt6hQ1Sz0qMRaEqJPrMvjkjr4ewgXBTxwWOa
	 fnMF3Rk1/MbvzHOGj3HiwdFDxf0fnqtfbH3VYZlOc0KBl+uAZdf294V2zCxUTEH+8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDA3606A68E
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDA3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b335eeb340so4236067b3.0
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778612; x=1797383412; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=XJIIEf4NkKMETmdREVIs1/UQwXlAVhTk9ZDdZy8662fj6TH99PXcPRH0LUwbYj6Ld+
         o3F0zQ2SkpGk/2FU3wJcWecZfFEhOo7f3/pTTPZglU7V8Zzk6axWeZMTAYlxhiVvJwBQ
         rcv2rniDda9yMIa1AYq+GWAdECYZqGYV1GCuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778612; x=1797383412;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=ZIWEp42A6VQTaWr2Efb2fs1a3MSt1EvnouW+6D1E1hFwbgqQ5Iei25jhOKF6QwyI/o
         n+HdC9j7adAfFcPnB4il4f5dfDoSnPrjdt2V+hODFF/jwVCiXUcIgYKZ6/NMiT2XAmEF
         VwIVq9jlqGr8+EEx7bSujb21aHdgmJeVDkEczxH1W6g+fyMEQ/c4aClTWAb+24pCExGc
         qX5M68mx2pr0Fgg8qou+T6uPjRNq8QlV5D0roYkVOf2YB0YD/i9qlrUVp/N+f4aCMwY5
         mIgPtx/W64BdeC5cfHuvPfZh6TD3NQ57K/AhmV8IQpdwnJGq+gTq9I4LYGzD55OIeoJ9
         PS1A==
X-Forwarded-Encrypted: i=1; AL+hErEBG5BAVQ37SKW+1w8fj+RBKqsFFxVOYf85Vgs2fScapXPnITlM5PfjSqmgoV1Qpsm2BkRB4FLm@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvSyIuaMM4XLApw+4FVH0PH8cHrCheAiiIP0hZP7Nwc0bxz7F
	oCqcW4X6EaOSZyDD3RnAHZJXOB9uX/VeeRtPoFnqrrBI5T8qsk4GIhdrh74Y/I1+pCM=
X-Gm-Gg: AZFdTZcOw1nK7gDxyMAOXqIB7uZTa7zPoNz8B2xSC20U4OmnoS8HFQZyz5zys+VS4n1
	MrqgJD7tifaSOIcDwjJGTFeGMbPuQUV+7Jx0254nC3YSfltqFzUHTW4IQ+T6udhU3AoyU0FwlCQ
	d0DyDSJtI+ZzojNUK6bsC1pVk5gKmJBkEtae4TECQTCcdQv9IoYd/JVWV5vjr2ZZaRUsR7j/RLc
	sNJmo5W9fq9I4fpx6XlvbWY5p3zAP2f6dgbEdAawVZ01ZKXjYUdRth5cRmxelViNPgBylpuxtXm
	96y5YWg81mtn+ihk9kySKAEDmPfe1w62MmVrb6U7LzWUYNOo2Pzkmb5sm6K0dWpxFhxNmsAcTPa
	1l07lT9OAqx4/5fH7zePIHZC3ZoVNYEvrMm+DtuMtsmsXgyXXJL+67FCSS3lTQlBrX2dtnVNcOf
	rJHBg+AdNFblmGmr1Dfk4+2G6EUJf6vASGZ5L6MoYLUi2N+57tSCP9QM0feQSEpFx5t7wZtu1By
	f7sRZvq9OVE4hAG+AK6mOEM2XSIa/z/KAxR4Jv4BJ8graYsLH3QiA6lrKJCMj94fj+GCTESK/nG
	Chae3p/nKdJs3FuPQL3cA/LX8jButiL2KIZnHX3XcR3WQS93jcYkpjM7BbtlJNyUeJnLDND1wiv
	Nz6YJ5uhaqw4Tyt2X5nquK/wrL4nG5LaRVgRf+kZrUzTtX8Vt+bLS5MNwBklima5DTF+9xfybis
	yvpgfq/sP/W35E5oxDGD0shVMtPLiCa+FPVqP4PmqubFrQYOh8MNSoaYF/64AeW0f2JQ5lqSM0G
	xsoN2D/q/S526Cm46c=
X-Received: by 2002:a05:690c:c50d:b0:8b3:7782:675f with SMTP id 00721157ae682-8b735b2d971mr3917657b3.66.1796778611592;
        Tue, 08 Dec 2026 17:10:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm3556867b3.7.2026.12.08.17.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:08 -0500
Message-ID: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
so an allocation of more pages than that would usually miss the stock
and go to the memcg anyway. Let's keep charging and uncharging those
directly.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 770153e99a48..ea34eecfb055 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3343,12 +3343,16 @@ static void page_set_objcg(struct page *page, const struct obj_cgroup *objcg)
  */
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 {
+	unsigned int nr_pages = 1 << order;
 	struct obj_cgroup *objcg;
 	int ret = 0;
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		if (nr_pages > OBJ_STOCK_PAGES_LOW)
+			ret = obj_cgroup_charge_pages(objcg, gfp, nr_pages);
+		else
+			ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3371,7 +3375,10 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	if (nr_pages > OBJ_STOCK_PAGES_LOW)
+		obj_cgroup_uncharge_pages(objcg, nr_pages);
+	else
+		obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

