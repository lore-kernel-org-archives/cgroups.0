Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577621;
	b=gF1LpchQ9zgNasUZLVmvkRNNnyypDXSR24xalmlEvZ8Mdy+zw7aoTiYjuUSjzBOCTNgV
	 Tx+qsG03icq0GJjXsMSL26rfhVCitPxQ13B8SNICE6ice1kvFtCGMrVonePxnehhk30HP
	 VtsmzITwYdxyOyOLSJBsFkNmowYQXUWO6IZGKqH+4/3eRCHUEvUIU88UsxP0oqhDVGADg
	 gRMAKf6Cesp3yaS/EwKBrW/dQ8ROSR3hK63dp7FMalQoJzSdplXva3/IA1kDtRraTjhBU
	 XSMsqWxV5OU9LM9NYe38N0cR2+qCiNRR/byOtAWxK7WQ+yAl5P5UkLsRXgMM/wIMlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=CB8xg8CcDFxPGCXEZNRfVlPdEubq5kTlFXq5txmyL68=;
	b=A3md++TN8wEZGdSkELDvZyWe/D+dhnxxnYkKMc2Tsm6QYFwE1Fzq2yM6uEQMHPnVx7gc
	 gBptttfgPQVHvU5ZXJPAwE7cGJ5BUYwQzBDMzwsCOHEHyKIYRYEzNY1Q+E/N3aIBku1tN
	 5lnU1PILbJSY+V1LqUNq77T0kvwi+BRnqmWikv3GwOZc4ab1Zf2Ff+UjnvcR5E2JciqUQ
	 yNSaEiYjr9QUeZQrtGe07bTQ9ioPnY27kN3sSgloCKnysqsHnwbu11BdXewovoCBVCND5
	 vOcDawFk5NhUNJrn7gxWt1XIg4iquDrDugZwwDBJA7VUugEKfBB2owQAhuvQLtAZRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IztK6HsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C783606A31F;
	Tue, 29 Dec 2026 20:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IztK6HsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874FE1F000D9;
	Tue, 29 Dec 2026 20:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577620;
	bh=CB8xg8CcDFxPGCXEZNRfVlPdEubq5kTlFXq5txmyL68=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=IztK6HsDXnkqQjykc2gRJSGnGH17lXLGZsJwgHBcpCkQtVKuM0O+Xb7qcPFxgS4hc
	 jElEd1vovPSMPWZqEBg6hb9HTzUBfEFCQ4pXsEFfbQR2n5Ncn9e1iZlVM5JzP7Ne7S
	 n2/o8MSLgoUJ5siPIgHRPQra74EQRCp64BBjP8TQoR4bGQHB2UBJMeGujrYyWzoe2s
	 pWDn14CATi/IbDEKxcA66SwhTsEqeSjal0b6Hws/Hh4DpWpiv40cVG5ZZZjZRYCbp0
	 SBd6UM+IeQircPe3OkcfY7BlT5yZXkCPmbl3WAOx+RdSTaBpxc/1RtmCpVssatA96O
	 HrSfJ7Cyy+hkw==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>,  Robert Kolchmeyer
 <rkolchmeyer@google.com>,  linux-mm@kvack.org,  cgroups@vger.kernel.org,
  Shakeel Butt <shakeel.butt@linux.dev>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun
 Song <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	(Andrew Morton's message of "Tue, 29 Dec 2026 12:35:32 -0800")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 20:53:40 +0000
Message-ID: <7ia4zetnrep7.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andrew Morton <akpm@linux-foundation.org> writes:

> On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
>
>> This is an interesting side effect of the change. Pcp charges live
>> longer because multiple cgroups can cache at the same time which is
>> obviously good for performance but more caching also means more
>> consumption. As Roman said in his reply we do call async drain_all_stock
>> when we see a memcg over the limit. I believe the right thing to do here
>> is to wait for those flushes to finish before we are getting too close
>> to OOM.
>> 
>> Something like the following should help. We need to think deeper when
>> exactly to wait for those syncs. I have chosen to do that before retry
>> logic. But we can certainly conclude making it sooner. Or maybe even do
>> that synchronously for the try_charge path. Waiting for all cpus might
>> take quite some time so I would prefer to do this in a real slow path.
>
> $LLM got upset at this change:
>
> : I'm concerned that drain_all_stock() can simply return if its
> : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> : memcg is being drained.  The caller sets drained=true anyway, so
> : wait_for_stock_drain() can end up waiting for work which was never
> : queued.  Particularly relevant with lots of small memcgs running
> : into their limits simultaneously.
> : 
> : Similarly, schedule_drain_work() skips isolated CPUs.
> : 
> : Also, wait_for_stock_drain() can perform 17 additional scans of all
> : online CPUs and both sets of stocks per unsuccessful charge, even
> : when there's no outstanding drain work.  And a successful flush_work()
> : doesn't necessarily mean that any useful progress was made, yet we
> : retry without consuming a retry.
> : 
> : memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
> : synchronous dependency on that workqueue from the charging path,
> : particularly when charging from a WQ_MEM_RECLAIM worker?
> : 
> : More generally, this leaves us with inflated memory.current, potentially
> : premature memory.high throttling and unnecessary reclaim, as well as
> : the separate OOM path in memory_max_write().
> : 
> : I wonder whether we should be looking at the amount of caching itself.
> : With 64k pages we're permitting up to 4MB of unused charges per CPU
> : for a container with a 50MB limit.  That's rather a lot.
>
> One problem is that try_charge_memcg doesn't handle 64k pages well,
> mainly because MEMCG_CHARGE_BATCH assumes 4k pages.  A batch is 256 KiB
> with 4K pages but 4 MiB with 64K pages.  This affects charge caching,
> memory accounting accuracy and premature reclaim and OOM kills.
>
> I reproduced Robert's oom-killage and when looking for a minimal
> backportable fix I came up with the below patch.
>
> Problem is, it has "reduce oom-killings", not "fix".
>
> There are two interacting problems:
>
> 1. Excessive charge caching.  Unused per-CPU charges consume too much
>    of the memcg's memory allowance.  The below patch reduces the
>    maximum cached charge sixteenfold on 64K-page kernels.
>
> 2. Asynchronous stock draining.  The charging task can exhaust its
>    reclaim retries and invoke the OOM killer before the remote CPUs
>    return their unused charges.  Your patch seeks to address this.
>
>
> And that's as far as I've got.  I'll have a poke at 2: today.
>
>
> There's also this:
>
> : Potential performance degradation on large machines.
> : 
> : On 64K-page kernels, the frequency of page counter updates during
> : sustained charging could increase sixteenfold.
> : 
> : The concern is cacheline contention on the shared page counters,
> : particularly with many CPUs charging into the same memcg or its
> : descendants.  Emulated guest testing cannot adequately establish the
> : magnitude of this cost.
>
> Which I've yet to get my head around.
>
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memcontrol: reduce premature OOM kills on 64K-page kernels with many CPUs
> Date: Mon, 28 Dec 2026 13:25:00 -0800
>
> Small containers on 64K-page machines with many CPUs are OOM-killed while
> using little more than half of their memory.max.  Robert Kolchmeyer
> reports that after moving 72 to 352 CPU arm64 nodes from 6.12 to 6.18, a
> container with memory.max=50M was killed on 96% of the nodes within 24
> hours while using about 29MB.  memory.current averaged 282MB where 6.12
> showed 78MB, with memory.stat unchanged.  Anton Kuchin reports the same
> for small Kubernetes containers [1].
>
> try_charge_memcg() charges MEMCG_CHARGE_BATCH (64) pages and
> refill_stock() leaves the unused ones in that CPU's struct
> memcg_stock_pcp.  They are counted in memory.current but nothing uses
> them.  With 64K pages that is up to 4MB per CPU for one memcg, or 288MB
> on 72 CPUs.  Before f735eebe55f8 a CPU cached charge for one memcg, and
> the next memcg to charge on that CPU took it over.  Now each CPU has seven
> slots, so the charge left behind by a task which moved to another CPU
> stays much longer.
>
> Size a slot in bytes.  MEMCG_STOCK_HIGH becomes 256KB, which is what
> 4K-page kernels have always had: 16 pages with 16K pages, 4 pages with 64K
> pages.  try_charge_memcg() charges that many pages and refill_stock()
> caches no more than that.  72 CPUs can then hold 18MB for one memcg.
> Nothing changes with 4K pages.
>
> A 64K-page kernel now updates the page counters once for each 256KB
> charged instead of once for each 4MB, the same as a 4K-page kernel.  Page
> fault, file and TCP tests showed no measurable slowdown, but they ran in an
> emulated guest, which would only show a large one.
>
> In a 32-CPU powerpc64 guest with 64K pages, the unused charge for one memcg
> dropped from 126MB to 6MB.
>
> The test also hit a different problem, with and without this patch: since
> 1aa43598c03b ("mm: remove unnecessary calls to lru_add_drain"), pages freed
> by MADV_DONTNEED can stay charged in the per-CPU lru_add batches, which led
> to OOM kills.  With MADV_COLD added to drain those, OOM kills only
> reproduced when the drain_all_stock() work was delayed.  This is the number
> of runs with an OOM kill, out of six, with memory.max=50M, 40MB in use and
> 32 threads faulting in and freeing one page each:
>
> 	delay		before	after
> 	none		0	0
> 	1ms		1	0
> 	10ms		4	1
> 	30ms		6	3
> 	100ms		6	3
>
> MEMCG_CHARGE_BATCH is left alone, unlike in Waiman Long's patch [2].  It
> also sets how often memcg_rstat_updated() and memcg_vmstats_needs_flush()
> flush the stats and how calculate_high_delay() scales the memory.high
> penalty, and those should not change here.
>
> Not fixed: try_charge_memcg() calls drain_all_stock() once, which only
> queues work on the other CPUs, and it can reach mem_cgroup_oom() before
> that work has run.  The kills in the "after" column are from this.  352
> CPUs can still hold 88MB for one memcg.
>
> Link: https://lore.kernel.org/427fc2b7-34d0-487e-b72c-d5182c6ac6c8@nebius.com [1]
> Link: https://lore.kernel.org/20260320204241.1613861-3-longman@redhat.com [2]
> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Closes: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Waiman Long <longman@redhat.com>
> Cc: Anton Kuchin <antonkuchin@nebius.com>
> Cc: Joshua Hahn <joshua.hahnjy@gmail.com>

This looks good to me!

Acked-by: Roman Gushchin <roman@kernel.org>

The only thing, after applying this MEMCG_CHARGE_BATCH is not charge
batch anymore, yet it's used in several places. Probably deserves a
follow-up renaming and cleanup.

Thanks!
