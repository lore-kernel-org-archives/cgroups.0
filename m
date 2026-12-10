Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944700;
	b=kSdA/Lx4PQf0drRun66fYwGsA23aiv57lz6gttGwjN+bPjH8XEQQpDkk/28bB3aAFu4z
	 utCdWH4nwY7p1yXQwEtrMiC2NFPqMCYAwda5wjHMrA8awUHw8iK6nJMRwEfEssyYPzJxi
	 J12s3oYca49q/RISplR7prEUHohv5BaYm7gSrQhOPrnC9Aj1auVijtN6Vlcrfj0zvSpO+
	 sXQZzHCUa2aFBZl5x2kbJIggnQypr3r9cuRlYaxCIB2ZesCqehkaKqiNH7oSTEXgV8in/
	 cSXGHaFm+bg40AD9gdGgjTT+tSDyGvOxSwIIakRATrruUwU+XpNWdAF4foJEgfDPYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DZuoAOXHi1CsDq62EFfXK3cJMUDw5J6FHXO9kvWQR2w=;
	b=fxfXgAj4tC3sfRY6I39cU1NphzDncJzMH7h7xHDI3mypbe9jIi0BHU0KOfRNKftkJBJi
	 K+PZAdf0SGMTwaZ71uH3GRzP0L0GO832lT4V27K0B5BK+TKGgPcARgelQl612eupsnz+R
	 s1xkcV3flhcqtlE0/EzzH9JEmZ/4dAUDxlLI3IvVTmewwyn2XVvLfoOjPmpwGrYfaeTxe
	 mpoF3skmguefT0YgEKfVSdiBcNOIyBDFMQiyook9nhHVIRBNtogQrXKoap+05y98vBye/
	 wnN/wuFaNa9Y1dLoPJgJPm1TMBgTm+sz/RhQZOIFifgl2LNOYUEDelJgaJKfmwLGy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lf82Z7ni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFE3606A31A;
	Thu, 10 Dec 2026 23:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lf82Z7ni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808301F0092B;
	Thu, 10 Dec 2026 23:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944700;
	bh=DZuoAOXHi1CsDq62EFfXK3cJMUDw5J6FHXO9kvWQR2w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lf82Z7niGTqDoQQvZ+XWyOpSlbZoO/xLOEvMSRWVDsNkMGrGp/yIDNPv9DwNOnWdD
	 SMj9EthQMsnuYV0e7Or4oTKR6CXkz9eYxg34YXT7jIJGU4JBNCQu6HsjANQy9A5UYN
	 rJqVUBcHfOUV+i6k9hJMVQQDeQhbWTRxzII95qN2/EW5gExeHxu4G5m2tO15tBM9Ee
	 la1BMTkrrV5Gc0sF2vL2rCRdtNXyK7KEARpEHJE4lLkxuR3z7mSGnRvuutPkJGALCY
	 Wc3N/8FgpLsnNd2YnsmglvcV/2kzx5315uGEjQjswReRzvSvRel7uSRdT3kwcmZ8XJ
	 4C8ZsDGWo3szA==
Date: Thu, 10 Dec 2026 23:18:17 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsytMmZ53HZ92J7@minisforum>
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
> ---

FWIW,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
