Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972782;
	b=SW+kFImzDnRiugzDbFuJA08BBAasuRfX2tUHAS99RUx3QpToiNaL3mdHmnSUifyztO/9
	 Ty1C9Qpqgp5A6gxsk59zQthMNGImHIVu8x+pHinz5HhOShsVFG2PAP1uvBp+kam3wX8OU
	 HMaoWRKe/vpcQKwBzGoWVvxZovE7zXCFiUT0+fXT1ET4k8SvKNVPyKk6Owkc8RCI+tBG4
	 t+tf6aQpPfu3IOM1JHFT5m3Ji5oK9W3RvhX8V/qGY2yiF32FA6za/vpwwVqkB2K6t53dV
	 fyFJtOFKrUs43fSz6aR7mfWtdOOWrUkVvA6/C6sWPGgboXbyil3cdU8T/DnbUaEM8Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	b=rk616w7QeTbkrV3Sc1Nv/Fu6DUthlIjJh66rzjEUClJLebWE7UDD36A1J7dyduXNjYtU
	 C57D7tIo8RQ8OvG11nNhNENH2muK2MDSxlw9XkDw81sQ4J83MtwB4ghhkMvx8E2+SD6Vt
	 yc+dcUZFMVHx5vgZVbLSswxZ639dUX0RVjjXnmB6HDLfdmvXkjEOWBojy4AAR1RtP/pzq
	 +0MiYZv2HCE+tOOFG3C/B4/1mc+OqKrjEzyD5n5345SHv8Da7wG+uz+qjiAhl3TM/vGBV
	 z8mLZbUVq6rjgUCszfbZvddaRsHFIU5JCt9a26uzbgzLIZX6IQT8W1Zimq3WQEoRItQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6YC7W53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0678860785CF;
	Fri, 11 Dec 2026 07:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6YC7W53
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972781;
	b=hikxVe9xQ7qXR4r1oC3TR3RPS7uaOr4qF2E2ep7iAS90YdkqfgsV5m4Gm2RXWFp/vJWx
	 sANKjOVyolUcTbvRWKOMzXoNNV71xKPpl59MK8bEQ8puUC7zgNvJG9U2hMfwq1AxzYczx
	 I+gyRL03PH42vYNePBG7+mCtpnZTbepo1hJ2E1qHz0JEPOdK3lQxXtzResxZtoxe8a1D3
	 NbbVx/lENlJX0BEb/HEuIkZLh79BE7hlFI1dM1as/6Iw8Qo5aT/prhnQQZh7shnGrnPkl
	 KaimMNaonljcd/PhJEksjDqxjMO/46EqSj97gnq6ZVItdZ5bZXySi/9X/J6s7Y19pFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	b=jzKN9X/Xj/Af3fadtM0zNywCFj/H09lSetiEOdzgVaxsCFiXEL8OsIGbNr4OMqP/QZLR
	 YOHZJrX7BsG+s7tdGj3nhgMkbPZ3CnXA64IGkufZjGDrkE5reyC06qCG1E6aib4fX+MP0
	 49/TOAIvJWV/BBCK2t9qYodJkgN9t+HXyPCT+wiIjr6NjLS6bQ1bE0DegRe+PSs7BeRdQ
	 M/fOzD/gnCsrK58y27ibBGHz6JDDtnF5oBQFRKLkZvaxlgid9TCpUXBGKGetN/jvH1DwZ
	 C+Kp9ZM0vRUMh4M9fgSmoS6lXCI/IIq/bn2Vk+026S3Q4KxsOWnnhhYeM5qKHL1VcKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5630B1F0181A;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972781;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n6YC7W53/eJw3OkrRmutLe7c8Qs9VleMT/tfjERkEdXTZboXmTdgaWi1wHee8UbQl
	 /CoVj1WrdAX0xLjcgsDvnWgRepTdACcg2cd8GHJmiEhm1EajYXTdqSPCtJsQh6wDQF
	 pQE7rNnVLxWTTNY9zxlO1JMS20FSEQGDAYv7Ls0sqWf90lC4tdc6h4kzaOEFWTK1MP
	 x4EdbzvyyLFNYIlQiU5a4iN2/Pp/PLa/T30+0EWqqIKpuKmYlUfPDyKnsdzAKvNBwH
	 hMLWno4fiJibWVqbJaR9wpwnMpiNR9GdBzg599K1ulBmOfWtpSY45UOZZCc5iK8uJk
	 Bjw6F2O5BKiNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CDD15269F;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:38 -0500
