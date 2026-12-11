Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972766;
	b=JsXFh4e9HbjQBqOy6o90TVoheynk+QHQf+J0vb0mXe2fthbUQV7LW1dBn0eqcHJ/9dfj
	 2tg2eh+moPkOnw36SjgRj0xLeZFKLRjIQQmSghSV0y7Wwr2bS4aHX0GKmhYwkvbWdzysR
	 T0c8qNW9wSXtp0GY2l5CPKyT+k0zG0iwwVhLrDleixZ3zAot4H4uv6eyssWaZsolNmc98
	 u45OhOx3DcaGdjQ35Z55IiQ55qLtms5uov/6jmxxjGClGxZXjoYB+5CnIF+27KLymOfGg
	 U/qkJVzEBskdulQXa3ndqm5OCnpwhq9W6oPtS1/lV2lhaNPb8gwVW5EfHi0WSkDCJ7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972766;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2YBIDE1rHVSbtgmg32ERNgLtEQj+9vqayYE1m62mJ4Y=;
	b=NWSJ5rOoJTMUOzT92D6a9fimC7R8aZCvXbSIOxyHEaEXJSbif1yTVlThrZkXjblQmtXD
	 jXNRUxDnAgrnNGgcXrB02orDKFuTzfFtlRLtRyv50WC7ge8BHusHspe/V9werIvx7VNRe
	 B+IPOpwz45o6/O5dEStyIOkCLNiqWOg0kStxZZmfWs8nPLFhQBvNAOaNvO7zJyNgUAl61
	 XQOO+0ekthcWIemvna9juqMHtSnEBeikiCt7OK4IGyY+RKdgevQB5JRcuZCoUqIPsmNkP
	 WFIoFFM2kGv2cB2RM8jjd4XdZQw1L87rlxixBHUmt8XYameb0pL+KCOBvrrPFpMPiZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqOtIBN2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CD860712A0;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqOtIBN2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972766;
	b=F0ZTExVjHGZzbsO5/f68kIjnRMK+sD3qLsK0iCGjYwlxysBIgiSLRNyBUjCvntrwc6Pb
	 ZzBnPSAtx2zBKWn5xUxLRWZlaYQQzAfrW7HRsspEqIOQelaZpTEwRGbsjEyoSfyfXb4c/
	 GT0jMZMD5h6Q+BCKuIWg/NJuWQf+4Jd6jmQ07hO+rjMhQt+0Mtx6M1ma+5/K3VGbSM3ev
	 JmJkZMiDTatg0OvR8b7RCpfWk9DMChskncFT4F8Vh75WUs6jbzd38JgRL+R4JuN5ocBaW
	 PmcULyu/EB07k+zo1PZs0Xh4TtlSlvv6QHqYluAZLRApG7roLf1vF9/YeLi96vXz+tA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2YBIDE1rHVSbtgmg32ERNgLtEQj+9vqayYE1m62mJ4Y=;
	b=Eq4Z5/Y0OSKL9+Oo3tB+lilKdIisl1T3IObkMmoyCpzIWoNR9Iv2954LcZT7BKvpTaqJ
	 C9m3CbQFMKMhsQkGv7tHIeULKEq7Plaorh5LGa6KSnPh6QDHMo4jhp7KyRLfqAQhCBU8M
	 G1VySYpODKYTqsTB/DOb+/6zWHqlil/ns/8nUGMhoxFwADbqWScawcy2RQSS9U9PmXTwQ
	 0C545qbebQ8NovWDXuwH7yBIInHNBag8VS5hEmzpOzY/ucrfWrWCsoLxSDoMa+5m4rWkY
	 se8vBWNYOgYRKlJJsAKC6YZCfFot/VaMCrkCiJYmNUV+61OhDhR0yy9vSXADrjGIDlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17D061F00A25;
	Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972766;
	bh=2YBIDE1rHVSbtgmg32ERNgLtEQj+9vqayYE1m62mJ4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lqOtIBN2dnXWbS9fx+dnBG33z6UXWYZpBlGZysxUpzpxk9mwFe3ZThv4gw9FaVtQ/
	 Js+sob3et1sRv0ZALrv2ZeWXlCxjFn8yYn43OuDX0XYB33cnmmkthTlpbiN9PLSV0v
	 amMOI04V08oxghScK3bPHpLK4QZsdWF27Lmut//jFd1QWWHdtKjCnhn8Jj+RN/PCOK
	 m4LXuZdiEYCVHH5zKgtaqdCI9D8YUw/4GgzLZmOLpcX23g6q7LGHyHdkkWRBLvGxO+
	 llGk0GaiSamVlmFt/ZEcgaZ64ELzy/Eh+LyKgR/cdUrRJazcMX+GHlgEeueO2Xxv5M
	 hHcLDaDQoPjGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A98552684;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:31 -0500
