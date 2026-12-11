Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972769;
	b=PTeyeo6tQxrwX3gHgc8kBMwmwr71yrwT0asZ7ih5zFPKfCa/kQe1TgOIvR/OBJfz4Igb
	 Og2JRCE37aeaz63v8l44nHjawLUJykKGP7E3AqY16Q/hCCpD3K4cmtsusQ0lAh/H4AolI
	 IGdxl5qeSL4kunYS7RmDo3uI8TnQn7qKKBElKIxVo+5DKELKQjp6zUpdWteSM6qobbwq8
	 b9VrFE5T1djlkPANkRYqg6JWOIa4W1mkk1GF9DdKAPLNsrhSZ1oXw8UvcRY8OJMabncy5
	 JjS4d0DY8aWLmLFG6swt8TIaBQ+ObWkKULde05jhvYz5RpT6YLska/rJQ47fS2AKu/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RGDKEps89lqVsj/EVtbwoEcZBW8tdR2+aV3rRutAvUA=;
	b=C3tkmAYQdalsbfCvzGOlFijiL+lHqK3qNjy2pgk5T6PkPH8SCD3MaL+rDlq8ai2vqu3r
	 V6QYe8kdQuZ6mmlW4iktzojBmQEuF20nvvHQoQssFfgw5oZMTXrxbmA/w7XV1eKzyvedl
	 utQGPyLl67dgUWwz8BtiryDPABmF6F/RUbB4h2AwJ+kg/LduvSj0vi4etoFf69sydmqwc
	 I2Q3Dp5LYIEBaz7gM9VbA6Dzk5S8V1YPFX/AGK+atS+sCPuBJi5mT8cKMUgD0N0Xcuiat
	 oHncLq3bd/DdaKhZG3YhVWWA7soQHDOEK+371BfK5POS3AdJ0ikJiXNnY+oBcoYk7Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpiX6HIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0A46071DF5;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpiX6HIK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972769;
	b=p8Y9NGwDee8pPrPnMr/yh7ko+tIlMSy9nUHxgBTQJaAddpDBhILjwY5AVXZqMzX+r6ID
	 HiRkpgnZ9YK9D4FQVGWHF1fR5N+DF1ZhGQjyPWabTjJH9OSShf5QvhJKzWJMnco5dC7D3
	 QN5OfhxXjADjfA725LDG9bzVbwG6IhcR/XnVS5midCr0JQuDXR0a9TMEgAn86R8P96gxb
	 u5CLzOChgFxkbYgcOx7EVHePA7E4V2tk11leKDfJnPQ8iEMD83rQYqX8NMWVJafYpMR51
	 3nWQJzWJS9AHiSkIPJBIjSEp8r5LgJzkp+6TH+M2p8m77Rg0jESr8i0YVt1YfEyUDoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RGDKEps89lqVsj/EVtbwoEcZBW8tdR2+aV3rRutAvUA=;
	b=NSzS35lvX4PpKVZi8kZN7N8P5zN29DbzZ/3ACh5xFJh1kzTlj0z/ZP1CfzudjsYDOAeK
	 IDwBypkpre4+jFofaEyGyvZKgXWlkhRBANX4ucWTkdTt7sG8diNcOTFC2SD9HwiQ0QpMJ
	 +dO1hSkFHOiZ/SU6li305afkwFsowFCC8tM/ZGsIC6MGFh8YrSaJbUl16w6WNWg3gfEV7
	 4zQdOeECWXElS06JpWpFK3Zb618kFvDZ8dAY4H3nmGVi3ninN8LdJlPyMy94eMpDtaFMr
	 X2V3V9sn4w3j4SKWVFxvPkgO+FietmoZ4LZlJSGq3b4uH5XuqrMfQkI9AAYEWlpRrgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC5371F00ADC;
	Fri, 11 Dec 2026 07:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972769;
	bh=RGDKEps89lqVsj/EVtbwoEcZBW8tdR2+aV3rRutAvUA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VpiX6HIK9oTjmRG+tfHtnx0P+m9kDw0Fab3pnmAucQGDGHdmEoGdn5FNGWW8spWlo
	 mdjURALvqfrvwsjxC903REZN7w0jvidCKIanRYbaSLw8XMmEp6ZcbKTTVTjZJwoL/b
	 FWx9t3xwZ5JUikt6avU+9pIuGJBMPKso6Niy6T/+ILJerCh9QoC9yp/2DmeuuF2T63
	 6IGC85N3O9rWBWjjK0HYObDiwFI4lpZ/V6hiJ7m4V/0ZeGwJvskr4S2MvqwM6xDyaN
	 XVVaTRKLl0cfgn/BdSzjcNfsmOCkGniQ2BrXKifA1DH3nXcR/NRbI7zbyf1A6l3E7L
	 bByAbDOsleGDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF00852679;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:28 -0500
