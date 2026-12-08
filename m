Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728474;
	b=rp3+sY4IZrzEjL15a65FYKx6/P+B2RgF6Qn507vxuWRPyKVGMzUoUpU93pogC6A0fMl9
	 kgWVpd2YW6HpUaEWh8YW24Qb18nST/EdwDKgRfL+lpuBrZgEElo1jEGau2++SfCNXRvxy
	 y5gdbfL9mdGxtltGbrj8vOIWhFRw+SMtSx4RTf63eDyiUYzNxElHp66kvUKZftbtrWXGV
	 UYEvMP0aPoFD0QzkfSbgejMCuy3pPp1lXCg3yATt0wHrblgT1pc3AVWoKA0J6POikudzQ
	 FyVkKsCQU2mpXy/uMN/9iNjSzBMq19On7PW9gvNEYdzBMmmqTPI/R+cnoXZQd3hC3/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728474;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=DT56cJrOgORRALAx4k+sIPSJ3qUbS/5DYyQYlMBbZRQ=;
	b=QiAJJLOztbfuyE4ve80egvpcrXnvZjF+eWgx560YSPxpeizLTbCICxp1bLbosNuDTwH8
	 OjUEYzQ0sDxehuNHjjdCDzKyTtZz2vGJXyCAAAFIQTBtWB/pE051dT4yR2OjX96h3GqYG
	 q1Kq4KCy4pm+aqZZtdDtmlxlKuD+A3uOGkS9UfcjOAvMIOVB3gdjLA81rcKicK7wTHsXU
	 9gRRhVJH/L7tKsZGMrbCGF7/qkd0OLyR73XpleYw8G/If/GJkCllRJFHUR2+tH1RkvjXZ
	 YeTVRrLdQM1/0phqHf1UBgXTukADemF3t1IY04z6SagF968lyeRplsn3lUAqlLTUjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXYmnkdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DF0606A330;
	Tue,  8 Dec 2026 11:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXYmnkdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F711F00A07;
	Tue,  8 Dec 2026 11:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728473;
	bh=DT56cJrOgORRALAx4k+sIPSJ3qUbS/5DYyQYlMBbZRQ=;
	h=From:Date:Subject:To:Cc;
	b=PXYmnkdQ0SI7SfpVAtpZFU0RoMDB8v+s8UYrwu5pIVd85EL/vgSYQLte4/32l+K2Q
	 R1zFtx3FWTnfD3Ce9uMUHJtykkeQvhug0ifFkMe3xCtSx/JpL0R3/F6cXqpR8yZhnB
	 0UmwXeKhdH931NMvGeN7Zu24GnbKigKCiSdhcWASZknm9K5KPCGdtWNUl6bQmEySbR
	 KdPwa85c1OGHra878fmM0C8sTcZ3Z4iROdD2JlOrV/rg7tregLWI+ZsVMf35tKD3C0
	 qQ9chKC78afkQIMDhGSyRGevLqiyaOcFpCZkhPAEqOUv5qYP76yPvaAN8Z/JLhDNhc
	 ozE4ctmyoQCBA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 08 Dec 2026 11:14:27 +0000
Subject: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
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
Message-Id: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
X-B4-Tracking: v=1; b=H4sIAJLmF2sC/4WOyxKCMAxFf4Xp2jqhSimu/A/HRQsBqrwmBUaH4
 d8tZeVGlyfJPTcLc0gWHbtECyOcrbN95+F0iFhe665CbgvPTICQsYCUt1VDEyccNGE38tK+eHI
 GlFlhkkQB88GB0I+D9Mbaltf9uPN9X7rJPDAfN+12Xls39vQOL8xxCP1qm2MecwMq0wA6k2CuT
 6QOm2NPVWiYxX+H8A6tTJmCLJWR4suxrusHkfSp3BgBAAA=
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
 Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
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

Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
turned off, and by 2) walking all zones as pointed out by Sashiko [1].

When MGLRU is off, its folio lists are already empty and only
nr_pages[] and the active/inactive LRU stats are affected. This adds
a slight overhead in the reparenting path when MGLRU is
disabled at runtime. But let's fix the correctness problem and avoid
optimizing it prematurely with additional complexity.

Skip gens with zero nr_pages[] but only after splicing the list, as
it may still hold folios of another generation. Document that as well
as it is not immediately obvious.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
Changes in v3:
- Call lru_gen_reparent_memcg() also when MGLRU is off instead of
  adding lru_gen_reparent_size() (Baoquan He, Qi Zheng).
  - Thanks for voting for a simpler fix! I'm now happy <3
  - And apologies for causing bit of noise at -rc6.
- Explain why the !nr_pages check comes after splicing the list (Qi Zheng)
- Drop tags from Chris Down and Kairui Song as the code has changed,
  and collect tag from Qi Zheng.
- Re-tested and confirmed the two cases described in the changelog
  are resolved.
- Link to v2: https://patch.msgid.link/20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org
---
 mm/memcontrol.c |  2 ++
 mm/vmscan.c     | 13 ++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..5f067a8e7e42 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			/* MGLRU may have left nr_pages[] behind */
+			lru_gen_reparent_memcg(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..5fa48a903eed 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4772,13 +4772,19 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
+		/* nr_pages can be 0 while the list holds folios of another gen */
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
 		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
 		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
 			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
@@ -4800,7 +4806,8 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	/* Walk all zones as unmanaged zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
 

---
base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
change-id: 20261207-mglru-reparent-fix-540e69db5580

Best regards,
--  
Cheers,
Harry / Hyeonggon