Subject: [PATCH v7 45/65] mm/page_alloc: fall back when a bind policy's
 nodes become private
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
Message-Id: <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2717;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mEITiHLB+F83aE6zb2Ns2lz8BAAOkekiS7FLB5xAH8E=;
 b=KacfUxTS/3+Gb45taM6UEeD+Y5TDH9gdd3Y56qec8pgss2Qho73LD8ltEX7NtQDueq4L23Fjm
 dl+R7N7UJRNAYJRWqydGklGHMgotHl0CBntQrcXN8Y+OHaSTWq/Y3De
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Memory hotplug can make a node private after a bind policy naming it
was created. A static bind policy, a shared memory policy, or any bind
policy without cpusets is not rebound when the node's memory is
removed, so it still names the node when the node returns as private
memory.

The common zonelists hold no private node, so a policy naming only such
nodes leaves the allocation no zone to use. The nodemask still
intersects the cpuset, so the ordinary cpuset retry check keeps it.

Result: The fault is retried infinitely without a usable zone.

Let alloc_constraints_unreachable() treat a nodemask that names a private
node like a private request: once no node in the zonelist is in the
nodemask and allowed by the cpuset, drop the nodemask and allocate from
common memory.

(side note: this is a sashiko bug fix, if we decide that this
 kind of common<->private transition should WARN instead, then
 some of these corner conditions can be removed).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 7d8ece0132ed..41d89028826d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4746,17 +4746,20 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
 
 /*
  * Whether the slowpath must drop its placement constraints to make progress.
- * A private request is unreachable once no node in its zonelist is in its
- * nodemask and allowed by the cpuset.
+ * For a private zonelist or a nodemask that includes a private node, check
+ * for a zone that the nodemask and cpuset both allow.
  */
 static bool alloc_constraints_unreachable(gfp_t gfp,
 					  const struct alloc_context *ac)
 {
-	bool private_zlist;
+	bool private_zlist, private_node;
 	struct zoneref *z;
 	struct zone *zone;
 
 	private_zlist = ac->alloc_flags & ALLOC_ZONELIST_PRIVATE;
+	private_node = ac->nodemask &&
+		       nodes_intersects(*ac->nodemask,
+					node_states[N_MEMORY_PRIVATE]);
 
 	/*
 	 * It's possible that cpuset's mems_allowed and the nodemask from
@@ -4769,12 +4772,12 @@ static bool alloc_constraints_unreachable(gfp_t gfp,
 	 * when it does not intersect with the cpuset restrictions) or the
 	 * caller can deal with a violated nodemask.
 	 */
-	if (!private_zlist)
+	if (!private_zlist && !private_node)
 		return cpusets_enabled() && ac->nodemask &&
 		       !cpuset_nodemask_valid_mems_allowed(ac->nodemask);
 
 	/* A strict local private request keeps its allocation domain. */
-	if (gfp & __GFP_THISNODE)
+	if (private_zlist && (gfp & __GFP_THISNODE))
 		return false;
 
 	/*

-- 
2.56.1


