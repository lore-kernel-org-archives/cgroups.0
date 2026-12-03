Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338836;
	b=qVyPxGBkSoZL7+FzqrjKpz1dIMMn6Qwl18UfWkB0IXmRgf2ZruwCRH5965GadVwAaJ4X
	 S3cVDmvhQKRMAwqSm7PzE7HrJOx2acWxluat2VHQ5VXof4Bj1BXlQdB7T52bV86/iZU9A
	 2icMn7eXi/wHeipyv4p6As7NTOTQEZW2+xhxXnJ2SLHNAA2OlSL//c/84rmYCR3EhgSSP
	 jXu/zBpVCwfQYFLg2k4XZt7d1Do9ocUICWIcnKzAO5oh4YZD1Ev+bR3i3w13O6hdrxfRr
	 b0IJu4RdzeFABPvg9HqeR9Uq2HGjbOs/k33/anYzKDAAecFyPL3r35h/vr3t3TQN2rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
	b=CHX7cabEfp7cYs6iWict6rL+oa5k35yHhcHinLeG/f3V6WQufokCBvd4nR/wGdfgIh41
	 KCg6CcgTVk27fWTKBZcLoW3UNaEtvlBB/n7ZyJi/poKMnUGGgKHYmvBRJh7iGCfpusI4o
	 VBe8RjNxFp3HahMIcaWiRs4sSZPS9xNgrNJhNkKqbcaJ3YTa6q2jWi3bw7/F9vzTO+xk4
	 nXLZ3nifF+L8zrkb/+WP8Brg//P/yxh/aHKdM4bOt3zdpJ93xZb/T2+2KIya58eg78Sry
	 dfAjxMDgkY4soBCp8IT9sn9N533qmjgIThrIcD/wihAcsIqidOaj/e0/Scj48o9ioSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm9HLkQB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD7D606A32F
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 23:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD7D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm9HLkQB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso2818375e9.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 15:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796338834; cv=none;
        d=google.com; s=arc-20260327;
        b=pVPpcCz/kDFdElytvhCLciHI0FUh4A9E7eTRUYwzgFsDkUBq95vbsurJdidHiCi0mD
         Q+ds6s6+p+ZXYWQIwRXvK66O2NRnWbQLiiVIv+MQB3bNR1iekNe2wcR1fI1b5inSmaBJ
         /o/uW6RTjQuG5obwsRmpXqR1GeWOOJ7QRFXA3XTchZQlGAZYyuhQfGQ/Ftubtt8znUyC
         WpC6oCSZRth9hAoVdJH+ocsm6iCjULY8WSHhqbnWvc7jBDVC6uJR7IZfVmP6CpojpX5z
         /SDDXU1bBB6Uh0OrB0jcNqnojTkkJ+OJ6A1PIERfDsDN/bU/TCeVfpHv1Ix2e3n/SPcp
         0Cmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        fh=EOaOZHJll8vg4fTcYRbRYFVjJd4xUexUHW/9nwexA8g=;
        b=FpdMgc4c0wK6Z6QzeoPjkU6O8Ys49DotyWHGLI8Kgf9udx278UIzPH9g6bniA5mEIB
         7rUOfuOt3YjfhG+dsI5VkqayTHx7UQBkHuTawuNuCv8cOhJ8K1vF3RCBwfxaukrZXWYs
         cscPUnW5qmfUtBcVYdnXDd0VnCUyfhk5NcVORGqVMxL5L5jVM9D+K7J4xgz6G9nOnWmL
         c2BF7WRV6R54d/zfUIkNzauSSB8WiToQi/zcIU0GaYG80Pm+fEsmbqRoBmFD2IlCEcRr
         ZhH95LfWM5KyGrW4WPqZaJAoi/Pmk5iQdgPrj6sSyfQ2kmr6SzbUk3Sfj5THXtsKYPJz
         9Y3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338834; x=1796943634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=qm9HLkQBKU5SLntDF7vhZRBq/CGjxbh0+qNe3NBZcYDY7Z5SY/91vfXhao5qnrocCf
         AqbmLl6AD3i4c/lygDScwpu3kC44XkDqEWANA1BtgCADtNz55HDLQMK+fVwkRUdhpi/A
         CAuMt2fwm7aaKWCKub5t67sGfiu/fll6fourKP4mKhaLzEgAM697wAIvoHlBZaBFxA8r
         wBb87AKkWLjVFBaDztc7gqczOC2S5X4l7agfTIEZmqbTHchIwLE1yn99LCZ5Bwiq+Aaj
         eTDR0ZEzhKfmb7PZ80VbGNOVYs1HD2BRsZpho1W/bYMWKGOwPyq3HjkfwCNJtcXbLCJN
         ejrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338834; x=1796943634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=bxcprzA9kTbNowKj3rBqnYnQXAq5VM3WHrBavsrkw8KIAGoV4nyCljzF5pR68WMNH4
         ++L/uk4Rjj++NvTVm8CRugWutuiTvg/D6lyM6fvEKWJOuEvNvdHDjGEmxqR7QT1T6xX1
         1aLP0xmFV/BGldgAX1Q4/a2Hv77DVADCbq+ifGuGKz3kV5VpeOw0pTB2cZ7GJyptP+lK
         VmNEFbdiJpvGgtXUxdVfQWnSmcfMk6Ybhduzv2Y3v5s7H09rvcMz+W37GpZa/kqi3YE1
         2Fh5Cth/6BtYOzF/V0mYxQPSKndMDxCzhBecHnfm0ZukArMLgORxiBcENExqWF+5elI/
         uSag==