Subject: [PATCH v7 42/65] mm/page_alloc: relax a private request whose node
 becomes ineligible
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
Message-Id: <20261211-private-numa-nodes-v7-42-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=6823;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=SzOmIOHPk9xTopbQAUiM+PknkBXwPDmzcM4M8YBggqY=;
 b=JQVEolZNY8oF3JvfzdZUA0+elplW81FYdCDq7l9NWeMGKkKZ7hDxelMXCHGDzqCImRcMStM/i
 rzvYhM/i3LTCa1m9c3RS2QzBNP9hK/ZoRg8d/QWV9bUaQ5ZcO77A8l3
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

A private request allocates only from its node's private zonelist.

When a cpuset revokes the node or hotplug removes it, dropping the
nodemask alone leaves the request on an unusable zonelist.

Split the slowpath's cpuset retry check into a condition check and
the actual relaxation.

alloc_constraints_unreachable() keeps the existing cpuset intersection
test for an ordinary nodemask.

check_retry_cpuset_zonelist() then checks the cpuset and zonelist
cookies from the start of the slowpath attempt, and retries with the
constraints unchanged if either changed.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 73 +++++++++++++++++++++++++++++++++++++++++++++------------
 mm/page_alloc.h |  7 +++---
 2 files changed, 62 insertions(+), 18 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index bc19caaa0852..49fef3a6acfe 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4740,9 +4740,20 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
 	return ret;
 }
 
