Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609753;
	b=WS0LmCPQPcB/712A2G9+HMtvGItPHh6h13Rb64ckmxzPYgX0l7Hn+SUjHUH0fdIL3b+Q
	 lwYoLbngVxJw9YU1wDYMSY2HN7CJLc7MYsVlnwl5vRrGgwiNSetQa/g+6GNhUkxTOxqpo
	 SsNF8zqHTZ0f4aAes1xyh8s23b4NyLE6W8MEYJmPYRJIewbqW5CsR6zaRiHJz+r/c8B08
	 mZL3qDdQe7P7HVQs7rEw+b5/Nh4c7uencsdtx+Da7Sxebs98n3tkbaU1LHVSlxog83tlR
	 mvq2Xw58SwNDpo6uRYDMgGUE9r+uRt9iclCF0QSRVjnm4OXlP3U11cWwuHCLTsYdm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609753;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=F3BulHRGU9MlIxELX29pgsDh0sUt/f3fCCKrXkyfjOg=;
	b=hSdhP8MRmc1/7KsP/IwDy7q2hPZBtbKJH9CFw8VeZbcbIdDSBlKlny1nFSw4ynpIKA5H
	 WkMWUKMRCZF7mgIPmtUoC8VcacdviW4Y7bXcfJ35clHuHkblu/nYXzVX6PAdyLmf4nQrL
	 nlgGokD15UFMPmhw0T/lsbOxU12Vp3+t2hFIup/yIPjJAwmtm19P06MhX10I52Xvpw6fY
	 8od4opbJ1wnK8M1zTueHpENMOT3ujI94T7Jd8gBBCSpKnim0GDsA/0A2XeVtdLdUMYZ6Y
	 DGmIax5wwTnNT9VdCnYicOVbUL0SgaPrh2IrxmNyjPKkMKxBR6lZR8IWSDc32J01U7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeWnyz2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83AD606A332;
	Mon,  7 Dec 2026 02:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeWnyz2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A781F00A10;
	Mon,  7 Dec 2026 02:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609753;
	bh=F3BulHRGU9MlIxELX29pgsDh0sUt/f3fCCKrXkyfjOg=;
	h=From:Date:Subject:To:Cc;
	b=DeWnyz2JEuFvJyZlX3e2uCINaCxIopRxFJyKd5KcA/GRC1L9gVwTh/9x40eAUoxzw
	 mxJys3jbqY5wZgHPOOLXxfNDoy0XPuFffiWNf2cVXUNp4O6nXqtHJ1hudbK2x0Tmvb
	 9Br4tbSdPh4sLki1tVTkE5lfj3mlPql9aNHBkzOhF3qjbyxhVqtEle6ucQIG03pp80
	 1sVTVDxwa6p6wt99NXaPnXrcf04fj71jvwQZvZ95wJKj/7eCMb2KnheIDSdr0mtCsD
	 zWMWC5YstAUE4E7LzsZqDMc3HqV0Es3qkSwKVs2i4vll+HYFcOflaPh45gbW9IV6qv
	 M/p3OjUUkwTUg==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Mon, 07 Dec 2026 02:15:45 +0000
Subject: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
X-B4-Tracking: v=1; b=H4sIANAWFmsC/yWMywqDMBBFf0Vm3YEYGvv4ldKFj1ud0kSZxFIQ/
 91Yl+dezlkoQgWR7sVCiq9EGUOG8lRQO9ShB0uXmayxVWnNhX3/0ZkVU60IiV/yY3c2qG5d49z
 VUBYnRZ7/0Qd5z8OYDn4eZ5ybN9q0Z2ldN2IttoKDAAAA
X-Change-ID: 20261207-mglru-reparent-fix-540e69db5580
To: Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
updates after memcg reparenting") made the MGLRU page table walker apply
its deltas to the first non-dying memcg to make sure they are not lost
on a child memcg whose memory might have been reparented already.

This implies that the parent of a dying memcg may have inconsistent
lrugen->nr_pages[] until the child is reparented. The deltas are applied
to the parent first, and then the child's folios and nr_pages[] are
moved to the parent at memcg offlining, so the stats become consistent
again.

However, if MGLRU is turned off after the deltas are applied to the
parent and before offlining the child memcg, nr_pages[] stay
inconsistent and will never recover. This also leads to inconsistent
Active/Inactive LRU statistics.

This shows up as a warning in lru_gen_exit_memcg() when freeing the
child (it triggers even when MGLRU is off) due to a non-zero value
in lrugen->nr_pages[]:

  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
  Workqueue: cgroup_free css_free_rwork_fn
  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
  Call Trace:
   <TASK>
   mem_cgroup_css_free+0xc0/0x190
   css_free_rwork_fn+0x121/0xfa0
   process_one_work+0x98b/0x18b0
   worker_thread+0x4e6/0xdb0
   kthread+0x314/0x3f0
   ret_from_fork+0x5dc/0x770

Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
__lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
the sizes. Call it during reparenting even when MGLRU is turned off at
runtime.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
 include/linux/mmzone.h |  6 +++++
 mm/memcontrol.c        |  1 +
 mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
 3 files changed, 55 insertions(+), 20 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..81d751ce2466 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
 void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
 bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
 
@@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 {
 }
 
+static inline
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+}
+
 #endif /* CONFIG_LRU_GEN */
 
 struct lru_cost {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..37cfb0620849 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			lru_gen_reparent_size(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..63bdf6900aff 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
 	}
 }
 
+static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				    int zone, int type)
+{
+	struct lru_gen_folio *child_lrugen, *parent_lrugen;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
+	int gen;
+
+	child_lrugen = &child_lruvec->lrugen;
+	parent_lrugen = &parent_lruvec->lrugen;
+
+	for (gen = 0; gen < MAX_NR_GENS; gen++) {
+		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
+		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
+		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
+		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
+			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+
+		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
+			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
+			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
+		}
+	}
+}
+
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
@@ -4760,34 +4786,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
  * were skipped, the folio would stay behind on a memcg that is about to be
  * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
  */
-static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
-				     int zone, int type)
+static void __lru_gen_reparent_folios(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				      int zone, int type)
 {
 	struct lru_gen_folio *child_lrugen, *parent_lrugen;
-	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	int gen;
 
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
-	for (gen = 0; gen < MAX_NR_GENS; gen++) {
-		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
-
-		/* Assuming that child pages are colder than parent pages */
+	/* Assuming that child pages are colder than parent pages */
+	for (gen = 0; gen < MAX_NR_GENS; gen++)
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
+}
 
-		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
-		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
-			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+	struct lruvec *child_lruvec, *parent_lruvec;
+	int type, zid;
+	struct zone *zone;
 
-		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
-			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
-			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
-		}
-	}
+	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
+	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
+
+	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+		for (type = 0; type < ANON_AND_FILE; type++)
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
 }
 
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
@@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
-		for (type = 0; type < ANON_AND_FILE; type++)
-			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
+	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
+		for (type = 0; type < ANON_AND_FILE; type++) {
+			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
+		}
+	}
 
 	for_each_lru(lru) {
 		for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {

---
base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
change-id: 20261207-mglru-reparent-fix-540e69db5580

Best regards,
--  
Cheers,
Harry / Hyeonggon

