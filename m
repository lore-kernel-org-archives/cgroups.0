Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663426;
	b=pRwuD7rgatPhqKROfK+hX0cFHJAMoB9NYG1oH5v3HR9/Nhwhow+UA/TXKPpFJUmfPD81
	 5qaHTWvX/2kk/yyFT+I5tZfpBTxvnWi4fkRW2yL+xrF+s5w/RUOoRzfF7McpuATtPOaJc
	 v6YaLKc+zOTXsYD8BLPiclTbhxjL3TZwsOqN0CFtyTLcCC5t9VHfm/h067M0MIrHpHqL1
	 30bGFKMweMvXnoanwyp3Ui0PHVkrQcVgT3tBD+vl95n2j7uesahvhtw6aq1UdSWU1mSZs
	 atO6vjUfWOmd733MOh5zmFd5tB0vumwCyOlVm4b1L5a4UMt/VT8y2R5JpjY9H7dBPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
	b=zLLQv6DyaZRFOf/Xr0v9ck9sFCQ8SfTIEN6BQtL/K8QBxOZcwaNKa4F2vE+irzRtifcP
	 tVFJxbNKimAzDYKiUBBy8lPoNEmc/mpOPYJbfhN/E+Te+aDwUzLMn56v/t0+Qkpoh6+s/
	 DkvGK6FxKaCHp/hFXmtaXcfWrVMsybgO77LsnZCz5aGaKec2kUsRSy/GXNR9giF6YsBYc
	 gKXo2eD+eSKHgTgPc2KAGGCNEO1OkF9oaLiyT/jbK9NhS2ZghvF/Qa+GeMEMMTc1+gkpE
	 I0WheM8nuVpuLBQxQLUBHiG2xwbd+8E/IjnOa+ocCvTPnWU+qPG3IMUXcC7wIZnbEsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1OLt3PO;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966BD606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 17:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1OLt3PO
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1349354a91.1
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 09:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663425; x=1797268225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
        b=s1OLt3POBfGNybymt/w839KGUgmq0jU3+cSXU87lj6Rj0Q+A/oKhCgV65qAnUqBMIZ
         IaIKuAnq7hmGMvfA0KAnk0Dv41ehZdhrazXhFArYTOD3VUJ05JG5xkxeKsMiFFZkEue0
         EcpocAT4mnWT6dvTO+1L+CGyoV/PHWF3MCHAHwMJ1eTY+YadeuE7OgriouZwjm8T/tkE
         ZFAnwLb4PjSXgzfnAzN1bIQElLLRAZfSYA3a6Bb//kBHa5cy8L4QX+dzBgs9JlC2CUC6
         IeNrPLgBv4xvcNyQ7doht02a6qdW8BCjsepFmGNhlvq+0PIWh9K/kgSs8xippnXGRrjP
         Bl9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663425; x=1797268225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
        b=hfNraaYFHtj5ik4PpGT5CQ2q40rZCWRK0qFjS+ClF2HZ1vWEP9Gh0JsrP3/jaBKcs0
         pANUNPSHSxHdG1xhGroP5yYrzNaEdnDhFmceeQ+CCwhq04FfX4GfNBHjpMvyDK00xJLx
         SKd9VERKuSlj+L4CyUQ3+49OaBZoKObrm6pWjtWih9ilW8Siut/3llet16KiKMNn6vGp
         xNK414AXo/3W/XL7KrjdmXnXDxd41+54hS2KTpZ01kc1job6rKrjC5+S0TGtgyGsV5UC
         ZCEodz+ujQbHyEVmy1rkOMhnZCKg2uJOEDOmraiiax3akDmrNLGTqSkXo3RBdVu9BGnD
         K+xg==
X-Forwarded-Encrypted: i=1; AL+hErGcsnv1TmpW+hqj28LULNRg7Jd3JYJT+EpaU5yD9DMxvEInDXNTRuOVxyMTMC1KRCuxUOrEEhvG@vger.kernel.org
X-Gm-Message-State: AB4q+uEMIIfAYmOkmHdlsQQ8Fg2uuiCN575I0PbuHl2hRV6wxlOv0GIR
	gbZoMBu6nlkihzZr7Qvt4gq6E/d9umt+HnQDMUb7dkr0awNUeWjGJPo3
