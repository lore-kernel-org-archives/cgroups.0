Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972769;
	b=jsSqMX0X8QQhUX6A2VJJumh+umKls+SZtPG4jFyRSNdty2HYbGstta0VgG8fFwz9cXTb
	 5XEZumYX82K9uZrN/7+ilgV97XahCgyVrNGM52hqNRiXty35Upkxs3wVQBNWmb4lbACY7
	 jhSYTUaoU7MJ+dccJLG5PHh9r+aolOPjce89ZVJU0ZG7NJKZlg+7dpxTuA8UoCnh7TQSY
	 X4tEgO2d8VdVlqioK41Q2+sQxQNOWl+W5NwnSKIvI7/+ztoJ4gpsMxSdvG31n3ZZH1cXJ
	 YYH5sgJE7djB8T5pzwsmYVouvf1L114o5ozgS36jlx8S4qGlA5f7g3jejM8QyiJJr2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	b=A/iwo4w2TDD2RmEm2SQzdjg7PTbSzdjr1HQrS5V6F8Dd7HkMSBOnMjCW23ZD9jJHf0kE
	 QTUE0P1dMe/051Bs0xtScG/RZmydeUjt7Vxy5S6fAAsXMh8YlObdEpHvZswD+n9mC7oBG
	 5D7cbA/aHDlF6k57AAOSVprugFj4Tp+1e50rIVTCceza9oVhOKqk1FmYGrdY14kuvWFkL
	 XU9bHEC1l1QDkNrhEdLoyjuHC/rv6cwH4ZmKqIJLa4e1PGvNZ/CdcEpxexWAAgpliYeje
	 CR/6zgB0OFSbx/9wH32UgDTZidwg1gcPXh5e3yeom2fJ/MB6PfYJzsUTX1tVfu0E84g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxGNG4S8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4F4606A698;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxGNG4S8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972769;
	b=e1eGiatrC2ZFnHG40PQD5/HvVj0jqo966O3wrluNIET2cpepu4pZAhmAe2JaBO0tHbqU
	 RS9/aZoh3VmmQKcriB5266Ro/i/HLGIHeSdf0h5XaKOoomv1ba9Rmp/BcwusJqzB9p/p/
	 ijwIewJljVGR0pjU7m+1jv6y0d1wOOBvnmBfET9b2oo3DrEwOem6g4TEsIcEBSsvDbRY3
	 YgRxf/xlP3c4Ntmw8MAbYrd2oAgM8//ObMu13HRKPHPnLDp/0KehPIk7aIh2o6x8j6D/4
	 I5q5i8xaxcJZsk8t3gJrYj0yTUXMSt2cMis69mEtgsV2XrlG0vWef7gzcqmOiuOynEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	b=bCAGb8PCkXqzm3oMFHAoeCwZErcVevjlH1mmLDiyLoskG31VB732rfooU6px5ln61l1j
	 rKFlixjb5vRy5+PCpPcUnUhRmSIk6V16aL9zQIFUwP+Ikm5W7820kIHNK95RQfEoCWwnB
	 aNrs30zkjDPf3k82xfg8ijtmMz5+LWlEc844/UgiLatnl6ZfJg+xSoPpW/YfIfiz5RkQ2
	 P2Z3i1QGeqJs4oMUmCUayDjlu7B9uXtN54zl5iPaW4zmErKCbJcduWiS2kWyXMie3T3DS
	 FxY9SPtgBL/V3Is5iZOCTt5qB38/hxuJ1+RgJ91/x8p/op13mardnjbLnZpaVsHjujQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CEE971F01815;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972769;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GxGNG4S8T4HngIwvqjC/W+U1TWGY++KEt51Ko77BNaStTHaKsqR/EE9h7mJK3abGb
	 pS16J4qSVL06MQ8aJWIbSmM7p+1BR4S625essye0BVfatFlhiv00xmUNMSeDsmgHVd
	 /cCF2YE7vjqpOgWWrjJDxCLP/MoxyWARNkQDrJl6LAFm5/6MG8GOHQwQpdk6/R6w8/
	 pX541RDwQYnKmu5qZORJihHl6NlGqOS4AYoNBw6EnK+ecb8EU1ao08euvJBjsm/9N7
	 XfgwOvBzC7l5yj7lpsBesZ8sqV/tk39lfZfI5fFQXNvNbu1QvfgH9XIihp0FbeR6Oa
	 v1z8kmIpVq69w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABC1B52675;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:27 -0500