Subject: [PATCH v7 52/65] mm/page_alloc: give reclaim-capable private nodes
 watermarks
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
Message-Id: <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=3143;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=JTClHhcZ8IitUMCjD2WFS3/y1Y9NxWOOOpXifzfdnWg=;
 b=R79biW9Km3E/f5/4H70yns8myxtoVrD3UxXnm9FkzYXN43BOYlSA1KpqDXERWrgqwQ2WeE9F8
 3nymr5I17UiAUfGN2y3hTM+/2bkzikaWqeX3bFFW2h/FA0+Ics0rTme
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Private zones have zero watermarks, because no kswapd ran to restore
them. Private nodes that permit reclaim now run kswapd, so give their
zones low and high watermarks again, as kswapd thresholds.

Their minimum watermark stays 0, because private memory holds no
emergency reserve.

A non-zero minimum would only be a band that private __GFP_HIGH or
realtime requests could dip into, and it would throttle direct reclaim
on a private ZONE_NORMAL node to protect a reserve that no one can use.

Private nodes without N_MEMORY_RECLAIM keep zero watermarks.

Leave private zones out of si_mem_available()'s low watermark sum,
which bounds the common page cache and slab that must stay.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 15 +++++++++++----
 mm/show_mem.c   |  7 +++++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a70fe2961d21..a092b719bb70 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6809,7 +6809,7 @@ static void __setup_per_zone_wmarks(void)
 	 */
 	for_each_zone(zone) {
 		if (!is_highmem(zone) && zone_idx(zone) != ZONE_MOVABLE &&
-		    !node_state(zone_to_nid(zone), N_MEMORY_PRIVATE))
+		    node_state(zone_to_nid(zone), N_MEMORY_COMMON))
 			lowmem_pages += zone_managed_pages(zone);
 	}
 
@@ -6817,8 +6817,8 @@ static void __setup_per_zone_wmarks(void)
 		u64 tmp;
 
 		spin_lock_irqsave(&zone->lock, flags);
-		/* No kswapd runs for a private node to restore watermarks. */
-		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
+		/* Nodes that reclaim does not serve carry no watermarks. */
+		if (!node_state(zone_to_nid(zone), N_MEMORY_RECLAIM)) {
 			zone->_watermark[WMARK_MIN] = 0;
 			zone->_watermark[WMARK_LOW] = 0;
 			zone->_watermark[WMARK_HIGH] = 0;
@@ -6829,7 +6829,14 @@ static void __setup_per_zone_wmarks(void)
 		}
 		tmp = (u64)pages_min * zone_managed_pages(zone);
 		tmp = div64_ul(tmp, lowmem_pages);
-		if (is_highmem(zone) || zone_idx(zone) == ZONE_MOVABLE) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON)) {
+			/*
+			 * Private memory holds no emergency reserve: only
+			 * private requests reach it, and they are denied
+			 * reserves. LOW and HIGH remain as kswapd thresholds.
+			 */
+			zone->_watermark[WMARK_MIN] = 0;
+		} else if (is_highmem(zone) || zone_idx(zone) == ZONE_MOVABLE) {
 			/*
 			 * __GFP_HIGH and PF_MEMALLOC allocations usually don't
 			 * need highmem and movable zones pages, so cap pages_min
diff --git a/mm/show_mem.c b/mm/show_mem.c
index 1ff750df3df3..218877a0dbf1 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -56,8 +56,11 @@ long si_mem_available(void)
 	unsigned long reclaimable;
 	struct zone *zone;
 
-	for_each_zone(zone)
-		wmark_low += low_wmark_pages(zone);
+	/* Only common zones bound the page cache and slab that must stay. */
+	for_each_zone(zone) {
+		if (node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			wmark_low += low_wmark_pages(zone);
+	}
 
 	/*
 	 * Estimate the amount of memory available for userspace allocations,

-- 
2.56.1


