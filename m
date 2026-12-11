Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972756;
	b=cXGRYrOn1OkRbWqnKrXHz+5mtLzfZkRYj70qQMrqT/LaWMORreqDlpCICpugsXS1mEKx
	 SXbzENejPODQ52+YjTKwbyI5IixF8QCsOsLboPhHq97Wl5i57ZZryYJYXEvB2GxYtNEYf
	 wbigE8SArAjemaZTVGYnuMHpV5naZEc1E/DgKYu9PivkvmUbLOv4+TJGfmIbV0notuoO8
	 8XAHlwM+G0TlPq+EEG33Uc51MoEZjtBif4V63r3YWvu03OOjCjIiopkUcsBmu20rAE0Le
	 i27w15drocKbn/zq951+X21B/vxlUmhZqJS1BgbadvQdCNvYgxMSkIQp7/4781S2AKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972756;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	b=e9UoAc+jeqlZj6Cn5lyQERzOk6KcjMeSS4CEHFUBXcHz8TS0gcCDsf+eGEfTXEw84dU9
	 84hSWTV7lAYZs2Ew+GaSVuXVSv7a44JFXvr1+UDKfJlu/IFklQBKD7HSS4+5/g9H1CZnx
	 wpGiQsXbU/dudZ1oZdwcpN8vSxzUtLIdGHKIp3Hayi/BTaC53ykX/MWx9GfJ+jO4JXw4Z
	 Cl8ds4Jm93Zq3LSla1itu6rMCTnMnKVmbP/BJzIco4XfGbl2WVvleiXtk/GXruL2PrIJg
	 JNNdfWJCQCS61NmfAQQkxLRTDuEBL+CBCiVfYjxSuodLJbwv0TnWWUMxr+wJCDMbmFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDzV4c2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AAD606EF47;
	Fri, 11 Dec 2026 07:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDzV4c2W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972755;
	b=xG9AWnaV3pF6ZAUIdzUKMieI4NO7Aq/QsphL4/yuvYEQZmrpmUVKdTrV5dehWYZmuDbS
	 Vq6J16TBY/KmOdEmmFVDLi2MWUMf29xAZXteJ8oZHnb76cvp8Y+UcBAVtp50DtGbv5C4F
	 Ft7qQCzSpwL0780L4SEx3LbBwoHPlpyD6QB7pN/eskIN/clj5UXg4AqzrhuzYB9R5pPT3
	 r89cTMSCzvYOfA8WSwr9+ODqMvs05eYSKALujC2h8B5+yDoVkxILCmNAyPPA7QKjlzdAR
	 8ZKq1P4b6/8UQB5Cmgr7pK91BaPwT7asfF6kxFFBxvuFWsmU7G/gPwyBY1RbH/imOiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	b=NbaP3Fax/Mv/qEvvKN5ydYnuslFFbeGsk76kFXldRrrtn+6KvFmwJ97NyI1oh6LEwV7Z
	 3aPRJPQX3BhVlvs7gd3EKzQk2cdnbS7onEDVIRf/iehdVQMS09vcnE2H8RL9nuezKgiCf
	 O/oEZCmdOAS1D5+4lHFg/QBmxe6xo3OHlFDmwPaMsr8QqaEFf4IdVMrrkXU6AQMSnmb9G
	 /PVDe7I3XBQxAFeVK/aRyTsziP6WXOK+Y8U2ClyIiXviuen1t3LMceSDdEN2Jud/5gUm5
	 EOf7kNopz+MQXpF1heJTLxLyWh+CNLpZLFKboxZ9zFdnjMJhmR7BbO7bZ2HIF3zsPMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5555E1F02825;
	Fri, 11 Dec 2026 07:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972755;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LDzV4c2Wcm/LnGusK/gpkfwsB6oOMLuE0QMNuqRdSHVk97lLRD4VpQDgCWHGhcVOM
	 QPe1hkiZqMfOZVv/VI9sHuuSsn6p7FA44DkhBKX8UbLP4FFTkTjimUNSLzHhOvEUaW
	 zUn6tQcDYdCUw7AIk3ouTbE7QqCwxUJBfl3r99QeCtaFkzGkU7cDI4qRyygKoDvvbr
	 2ItSTLLzIhS0bivMiJq28lFt6YvxZdwOcKoYxhTGmSQKLr1jkw78gRYztZt5j5A+6B
	 c8E3yyGrsLZz5gp93GX4T/J6fAi6ZAIR2KqAgi16Lrnpqmw28AyClr90RvT1B8FlWE
	 uQ1QkD+TFGNmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 971635264F;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:17 -0500