X-Forwarded-Encrypted: i=1; AL+hErFbidYCPdMeGjuMut1i/gDbQLXq2abt0Lmyuz8QLy/gXS22FzyJz4fASje67Ol3Wcrg9nwsSBC9@vger.kernel.org
X-Gm-Message-State: APuU4Z+H0+2Z4TcHgL0DtyxnuRHdurnDzLin18wTL8/HrJwIDWKJ6lz0
	tK/879kkrY9wZJzb9nM7Tw/iwCHRU/gznY4//qeSHwdhoHj0ZP6VkW3jCJgX4yIg04UBCaE7Gl7
	YUjzcJ6i+j2Z6hH/MIDpgrP6mif2YjKA=
X-Gm-Gg: AZFdTZcvxezY0Tv+vAkP4kW00vRQOLJmk1C1n9A64LpjEJgJL5KpBkTvspx2D/dBxQX
	JNpZK6+IoWCWQ3peAYeZWqSi0B4yHHvuwvemdDemqqWMDn8XUJ9rlJWEgFOsLLtyWtMxlXV4BlQ
	7aRTyym1zYfIdgdp3+QFePAa741XxHsN2Z2+IPxik332+4dl5RpXb6lMgSy+wQahCUc719+6PS3
	MiWBz9J9HuislnZANPo/yzN7ncwdCEX0MdWian0/l2pAqV12daP8yZoosY9lPHLYSDyZ9GDHdpa
	kRml3FXmjEjOQi1mmao79jYnzuclBnSNMi2QfTmvm4Vz/zy7iMtQIghU32qajiinvccCO5bBgJs
	oV1ry9G9pqt+BSGpRr+cnAwCrIRfHMG0Xos0mejEhzw8ENEFpeMlzSRTls/2M+O8rmZ1LTRcI2v
	TzT4XzTswsBK+nSpUzM73fhIOdb5gM/TAq4gyI9KSP1DaidnUKSpUp
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id
 5b1f17b1804b1-4bbeb6ec6a7mr2472795e9.2.1796338834065; Thu, 03 Dec 2026
 15:00:34 -0800 (PST)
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
In-Reply-To: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:00:22 -0700
X-Gm-Features: Aa3M54qftdIhJeUffvOrMzMc1TBVYRQTN0SrYkFlXtYUWrzziKiDXTxXvsiHz9c
Message-ID: <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Yosry Ahmed <yosry@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Changelog
> >
> > * v6 [v6] -> v7
> >     * Append five patches that make vswap mandatory after the optional
> >       implementation. Keep all swap counts, cache entries and ordinary
> >       cgroup ownership at the virtual slot.
> >     * The mandatory conversion removes 437 lines net across 19 files.
> >       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
> >       excluding definitions and assertions. Physical cluster metadata
> >       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
> >     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
> >       the v7-compatible VM_SPARSE variant is evaluated separately.
> >     * Restructure the patches for review. Keep I/O preparation ahead
> >       of virtual-entry storage and allocation, and split allocation
> >       from the zswap/zero backends.
> >     * Split physical backing into allocator, backing-lookup, swapoff
> >       preparation and final wiring patches. Register the physical
> >       backend with the virtual layer.
> >     * Walk PTEs and shmem for physical swapoff. Extend cache-only
> >       backing reclaim to allocation-range scans.
> >     * Fix cgroup v1 accounting and failed zswap writeback rollback.
> >       Register the vswap statistic only in swap builds.
> >     * Enable 32-bit with a one-word vtable.
> >     * Expand the zswap shrinker benchmarks and add MariaDB read/write
> >       results.
>
> Not sure what others prefer, but I usually put the changelog at the
> end, and only the most recent one with a link to the previous version.
> This avoids the cover letter getting too large.

