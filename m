Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339142;
	b=5qElT4SRpXZ2tooauOMHLFVMjVxpq9ETh2L0cu4m/wnvOfSdh768pvOBUQAaOY5Eplp6
	 cSX1J4i9DTw0ZDqsPQOx/v/mY7qZ2B2h7Z0KwJNKDcMsE8qCVJnLUM0pIVOWf1htgMbLG
	 1yloI/9rWqagZzgjdgXuiXrfpZYuRXCemK3v7DIyJ9uIEVj0/8jZ85HAmjPNzC1DBf7SE
	 WI6/Pbu27LDQeOnVlHeR0RF/Du5Rqh1grjXOR0/u/uTzCRJYCyLYwKgAFDnHfFb512v+M
	 iMjP3Mk2TZilRjxA2ohZPk5K1ZNS2R+O5yR5h4z+p6sXXCJtje/1ctnM9QfcvpoaPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339142;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=yiI7zPPbukPOmCB9N1I82tFX8U8K3MLTVCp5BmO1dh4=;
	b=LAbCxdokEaKTMeuV7TgBUg13AUmXPiyQwPFv19B/Pco7O/xcg+YZTHW8DSEAF7NX3ecZ
	 OuMy+ITpCMlbnRvqtFHLUtUWjP5fafFW6PQ7y6T/c/gD0TfmiucutLPehlLkPxgI8JJV8
	 J5XbFVd5ETCuvceWhJjC9AO3SS8Lj5zKztT7hJxkLCX0plLn9/d7sajcwlYbCKCXUxAy3
	 QrfG9Eqng/O/GTsf+cYw7DonEU9zq0IZAH+LCokX+Xq1BwyNmXZnfcWZgdkpxyNmG4Qro
	 LJfagpmUA2lQMdY8lrKndZ1BJpjEhvHYf4R2OEoX0HFrtvMqVQEnUkX4EmU3u+r3y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX9Zn0ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44DF606A32C
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 23:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX9Zn0ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816E21F00935
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 23:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796339137;
	bh=yiI7zPPbukPOmCB9N1I82tFX8U8K3MLTVCp5BmO1dh4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MX9Zn0ag3IsjpgSFPJmuATygtf6PrPn4XsFo4/p+q4izlBENYpLRZp1o7DISQeANp
	 FH1c3Lh+LKFgdw2c7rfWWErNLKB+4KJ7KPUZcA9DZHBiLpB2yZs7UpZouvkv3LZESa
	 V0f6ypynb93JsNGbmax8peWUpI34KyDOtYkYYmYkZdZHHw4tcF7GwizTb2aRbASc57
	 P4a2n+OOK/nNlmwaGqit0NYm7FKvGnjjUdoZQ/tGNFU40A7vzcf0QEvhuyUgmEcsxc
	 tlT+FLm/w5C0rPMMhgPS1299Na9MCYG/LK3MUfZT+gdp685Gm67Mke0LGC8SyEuo1Q
	 DVF+PrXZFdQ+g==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so41960166b.2
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 15:05:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8UUlNtOsX/166oEvcloWsXKnZH/bjJrWClh6RjGSSlMlADQceFe4UBAY+TLpmb5va/qD1Bi2L@vger.kernel.org
X-Gm-Message-State: APuU4Z98daPJMSK0MQm795mKndyXmTmfjbNCCzb+Rsi13LigbXp6OvLr
	sANCEoVwwJEHNfrYalZnYz/7EqxuT8j1PPkX3MQuYc0HkUbOzc6vPYl6k2mBLbvQN5t46c3lIVQ
	deTn36RwG/B03e8iFXfsqRn/W3aN1gYc=
X-Received: by 2002:a17:906:4fce:b0:c51:1e51:6e5a with SMTP id
 a640c23a62f3a-c5262187aa8mr7670666b.15.1796339136185; Thu, 03 Dec 2026
 15:05:36 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
In-Reply-To: <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 15:05:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
X-Gm-Features: Aa3M54qYeNvYX7-TyiTMe54BBoSMRcJVeaBu7A-wH4TQUe0wWxDNbss2qvZWxgM
Message-ID: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Nhat Pham <nphamcs@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"

> > > II. Design
> > > ==========
> > >
> > > Patches 1-15 build the optional vswap implementation, roughly equivalent
> > > to v6 in functionality. Patches 16-20 then make it the common layer for
> > > ordinary swapping.
> >
> > I assume that if we decide to go this route we will fold these patches
> > into the series (i.e. start with always-on vswap to begin with)?
>
>
> Let me try that one first. If it's easier to review then I certainly
> can give it a shot.

I would expect/hope so. Thanks!

> > > III. Mandatory vswap
> > > ====================
> > >
> > > In the v6 version, vswap keeps separate virtual and direct physical swap
> > > paths.
> > >
> > > At the last vswap sync, we discussed making vswap mandatory to simplify
> > > the implementation. Patches 16-20 apply this conversion after the
> > > optional vswap implementation.
> > > Anonymous and shmem swapping use virtual entries throughout, with swap
> > > counts, swapcache and cgroup ownership held at the virtual slot.
> > >
> > > Physical swap supplies disk backing and raw hibernation slots. Its swap
> > > table records reverse mappings to virtual slots, so backing reclaim can
> > > find the owner directly. Compressed zswap entries live in the vtable,
> > > removing per-device zswap trees. Initialize vswap automatically when
> > > CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> > > clusters.
> >
> > This section should call out the extra memory overhead when zswap is
> > not used. More generally, I think the cover letter should call out the
> > memory overhead for zswap and non-zswap cases (I believe the former is
> > 0?).
>
> Yeah the former is 0.
>
> For non-zswap backend, it's 16 bytes per entry! For the forward and
> reverse map. We can get rid of the reverse map, if we can get rid of
> cluster readahead, and implement a different scheme to do
> swap-cache-only freeing. We can do it as a follow-up.

This is per used swapped out entry, not for the entire swapfile size, right?

> > > IV. Benchmarks
> > > ==============
> > >
> > > Highlights
> > > ----------
> > >
> > > The largest gain is with zswap and its shrinker. Host usemem throughput
> > > rises about 47% and wall time falls about 32%; kernel build wall time
> > > falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TPS
> > > rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> > > falls 12.0% and 6.2%, respectively.
> > >
> > > Overall wall-time and throughput regressions are mostly a few percent in
> > > tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> > > SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> > > These overheads are a tradeoff for simplification: ordinary swapping
> > > shares the virtual layer, removing separate direct physical paths.
> >
> > Do we know what the specific cause of regression is? Is it something
> > that can be optimized later while keeping vswap always-on?
>
> There's a couple more places where I can optimize. For e.g, on the
> free path right now I'm separating the reference dropping and
> uncharging options, but those can be merged to save memcg lookup work.
> I think I might also be clearing the zeromap bits twice - a simple
> check might be able to shave that one off too.
>
> I can perf around a bit to see how much we can reduce it even further,
> but FWIW though it feels like I will just be overindexing on some
> microbenchmarks :)

Yeah I am not saying we need to do this, just wondering what the
options are if it becomes a real problem. Thanks!
