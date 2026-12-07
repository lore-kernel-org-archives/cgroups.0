Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677658;
	b=eeTekRf0V1arqUGEq7clkTmhMXkwJM86RKWQyeiNPKjnyk8Mb20PO3wg4wMSvikNULqm
	 ND1DwmOgOYst4whppQxHDpnpE6ueTaWNSudUDR+Hhv5xB3RSawuQtSk/vGwOpn+TPvn3M
	 3Vv85Q+Sv8AturrEdCoL67j3at1YkCL+18ZWdJSunzmlGxbA35H1tfWmiOWAYnTOmR4Au
	 ztrCMFnvNVJ5TKobDDuj0bm7SbxH6MHXv3jKM6VBuobUUiNx2vsC28ihNn4TEaPOfBJN5
	 Q6r0lmEriHOkBczbvtNLUn7WxYTyL+33r4C6+wb2HUabdGis6PcSYecP7OsKkGnArrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677658;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=/8PClVscEcwOGvsUCjZAxwTiWvq07uALA/YeQWfYP+o=;
	b=2LwewBsV/LRwT1huI+syF1kjy1wMCQLscbRl78UNiNabzZ78tCGIuIwhf/yAAmjtj2ut
	 DYKiMaY4s8eM2+4TQBML6ZgCwaPX4jZVIy01RJbrFEnPn6h8cTCiPc59megspU+f3LxlC
	 anNkX5a4J1Ki9nS76sE4UgVe6TQHphKN65iEAkCVYzRGuIHXXij4+AfA/Nq81cUZzxrmc
	 jRXNLLdSniESKv3aqkVYgTOHoMAMmpnyvDUDqIsJL+mxOr/GPmHb8nvchttrs+0A0tlgd
	 D4EWCV3U0EARPAy7u5UB5Y5z+vF0vWYJhzmPeHOtmSZM6G8hC9xZQfgOGzRkfJLT/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4Rei0v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0822E606A680;
	Mon,  7 Dec 2026 21:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4Rei0v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F198D1F00936;
	Mon,  7 Dec 2026 21:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677657;
	bh=/8PClVscEcwOGvsUCjZAxwTiWvq07uALA/YeQWfYP+o=;
	h=From:Date:Subject:To:Cc;
	b=G4Rei0v2YRQm9K3RvQLYbxScn8xNZhEcw47fMm0DBOOaXqlqoGT5UFcf7Felw3SnH
	 foEw9+co/V9sEwmCvOhY7za15kFnydSlFnGdBWzKiH2b9OhJYoEaObEQPCtflyvBxG
	 GjTvneiGfvz15tSWl/jKVF7pqtnGYJOEoS2XS11HDQX/65VUWccuU+KW1gijtmukhs
	 kbnvWmtHtD30lQMkTKTO2OmJgk659j0I9WMirw1uIV750nOi1AQeyRqSWoFgXBGlEC
	 3AkmOj/nGQblQgd6ZCkck+TKy4XgjTsG/BMgFx3dpgiTfyDw9wU+nb7LOcGVKabGEE
	 gBE4dp7wPl6BA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Mon, 07 Dec 2026 21:07:25 +0000
Subject: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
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
Message-Id: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAwgF2sC/32OTQ6CMBCFr0Jmbc20EQRX3sOwaGGEKlAyLURDu
 LsF9i6/N+9nFvDEljzckgWYZuutGyKoUwJVq4eGhK0jg0KVSYVX0TcdT4Jp1ExDEE/7EekFKSt
 qk6Y5QgyOTFHeSx/Q96J14eDyOPrJvKgKW+1mb60Pjr/7C7PcQ//WZimkMJgXGlEXGZr7m3ig7
 uy4gXJd1x96XO871AAAAA==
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
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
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

However, if either 1) MGLRU is turned off or 2) all memory of a zone is
offlined while the child memcg waits for offlining with its deltas
already applied to the parent, nr_pages[] stay inconsistent and will
never recover. This also leads to inconsistent Active/Inactive LRU stats.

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
the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
off at runtime.

As pointed out by Sashiko [1], walk all zones (not just managed ones)
during reparenting. This means __lru_gen_reparent_folios() will now go
through all zones, but the reparenting path should not be frequent
enough for that to matter in practice.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
Changes in v2:
- Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
- Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
  - I was able to reproduce the issue (quite artificially by inserting
    delays) without disabling MGLRU and confirmed it's fixed by this patch.
- Collect tags (Chris Down, Kairui Song)
- Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org

To: David Hildenbrand <david@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Kairui Song <kasong@tencent.com>
To: Barry Song <baohua@kernel.org>
To: Qi Zheng <qi.zheng@linux.dev>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Axel Rasmussen <axelrasmussen@google.com>
To: Yuanchu Xie <yuanchu@google.com>
To: Wei Xu <weixugc@google.com>
To: Baoquan He <baoquan.he@linux.dev>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Muchun Song <muchun.song@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: kernel-team@meta.com
Cc: linux-mm@kvack.org
Cc: cgroups@vger.kernel.org
---
 include/linux/mmzone.h |  6 ++++
 mm/memcontrol.c        |  1 +
 mm/vmscan.c            | 74 ++++++++++++++++++++++++++++++++++++--------------
 3 files changed, 61 insertions(+), 20 deletions(-)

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
index a44cdbb30569..d7633c633578 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4725,6 +4725,37 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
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
+		int child_lru_active, parent_lru_active;
+
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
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
@@ -4760,34 +4791,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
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
 
-		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
-			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
-			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
-		}
-	}
+	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
+	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
+
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
+		for (type = 0; type < ANON_AND_FILE; type++)
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
 }
 
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
@@ -4800,9 +4830,13 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
-		for (type = 0; type < ANON_AND_FILE; type++)
-			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++) {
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

