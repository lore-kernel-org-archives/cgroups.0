Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972744;
	b=5izznVXxaHYzXmXutEv+GJ7hH/8Z/iSiCrwuBUfT6i3ePS0uBV2Txx4kI6Xp40nkgsQX
	 eYl5iPKYDT8O1kHGMw9t+kqiMrgah/h0fOhgXHYIiMGDw5dDdeWvHfgfgu8LpG/fNUMN3
	 SVeIJge192HHv7iutzGO4vthvWcKPgSApLxErbIG/Evkr4LkPq6ODgRgkiW0nhjiCsG6i
	 aYhiy0ZxY3XEq85j00XwTfXEzxlRWnVfUvTsvwm9rseDNN2/5ImHRWwpLPfCy6kr5g2+6
	 LQjGQ5qh/vVVMXLASrxAlbRCMTNREq4XWFdkwrNoF4D6XkrzDjtL1TqOIH/a0eW+5vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972744;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	b=M+2NVE54QVVkfxl/cUS8NGc1Ws8yZTQ7rGspNcZTifCk8SPlvxCJpsBd24ESf/Vr4rBh
	 Wl81YbXnqsjxgAo6MiiXzOkHhFBJh/PaMpp2cJoEJoIC4HptgeU8QQWC+oO6olgc5KUxE
	 g25WuvniIyMBO0yVW74hoeHZmRaBhuGvsbwQLktOO8gqE7Sm3VFAximFl+1/uBtt9D0Mf
	 MKrCH/O+bSWhmwyTqDaMfGPe4/ilzMiMljw4jCGulgrwOIt+sbtX4HAQ7cFlUkiBnXJCg
	 OSD6nQCUwHYMi1jbZ5BvtompmAXbs9yLNB6+4ANDEilobUvRo8nRTfJH32aZDbAP1dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgIi3Ujo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF23F60A2631;
	Fri, 11 Dec 2026 07:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgIi3Ujo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972744;
	b=T2dHO4m0WuHULR0ACh86gmc9nealK4uQCQLK3Lli5FDukV2ahjGuIaTRGeRFdApTD1vN
	 LXP4czyFOBWvFOCHa2o7vFahVnFt4fpj2PG0o6h74w1/FLVBE176eJgQYQMFc/1Y0bPgk
	 A78oUpoL9HsGII7Tjm6GxLTTrWUd5ldvGLQ4zejhEmf5CevWejZcf6PzFm6WI6CZYm7H/
	 uQ1soibaI4eza4700GYgx1NfqPecc0RepvFL+nk6HVziW2GI/hcwRyroIrQXZFoR/ovAk
	 39zPp3jJN7w7kqYFbXKyj4ai6FN7Uzq2K7TduYOzg29Y5q5Sfcq9I/QAVwXfq25hi/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	b=1HfNgh6E24hee+BbmvmUJOGybJvbWfYb6m9IcTPBU4je4m5+RPt1emFmYxLdfZEGWW2z
	 C5cyHCXr/DKRZ74ubjsrXQCG5pzI1U6NzPPY0A3QSRZW0cFeKI5zTM04nFdhX1AHwI7Vm
	 407ZYyr1hQJyaN2tgga7ez1g3CaewsWk2sqihKkkmYoYqvbSgbuQN1Dro/KR8Rf5ZudB1
	 pXmfQPi4ZudG8frvBI7vlm2WKli8ciDTbpny00XvD2SViZ+eZLle5RjfUjxT4n2J+xY3p
	 HSxJh4oTP8J40gq3Xwglc0E3XFum3hGmrnEII/+mwi7+0zcQC+ciaJjUvy+y4UxvGDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 993A21F0181A;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972744;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SgIi3UjoVCORD+67pPeMlyw0Fn1KwxEyeNALmjiDyznjEdlWKwQOxwcBRipbZSedX
	 s9Zyyj4L4TWsjtaFvlvrdCSQpSFq4UuhHdF1gS3xp1KqIzWZD9452lEx5Y2wHfM4Kw
	 ZmNUtcBiFTwW5EY+3R+fLhkrEQS7D66xkjDHPHjvvss3RRxArkOz1zfQS9C1Nm5P3M
	 R9MisHIrhgnSAlqvZqQyGzs0z1/wFITbjpPeEQH4s3W+IpCh/cpO+qT71wcJipSbgB
	 8g7x8aDUiGmFgzb8jZ1/goJ1yH126qp2yovWXx2M7BlRMaa8k3v8qp2Nh805gxR0DZ
	 z53+eJa3kSO7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1E5B5260B;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:59 -0500
Subject: [PATCH v7 13/65] mm/compaction: restrict compaction to common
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
Message-Id: <20261211-private-numa-nodes-v7-13-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2217;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=PY1+rJ/Ki+/CdifDuNPRSaWUeqv7r9QPmmzlW55Jscs=;
 b=t+y63RVxjXCrmaBLPlHNoSNJ+hLZ7MFg363uiu1F0Js7tmMMlPZDdsdtSWSJsYfD3qg05fQmw
 V//gky9qK5aAGcRCmykWii3Aue2eqP4KB5A3sTJOiauxSWuk3rSXLVt
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Compaction serves the ordinary allocation domain.

Restrict it to N_MEMORY_COMMON:
  - start kcompactd only on common nodes, at boot and hotplug.
  - compact only common nodes for /proc/sys/vm/compact_memory,
    and trigger proactive compaction only on common nodes.

compact_memory and the proactiveness trigger walked every online node
before. Memoryless nodes have nothing to compact and no kcompactd, so
leaving them out changes nothing.

Direct compaction serves an allocation from its own zonelist, so it is
left alone.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/compaction.c     | 6 +++---
 mm/memory_hotplug.c | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..99c58dc9e307 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2963,7 +2963,7 @@ static int compact_nodes(void)
 	/* Flush pending updates to the LRU lists */
 	lru_add_drain_all();
 
-	for_each_online_node(nid) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		ret = compact_node(NODE_DATA(nid), false);
 		if (ret)
 			return ret;
@@ -2982,7 +2982,7 @@ static int compaction_proactiveness_sysctl_handler(const struct ctl_table *table
 		return rc;
 
 	if (write && sysctl_compaction_proactiveness) {
-		for_each_online_node(nid) {
+		for_each_node_state(nid, N_MEMORY_COMMON) {
 			pg_data_t *pgdat = NODE_DATA(nid);
 
 			if (pgdat->proactive_compact_trigger)
@@ -3356,7 +3356,7 @@ static int __init kcompactd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY)
+	for_each_node_state(nid, N_MEMORY_COMMON)
 		kcompactd_run(nid);
 	register_sysctl_init("vm", vm_compaction);
 	return 0;
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index a599fcad65d3..6b6873cfbc5a 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1224,7 +1224,8 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 
 	if (node_state(nid, N_MEMORY_COMMON))
 		kswapd_run(nid);
-	kcompactd_run(nid);
+	if (node_state(nid, N_MEMORY_COMMON))
+		kcompactd_run(nid);
 
 	if (node_arg.nid >= 0)
 		/* First memory added successfully. Notify consumers. */

-- 
2.56.1


