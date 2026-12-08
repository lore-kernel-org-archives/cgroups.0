Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697081;
	b=k9gTq6T5okQSNt75zew0TVXe84hJV/9NG8ejt7lfO93c78eFM7jou0q5VEeEGXlGHkSY
	 sb0oTs7gNWe3bJe8K2yN6KlxF0kZhcCBq3Vrg0c5uy7t2JU57FGPucDU3WK0uWRpfCMmn
	 o7cKv5tctM90TmCuT1yrVpqUiz/q4chBMgUxna0iIoCp6xGDt7jTH1dLvcp/BV+lI+XrK
	 CG6kjxcv5Z+KmNdKT4skf79q99CSuvcc2kFri/VS1XEg/3ECxjWkvovtZCpRhxTYJiBZl
	 9KA8HXa+EtRkbOOoobqaLkMzRc9EArtjmnlDaqL6l4NrPC1RVsfjQ0S1rzCEaag+UFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697081;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fyRXwL3IQf+YeIYarkHHAUm22b09rl+YW0GRObxxuHc=;
	b=eewNzsuW1KfB/2p+6kc4iKz2UOOLBdYTY2gK6GbnXH0ktGq6V0bvTSUh1zJdS0bOyzYA
	 MX0Yx84r8mEssbUHLoQeo8E9oA6mqoh7sPw/P1/wXWgzS7ecMrXgLJLyPz6Xj6LSafmlo
	 irvGK8bCn1JtF8raz5D1WPkjDpAG5NEdCTBIh/Gi+VZs3S77/hq1Y6tCObpXIFErYEg5k
	 i6Nw801USqBWVQ8hjVdzumfprzn4ePajdG82WMEqr8Ed3gpy30KnMek4soRWU0g2A77Yk
	 9EhTX28iv2Su5YGrNlCOuBIbbo67XZT6quCur3hh2LVLti/oUeKx6Q9PAeh1+I9CxjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mhYpEmkw;
	arc=none smtp.remote-ip=95.215.58.156
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE357606A32F
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 02:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE357606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mhYpEmkw
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JzZ0upLDLFOAVvApkb7nYgk6pAwm0CGIQ29pFcZRmRs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697078; v=1; x=1797301878;
 b=mhYpEmkwDsPWiz6Bp44/768pGT/ww7SlIml0bYQ7/pdXUYKGIiMqc+wTO34jomwR5e74R7dq
 TEq17Y+qLnLx4LrCf6X2a30l+OClHDK/lHGDLL9jkCPlHDMFGGwpXkJG4cX38yRTiAr3zMezlcw
 uC3U34P1AtZpWHema2nQssB8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7dc21864f9e5f396;
	Tue, 08 Dec 2026 02:31:18 +0000
X-Mizu-Trace-ID: 7dc21864f9e5f396
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7a4c877-5040-4d87-95db-eae9e95746ca@linux.dev>
Date: Tue, 8 Dec 2026 10:31:06 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
To: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <axctWWujs0DKWQF4@thinkstation>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Harry,

On 12/8/26 6:12 AM, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
>> updates after memcg reparenting") made the MGLRU page table walker apply
>> its deltas to the first non-dying memcg to make sure they are not lost
>> on a child memcg whose memory might have been reparented already.
>>
>> This implies that the parent of a dying memcg may have inconsistent
>> lrugen->nr_pages[] until the child is reparented. The deltas are applied
>> to the parent first, and then the child's folios and nr_pages[] are
>> moved to the parent at memcg offlining, so the stats become consistent
>> again.
>>
>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
>> offlined while the child memcg waits for offlining with its deltas
>> already applied to the parent, nr_pages[] stay inconsistent and will
>> never recover. This also leads to inconsistent Active/Inactive LRU stats.
>>
>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>> child (it triggers even when MGLRU is off) due to a non-zero value
>> in lrugen->nr_pages[]:
>>
>>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>>    Workqueue: cgroup_free css_free_rwork_fn
>>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>>    Call Trace:
>>     <TASK>
>>     mem_cgroup_css_free+0xc0/0x190
>>     css_free_rwork_fn+0x121/0xfa0
>>     process_one_work+0x98b/0x18b0
>>     worker_thread+0x4e6/0xdb0
>>     kthread+0x314/0x3f0
>>     ret_from_fork+0x5dc/0x770
>>
>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
>> off at runtime.
>>
>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
>> during reparenting. This means __lru_gen_reparent_folios() will now go
>> through all zones, but the reparenting path should not be frequent
>> enough for that to matter in practice.
>>
>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
>> Cc: stable@vger.kernel.org
>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>> Acked-by: Kairui Song <kasong@tencent.com>
>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>> ---
>> This was found while testing Kairui's MGLRU-FG v8 series. The series did
>> not introduce the problem but patch 7 made it much easier to reproduce
>> the problem as it exposes a new path (folio_mark_accessed()) to the race.
>> ---
>>
>> Changes in v2:
>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
>>    - I was able to reproduce the issue (quite artificially by inserting
>>      delays) without disabling MGLRU and confirmed it's fixed by this patch.
>> - Collect tags (Chris Down, Kairui Song)
>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> 
> Now Sashiko looks happy, good.
> 
> I'm bit less happy because I feel like I'm overcomplicating the fix to
> optimize things prematurely.
> 
> This should do the job.
> Or did I finally lose my mind?
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..5f067a8e7e42 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>   			lru_gen_reparent_memcg(memcg, parent, nid);
>   		} else {
>   			lru_reparent_memcg(memcg, parent, nid);
> +			/* MGLRU may have left nr_pages[] behind */
> +			lru_gen_reparent_memcg(memcg, parent, nid);
>   		}
>   
>   		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..26f05db685c9 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
>   
>   	for (gen = 0; gen < MAX_NR_GENS; gen++) {
>   		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int child_lru_active, parent_lru_active;
>   
>   		/* Assuming that child pages are colder than parent pages */
>   		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>   				      &parent_lrugen->folios[gen][type][zone]);
>   
> +		if (!nr_pages)
> +			continue;
> +
> +		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
>   		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>   		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>   			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>   	child_lruvec = get_lruvec(memcg, nid);
>   	parent_lruvec = get_lruvec(parent, nid);
>   
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +	for (zid = 0; zid < MAX_NR_ZONES; zid++)
>   		for (type = 0; type < ANON_AND_FILE; type++)
>   			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);

This version works for me, and it's indeed simpler.

The commit message needs a corresponding update — for instance, it would
be good to explain why the !nr_pages check is placed after
list_splice_tail_init()?

With that:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

> 
> 

