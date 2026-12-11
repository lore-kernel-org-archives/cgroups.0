Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972771;
	b=kpAchY8NT/fHD0qPmTZbypCOKd7ixaf8J3gvQknRE763KbDYaibGKPVeA/HqA5YbIb49
	 A/DWwKf3OSiB8Ufhz38+NKLI4RiG8mVqBXkD2t1Vmzxcr4/fbXJQF8IAG/DZumzkYC+pu
	 a/o0hjKwXLSgGJhhbI9Nr48k6ULqF3vvRvZErpk/L4RUMFWU4tN81FfbBazYIRnpj8yf4
	 EiB+mCJDjrRUaga+PGNmHKFXkCxAmAiuf0oSISniu99zguXcxkY1A5q+IYmgpHsbGnRi4
	 uZW5lnwX0eP4TNoTYAQhaB+WedqsR8f3L80mGatMM1CeAX/1ufiIx/DRZD7sAMhGhUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	b=0xqpX4ycC1Yz7JVP7xCNMpYJulGOWm/YhrQe/w0IoXD9YkSr6FYWvlZmstQZ7zGYJOfx
	 60ARGLd4gmixX1qm1evzWXdIpTmIBZfoFWjXYiJTuwtDEUZB94Hy3B9DVxIBfnWjEsXuS
	 zW4e3h9yYftwuy8oWO4sWLS25jTqofE4qh/baTaYwHDTX1eXNVUW1F94YD2YcuKBpeTWB
	 iiXWwm+p1ETfURSimgKKKJx1CZ4B4WR0ScSIwyhqY20oYCrvObaTspHAL+lRQE3qaA6kI
	 9MbiUEouwXvAVa410GrAeyNqdPp+AdtggeS6aKqm1Yin7LzlND8ZUt2Urb2e8Wa4vhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMujkmim;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE6F606A338;
	Fri, 11 Dec 2026 07:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMujkmim
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972771;
	b=T3QJAD8UfwtLkddClTMvrg8INTA3jwp/nkfrzxyOHWmR6O0XjefCUPlQaO0B5S6BFZ+e
	 7pNWNPSq1y/0YJuMhy37qZL/tL++bQ1L9jK3hXDM6jnE0D+YfZPn1Ne7VDNCvMmRr2GPd
	 bf4wAFEjdWsl0uXBYRA2edhw9vBBM1TJbZOTEwkE6+vcTdfsPSZOr0MPUvCvR6pF4MnKU
	 2k+KmG2SVSdzsAlkCP329BOmr+uxkYY+UDc+ROuU4peubiI/Oa5oTUevuXQQuIWx3VSIQ
	 FDStZGssjF2+CV64HMC11/rLDA5GYmzcxjV5B5kyTPnuohqJAW4sg6/Y23Kgy2loIHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	b=T/yyOubPb5ZKXI8Ag1+S1CBcRLDPuyfUzIH27qdJ8+onYOnuCARKO+3vditGEyCHzyzi
	 XRHwdDiajbBLEuD+9Tiae3BNvwSPuPx8yNxLwGTjpe4kXvRdEIZaBkiEHzUPXLvAr05So
	 9CDOsIQ6lblumHaibOBODt8D8Z62i5Frij5zy4DEYeBnAky+0JD/IRb22b6aBz3rAyt15
	 2a88BS6FUQj5v2U3nEklR2oc8LzYmpBoZpbbTVpKvvPEC7gDpijYPY8DtwGcX2eihQpGw
	 QHJREfN2qCZUoVUnAdQpZjCzJv9mHGUNgjEgfzatCv/RAnZWv3cHn8ybAY765LG7+Yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D6891F00A2D;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972771;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GMujkmimZRBLTTyNMB20iMJoPv1Z5Gs2UomcktvAAm5nlMMsS/SVukktL2bQX/Zx0
	 rrmytqxIey2Lp+VA70BFrwt0KVLodrFh3VUhJFQvJTRDUvPaXWN01rihHuQWXh7LVJ
	 XPfhBeynYT/6hkHbAlEpHm1Xtr9ZRumwTwQv02KDZsPP+VahnPPpCroHYYVYbQviCY
	 ntI9thKaYpVFw3dQ0/96zHOkOEFJLVp76jPQlyk4bPRnxCIf2+7Cj13qBx/aT+hVsT
	 P64tnWWq4TJPqcatDnNOtm1ueLIuUYwcoPjPShStKgfkmjUMzTPAoKXhuCzkr/er4B
	 d9h3pOCvc+kdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 795EB52672;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:26 -0500
Subject: [PATCH v7 40/65] mm/page_alloc: add a private-node zonelist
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
Message-Id: <20261211-private-numa-nodes-v7-40-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4407;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=HZ6JnYPpuFak/aEyzJ7V5OzgbYmC2eY8zgufRfTy+ek=;
 b=tMdZR77v1lRxZnvmbOPkwDMVIdcy6KsvwvsQj0d10ezH1Jfn1AVX5NTBQ2/n44eslc+EyKPsY
 yDvSREdFfUJATke0o/4ua08C6Agn0J4kMi3QYI4wNILMeXcIaY7QpHF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