-static inline bool
-check_retry_cpuset(int cpuset_mems_cookie, struct alloc_context *ac)
+/*
+ * Whether the slowpath must drop its placement constraints to make progress.
+ * A private request is unreachable once no node in its zonelist is in its
+ * nodemask and allowed by the cpuset.
+ */
+static bool alloc_constraints_unreachable(gfp_t gfp,
+					  const struct alloc_context *ac)
 {
+	bool private_zlist;
+	struct zoneref *z;
+	struct zone *zone;
+
+	private_zlist = ac->alloc_flags & ALLOC_ZONELIST_PRIVATE;
+
 	/*
 	 * It's possible that cpuset's mems_allowed and the nodemask from
 	 * mempolicy don't intersect. This should be normally dealt with by
@@ -4754,23 +4765,54 @@ check_retry_cpuset(int cpuset_mems_cookie, struct alloc_context *ac)
 	 * when it does not intersect with the cpuset restrictions) or the
 	 * caller can deal with a violated nodemask.
 	 */
-	if (cpusets_enabled() && ac->nodemask &&
-			!cpuset_nodemask_valid_mems_allowed(ac->nodemask)) {
-		ac->nodemask = NULL;
-		return true;
+	if (!private_zlist)
+		return cpusets_enabled() && ac->nodemask &&
+		       !cpuset_nodemask_valid_mems_allowed(ac->nodemask);
+
+	/* A strict local private request keeps its allocation domain. */
+	if (gfp & __GFP_THISNODE)
+		return false;
+
+	/*
+	 * Any zone type counts: neither a GFP zone restriction nor an
+	 * exhausted node makes a reachable node ineligible.
+	 */
+	for_each_zone_zonelist_nodemask(zone, z, ac->zonelist, MAX_NR_ZONES - 1,
+					ac->nodemask) {
+		if (!cpusets_enabled() ||
+		    node_isset(zone_to_nid(zone), cpuset_current_mems_allowed))
+			return false;
 	}
+	return true;
+}
+
+static bool check_retry_cpuset_zonelist(gfp_t gfp, struct alloc_context *ac,
+					unsigned int cpuset_mems_cookie,
+					unsigned int zonelist_iter_cookie)
+{
+	bool unreachable = alloc_constraints_unreachable(gfp, ac);
 
 	/*
 	 * When updating a task's mems_allowed or mempolicy nodemask, it is
 	 * possible to race with parallel threads in such a way that our
 	 * allocation can fail while the mask is being updated. If we are about
 	 * to fail, check if the cpuset changed during allocation and if so,
-	 * retry.
+	 * retry. A zonelist rebuild is handled the same way. Use the cookies
+	 * from the start of the attempt, so that a change racing with the
+	 * reachability check above also retries with the constraints intact.
 	 */
-	if (read_mems_allowed_retry(cpuset_mems_cookie))
+	if (read_mems_allowed_retry(cpuset_mems_cookie) ||
+	    check_retry_zonelist(zonelist_iter_cookie))
 		return true;
+	if (!unreachable)
+		return false;
 
-	return false;
+	ac->nodemask = NULL;
+	if (ac->alloc_flags & ALLOC_ZONELIST_PRIVATE) {
+		ac->alloc_flags &= ~ALLOC_ZONELIST_PRIVATE;
+		ac->zonelist = node_zonelist(ac->preferred_nid, gfp);
+	}
+	return true;
 }
 
 static void check_alloc_stall_warn(gfp_t gfp_mask, const nodemask_t *nodemask,
@@ -5051,8 +5093,8 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 	 * infinite retries. No "goto retry;" can be placed above this check
 	 * unless it can execute just once.
 	 */
-	if (check_retry_cpuset(cpuset_mems_cookie, ac) ||
-	    check_retry_zonelist(zonelist_iter_cookie))
+	if (check_retry_cpuset_zonelist(gfp_mask, ac, cpuset_mems_cookie,
+					zonelist_iter_cookie))
 		goto restart;
 
 	if (should_reclaim_retry(gfp_mask, order, ac, alloc_flags,
@@ -5086,8 +5128,8 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 	 * Deal with possible cpuset update races or zonelist updates to avoid
 	 * a unnecessary OOM kill.
 	 */
-	if (check_retry_cpuset(cpuset_mems_cookie, ac) ||
-	    check_retry_zonelist(zonelist_iter_cookie))
+	if (check_retry_cpuset_zonelist(gfp_mask, ac, cpuset_mems_cookie,
+					zonelist_iter_cookie))
 		goto restart;
 
 	/* Reclaim has failed us, start killing things */
@@ -5112,8 +5154,8 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 	 * Deal with possible cpuset update races or zonelist updates to avoid
 	 * a unnecessary OOM kill.
 	 */
-	if (check_retry_cpuset(cpuset_mems_cookie, ac) ||
-	    check_retry_zonelist(zonelist_iter_cookie))
+	if (check_retry_cpuset_zonelist(gfp_mask, ac, cpuset_mems_cookie,
+					zonelist_iter_cookie))
 		goto restart;
 
 	/*
@@ -5164,6 +5206,7 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 		unsigned int *alloc_flags)
 {
 	ac->highest_zoneidx = gfp_zone(gfp_mask);
+	ac->preferred_nid = preferred_nid;
 	ac->zonelist = select_zonelist(preferred_nid, gfp_mask, *alloc_flags);
 	ac->nodemask = nodemask;
 	ac->migratetype = gfp_migratetype(gfp_mask);
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index c0a0e6abe4cd..3dd73ce641b5 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -73,11 +73,11 @@
  * between functions involved in allocations, including the alloc_pages*
  * family of functions.
  *
- * nodemask, migratetype and highest_zoneidx are initialized only once in
+ * migratetype, preferred_nid and highest_zoneidx are initialized only once in
  * __alloc_pages() and then never change.
  *
- * zonelist, preferred_zone and highest_zoneidx are set first in
- * __alloc_pages() for the fast path, and might be later changed
+ * zonelist, nodemask, preferred_zone, highest_zoneidx and alloc_flags are set
+ * first in __alloc_pages() for the fast path, and might be later changed
  * in __alloc_pages_slowpath(). All other functions pass the whole structure
  * by a const pointer.
  */
@@ -85,6 +85,7 @@ struct alloc_context {
 	struct zonelist *zonelist;
 	const nodemask_t *nodemask;
 	struct zoneref *preferred_zoneref;
+	int preferred_nid;
 	int migratetype;
 
 	/*

-- 
2.56.1


