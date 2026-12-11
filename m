Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972730;
	b=xaBiXzizRiJL9v0Kf5DOD9dPIW66MEHfY8Zfex1dfN6q3bjnOAdt7qwj5bxtXtJoY/Dj
	 zC8Mjvg9ZgVXgTJ6+GqG57uuWna5cHah4CUXpu+RIvA5JTWux9sXeicDO8viAED22PeWj
	 05e7Ut9/6kaqjf1mwh7xpAmfxmDzp7fcmdzMPAOLQnsUvJ0Ib/vr5KM6CjVwVpS0Eo5+X
	 i6JVqIe2yYDPpTHrmGnCt/mni8NiCMDKaKZK9nzSOySaspdOEY3BJ5dADXXqgySA5NXUD
	 0JHb+7HYNwvCfs6awC2kSpjPJxNS8p33brhay9lkLVeWV/+VwJJRMNpyCLHH7nK9a6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	b=e5h2oR7wQIaYwKx/ZRkty23W7qX25XbkyRbSq+GQjNdPLnWWIe6YuQEE7fd/lVzmDBM1
	 C/GL1KTi3GUb9EAKqruYyFsX5cWxz8Q108NjDhU8GO++EU2Hm3HzNC08ERf7oFNDQrdxm
	 e7L3vOcA75lujztsbGOJRMyJ6vXHK2Cj20g9n7TV7+OUfvHWH4lLLRxK/Aj64wJbc2DLc
	 /AOyOaGB/1jC84d0kf9aZIKzHkZ/JwXaO5WOKWxT7qVHQonBrLby+vowtFqaQle+BXkzX
	 z4jv4EWl1AilYc7TGrD+um8CAgIJ1kQRKHXg5ZsR2kQ3d99r/wMjeEi1T05yjVHrgiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZtSyUiJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A28606A6BB;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZtSyUiJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972730;
	b=Z62rQpURI+7FNutB3mj7AbzLJzUxiHvHbk0bJG+lJd9MKpkQVLrVIsQhYkIfjF5iuTBn
	 XHehnWHlOlkzP9+7vXwVRZHC1CR+1o94SLejHbMM0wNl0n54BV/rXnmddqALeWh5tr/ac
	 jCClgvbUVe0c88e/Q1uR1+u9pHQ3zItJJ2/PFM0QusDzDXGyEpcHLACdW6U4d4Dh0I2zW
	 RGogAadpzSPNvBU0n4Zqmf6pvMw1FvgOm3vYXEsjPH0vINsIXFrm5eVDeBurO2OEfLiXq
	 LZL+LT0WbnU64jaVlSSV8gb+4Dfgll/rmDzqnGvEdKX3i8Cv3xdxwFJ9t4bmzayKFWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	b=dQOjB00A6fF65DgVLpEbi0Adax87Hnl9+7HyXdSJcGHjyVQaJ461UbWbOJOTSVISplCD
	 EyGBAgWnekHeheymgaoSNtSqWnBw6/etBy5IERgdBEGdDR2EaZCY2cyAPuHakP+ej19Yp
	 XleHE/1ORGrUHb5CkJaE88qUKdAIC3rOd3u1K/a+7IpN/aI8inMMmFb/66wNO8IhLcJ0f
	 PFekh5W5naWWbuyK7Ntpmp8t2pA/3HsKqXyD213b8AzkvC7jk3Cm7G90GnugmlcxqwGuJ
	 0fIR/9gfaAsMCZNlPm+b/zoG9psxkSmzsakU1xCRnEGIYXhpz5v9DcqXY5J5qRNXutQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C02521F0092B;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972730;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mZtSyUiJOhDNT8pBT1x8sjwPH5jNnsL6fOHqmJ3pA3kJpaoj8t9+G+Iv2+Nc8D5F1
	 EgiPe5LIJIG4nu0m0nJ8KLqaTncIBnbqoNCvB7OCwbL8AMXWMrURd2ibqiQkYik6hn
	 pbW/r+VyRBCIkec9R/lVeokouFDC9AknLElIqyI99bVPmK7MZKYopDqQxDFIL2lqpi
	 oayd7rKGTdi0Rm1W62IhZyIir4cdoIsImFng84bkXKg++ye9w3Tf8nQ+PUonpN5bM+
	 9YPZIs9F6EgnCvSLIeT8e0gVN9fLaM7obC1c/Cd157YL8wmEB3PQ2Jqe5Bn0dJAS+C
	 Cyybf0rCMslfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24088525EB;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:51 -0500
Subject: [PATCH v7 05/65] mm/mempolicy: keep interleave and tmpfs mount
 policies on common memory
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
Message-Id: <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=4938;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ppdwbEqmL07xZhs2M5vxV5zyHl5kv/H18m8DJcW4eX4=;
 b=oprERyA0sah89pWVwDKQYkZ/aRn7CJPIa99/gHs+Bbg2VLjmn58oBl5nVT35zxUUhO4JURN5o
 wJanwHSo+QvD8oOQewIm+mXG8UzTC76gzeJgj3zfUQSOznaheRQIkBP
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Use N_MEMORY_COMMON for boot mempolicy calculations and their per-node
sysfs entries (weighted interleave weights).

