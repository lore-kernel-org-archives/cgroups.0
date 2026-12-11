Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972751;
	b=uo1cRZNCPFyD1Am8qMzFdFIFwTEeROOQkAdOM5fk+gHfKEx0Eg1+x0onCJm2I2Wsvskk
	 WgC0hSh9rTpnJwfJb+7Y03JsavYArwnenv3brIDtjOhrsTiONsuIrVenOLi2xDGE8MTlI
	 48spMFkLji9fqHVue4z4xUTlbLSWRu157Jw4XuU8hcGmaCiZl64c7Lc/+VOY8dIsOHb0o
	 NMgcAqAftoHGCLZIXitdQftLnWrJBCoDGHFMRT8Kj+7ElQ5QdijOwW7i876zoDhonOgbp
	 wRZvDaNCMNkHQD7wa1HfIaXnr+UUnNbvHClswaQ93TpMT8wFoBHXpqDP4+DzuroDWGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTqOHw8YS/8YYVtif5bdC1GEi1cSgf8UtUhAk65pk94=;
	b=GTYxDWxSySWM87+l7qfdPGzYvpWCnKEMwmc6PASRKzvsaPCWl/kOkvgLf3FPRJXtYNmr
	 TN7pr8cczvSiUxTHLqPG8yiOLyUFBQ9jwB6W3oaOyREWb4DudbVhLrChk6Dj8pkyRl06s
	 5TKHuKkzPK/JkkpZsx4BfPaDItnSAMC/RCTqgEyjtUOUr4Jz5aW0fit87kdQO/FAJmYLk
	 GPg1EJhHlSRfvQlJ6KL1ciyiHr0g2lGyF306cB6B10ct+aB5JfzBgsJbF+l8/29o4hlZ0
	 WC0zLBRdf64L8NVElf8gMYwF2oej4N8SEF+UIrJMft2yYnNatWOSR2EaSrRtoa0SG/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2NV72J6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE78606A329;
	Fri, 11 Dec 2026 07:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2NV72J6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972750;
	b=Z6CIaEN5uUECz33WFrkhF+fzD4jHQzKJNgFttOQGl9DR808vRGKTPnna4web7TMDoZZ7
	 Z9mm56XQP77fGbt1VXPNiRhVAJW2Zp0QxxKGHB9+uJkdW1m6+FoFnJAW0+p0U/LpErq9N
	 NL7IKilUvyniGc4pvD+ExvboYYyRMo0aBirkzweT3vmTEwOb35AJyxZWukdJgOH1P6Zz0
	 QCfE4IlYdlv4PYqTjBvGuXbGQV3G2Zs6x9fC4oMrYbm/ApLBfCaJ+mvbouvZINVYaxPcK
	 QA9slN9rXWFN+3qb/e5niO64uMEWJ7pd+1gkYD5ddMdFnr3BJyI10oDYWeA1XleeVBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972750;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTqOHw8YS/8YYVtif5bdC1GEi1cSgf8UtUhAk65pk94=;
	b=xXJg+PyupdXpDdEIByIyoHDCmM1umWWH5skJvu7Ax1pCnE30+XHHRs0etrYzlUK3otaj
	 5HBukE31m0RI9qs073IqS2ToO1/nSwz+LBbhWvbC1I0jcUxEyNLY1Vgo33UUJU9sAKsr3
	 FBUTkET/3Q4nTJilg3i4haUw96aPHORkS5Xy7OpLuLBrRWTqLljckRLeKHYrNHLnOddGc
	 PV+nPkP92Ef26pDDqojdF2ZYGAvuNGitRAX5GWFNmqOxjGVT4n1OjCau8VaH2XntUV1v9
	 xpW4q0Domz0UJmQAqs6tHXLfd1Mtx5LCWhEqdmLLgk43jGkgNyObR65zhswwpgKkYyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C6B41F02813;
	Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972750;
	bh=bTqOHw8YS/8YYVtif5bdC1GEi1cSgf8UtUhAk65pk94=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T2NV72J6NNbfN2kyFO8JsYGZ4Goq4Wl2LNIbMWhgixRDjjglmRi0DkdJuSS0mSLzB
	 R3Wdxl6i/EprDM+UFBJlVyjTt7jjkWVB9YnUb84B3E5kzV4oOiiDWJn8AbxaS9TyZM
	 FeOXJIRxIb9iNxqUWdw39imI0t+kjPJbI9FMr9gYh8FeyaZa/6+HRAEwjl3NnrLWrb
	 /cR6bFK69P35XRG4IhHM1OBTpnKCzQDq/OY9jFducTHY5sCLgfs66POjCNgkWRsJDW
	 kIKg3b/P/a3s8pbaeunYRyo0GiNSfuxwxZ9ktTpYeBDzglvLwk4ZSkbYgb3xWOeM/b
	 OtP4EfuFC/GgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 206C152634;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:10 -0500
Subject: [PATCH v7 24/65] mm/madvise: restrict reclaim advice to common
 memory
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
Message-Id: <20261211-private-numa-nodes-v7-24-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1781;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=5hE5qMc5nnQNzeXRVq/fbwczJjAJHKNXnZgSy6PYQDY=;
 b=6lVHauqHexKwBd75jVzN2UpxbUQP6ZXszKRvFMHDfvy/DrkCKsjTiZZlGdDVTjcwQt9lUytpA
 aiUo5ueAndhBLkLwrqj6WExyOpeVEyq8ma+AZFrB/3TMI+mj3Mlw26O
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

MADV_COLD and MADV_PAGEOUT age or reclaim the folios a caller names,
and MADV_FREE marks them lazyfree, whatever node they are on.

Restrict them to common memory: convert their ZONE_DEVICE checks,
including the one in madvise_free_huge_pmd(), to
folio_is_common_memory().

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/huge_memory.c | 2 +-
 mm/madvise.c     | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e4..6f58bd00de16 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2455,7 +2455,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 
 	folio = pmd_folio(orig_pmd);
 
-	if (folio_is_zone_device(folio))
+	if (!folio_is_common_memory(folio))
 		goto out;
 
 	/*
diff --git a/mm/madvise.c b/mm/madvise.c
index ff6486573e83..fca470f8467b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -444,7 +444,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 		if (!folio)
 			goto huge_unlock;
 
-		if (folio_is_zone_device(folio))
+		if (!folio_is_common_memory(folio))
 			goto huge_unlock;
 
 		/* Do not interfere with other mappings of this folio */
@@ -523,7 +523,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			continue;
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
+		if (!folio || !folio_is_common_memory(folio))
 			continue;
 
 		/*
@@ -778,7 +778,7 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 		}
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
+		if (!folio || !folio_is_common_memory(folio))
 			continue;
 
 		/*

-- 
2.56.1


