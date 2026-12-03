Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336085;
	b=eP3R8sdkBMI9jswMWAXtY2cgAq/mqMgfqvN7ka1TnXUfDPfHg7dIUQnPhTawog9Flu6p
	 xoa8WgoyigC+sdhpsNzOX3DxezpbVJrX43UuhQR/Sda6IVUvmRF3PgYfO2GPbCycWIHTx
	 yxzS+X2dcFVHHjWczkqvjtioOKcWeCbXpGBdxzhxeFJg7lJBZmucN3N1iQUfM/UpShocG
	 aUd/FpOEFbiS0CwEH3+Il3DvoswcRzg8QANZ+c9ogjAhJXt9PLBrxWn2eej1yUq/d2QB6
	 yoymQch/SfwBVfiZ2mBy7TgSecjFwiDRMYNY0rVxNvQspxfN0+K22+KObGjDFHiVKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336085;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	b=P3++QU7+FpbtxjfsD3aDgf3SAn0Xbqso58azysHB688c72zTJMtinYWCClsYCwllHfbc
	 TlKhxGEacuN4If+zXHX9l+oUIqxbLoID7MmiU0XNcs9NVORLqkrFq97paAPawvRqaXVav
	 tVGvXMIFzz9N3cWLuPQil9aSTbxZQBt2Q9ASZN+ZttjM/vIC9C7y2JyWJhHG7xHxys0zX
	 SSZ+x48FD2cHtsK2cbJ4UkZ+nZtySHOERp4WRiHLddqIGDGwLyK+kEnPAWEqfocb196GQ
	 00MOKYU5naW19+iveFjtg3AlvgF12OYzfRFgloTTp3Ptxjmawj6OS7bKSeaowR6JJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkCChf6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66681606A330
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkCChf6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B291F00933
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336085;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hkCChf6n1GA/ZStEqAPsL1G3iT3XW7VgDQ2e03NqoKN0rqx+EQx4tdAVSuMQr3oa9
	 TgGUqjoRLtLRLQxeKfBuoBzHRBnwVEpzBqeN48AKQxzQ/6CXC+eDs6kQIhDIvhSaBk
	 sQBchvmAf6YQDxa+fT+L3EcUUvnVo0HBDYp+HOVIspENlUe1GId+cDEueZFNuXY67o
	 OHlLjV2waon5uu5/E4L/RyL8WfS7ZykGyOa7US9NRY4meyW6L8LwRAfI3w/u0jBs0D
	 jR2/UDHkTRuooD+u4HMuYces7ocXinuuTdH4RDA9iF7ULfGpNA6wGYIDIdkJyA6TyO
	 jo+k+g70ltgQw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so51886366b.2
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:14:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHoZ6wMPfmoPLiimGm91EJOwybTRxO/py/lSfUS1g5gRylm1MbgCS5t6B35PxAtgb6ymWR5kSB6@vger.kernel.org
X-Gm-Message-State: APuU4Z86XWHNCIm6dQSF6R4tAncmxSpeQ2n+66RF7jaqvXk9pZL/jPrL
	rwugRXUJFtx30dvDd3EeeDS5+XEeSN7wTCRawgRFKrqQw1OE6PAlU+WM9J+1lgjF29Wx8nw9RWJ
	W49rj5P8Lw9BEi/EvQDlFHHggdZ4iiE0=
X-Received: by 2002:a17:907:6093:b0:c52:5b03:6224 with SMTP id
 a640c23a62f3a-c52624b581bmr283466b.21.1796336083589; Thu, 03 Dec 2026
 14:14:43 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com>
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 14:14:31 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
X-Gm-Features: Aa3M54r_bI-qhKgyb0xJU4fZxfvxnV0Rm2v4ZaAngFg0HLXFAmFD37sdQacoDzw
Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> Changelog
>
> * v6 [v6] -> v7
>     * Append five patches that make vswap mandatory after the optional
>       implementation. Keep all swap counts, cache entries and ordinary
>       cgroup ownership at the virtual slot.
>     * The mandatory conversion removes 437 lines net across 19 files.
>       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
>       excluding definitions and assertions. Physical cluster metadata
>       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
>     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
>       the v7-compatible VM_SPARSE variant is evaluated separately.
>     * Restructure the patches for review. Keep I/O preparation ahead
>       of virtual-entry storage and allocation, and split allocation
>       from the zswap/zero backends.
>     * Split physical backing into allocator, backing-lookup, swapoff
>       preparation and final wiring patches. Register the physical
>       backend with the virtual layer.
>     * Walk PTEs and shmem for physical swapoff. Extend cache-only
>       backing reclaim to allocation-range scans.
>     * Fix cgroup v1 accounting and failed zswap writeback rollback.
>       Register the vswap statistic only in swap builds.
>     * Enable 32-bit with a one-word vtable.
>     * Expand the zswap shrinker benchmarks and add MariaDB read/write
>       results.

Not sure what others prefer, but I usually put the changelog at the
end, and only the most recent one with a link to the previous version.
This avoids the cover letter getting too large.

[..]

> II. Design
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Patches 1-15 build the optional vswap implementation, roughly equivalent
> to v6 in functionality. Patches 16-20 then make it the common layer for
> ordinary swapping.

I assume that if we decide to go this route we will fold these patches
into the series (i.e. start with always-on vswap to begin with)?

[..]

> III. Mandatory vswap
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In the v6 version, vswap keeps separate virtual and direct physical swap
> paths.
>
> At the last vswap sync, we discussed making vswap mandatory to simplify
> the implementation. Patches 16-20 apply this conversion after the
> optional vswap implementation.
> Anonymous and shmem swapping use virtual entries throughout, with swap
> counts, swapcache and cgroup ownership held at the virtual slot.
>
> Physical swap supplies disk backing and raw hibernation slots. Its swap
> table records reverse mappings to virtual slots, so backing reclaim can
> find the owner directly. Compressed zswap entries live in the vtable,
> removing per-device zswap trees. Initialize vswap automatically when
> CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> clusters.

This section should call out the extra memory overhead when zswap is
not used. More generally, I think the cover letter should call out the
memory overhead for zswap and non-zswap cases (I believe the former is
0?).

>
> IV. Benchmarks
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Highlights
> ----------
>
> The largest gain is with zswap and its shrinker. Host usemem throughput
> rises about 47% and wall time falls about 32%; kernel build wall time
> falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TPS
> rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> falls 12.0% and 6.2%, respectively.
>
> Overall wall-time and throughput regressions are mostly a few percent in
> tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> These overheads are a tradeoff for simplification: ordinary swapping
> shares the virtual layer, removing separate direct physical paths.

Do we know what the specific cause of regression is? Is it something
that can be optimized later while keeping vswap always-on?