A private node carries N_MEMORY without N_MEMORY_COMMON, so the FALLBACK
and NOFALLBACK zonelists already exclude it. That leaves no zonelist
that can reach it.

Add ZONELIST_PRIVATE, which holds a node's local zones only if the node
is private. Common nodes have an empty private zonelist.

Building it does not raise policy_zone: that describes the zones
ordinary memory policies can use, and they cannot use private zones.

Like the existing zonelists, it is sized for every zone of every node.
That adds a zoneref (16 bytes on 64-bit) per possible zone, MAX_NUMNODES
* MAX_NR_ZONES, to each pgdat. A smaller local-only zonelist type can be
a follow-up if this matters.

The list is local-only so explicit private allocations can target
that pool without falling back to common memory on exhaustion.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mmzone.h |  5 +++--
 mm/mm_init.c           | 13 ++++++++++---
 mm/page_alloc.c        | 18 +++++++++++++++---
 3 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 2246fcb63f03..3b89227cb821 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1462,10 +1462,11 @@ enum {
 	ZONELIST_FALLBACK,	/* zonelist with fallback */
 #ifdef CONFIG_NUMA
 	/*
-	 * The NUMA zonelists are doubled because we need zonelists that
-	 * restrict the allocations to a single node for __GFP_THISNODE.
+	 * NUMA nodes also have local-only zonelists that restrict allocations
+	 * to a single node, for __GFP_THISNODE and for private-node access.
 	 */
 	ZONELIST_NOFALLBACK,	/* zonelist without fallback (__GFP_THISNODE) */
+	ZONELIST_PRIVATE,	/* local private-node access, no fallback */
 #endif
 	MAX_ZONELISTS
 };
diff --git a/mm/mm_init.c b/mm/mm_init.c
index c253d1675f65..27e8251de95d 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -72,6 +72,15 @@ EXPORT_SYMBOL(__zero_page);
 #ifdef CONFIG_DEBUG_MEMORY_INIT
 int __meminitdata mminit_loglevel;
 
+static const char * const zonelist_names[] __initconst = {
+	[ZONELIST_FALLBACK] = "general",
+#ifdef CONFIG_NUMA
+	[ZONELIST_NOFALLBACK] = "thisnode",
+	[ZONELIST_PRIVATE] = "private",
+#endif
+};
+static_assert(ARRAY_SIZE(zonelist_names) == MAX_ZONELISTS);
+
 /* The zonelists are simply reported, validation is manual. */
 void __init mminit_verify_zonelist(void)
 {
@@ -99,8 +108,7 @@ void __init mminit_verify_zonelist(void)
 
 			/* Print information about the zonelist */
 			printk(KERN_DEBUG "mminit::zonelist %s %d:%s = ",
-				listid > 0 ? "thisnode" : "general", nid,
-				zone->name);
+				zonelist_names[listid], nid, zone->name);
 
 			/* Iterate the zonelist */
 			for_each_zone_zonelist(zone, z, zonelist, zoneid)
@@ -2645,7 +2653,6 @@ void __init mm_core_init(void)
 	init_zero_page_pfn();
 
 	/* Initializations relying on SMP setup */
-	BUILD_BUG_ON(MAX_ZONELISTS > 2);
 	build_all_zonelists(NULL);
 	page_alloc_init_cpuhp();
 	alloc_tag_sec_init();
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c6dea4756ac6..dc9a7e8866b2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5847,10 +5847,8 @@ static int build_zonerefs_node(pg_data_t *pgdat, struct zoneref *zonerefs)
 	do {
 		zone_type--;
 		zone = pgdat->node_zones + zone_type;
-		if (populated_zone(zone)) {
+		if (populated_zone(zone))
 			zoneref_set_zone(zone, &zonerefs[nr_zones++]);
-			check_highest_zone(zone_type);
-		}
 	} while (zone_type);
 
 	return nr_zones;
@@ -6002,6 +6000,16 @@ static void build_node_zonelist(pg_data_t *pgdat, const nodemask_t *candidates,
 	pr_cont("\n");
 }
 
+static void update_policy_zone(pg_data_t *pgdat)
+{
+	enum zone_type type;
+
+	for (type = 0; type < MAX_NR_ZONES; type++) {
+		if (populated_zone(&pgdat->node_zones[type]))
+			check_highest_zone(type);
+	}
+}
+
 static void build_zonelists(pg_data_t *pgdat)
 {
 	int nid = pgdat->node_id;
@@ -6010,6 +6018,10 @@ static void build_zonelists(pg_data_t *pgdat)
 			    ZONELIST_FALLBACK);
 	build_local_zonelist(pgdat, ZONELIST_NOFALLBACK,
 			     node_state(nid, N_MEMORY_COMMON));
+	build_local_zonelist(pgdat, ZONELIST_PRIVATE,
+			     node_state(nid, N_MEMORY_PRIVATE));
+	if (node_state(nid, N_MEMORY_COMMON))
+		update_policy_zone(pgdat);
 }
 
 #ifdef CONFIG_HAVE_MEMORYLESS_NODES

-- 
2.56.1


