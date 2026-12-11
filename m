Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972783;
	b=qJhsR1elgztYGxDjX7fVkcYpCehVidlJAj1StiRU3QAK3Q1jRBD2SNw4/kDorNaRf44+
	 WpYQSZk5INyXvpc6EPa4enPbjJY178g9XEbGUkV7GThTNfXj/Y1S5PHXrsJ5PprY6zuxP
	 3a8Z14yoNXZvGJ+N1K7MtgftsEvnO7HvjV+mtqwmpiHVGh3FYnBSrTH5rq2ZUbhzG49q/
	 ycddvswQEgLw58eAISNOIvx50tRi/V6naspQ1PjwtXPycss8KNxUQKTNiZnW9h1R+2Jjl
	 yZIX3Nl/MJB2oLNPZol0/ex3TDhJlDSy/cQpxb0Ks3wq6pwhLqb7N35wh3Lz46cYD0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	b=jms+N0C9+wQ6VfJFY2J2q75X/+4GePs7E1KS0QsoRZISlY8w2N+eLjF0y1v53Q0ueYMn
	 +Gb99ipx/XnxcvezdsOIvlv1HzFgZ9rgUq6y2NbxWMgqFfSZrEy1W7RGiPyaUgZC8M1dv
	 rtaF436Nlax/h8t+42p6kGqdh1LgW/gkpcIA76inHj6iowY1UdwazmLI7yYP4oCjd6JHh
	 XS7B4kYEgtAAbocML7I013N1JOEHBvYGIumXVQMG+cNs0vdCi2fT0tRQv2SvrHVjLcmlC
	 jPBkE/64F0U+kmglXeMpk7E0yMIb/ehbnTj6Al2K+rHDUjxYIegGqLsdYGdeJMHMI7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acB7eOX9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD46606A6AC;
	Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acB7eOX9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972783;
	b=A0/HaZuhm6kl1djp3KmwshnKiLP93ct9dxMjtCB4O4FWH6oIFbWAxqcuBDDDARd7VnXi
	 IDigLZNpd0Ep5tIFxBEma+YxFmbUH5RVkd1X/ovDCnNpqVltFchANqanN2uYMVjVJ5mBO
	 r3Jw4v+Q9D3YEqCsCMGjfmx5ZDRtVmWDIr9g1fcGppPR2sPnO08wQ+E6HEqXi0+/gQGSE
	 5U1IRf014txEJ1E4ZWsF+IqzKI0I329nffIKxJJtxts5t73KleG6ogY+XsbB6ID2MiA0N
	 wKUeSc4H3sC5g3J2whjrfk2Lh8eEiiiaoo8BMh1M6m9eWMAwGYC1V1UPHbMBs5W0P6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	b=Yu6nRet2rgjKnsfu4aXkYoTwDvMiw9+FF/91wu2z0cpYuaDqi+AHbaKCHSiAe0051xhh
	 XQpbLKe0E829ZCxnEyn0cvRLkSVvw5ajvRmQLaA62Z1bLObDajrbJsLs8+Pg7DE0OBFgd
	 h6OZ5ihcLBIDdyq8ev5XLehbXbNPd2HFTB5oQSwM3wkT2aP/UaTMFnvJ8FHfuu3T0AnRQ
	 MQcqP4lGh3Gze6RqBL95oD726Uyu++UH4GRwtNzSray7cMd9z4YSiQSqOXhLCyGyGRcwk
	 3YK6oTYIdjdEldKGhUg2FMJQq/PSt/KVNyArZAOOmQc2jS5Aj0WrnGfiguVG71GcsZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C5A11F00A10;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972782;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=acB7eOX9a3/pN+Te1rHIDEYrOmYLJIET/PMcyeP8CvqMS0sO3MKyT2GamYo73s02K
	 JwTIep9TtAobqHgQ3NmObZff0gap1kdNwhwf0eqgZA+c2xMNAvWqtyPIpi5gcvgTcv
	 HNSTEVMEuD6DjIg0gaFHARK7+DwxHX5xzmuQPjpWgwGQEruX8DdyuPuJcvt0cWiqrk
	 Uk8jitC5BPFyAbIFGFeVigcb8zPCn5/2C/QxcjkdmMurG9pH21OZwR8NWTgMUAkDpz
	 XrMtFkCnbyObgx6rbg6819dkWczq6Odxlg1qHmgvZwDDOYWUlZrOEhHjopxwqAlSlg
	 ILIfkqDRAUb7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE8E85269B;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:37 -0500
Subject: [PATCH v7 51/65] mm/vmscan: run kswapd on N_MEMORY_RECLAIM nodes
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
Message-Id: <20261211-private-numa-nodes-v7-51-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1500;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=RqDhLPjf8fiHehmv/b5Y6oR/MuP0NE871nNlCHyi4Kk=;
 b=w4nL82RFJk8EbphesU/kzbL837VNYa4ND2yzk4TV+dYKUC44r7KODNVyh0evgBeY0RphIs0QX
 vRfCQsyDqeyCo+ovwWtwMyejOZr4UkATT9JiS9QlHs5lAKxROjZoKx+
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

kswapd serves only common memory. A private node that opts into reclaim
should get one too, so start kswapd on N_MEMORY_RECLAIM nodes, at boot
and when memory is onlined.

A private node's zones carry no watermarks yet, so its kswapd finds the
node balanced and sleeps.

Which zones direct reclaim visits is unchanged: an allocation reclaims
the zones on its zonelist, and a private node's zones are only on its
private zonelist.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory_hotplug.c | 2 +-
 mm/vmscan.c         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b21b8aa9a3ec..3bed04b5f1de 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1235,7 +1235,7 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	/* reinitialise watermarks and update pcp limits */
 	init_per_zone_wmark_min();
 
-	if (node_state(nid, N_MEMORY_COMMON))
+	if (node_state(nid, N_MEMORY_RECLAIM))
 		kswapd_run(nid);
 	if (node_state(nid, N_MEMORY_COMPACTION))
 		kcompactd_run(nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 86c9589fa08f..857d6a66a5d1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8282,7 +8282,7 @@ static int __init kswapd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY_COMMON)
+	for_each_node_state(nid, N_MEMORY_RECLAIM)
  		kswapd_run(nid);
 	register_sysctl_init("vm", vmscan_sysctl_table);
 	return 0;

-- 
2.56.1


