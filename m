Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039803;
	b=F0D3LgBTTwj0+0N6ZgIFJgT2RMzABmwpsiEJGokYOivmaW2AbprxVBDgrU0tY5VaTNzD
	 ueOwJrUyzIdLn0KwLuWwhXoRCDYcTyC5xlmyRttH8gSrWtiLukMiwGsdQJo/XITcgH34Q
	 CHnMmTCtlj6EOq0x4YjV6zp7dL4V9AxzYhKG51/Cmx9XJUF7E4NCPYDvBh/TYmlP0DyrV
	 7WW1z/zzRoYg81dZ0w7PkzD6Yj3UIM3dSoc3JcTbLhzqze9IrwIO3hKJGf7b+wq40dn5J
	 2ANbX8KPiGSJCxy4Re+noRUz2IYyPLKnTwTCozy6dwtMRVs4D3IFIPnt0qvcFGkhfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AhYZUku7bPFQv1d1Oqxorqq673fLTN7+CNphe5d83e4=;
	b=N5nt0Q2z3A1RyrypxIUQYny2qeFp2fBk+mKxJLd+ZefIlgrOAy69duQegAJiV4VpEo1T
	 z0YQ9KX/rWrITTBX/CwvQ33OaRaEdrNIrASCohlPn7GDCCxXtLKWzlekhmuGfJe/JJbs/
	 KmZbwGf3Qu0b9+FcR8ZwxwGOpc8BTnhCKaMpH2QmqcufS4mYXcPaIBnDwqma40GlI4GkG
	 6MayRJklwjMrPm/eLT3wwi1hA21sUWVGxUFOHT9ZjiI6foQqnH9xFu2Xka4t7GqeKqUTL
	 R4p1sut6ADVVorAs1ZWIqJSGxmH0XmckkVJjkB+o9sgM+cCFbHyjjJ09zFc63+ivTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PINcALOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD803606A31A;
	Sat, 12 Dec 2026 01:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PINcALOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850391F00936;
	Sat, 12 Dec 2026 01:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039803;
	bh=AhYZUku7bPFQv1d1Oqxorqq673fLTN7+CNphe5d83e4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PINcALOmjzAB5NUeit498q1Dhun6L7wtLuRXLM1DPpmj0nFq1LjVYj31cqRI9koLK
	 zw1HEGEv5rJtan9bUS14/yS1p9P0qI1vDvFy4C7Nba17L6y+PM2xi5IpwgQeYxTrBH
	 nIwfl9zF36tILIs55rN4X73cRc5Kcq7OBUqrCjMzIuiU5eF9/2K3lNRtVlea+I6/CN
	 2dvMPkrW9/otgZj+uT+bptA7P+1qM6hMZEX9OWWQnk24rDufdEGxvWbqVl4sQGCGY3
	 2MOohDwH8IpScZsc2EBqEK3CByDoqsFciOuwI89juEqDKdKQgBiZRIbxr4yH61MLtj
	 NorTxRBOhUBWw==
Date: Sat, 12 Dec 2026 01:43:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Muchun Song <muchun.song@linux.dev>, Hui Zhu <hui.zhu@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axykLT7fJrLzXBG4@thinkstation>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
 <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
 <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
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
In-Reply-To: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>

On Fri, Dec 11, 2026 at 05:15:17PM -0800, Yosry Ahmed wrote:
> > @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
> >  static inline struct mem_cgroup *
> >  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
> >  {
> > -       /*
> > -        * Fast path: the caller holds a reference to @memcg, so reading
> > -        * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
> > -        * is only needed to walk up to a non-dying ancestor, which
> > -        * happens only while a memcg is actually being offlined.
> > -        */
> > -       if (!memcg_is_dying(memcg)) {
> > -               *rcu_locked = false;
> > -               return memcg;
> > -       }
> > -
> >         rcu_read_lock();
> >         *rcu_locked = true;
> >
>
> Do we still need to keep rcu_locked around?

No, we don't need that anymore.

7ee68fff2ba67 ("mm: memcg: redirect stats updates of dying memcgs for
all hierarchies") made it unnecessary.

Sounds like a good follow up?

-- 
Cheers,
Harry / Hyeonggon
