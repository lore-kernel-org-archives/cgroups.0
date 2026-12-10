Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941630;
	b=vuLnydKRrnw6Uyptt3pLpxHgGFkH3vMKqOY9P5T7VM8G7jEuTl1RhLV7SWnzFibexab+
	 ZW9AdYo8qOacxXkhg0FtiPtIx0vlu1zzNG3ZwrEOnTNZ2ZE0p9jsD0WIEkL8IeCqTZz/S
	 B4Qnw6PfoqiJCPICiGryf+M0CN1QgqI+jPjN5/db4yaDr6rDsiw8FZBaD4UQsGE03XmNj
	 2NTy5PI9+2PTCFK9/V1JXIerfyUUg2Fj1wLR9VQb+DGftMtcxaYz8WhJWOfHaQQEs8U3+
	 WjwJUtHiIKE5kkpzIkEXYv5rLTeXbpAaRn0RpUmByKZ9I7MjNFJTBu1DBsYxmEHhR5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941630;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+RuICpwb0ZS3dN2abAP4V2dDRkkY6qQ2FETcjOyf3VQ=;
	b=KJ/VNXsVUw52NaLETopjkazdxZvEvssZAZDoPjZj40WR4k7KF4MWhZTrMbhT946f7Cxe
	 Y9zstTShdynfvTpNapb2+Y4Ooyby6OBKapmy52QXWo/SLaBagL7QMkhZzHAlh2+XqunU9
	 oZhs8MN/vIc3F49eDt2iL5gEQP4r6mCIl30MmGItBt6+X8FDPwJ01I5LTWWSXuB1ZDQi+
	 fSwDEaho3OIblpOLP6WNtOfhIoR6JalZFqSGpk5/RxUlyV14vavbK6PHZQ9ufS+cLTawl
	 CvoXN6aCbZe9SKfq83ewNEzURQc18GmbgxtZ40v+Rm6bfn33SFiQEbarZ7BmwFPTung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jt8qsYUI;
	arc=none smtp.remote-ip=91.218.175.165
Received: from mta0.migadu.com (out-165.mta0.migadu.com [91.218.175.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3834A606A31D
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 22:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3834A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jt8qsYUI
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fLLplqh5tAgXmCu28EY0VhxPCj/jSipHVEImPcmvJQE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796941628; v=1; x=1797546428;
 b=jt8qsYUIvMDozPCs7TsSQFDj9TRO7YTT+v2KZb8p2y2tv3Ie/IdarRHIHc0Df9MyAkbYaCGX
 d8TVsXdPVdzKOE13PfO3umEFx6yfwAERXVz4L78GQnT6+hokSx3RnwZEmqYEVWJauU+7CbPaUfm
 8RPtxxum81fcAdSYocrzXuuU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8cb52097941eeacc;
	Thu, 10 Dec 2026 22:27:07 +0000
X-Mizu-Trace-ID: 8cb52097941eeacc
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 14:27:02 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsnHwIEFfc3626_@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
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
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>

On Thu, Dec 10, 2026 at 04:38:55PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> 
> The dying-memcg stat redirection relies on a synchronization
> contract: an updater that observes !CSS_DYING must land its
> per-cpu increment before reparent_state_local() moves the local
> stats to the parent.  The original code held rcu_read_lock()
> across the check and the update, and the css kill path keeps at
> least two RCU grace periods between setting CSS_DYING and
> reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
> which drains any in-flight updater.
> 
> The reverted commit dropped the RCU lock from the fast path and
> only disabled preemption later, at get_cpu() inside
> __mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
> between the CSS_DYING check and the update; the context switch
> reports a quiescent state, the grace period completes, and
> reparenting runs before the increment lands.  The delta is then
> stranded in the dying child and lost permanently.  This affects
> local stats only (cgroup v1 memory.stat, lruvec state_local/
> shadow), typically via workingset_refault(); v2 hierarchical
> stats uploaded through the rstat tree are unaffected.
> CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
> schedule point in the window.
> 
> An alternative fix was attempted: move get_cpu()/put_cpu() into
> the helper and preempt_disable() before the CSS_DYING check, so
> no quiescent state can be reported between check and update.
> This closes the race but regresses the fast path.
> 
> Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
> PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=y, classic LRU
> (lru_gen=0) and preempt=full.  Correctness used a deterministic
> A/B race test: a debug patch widens the check->update window of
> workingset_refault() updates and counts increments that land
> after reparenting (debugfs "stranded").  The optimized kernel
> stranded 50/50 rounds (positive control); the preempt_disable
> fix stranded 0/50, confirming it fixes the race.  Performance
> used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
> loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
> order to cancel drift.  The fix measured ~1.2% slower than the
> optimized kernel and ~0.5% slower than this revert (1172714 vs
> 1178173 pages/s).
> 
> The unconditional rcu_read_lock() restored here is only a
> nesting count under PREEMPT_RCU, so reverting fixes the race at
> lower cost than the preempt_disable fix and avoids its
> overhead.  Revert the optimization.
> 
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
> Cc: stable@vger.kernel.org
> Reported-by: Muchun Song <muchun.song@linux.dev>
> Link: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
