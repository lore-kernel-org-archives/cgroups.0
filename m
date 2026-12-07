Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681555;
	b=n6rl3x0gCbsFT4NKNixNpucV0rjWzWsRWIxOAWHq4zhurtWuwlo+w+oKDVRiuxc+mphP
	 eGh1VnL9nGqLAuVrPmoQSFo0hovJfbvWI3iE7E6gzl/BWFkZnWgVHYncrblY0ms4dEHGn
	 zSV4pDMFOneztgbicWxVCmIauFKUJ1Re8lYiO+UP/0iKEx185a1IZp+rTIae8cPtPY6r7
	 ZVGUpAbqqjtcLdK4YyCVveUAKvhUCsmWO58/O7fhxu1tJoqUepyQXBMKhWKc4CN0KpFr7
	 ISEFIC2lQ8VBioEWTTGyYiBiA8+JD2NEZlXvv7YDBXz1tFyztLktl7iHn8+T71xOehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681555;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3N8/AxAmSRyhS6KaZMWx5jKoOX/4VYRPb2Jk2GLv2As=;
	b=BqjqF0g0Mtsu76BHYmU28fQ8Ijb16K1dc0dZboxFeq9zFHxOiEB515/Oq+P6iHpBjTlq
	 w7OvyYLU/8NV10L+SMs6onQXzNtMwPvBqzeb92ThFc8UUDV9r4GsH2YXbLmjcN7q+RGuF
	 N3Bb+J3/ZG7dtZgY9fwy3JRh1EQFt7Y9912afOffID59EcclLNGVpxfQfoCkgyI7seUkj
	 pRfBf4ZbimlGXl42YuF77ZKVXSDo2QLI3Ek4xCIpwsK95pxrxmNL5QWyf1ZS3KmtGd+jC
	 k/Lpb7bP6leU2P8szvGWA6d8bHDwj0j5Whqqz4Sdv7/Y3u28JThxVsnThQdfbdVpt5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1YQIu6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F8C606A31D;
	Mon,  7 Dec 2026 22:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1YQIu6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF8C1F00936;
	Mon,  7 Dec 2026 22:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681555;
	bh=3N8/AxAmSRyhS6KaZMWx5jKoOX/4VYRPb2Jk2GLv2As=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B1YQIu6gwE9MLbsyP2SvTSF1sTqppwgVsIMx3K0kG35WUQpYnjtaqGVoeHi6h3DDD
	 iLYuRpAxoOo/MtmQa745byIYO5jlcG2pFPi0HWUv7nd1yllcDwjL5x5A47IGExW4Y5
	 HSj4jxGBiJiGVFTEKNWoG+vTSq0e1e/2L1ym3FeMJswSU4ks5r06z+7B21oWzLrmKU
	 ff50e4KTI2kVIkBHqDz/uCp4ydzXsYNJUIpqCDXRRQN5YLFIUNL8wWEFe0XdweSbFS
	 otZx0l5AQbKapIhPIqvNu0Z3XOgM/01DTGlW6oBHazyEq0A3s6stMgVfJzfrF10S/r
	 A3/ZydkE1mm1w==
Date: Mon, 7 Dec 2026 22:12:33 +0000
From: Harry Yoo <harry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axctWWujs0DKWQF4@thinkstation>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>

On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
> 
> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> off at runtime.
> 
> As pointed out by Sashiko [1], walk all zones (not just managed ones)
> during reparenting. This means __lru_gen_reparent_folios() will now go
> through all zones, but the reparenting path should not be frequent
> enough for that to matter in practice.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> Acked-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> ---
>
> Changes in v2:
> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
>   - I was able to reproduce the issue (quite artificially by inserting
>     delays) without disabling MGLRU and confirmed it's fixed by this patch.
> - Collect tags (Chris Down, Kairui Song)
> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org

Now Sashiko looks happy, good.

I'm bit less happy because I feel like I'm overcomplicating the fix to
optimize things prematurely.

This should do the job.
Or did I finally lose my mind?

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
index a44cdbb30569..26f05db685c9 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
 		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
 		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
 			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
@@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);


-- 
Cheers,
Harry / Hyeonggon