Subject: [PATCH v7 41/65] mm/page_alloc: let MM callers select the local
 private zonelist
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
Message-Id: <20261211-private-numa-nodes-v7-41-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4392;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=cSOU5YbGNpFj6Oqdi72GQcnIfLgDRGS5DoJ0UB/Dh5M=;
 b=Pjt5NUFK0SkFuIXkwBAYbYOL0OIqJaHhmpvlfCSn0pPYewOtjqQoIcp35bSABHk+sKkcJ7rAo
 c/OfyfaabFsC+9ErSCFGAcf1q6FwhGb1DVGej/W8KXlsuUgsAIGB3Fr
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add ALLOC_ZONELIST_PRIVATE, which selects the local private zonelist
independently of __GFP_THISNODE. __GFP_THISNODE still governs OOM
behavior separately.

A private request names its node twice: the preferred node selects
that node's private zonelist, which holds only the node's own zones,
and the nodemask names only that node. Warn if a caller breaks this.
Since the zonelist is local-only, the slowpath dropping the nodemask
of a non-blocking __GFP_HIGH request changes no placement.

Allocations are otherwise still filtered by the task's cpuset.

Emergency reserves let PF_MEMALLOC reclaim make progress, OOM victims
exit and atomic allocations succeed. These consumers should never
allocate from a private zonelist, so deny private request reserves.

Enforce this via ALLOC_ZONELIST_PRIVATE implying __GFP_NOMEMALLOC.
A non-blocking private request therefore also gets neither
ALLOC_NON_BLOCK nor ALLOC_HIGHATOMIC.

A future user wanting atomic private allocations can justify dropping
this constraint. For now there are no users so this helps indicate
that someone is probably using N_MEMORY incorrectly.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 18 ++++++++++++++++--
 mm/page_alloc.h | 15 +++++++++++++++
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index dc9a7e8866b2..bc19caaa0852 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5164,7 +5164,7 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 		unsigned int *alloc_flags)
 {
 	ac->highest_zoneidx = gfp_zone(gfp_mask);
-	ac->zonelist = node_zonelist(preferred_nid, gfp_mask);
+	ac->zonelist = select_zonelist(preferred_nid, gfp_mask, *alloc_flags);
 	ac->nodemask = nodemask;
 	ac->migratetype = gfp_migratetype(gfp_mask);
 
@@ -5477,7 +5477,8 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	unsigned int zonelist_iter_cookie;
 
 	/* Other flags could be supported later if needed. */
-	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG)))
+	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG |
+				    ALLOC_ZONELIST_PRIVATE)))
 		return NULL;
 
 	if (!alloc_order_allowed(gfp, order, alloc_flags))
@@ -5494,6 +5495,18 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 		fastpath_alloc_flags |= ALLOC_WMARK_LOW;
 	}
 
+	/*
+	 * A private request allocates from the private zonelist of its
+	 * preferred node, and its nodemask names only that node. Emergency
+	 * reserves serve consumers that cannot reach private memory, so it
+	 * gets none.
+	 */
+	if (unlikely(alloc_flags & ALLOC_ZONELIST_PRIVATE)) {
+		VM_WARN_ON_ONCE(!nodemask || nodes_weight(*nodemask) != 1 ||
+				!node_isset(preferred_nid, *nodemask));
+		gfp |= __GFP_NOMEMALLOC;
+	}
+
 	gfp &= gfp_allowed_mask;
 	/*
 	 * Apply scoped allocation constraints. This is mainly about GFP_NOFS
@@ -5503,6 +5516,7 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	 * movable zones are not used during allocation.
 	 */
 	gfp = current_gfp_context(gfp);
+
 	alloc_gfp = gfp;
 	zonelist_iter_cookie = zonelist_iter_sample();
 	if (!prepare_alloc_pages(gfp, order, preferred_nid, nodemask, &ac,
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 917653ae14a3..c0a0e6abe4cd 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -56,6 +56,11 @@
  * alloc_tag_sub_check().
  */
 #define ALLOC_NO_CODETAG       0x1000
+#ifdef CONFIG_NUMA
+#define ALLOC_ZONELIST_PRIVATE 0x2000	/* use the local private zonelist */
+#else
+#define ALLOC_ZONELIST_PRIVATE 0x0
+#endif
 
 /* Flags that allow allocations below the min watermark. */
 #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)
@@ -100,6 +105,16 @@ struct alloc_context {
 	unsigned int reclaim_compact_order;
 };
 
+static inline struct zonelist *
+select_zonelist(int nid, gfp_t gfp, unsigned int alloc_flags)
+{
+#ifdef CONFIG_NUMA
+	if (alloc_flags & ALLOC_ZONELIST_PRIVATE)
+		return &NODE_DATA(nid)->node_zonelists[ZONELIST_PRIVATE];
+#endif
+	return node_zonelist(nid, gfp);
+}
+
 /*
  * This function returns the order of a free page in the buddy system. In
  * general, page_zone(page)->lock must be held by the caller to prevent the

-- 
2.56.1


