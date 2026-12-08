Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694510;
	b=PNDntFLGdzoRL0LxHAQseKqEeRfsw/dBUmPrFBcQERf8le6DxdVs6QeNd7FVaeL11WRv
	 PTNJrBR+rR6UpolNZV1UTD+opDnifO1NgT6GFyTb3rGi2Lh8sAX6BzyjTy/91lbU5vk4l
	 SUVNGPIHZV736TyYGBFMN5xj0jUd++9OBFGPOkoiRpJOsuLie555ElAQnVXDSTzQ3c1Zi
	 VR8Fac5/LKxFox6/IaKT0O+4Oy7SBqwd0AH5zCOV8+gzuKLSBgcTCjNIgnVBiQVfm6PjV
	 /kBGEIbOumaXMU3jUBHCTQjpghTANnrD7cVt0SuYrSTclVuaQSeTzaiPxvTxptkxKlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694510;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZPkLJ16LxN7YrO0Zx0BxAYru2Mf5xwRHwAxZNj9Jvk0=;
	b=RtpiTqGxPaC7itrG3E9hn+Ag6/dDefaGw3m/EqKc8Qo05lWri3txYppiq8iyQANWpOi/
	 UYnAGH8hwQTCfbVnmtqnPgsFua9jEx9uffGrPBmHg9VTZASRHuRINGQNhA+3o63deYOxW
	 sDhTC2irtYCtQo3RWgfN1c55VEmmdZaQ9lRi4X7tXNulYnU8lZSqhFRIiTXyaVEqBOdZt
	 FFFYr2gn9OY2HlyZYnF2nlMPQ6MrXv6Wm4ZNywgPBo+XiDqR+7ZRbbV+vZsI8o1Q1Aarc
	 LOFVlYleIsgU9Z9bEVepk1vppt8PTtf2ZCieCwawVskZI/U7JF47AGwu6oxFIMuKVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hGAmXX+p;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9462606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9462606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hGAmXX+p
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YuBl3l2VghgVR/7m6nvHlAxeEPLw6RKMp6q0vGD8PI4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796694508; v=1; x=1797299308;
 b=hGAmXX+phnIlS6bxRlClElpBQY//hCEUH/klykzXWYg3+IH1fg7r/lbyplaF1+QZWyT60U8h
 u9+zs+yampIZm6ioiyMDvZFRuKOuzUREw30Q5dnqAiGThRWAFOWFEQ4lt73pZV/rDX+bdByWkdl
 ai5xNkkyAmtCk62dfUjBPJ4E=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 13a860e8c8c7d186;
	Tue, 08 Dec 2026 01:48:27 +0000
X-Mizu-Trace-ID: 13a860e8c8c7d186
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:48:15 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axdh31IhAVHrPvkS@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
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
In-Reply-To: <axctWWujs0DKWQF4@thinkstation>

On 12/07/26 at 10:12pm, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> > When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> > updates after memcg reparenting") made the MGLRU page table walker apply
> > its deltas to the first non-dying memcg to make sure they are not lost
> > on a child memcg whose memory might have been reparented already.
> > 
> > This implies that the parent of a dying memcg may have inconsistent
> > lrugen->nr_pages[] until the child is reparented. The deltas are applied
> > to the parent first, and then the child's folios and nr_pages[] are
> > moved to the parent at memcg offlining, so the stats become consistent
> > again.
> > 
> > However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> > offlined while the child memcg waits for offlining with its deltas
> > already applied to the parent, nr_pages[] stay inconsistent and will
> > never recover. This also leads to inconsistent Active/Inactive LRU stats.
> > 
> > This shows up as a warning in lru_gen_exit_memcg() when freeing the
> > child (it triggers even when MGLRU is off) due to a non-zero value
> > in lrugen->nr_pages[]:
> > 
> >   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
> >   Workqueue: cgroup_free css_free_rwork_fn
> >   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
> >   Call Trace:
> >    <TASK>
> >    mem_cgroup_css_free+0xc0/0x190
> >    css_free_rwork_fn+0x121/0xfa0
> >    process_one_work+0x98b/0x18b0
> >    worker_thread+0x4e6/0xdb0
> >    kthread+0x314/0x3f0
> >    ret_from_fork+0x5dc/0x770
> > 
> > Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> > __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> > the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> > off at runtime.
> > 
> > As pointed out by Sashiko [1], walk all zones (not just managed ones)
> > during reparenting. This means __lru_gen_reparent_folios() will now go
> > through all zones, but the reparenting path should not be frequent
> > enough for that to matter in practice.
> > 
> > Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> > Cc: stable@vger.kernel.org
> > Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> > Reviewed-by: Chris Down <chris@chrisdown.name>
> > Tested-by: Chris Down <chris@chrisdown.name>
> > Acked-by: Kairui Song <kasong@tencent.com>
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> > This was found while testing Kairui's MGLRU-FG v8 series. The series did
> > not introduce the problem but patch 7 made it much easier to reproduce
> > the problem as it exposes a new path (folio_mark_accessed()) to the race.
> > ---
> >
> > Changes in v2:
> > - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> > - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
> >   - I was able to reproduce the issue (quite artificially by inserting
> >     delays) without disabling MGLRU and confirmed it's fixed by this patch.
> > - Collect tags (Chris Down, Kairui Song)
> > - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> 
> Now Sashiko looks happy, good.
> 
> I'm bit less happy because I feel like I'm overcomplicating the fix to
> optimize things prematurely.

After fighting with Sashiko for a while, I personally feel that we should
not follow Sashiko's threats and suggestions completely. We need to find a
balance between maintainability, readability, and closing every gap to make
the code bulletproof in theory. Sometimes, when a scenario is very unlikely
to happen in practice but closing it would greatly increase code complexity,
we should have the courage to say no to Sashiko. Personal opinion.

> 
> This should do the job.
> Or did I finally lose my mind?
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..5f067a8e7e42 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);
> +			/* MGLRU may have left nr_pages[] behind */
> +			lru_gen_reparent_memcg(memcg, parent, nid);
>  		}
>  
>  		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..26f05db685c9 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
>  
>  	for (gen = 0; gen < MAX_NR_GENS; gen++) {
>  		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int child_lru_active, parent_lru_active;
>  
>  		/* Assuming that child pages are colder than parent pages */
>  		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>  				      &parent_lrugen->folios[gen][type][zone]);
>  
> +		if (!nr_pages)
> +			continue;
> +
> +		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
>  		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>  		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>  			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  	child_lruvec = get_lruvec(memcg, nid);
>  	parent_lruvec = get_lruvec(parent, nid);
>  
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +	for (zid = 0; zid < MAX_NR_ZONES; zid++)
>  		for (type = 0; type < ANON_AND_FILE; type++)
>  			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> 
> 
> -- 
> Cheers,
> Harry / Hyeonggon