Acked. Will move this to the bottom from now on.

>
> [..]
>
> > II. Design
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Patches 1-15 build the optional vswap implementation, roughly equivalen=
t
> > to v6 in functionality. Patches 16-20 then make it the common layer for
> > ordinary swapping.
>
> I assume that if we decide to go this route we will fold these patches
> into the series (i.e. start with always-on vswap to begin with)?


Let me try that one first. If it's easier to review then I certainly
can give it a shot.


>
> [..]
>
> > III. Mandatory vswap
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In the v6 version, vswap keeps separate virtual and direct physical swa=
p
> > paths.
> >
> > At the last vswap sync, we discussed making vswap mandatory to simplify
> > the implementation. Patches 16-20 apply this conversion after the
> > optional vswap implementation.
> > Anonymous and shmem swapping use virtual entries throughout, with swap
> > counts, swapcache and cgroup ownership held at the virtual slot.
> >
> > Physical swap supplies disk backing and raw hibernation slots. Its swap
> > table records reverse mappings to virtual slots, so backing reclaim can
> > find the owner directly. Compressed zswap entries live in the vtable,
> > removing per-device zswap trees. Initialize vswap automatically when
> > CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> > clusters.
>
> This section should call out the extra memory overhead when zswap is
> not used. More generally, I think the cover letter should call out the
> memory overhead for zswap and non-zswap cases (I believe the former is
> 0?).

Yeah the former is 0.

For non-zswap backend, it's 16 bytes per entry! For the forward and
reverse map. We can get rid of the reverse map, if we can get rid of
cluster readahead, and implement a different scheme to do
swap-cache-only freeing. We can do it as a follow-up.

>
> >
> > IV. Benchmarks
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Highlights
> > ----------
> >
> > The largest gain is with zswap and its shrinker. Host usemem throughput
> > rises about 47% and wall time falls about 32%; kernel build wall time
> > falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TP=
S
> > rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> > falls 12.0% and 6.2%, respectively.
> >
> > Overall wall-time and throughput regressions are mostly a few percent i=
n
> > tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> > SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> > These overheads are a tradeoff for simplification: ordinary swapping
> > shares the virtual layer, removing separate direct physical paths.
>
> Do we know what the specific cause of regression is? Is it something
> that can be optimized later while keeping vswap always-on?

There's a couple more places where I can optimize. For e.g, on the
free path right now I'm separating the reference dropping and
uncharging options, but those can be merged to save memcg lookup work.
I think I might also be clearing the zeromap bits twice - a simple
check might be able to shave that one off too.

I can perf around a bit to see how much we can reduce it even further,
but FWIW though it feels like I will just be overindexing on some
microbenchmarks :)