X-Gm-Gg: AZFdTZdBZUhFXFPsRA/aY5bT18SElarL3f75yXc8QMbVKKW6c4MvkKKqn/Uc5wUVpkt
	h5kNNWx0oiokg91TIv7k74Ts1YjPvwV6kVZQhpaJjF6ZQtIC98WznrQzc22NwQ1kgPfVOEV//FU
	zXwlG6cy7A/Ub+Yc6t0cxUbEbNQ5pejdo81M/mrVWcBp+/0OFeFs8OV4nZUfi53aEsEbkYnJxZf
	lvTHitvj9x8UfNWw2Cee/R7xU0d8BAcqXohXFElUPrCfSiXN8SsX/clrIDdXa4jG2FstcUs8F9S
	GNydZWwE9zZb4mrXo3c4HA7RngcK4RKiy9C4Cn6PVhYP43lFt4IF5Gp1dHqBh6k71q/jMq+FfLI
	x+/1zdVdnfMOBCUiCiX6c0DW1200WUwQt5Fma+H+/xI9VBh8eJqQgOdvKrL8eO96j2IF+e83XET
	nGLW34XxiRWMdoCqczxrfep2wANCigGjj8Je/jedmAan9sYAqAXCfhIr+ULuA7kjk26zH02pS/0
	ewiXCixewUTU7IjCe5xumEOxzfj9zWYLVgMwOzInBBR2+dXgFMua+mwcxowt8BQztRLPMP+t/YA
	F5ugTH4qjAr8W4GU/dDtSVDuiw7FSUUfIQvxUxmhBPI34+nc8bnMdvwMJc4daP6LEG2yb/KdYet
	fPhkd49jaAywHJA==
X-Received: by 2002:a17:90b:2e49:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b5e06a0bd4mr9463724a91.31.1796663424462;
        Mon, 07 Dec 2026 09:10:24 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm106483a91.16.2026.12.07.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:10:23 -0800 (PST)
Date: Tue, 8 Dec 2026 01:10:09 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axbnSAfA_11t55jx@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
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
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>

On Mon, Dec 07, 2026 at 02:15:45AM +0800, Harry Yoo (Meta) wrote:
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
> However, if MGLRU is turned off after the deltas are applied to the
> parent and before offlining the child memcg, nr_pages[] stay
> inconsistent and will never recover. This also leads to inconsistent
> Active/Inactive LRU statistics.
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
> the sizes. Call it during reparenting even when MGLRU is turned off at
> runtime.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.

Thanks! I also found that recently, the switching part of MGLRU is
actually not behaving good in many ways (ruined hotness, malformed
shadows, long lock contention, premature OOM, etc..). I hope we just
get rid of that in the future.

And thing look worse when combined with re-parenting :P

> ---
>  include/linux/mmzone.h |  6 +++++
>  mm/memcontrol.c        |  1 +
>  mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
>  3 files changed, 55 insertions(+), 20 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 72ffb2959c4f..81d751ce2466 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
>  void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
>  bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
>  void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
>  
>  #else /* !CONFIG_LRU_GEN */
>  
> @@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  {
>  }
>  
> +static inline
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +}
> +
>  #endif /* CONFIG_LRU_GEN */
>  
>  struct lru_cost {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..37cfb0620849 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);
> +			lru_gen_reparent_size(memcg, parent, nid);
>  		}
>  
>  		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..63bdf6900aff 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>  	}
>  }
>  
> +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> +				    int zone, int type)
> +{
> +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> +	enum lru_list lru = type * LRU_INACTIVE_FILE;
> +	int gen;
> +
> +	child_lrugen = &child_lruvec->lrugen;
> +	parent_lrugen = &parent_lruvec->lrugen;
> +
> +	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> +		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> +		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
> +		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> +		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> +			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> +
> +		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
> +			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
> +			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
> +		}
> +	}
> +}
> +
>  /*
>   * Compared to traditional LRU, MGLRU faces the following challenges:
>   *
> @@ -4760,34 +4786,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>   * were skipped, the folio would stay behind on a memcg that is about to be
>   * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
>   */
> -static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> -				     int zone, int type)
> +static void __lru_gen_reparent_folios(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> +				      int zone, int type)
>  {
>  	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> -	enum lru_list lru = type * LRU_INACTIVE_FILE;
>  	int gen;
>  
>  	child_lrugen = &child_lruvec->lrugen;
>  	parent_lrugen = &parent_lruvec->lrugen;
>  
> -	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> -		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> -
> -		/* Assuming that child pages are colder than parent pages */
> +	/* Assuming that child pages are colder than parent pages */
> +	for (gen = 0; gen < MAX_NR_GENS; gen++)
>  		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>  				      &parent_lrugen->folios[gen][type][zone]);
> +}
>  
> -		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> -		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> -			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +	struct lruvec *child_lruvec, *parent_lruvec;
> +	int type, zid;
> +	struct zone *zone;
>  
> -		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
> -			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
> -			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
> -		}
> -	}
> +	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
> +	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
> +
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +		for (type = 0; type < ANON_AND_FILE; type++)
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
>  }
>  
>  void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  	child_lruvec = get_lruvec(memcg, nid);
>  	parent_lruvec = get_lruvec(parent, nid);
>  
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> -		for (type = 0; type < ANON_AND_FILE; type++)
> -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> +		for (type = 0; type < ANON_AND_FILE; type++) {
> +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> +		}
> +	}
>  
>  	for_each_lru(lru) {
>  		for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {

Looks good to me with the few nits from other replies fixed. Thanks!

Acked-by: Kairui Song <kasong@tencent.com>