Subject: [PATCH v7 31/65] mm/memory_hotplug: keep private memory out of the
 auto-movable ratio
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
Message-Id: <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=3627;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=nBIG2xIy/gkdvh7ehrPm1ULRcmZpSUFymSKanSHPr6U=;
 b=7x17S9DEX3VGNW3eOzkQAN0wcaOUi4VZJ77aD0grJ672nqdkO9UP5jelJidTf+tiCna1d7Y6N
 Ixu2mrJxviKC/aHd1mugcMa4wvB2CiLJA9Vo3qzbRqYowZwrq9reSdV
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

The auto-movable online policy keeps ZONE_MOVABLE within
auto_movable_ratio of the early kernel memory, since kernel memory
holds the metadata movable memory needs. It counts all populated zones.

Private memory in ZONE_NORMAL is counted as kernel memory, but ordinary
kernel allocations cannot use it. The policy can then online more
ZONE_MOVABLE than kernel memory can support.

Leave zones and dynamic memory groups on private nodes out of the
statistics the ratio is computed from, the same as ZONE_DEVICE.

We have to decide based on the node's memory features because the
first onlined block does this accounting prior to publishing the
memory node states.

With this change, prefer to online private memory MOVABLE under the
auto-movable policy, unless the ratio is 0 or a kernel zone takes
precedence for the group (or for the current unit of a dynamic group).

A user can still request pinnable memory by explicitly asking for
online_kernel.

Document this under auto_movable_ratio in memory-hotplug.rst.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/admin-guide/mm/memory-hotplug.rst | 11 +++++++++++
 mm/memory_hotplug.c                             | 13 +++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..e63bf67be93c 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -523,6 +523,17 @@ The following module parameters are currently defined:
 				 present, for example, because of some firmware
 				 allocations.
 
+				 Memory on private memory nodes is not
+				 accounted, like ZONE_DEVICE memory: ordinary
+				 kernel allocations cannot use it, even in a
+				 kernel zone.
+				 The ``auto-movable`` policy onlines it to
+				 ZONE_MOVABLE, which keeps it offlinable, unless
+				 the ratio is 0 or its memory group already has
+				 memory in a kernel zone. Explicit
+				 ``online_kernel`` and ``online_movable`` are not
+				 affected.
+
 				 Note that ZONE_NORMAL memory provided by one
 				 memory device does not allow for more
 				 ZONE_MOVABLE memory for a different memory
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b4d94021d46e..9c442ac0f457 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -782,6 +782,9 @@ struct auto_movable_stats {
 static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 					    struct zone *zone)
 {
+	if (node_memory_is_private(zone_to_nid(zone)))
+		return;
+
 	if (zone_idx(zone) == ZONE_MOVABLE) {
 		stats->movable_pages += zone->present_pages;
 	} else {
@@ -808,6 +811,9 @@ static int auto_movable_stats_account_group(struct memory_group *group,
 	struct auto_movable_group_stats *stats = arg;
 	long pages;
 
+	if (node_memory_is_private(group->nid))
+		return 0;
+
 	/*
 	 * We don't support modifying the config while the auto-movable online
 	 * policy is already enabled. Just avoid the division by zero below.
@@ -990,6 +996,13 @@ static struct zone *auto_movable_zone_for_pfn(int nid,
 		}
 	}
 
+	/*
+	 * Private memory is outside the ratio, and a kernel zone on a private
+	 * node supplies no kernel memory. Online it MOVABLE.
+	 */
+	if (node_memory_is_private(nid))
+		return &NODE_DATA(nid)->node_zones[ZONE_MOVABLE];
+
 	/*
 	 * Online MOVABLE if we could *currently* online all remaining parts
 	 * MOVABLE. We expect to (add+) online them immediately next, so if

-- 
2.56.1


