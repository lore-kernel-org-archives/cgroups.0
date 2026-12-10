Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944495;
	b=3fHNL06etx1vxy814z8Df30R+4RLomQGxSXtyRsOK4rvpif8CyxgRV11yz+jwXPsRDY2
	 /Y+eWbTH1eURnilncC2vhyJkCrz77w4GXoKcq3h1eX5VhKJ1s2Cq2oh7RvPRvDSyB+42v
	 lUm+16/GqOyCOj12pWwSoEOTbBhiYI7xUA8Yyvs2z1Ih6FHyynYibedeCXvfg8T56ToGV
	 T6dMi6FCygWEpvAkQP/1IFuNnMNlVSC6Y0aO/8HgYPdQwurB6piZpPHy6aF6bqLVxN9wV
	 NEmeaWjxahw1ehMoCKLZX0hYXpUChymPhR0Imu0/73UPgmXQrIXQLix+/mDA2WO/CIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I4Pp2gq1Hh+hjfo8rwJ3eJono7bz0eZEZR4SuTn0/IA=;
	b=Ao5OLgQaWZKqY1WGlhnhNdM38sMa5UrySEQTHuSiZSkwOr158tl3l8esSIXqN0yaJuA5
	 S6qJBJonPT2MBcgx1r6TJ5tGPckggbrWtvcWsYfQGBNLyt0Z0d+MklwiAIYJC4hWuvo0p
	 ZNMgdgmwppNPPnzW5Q0E7jtIS01NxyTrO+ieY5RPYBGKPhgd8B3VA62g/gHtom8LPx6TA
	 PyeUq2cMk5xTV3C2uXswszKpVQFvKrQowGZ322ep2ejfPkzS3OzHMZJvEgUCt852XqsIM
	 UgF7wAQhmIFqzCp9+3riMStUXWr6ZynhXfH06p7B2b7CCG+G85OAwbemPBYyZxFbFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOXKqA4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B83606A31A;
	Thu, 10 Dec 2026 23:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOXKqA4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2301F00A11;
	Thu, 10 Dec 2026 23:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944494;
	bh=I4Pp2gq1Hh+hjfo8rwJ3eJono7bz0eZEZR4SuTn0/IA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JOXKqA4JA39jwWPKNs/Re78BAvOATnZJEvOMnqV55z7qrnXV0k8hA11HZEJU+Lkbg
	 1k6uSEdPAfRs+pStW469ze+ncfxDdjIyj0Q9HKxX99A9qUFnYPHwTSe+IS7/0F5Mkq
	 +abLKoysmpsHGkhyd9iNw9URAQVFuvu+Bsmh/9RgKPfFXrIRgjL7QkSDClWZCOwoSf
	 Y7Yq6CP1zQPRR/y4knXMANeJ0KvGdqNlboKqL/a1NCqE/NLH9rAUwXf/4bF9Y3aL4z
	 /RMfu0bkFIxjBBehqYrVs6Zmm7x93TMxLXfxazUcgBKie5lrC/ml4zWMT1h0SkRG14
	 001GicYMRtgJw==
Date: Thu, 10 Dec 2026 23:14:52 +0000
From: Harry Yoo <harry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsZJTp9BJ0sccsi@minisforum>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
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
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>

On Thu, Dec 10, 2026 at 11:39:41AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
> > From: Hui Zhu <zhuhui@kylinos.cn>
> > 
> > This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > 
> > [LLM-generated eye-glazing wall-of-words]
>
> argh.
> 
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
> 
> The first thing we humans ask is "why should I care".  So tell us! 
> Right there in the first paragraph in three lines or less!
> 
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:

Not one of the recipients but...
I refined it a bit, please feel free to take some of it.

------------------------ >8 ------------------------
This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
not dying") assumed that the RCU read lock is only needed for the walk
from a dying memcg up to a non-dying ancestor, and skipped the RCU read
lock when the memcg is not dying.

The commit overlooked that the RCU read lock is required to guarantee
that non-hierarchical stats are reparented and do not get lost. As a
result, it broke the ordering between stat updates and reparenting.

The sequence of memcg offlining is as follows:

  1. Set CSS_DYING
  2. Wait for RCU grace period
  3. Do reparenting via mem_cgroup_css_offline()

Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
this guarantees that either:

  1) the updater sees CSS_DYING flag and redirects it to the first
     non-dying ancestor, or

  2) the update is applied to a memcg that may be dying, but if the
     memcg dies in the meantime, RCU guarantees that the update
     completes before reparenting, so it is reparented correctly.

Without RCU, reparenting can complete between the dying check and the
stat update, and the update is then lost in the dying memcg because its
stats have already been moved to the parent.

Revert the commit to ensure non-hierarchical stats do not get lost.
------------------------ >8 ------------------------

A pointer to the past discussion...
https://lore.kernel.org/linux-mm/wvj4w7ifmrifnh5bvftdziudsj52fdnwlhbt2oifwmxmi4eore@ob3mrfahhnm5

Yosry Ahmed wrote in that thread:
> What prevents the code from obtaining a ref to a parent's memcg before
> reparenting, and using it to update the stats after reparenting? A grace
> period only works if the entire scope of using the memcg is within the
> RCU critical section.
> 
> For example, __mem_cgroup_try_charge_swap() currently does this when
> incrementing MEMCG_SWAP. While this specific example isn't problematic
> because the reference won't be dropped until MEMCG_SWAP is decremented
> again, the pattern of grabbing a ref to the memcg then updating a stat
> could generally cause the problem.
> 
> Most stats are updated using lruvec_stat_mod_folio(), which updates the
> stats in the same RCU critical section as obtaining the memcg pointer
> from the folio, so it can be fixed with a grace period. However, I think
> it can be easily missed in the future if other code paths update memcg
> stats in a different way. We should try to enforce that stat updates
> cannot only happen from the same RCU critical section where the memcg
> pointer is acquired.

I guess we need either a comment for sashiko to look at this or a debug
check to enforce this. It's easy to break this by mistake :)

-- 
Cheers,
Harry / Hyeonggon
