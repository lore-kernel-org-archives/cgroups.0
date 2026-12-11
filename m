Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972736;
	b=j2Pxt9L/nQaVnvwj7mdS3541Jzv27NJYwn81BTFlg0154yqnNKcBeMng6hRctTaTJMa3
	 r0MdFKasLiLJfnHXQbyRqsW7q2xbEBLwK/c/Ysi9+6sKZd2EOR/dBQNx5Qlq882kpX/yL
	 nmfvE9OktYK0EuvkunmPmLd39zjD8CFL6wGHZeUAlzhK1IGSDUcmaXOox4nX4clPEfvX2
	 Hz+lNPwX4ksKih4fMTI/nl928QpXkqUZuWp62g8Xv5lJWv/mfyhS8V1PRaPqgbGmIWHyY
	 7jWyDrkyl5//d8kGpsjczxp1+A7KoOaoabFV5fLmj3s7E+dq/vAayjy3h4jxmb2RQoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972736;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	b=Pnwz0EodBZ2uckzt4dVzQF13t/Zk6OktOjvIRRnW6RPa7Ce6k21I9Y80henTT6iNFhiD
	 tl0BzIIYqg/byIY3j3A6/DEr1KJzMQp1nbvy4uBXHAdVyL8NtZgIaHu/6F2fY+S84HOEd
	 YPHv+bmJgfUXeGQBrU1b/IV0alY18zoLEDPXySy0qZwABV/p/2dkSPrZ7wxW9g2CjrCV2
	 BzKbSx7BBwpBeBU1xibWjRcgrw7HNHtpmcr7JjcYw9kIQgr5przhxNPH+YQqbI5D9ZUHr
	 9RQ5aEsMHAaVrhFNHvVXBMDn07b/dgcIQk1ckoVgCfG4ikHL63HPdJkm34po4Y1aHwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nb/KMYdo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D9060A6F7F;
	Fri, 11 Dec 2026 07:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb/KMYdo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972735;
	b=vWD8m+qAfKGlIcX1y0374rN4p8Tns6L+plz9E5VAmsep9Jm9+MxY1r2dOZB/B6pIRuaq
	 yLuBTKfemC9ksXj2LY952qzC7urrnI8UbnF3kM5vM+4XsA3ISWWDHvB0tPv/vmzVJ9r1O
	 VDNqPfCw6FmebolxiyNAiEeWpDIDSwUvziWlYdZp3Mz5ONSu3IvwFbtF3pgoyPa4YYhsR
	 qqaj3FZ1t8rQXjogaGtzGJc6R1zmS4oskYGkuNSlm3ikExLc8CModZw5WCHoYb0Y8R1qx
	 bqcTTndHzAEhfwtlPvcpRPQ0lE5nIt+bY/o1cRXV6ZvGtThZHNIhm3+lPqgsXwAt7OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	b=LhcEfPHOQjnKam9SqLg34jv9jeMzyoRmVNcJ6rwYq2BMbT6aLofSyO8oOIGu0yYXtLEx
	 0ExCYnNI+YFLvLC06gY7+Ws8gD723AL6R/GWDiPsAz/ng4aT3KPWs9jzVIfsTNbs03w29
	 z7Zmgm30WviOx6ILqGjz/L389+BBUq7gCP0mnvIacQ72H1kSmeGV0x1CQeRiZKeJOLBQp
	 S66JiBc/zxHAXZcS4ZawAJMw+cLudEKHQOLi7dwgyZzUDFTs6iCsjFCzJ5pPtlVhbxxnE
	 l54ZJ3Alp/pITpcn5hg5JxGQW4EL6kALf1mfBQLmGE+DZk2eprf+4kAaN5EjVJiRZmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEF011F01D43;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972735;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nb/KMYdoLTgWF8bmqIXmeKeA+rZvg9d+Q62+j4ApQJw7oLv8PCGVVR0pivv/fGjyh
	 urIxvY+cTRT77MDOn92kXaFKdefkI1F6XgxVj7YDiSC/gzMrr9Yu1ostZ09pDx2kaN
	 LUUrAPo+5OjEp9FELSq/xz4FWvuq2ACgBqulFP0SCS+yrUM3Q+QcHllSBMNOvHpWQQ
	 /sYCdH7mgdgsfbtft2hExGMW14504h0n9RKXbeEFFfKgSaVnjS/Yk6rqv8/nmoH52q
	 oR8sHdHxM2rY6nekInxIO+9mWAet0I9EpoDWNnYG6g7ifwSoiOKX9off17G19LUkND
	 46CwDhzOXYMTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62B4052616;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:02 -0500
Subject: [PATCH v7 16/65] mm/oom_kill: compare OOM constraints against
 common memory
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
Message-Id: <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1433;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=wu1JPRuQI5pPqD00aNKlBsNxdKjkXC17EYdksi2nM7M=;
 b=eveiFSu01TZEIJXcz078WOzD6inROe95/PDqmEcD+i0tLAi1q4M2q6YCSXhQEzxAG+iPA2Uoo
 7C8wmvw5jMJAk1t1c0zj7stImjelKfK6IHH5YQ3kvYOzx163XQj1yx1
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Ordinary allocations reach only common-memory zonelists. Compare policy
and cpuset constraints against N_MEMORY_COMMON, so nodes outside it
neither make an otherwise global policy appear constrained nor inflate
the constrained capacity.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/oom_kill.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 3fb70495f082..f2d1ad228478 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -274,9 +274,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	 * get_page_from_freelist().
 	 */
 	if (oc->nodemask &&
-	    !nodes_subset(node_states[N_MEMORY], *oc->nodemask)) {
+	    !nodes_subset(node_states[N_MEMORY_COMMON], *oc->nodemask)) {
 		oc->totalpages = total_swap_pages;
-		for_each_node_mask(nid, *oc->nodemask)
+		for_each_node_mask_state(nid, *oc->nodemask, N_MEMORY_COMMON)
 			oc->totalpages += node_present_pages(nid);
 		return CONSTRAINT_MEMORY_POLICY;
 	}
@@ -289,7 +289,8 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 
 	if (cpuset_limited) {
 		oc->totalpages = total_swap_pages;
-		for_each_node_mask(nid, cpuset_current_mems_allowed)
+		for_each_node_mask_state(nid, cpuset_current_mems_allowed,
+					 N_MEMORY_COMMON)
 			oc->totalpages += node_present_pages(nid);
 		return CONSTRAINT_CPUSET;
 	}

-- 
2.56.1


