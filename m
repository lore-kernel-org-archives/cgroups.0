Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972783;
	b=FrSS/zZ32vSKFxariX5vfhrlBsCOntNKlrbpQ9juD8oWV2exxEx/KQ5qgq6SdGK5IqjX
	 NMWTpEfjY/tq+EH7D+/vSSnKQKOEI4KOziD+f5ngEmXWubUrc+EevU94u5B2Sif8y8hhC
	 V1XkVAb/3DA0kV3y7ngsCzd8inpbzCsWFIHLc7Y78xgugka7k49BZIK6vdo32L7t4lz98
	 7d4ig7pebZoQmIS0LzSksiEGS8O+46ZZkNkBw4mRozUiuepMXCugDTS5iQeD+MjWjOYlN
	 jp8gSl1FBgME07np65jb63v+vyI+g0oHksLXiyiBVpew6ozvdT4lMb8FbyghLdx+b/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	b=lt4vq5JigrpRUvdHDQymEFvNFutZXLBjfkN6DYaAOmNV+Zt988IOI9l4LVbYSH16J/au
	 /9Qozp9BaJ62Zyqke+kE+RJEcNSvWcUFQ0CNreJW71jIzVl/E0xPMWxwIONfgwSLZlQ18
	 g6NlgRT3lB4ifk24mSldpKmE7qWVDggthcHAcohcAl4wiScDAGEbgm215v5kf24ifUEDt
	 euqctckKUXBa/y5GP7+3iJ+3BU4eWbwAfd3uHAX9zUFD3jyqw1qyemnNrLlQ1z5Nd09fD
	 q76XKcNf2rsLnQ6i9Bu0wNwnVM+K4MGL3hnfgzCK+PNftRFZDHnU8D9r/5I2mBlEsTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUA8EbF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E7E60A382E;
	Fri, 11 Dec 2026 07:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUA8EbF8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972782;
	b=FyHmQt+G5oDIzi3KhFW91Q2grnl0BeZLZwFIRzKu536sK8C1y2XASFI9YihrZdSNDDkk
	 L6aXb/1rihYID9pXL0WpXCvA4bRN8pzXzfYh3pw6O6aIsFtjtMFOinLw31xr40e69a+EY
	 zt98lkuF7ZK07a75Haz0MDaONkQqdE0/n0fIi/MsDjgBBpEivUSugsscSeTcVBXffJJzk
	 vAHuEYrO8TjFMAHv2J3sJ6Ya6t5etpetpZi0zpdHb/2lFVFfDUm91n+OBJR/hJyXcxLnN
	 D27I9pgrIMeYn31K/roifTOmJthkElzkIVgjpiEBOUqZSISOwtTpeGHnAVSHjQPxaBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	b=ohtxDOHvoLiGTZeIyUq9UIaZnjkwEt2CT3BhAwPbGv/V24Nax6E97od31hUuZVwm2eSI
	 YlcwH89YZNaEYfLOBmICWCTI8WwLghlZx9hLZ7aNaRktnJiTE8F9FdlHDa2lZl3RGDFcT
	 bp5fJdgD9flCMg4lfAtsO3fwD4Z2KQs1LGB2MV2S9UsO5chSOeYRPfncKz39KRVlOUNPk
	 yzXtREDNJXmJwiYl92mHR9Myr398v3fiQ66CjUMI28eW2znXh8dsh9Bv9LW/5dg7RBluC
	 tkH9dmwUIiwd8MShcFjpILVV0OwT2+DtLwkh1i09d2aKlygX+AqDNbMPiube3JlCZMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6B991F00AD5;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972782;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dUA8EbF8QGIB6YUupgFJKC3fOGwXed+aFVcDwdZKoUohfrTsb5ppf0sqRQvffNd/r
	 xsQa/+Agl90W8vEbU5l7Oey778O+TV/xZ8mSDaRoO8QPLIKQyzURhQ+5y4FSD+C+dr
	 7XS/Q1NPVVSGGsoIdQOnlWa20huEcKFxxIKzu1wtJBrehQ4K08Y71rb/Upuk+KUYPW
	 5VDNQLbx22VRC4Uc7sV2YnACtPb9BmAv0iL66Ks6kh4Lzhy9KaJGfIHId+cVlg2CgN
	 G2eg1hOT0Qg/0gcnzuXkx3Zy4Ae3ra/uTnt09/vMdPqG6PKRQD/5vYqcPZEcrjdh6s
	 ajckO0C1BxBwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B52552697;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:36 -0500
Subject: [PATCH v7 50/65] mm/shrinker: skip global non-NUMA-aware shrinkers
 on private nodes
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
Message-Id: <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1297;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zPngn6OZBniOPmcVGJQcXmruvQPBF9JxXzpnpdb28PQ=;
 b=sWEuvo2Q2fFWZMW5R5JzIZVyiCYBeCsE5SWXcjTdDtSR52wmfLqj5ggRK80/0enaFZ6UBS/of
 oou01hg2TUzD4bo53+AogrNirxrD3rcTiVrLDJrb+KFhR0Icqt1ZTth
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Reclaim on a private node can call non-NUMA-aware shrinkers. They scan
global caches and can credit pages freed on common nodes to reclaim on
the private node, where those pages cannot satisfy an allocation.

Skip non-NUMA-aware shrinkers in the global walk on non-common nodes.

Keep NUMA-aware shrinkers available to reclaim local objects, including
the deferred split queue for private THPs (relevant when someone calls
MADVISE syscalls).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/shrinker.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/shrinker.c b/mm/shrinker.c
index 4fbdade6d2f6..aa1377be999e 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -633,6 +633,7 @@ static unsigned long shrink_slab_memcg(gfp_t gfp_mask, int nid,
 unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
 			  int priority)
 {
+	bool common_node = node_state(nid, N_MEMORY_COMMON);
 	unsigned long ret, freed = 0;
 	struct shrinker *shrinker;
 
@@ -675,6 +676,9 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
 			.memcg = memcg,
 		};
 
+		if (!common_node && !(shrinker->flags & SHRINKER_NUMA_AWARE))
+			continue;
+
 		if (!shrinker_try_get(shrinker))
 			continue;
 

-- 
2.56.1