Restrict the node set mpol_set_nodemask() applies to set_mempolicy()
and mbind() masks to N_MEMORY_COMMON nodes. Memory hot-remove can leave
a cpuset with no common node for a moment, and a relative mask cannot
be folded onto an empty set, so fail with -EINVAL when the set is
empty.

A tmpfs mpol= nodelist must name only N_MEMORY_COMMON nodes, and an
interleave policy without a nodelist defaults to them. A relative
nodelist names positions in the allowed set rather than nodes, so it is
not checked against them.

This excludes private nodes from ordinary policy nodemasks, just as
memoryless nodes are excluded today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..0bd4a02f4393 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -213,10 +213,10 @@ static void reduce_interleave_weights(unsigned int *bw, u8 *new_iw)
 	int nid;
 
 	/*
-	 * N_MEMORY can change while wi_state_lock is held. Remember the
-	 * nodes contributing to sum_bw so all passes use the same set.
+	 * N_MEMORY_COMMON can change while wi_state_lock is held. Remember
+	 * the nodes contributing to sum_bw so all passes use the same set.
 	 */
-	for_each_node_state(nid, N_MEMORY) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		node_set(nid, nodes);
 		sum_bw += bw[nid];
 	}
@@ -439,9 +439,15 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return 0;
 
-	/* Check N_MEMORY */
+	/* Check N_MEMORY_COMMON */
 	nodes_and(nsc->mask1,
-		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
+		  cpuset_current_mems_allowed, node_states[N_MEMORY_COMMON]);
+	/*
+	 * Memory hot-remove can leave the cpuset with no common node for a
+	 * moment. A relative mask cannot be folded onto an empty set.
+	 */
+	if (nodes_empty(nsc->mask1))
+		return -EINVAL;
 
 	VM_BUG_ON(!nodes);
 
@@ -2104,7 +2110,7 @@ bool apply_policy_zone(struct mempolicy *policy, enum zone_type zone)
 	 * if policy->nodes has movable memory only,
 	 * we apply policy when gfp_zone(gfp) = ZONE_MOVABLE only.
 	 *
-	 * policy->nodes is intersect with node_states[N_MEMORY].
+	 * policy->nodes is intersect with node_states[N_MEMORY_COMMON].
 	 * so if the following test fails, it implies
 	 * policy->nodes has movable memory only.
 	 */
@@ -3398,11 +3404,11 @@ void __init numa_policy_init(void)
 
 	/*
 	 * Set interleaving policy for system init. Interleaving is only
-	 * enabled across suitably sized nodes (default is >= 16MB), or
-	 * fall back to the largest node if they're all smaller.
+	 * enabled across suitably sized common memory nodes (default is
+	 * >= 16MB), or fall back to the largest node if they're all smaller.
 	 */
 	nodes_clear(interleave_nodes);
-	for_each_node_state(nid, N_MEMORY) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		unsigned long total_pages = node_present_pages(nid);
 
 		/* Preserve the largest node */
@@ -3474,8 +3480,6 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 		*nodelist++ = '\0';
 		if (nodelist_parse(nodelist, nodes))
 			goto out;
-		if (!nodes_subset(nodes, node_states[N_MEMORY]))
-			goto out;
 	} else
 		nodes_clear(nodes);
 
@@ -3506,7 +3510,7 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 		 * Default to online nodes with memory if no nodelist
 		 */
 		if (!nodelist)
-			nodes = node_states[N_MEMORY];
+			nodes = node_states[N_MEMORY_COMMON];
 		break;
 	case MPOL_LOCAL:
 		/*
@@ -3545,6 +3549,11 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 			goto out;
 	}
 
+	/* A relative nodelist names positions in the allowed set, not nodes. */
+	if (nodelist && !(mode_flags & MPOL_F_RELATIVE_NODES) &&
+	    !nodes_subset(nodes, node_states[N_MEMORY_COMMON]))
+		goto out;
+
 	new = mpol_new(mode, mode_flags, &nodes);
 	if (IS_ERR(new))
 		goto out;
@@ -3901,6 +3910,9 @@ static int wi_node_notifier(struct notifier_block *nb,
 
 	switch (action) {
 	case NODE_ADDED_FIRST_MEMORY:
+		/* Weighted interleave spans only common memory. */
+		if (!node_state(nid, N_MEMORY_COMMON))
+			break;
 		err = sysfs_wi_node_add(nid);
 		if (err)
 			pr_err("failed to add sysfs for node%d during hotplug: %d\n",
@@ -3932,10 +3944,7 @@ static int __init add_weighted_interleave_group(struct kobject *mempolicy_kobj)
 	if (err)
 		goto err_put_kobj;
 
-	for_each_online_node(nid) {
-		if (!node_state(nid, N_MEMORY))
-			continue;
-
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		err = sysfs_wi_node_add(nid);
 		if (err) {
 			pr_err("failed to add sysfs for node%d during init: %d\n",

-- 
2.56.1


