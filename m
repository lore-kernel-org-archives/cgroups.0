Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611993;
	b=NMx+Wvlc8hdjJ1WFUTZRadDxG3oR6qR/AP0sgjq+Snccn0gTbLbtKDqRxq6omCWCGArz
	 OyKkx2+DLO7AZmkko8XiIR6K3KIgC6DmE7JbCZq8qDhhmpOnq///x5ThNTfg/L3pIj9ZF
	 yJrr+YN7TQr4waG3L41lOUb0TT3+2sTzdX2ul2D+80+VkVBhkqWoQ6GMCZqIugynOnBKp
	 rJP+S91JKRDohSJ1svuo3FWAawvDbWzeT/32wUfJhuE9qtzpYSqxhPIsjGceAhTLplUJA
	 ehB7K92U8vswuw92yB1c2fp+Sx21u6/BlrqWvaYTRmsk4mZk19Z7D9OwDWn2tNfhTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611993;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IMMQpYJQgKL/wyFwkHUE8Y35CJ5wDb9OnWcrhnNxtK4=;
	b=D0yTyBqSi4S0Lm7bCPZoMeC9hKWjjqkKLPgwWbsFCZ4DZol+BAznT1WES9KmMspyVD6I
	 MQoSml+AcFKWNSHqG5YnyIQBEs7VcKc0sH61H3X5DEjjLpilDXLWNwXM0S3ZpE6mlV/I6
	 77qIlGydeMVu/Bc9egptTI0gQ/MRe65uDEhd0CEbJ6ljq7icDxNAtbB1zkUFOGpya6hOZ
	 qn0Sr9p/U7QztbEz98GJUkuJwj9zk2LZnpyOUtO0FGPBwjsNUCve0qkN2VzqseN8Fj6xZ
	 /094O6yJDCz+ZtyjRjFh6QIaYx84VVZA2QrF+P8LdOPGV7wLknxNtgTSIHux6sJnPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cUGqnFlE;
	arc=none smtp.remote-ip=91.218.175.248
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0231D606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 02:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0231D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cUGqnFlE
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V5AvP5IJH2YAQbbd3lwe3UndmlXBYIshAXL/oXv8n20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796611991; v=1; x=1797216791;
 b=cUGqnFlEW7+1ipcUif37qj6CA2z8rH97W1XYzOxmIUOoCT0xldX4wyy630dqefyxysxQ5lCZ
 yM9qQ2yKcufL9ElgyUyj7qIr0gnsnmy/MpYqLjqCo0p+0C9NFalwqb2PlvqMRdqPRJD9BiIPIl5
 KQiSEje6zcAdY9FqEgX0BQkI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 272a7f10e42a433e;
	Mon, 07 Dec 2026 02:53:10 +0000
X-Mizu-Trace-ID: 272a7f10e42a433e
X-Migadu-Flow: FLOW_OUT
Message-ID: <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>
Date: Mon, 7 Dec 2026 10:53:05 +0800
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
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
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
 stable@vger.kernel.org
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harry,

Thanks for fixing this!

On 12/7/26 10:15 AM, Harry Yoo (Meta) wrote:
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
>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>    Workqueue: cgroup_free css_free_rwork_fn
>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>    Call Trace:
>     <TASK>
>     mem_cgroup_css_free+0xc0/0x190
>     css_free_rwork_fn+0x121/0xfa0
>     process_one_work+0x98b/0x18b0
>     worker_thread+0x4e6/0xdb0
>     kthread+0x314/0x3f0
>     ret_from_fork+0x5dc/0x770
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
> ---
>   include/linux/mmzone.h |  6 +++++
>   mm/memcontrol.c        |  1 +
>   mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
>   3 files changed, 55 insertions(+), 20 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 72ffb2959c4f..81d751ce2466 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
>   void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
>   bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
>   void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
>   
>   #else /* !CONFIG_LRU_GEN */
>   
> @@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>   {
>   }
>   
> +static inline
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +}
> +
>   #endif /* CONFIG_LRU_GEN */
>   
>   struct lru_cost {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..37cfb0620849 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>   			lru_gen_reparent_memcg(memcg, parent, nid);
>   		} else {
>   			lru_reparent_memcg(memcg, parent, nid);
> +			lru_gen_reparent_size(memcg, parent, nid);
>   		}
>   
>   		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..63bdf6900aff 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>   	}
>   }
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

Do we need:

                 if (!nr_pages)
                         continue;

With that, the common "this memcg never had MGLRU pages" case is a pure
read, and the redundant lru_gen_is_active() evaluations in the loop go
away as well.

Thanks,
Qi

