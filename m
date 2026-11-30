Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041589;
	b=On7NKJRGe15yNqNyrS8Zt3ihphxOkD3Nuk5pLRNub+/evEhc8LE+Dcz9tw7LbfAK59Zq
	 aVHbMZ0SKApUBNKkG+zWHsux0SP50k5y3OQaqfwWUAE7dfm6TKrdv9X5OCUQ8X28h+vlw
	 ixtqsQ0DgPvrkAag26mNS/zrt8P0l7U/NYxFLHRuYh2phVz2tIS+vlgz7DgcYwLMaM6fP
	 e+ANcyBkAifwSb3oT8z3yI4UdOgb6V9FGu+xfcM5O+L6pta2B7wmOpJLoN06LuJXck1CI
	 ALOjJv7Wwjp2AbbPv0L2I4kaGEFouIJtD4ksoJRxIMgsUB3FvD+B4oh4CrfdDNpM1aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
	b=MdeQ0fwp+pGy323E8BhNnPaK86FF/+h3E/gfraPIGZX1Zth77HNNSQ4af1h/YB+BXfqP
	 PArcKVLCegmC2/wYTDuFSr2melHLXiBXkPzk0zgDPImgb52zZCCHWL2tgFbFeijKvmZ6h
	 j1GLUvxkpFsQo03V1gCuRnHW6fsxDNVMO9g4NUQyD4kZfPgrOO3j7sWQT95w9v7L33o5m
	 pF+Ao/5+tLGIJJ/ARqHHXfrX5Cw/eXIVT++wiDen4NTCw/pqMbFetCOfJ7K91oIEBmnb3
	 8p83vKC8LA6c17/UwUqjuW1WPwDS4K1ZKvJEb/iwa5PIECQlhdBSpAAhaWbfeLzlYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtNYthQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9923A606A329
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 12:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9923A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtNYthQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so85070595e9.3
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 04:26:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041587; cv=none;
        d=google.com; s=arc-20260327;
        b=nQU6+oPsc02gUxWe8/MzQK06oh6ICo/oh1q3jN7E7xk6emExZOKmzd+/GPTDPw8Zdl
         rvpw0xNzOGQLeYojQuzFWveHcYRPO5LbXlv6KekM0pHIa3nHMoTFan5EggSy77mpQNtW
         s6tK3DUT0k1fSQ2/k8Og6dD6Hb2TdXA53AT50+TO4D2fnofP+1wZM4VBFQB0mYHHk9s1
         lRIN89E1GPD7XF80gIqGkjMB8WyA6G/bsns4wFhReVSt+FHK8ilU1s9RBBqp2PNkz26m
         4NR2w1GvxQbydRTkrZJLRRrTyfiSiv+QsbWAidE6RaKG2aerqyYEzogJtZh0jOsA8LOk
         4+Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        fh=X303JmURgKzbZmUithhuAGG5SOI/FLC9rxjLYy+wqfg=;
        b=cmQzUZPzDg2Ppt4zTLuZiL7222sV0vSrFaFB++Fs5hkbBzvqTzqLHpdwXGbTS3AfEs
         xWUcHCsAH2CqoR8RLYAXQSct6dXXLyTXk+hPoxuWGBT2ZbbELn/9OeA8NHcZhJkRnwV+
         kWVzVNjRWN86vbVC9I2ptTUHGudqOa5iOp8S34DU/9TYBUOBr7m8qBYA+vX3Zssz50/q
         IQFYu37Q45FTkHZQJoQcXrI6JNorpNazK7P+GDIw/CrNSeD4pEmWWn6tsbRxM1D+JwyE
         WCdmLOV77hB+W815EgI2OyHNkhqAGgGn+3Dv4pPd+RYVuFK9ZFGxCH98SpNdkVUJpW5J
         BRWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041587; x=1796646387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=jEtNYthQlUFwZqqUn4825AGAwIiVP2UnCaB6L6WrwHo9zCYW+lI8h04io2IbBrfikm
         zv7SxCJ/fE044jnwL+K5UpgE/rUpT8tBTsIveEgvflkabLtkoIZv57czF5IofSbnz4ZS
         iG83XvgMZEogH8Hpf6Fpq+tS5psArKMyM6MpFJsCwH+pFGPGHlgdlxrH2RsMefcL2Qjq
         PcWSWEGHPQfFE1OlDYOCCuFhGtbMvsSKkXWZIV1ur3Zzg/cWpTxW/9L1kjGAOELoRHXx
         mDDPg274uOZ2uOs2I2GWCh61t38vM1kJVLu/+VczTYFJtrX8o4P0+GVpUJpjrIkE1Jga
         +NCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041587; x=1796646387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=F75dkFYF9Put9nyrV2oVvwkJ8e4o7rZYu7K7lukG4XZ8M6tpc0lm4oP0699CacGfGe
         9jNHL2gzfmFc+nrEIzZEafSdk7XhkgFrfpgNHeEsYPyxJkSFCfH+Biw1Gdy75icNOSaI
         ZeWJ1rKOz1WAqEsrETco3xTj9VvYtevsBcGB4nb52djHnlhmB20ODfKscNGuRvE7G15/
         2YhNC/G3sI6yMSbWIB9MV0GEOA41BK+0bfywAhGmma7+kcMjKo/gW6dEOx4CkNg+Lgvh
         zD71iiJQpM5Jy7aWrX7RYBx6vVoEQQZeNmVSSYW6gFfPOKETpy/vGxBGOX2IKeq92pDV
         BvjA==
X-Forwarded-Encrypted: i=1; AL+hErEbXzPvwYN8MvOGf4ZMt/zUtiXjtuBiWT99jzkU1CMDfIbu4Udgsplez+Ygxaowrxer6ytWWqnF@vger.kernel.org
X-Gm-Message-State: APuU4Z+zEOHAyZ2iY5dpKSQGm337pmxdAaHIHb9AhfxisEtU9nO6LAeo
	75PTuw/hfhReIV4NenVDwMmxc1QLbQIZhuslgGiW8xQa/4XiNhFH9lt02WEAVXwa9HguV2jSGdw
	szDXjU1Wp+ej8H0b1ngmgfsftsnaQGjE=
X-Gm-Gg: AZFdTZc4aOiivQ1BerENKVy4uKiqL80a4+QatY7GbfAKxQt7d2jDG0qP5799iMqcVlF
	z6QqvxX96Trusyy1SIXP0bWXJFkQrX2BPucuYEXilsVT9nshNdvskm/IwD93Z0dukG9jQLyA36F
	QYFzeUjs/gyyz6izWxm3BibghxSWTx+S44UkYEZiYriiQQMqTrlhUOfmdteYh3aqfpA6LQjnzhD
	nMP+4jfSQX7n8lWXHcXaBwfrga+3OyZaEGvsXP6kyucsE4L++y74xZuORcBD2H23io821I3Hwr2
	+wk2z4tACDy2Mxusw0qDPF1unHqozFFoTw3lrMwHgXupZ+fWm5mySIGnNBvzeZQqNprhTOsjsH/
	BBfwCe9jDHRUWxzYeaEE0QVHqxlMILllME4mZ6xQ5TLb2yMNJNArFqdaA8njP2ubtGo9ZpNrTGV
	XvdZbMm4HlLhPXy+SoVdVH5RpDvK10GIj2EkrzFR4HUs7yEGMyuN0G
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbc5073e19mr54482065e9.30.1796041586685; Mon, 30 Nov 2026
 04:26:26 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com> <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
In-Reply-To: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:26:13 -0700
X-Gm-Features: Aa3M54qJCkmLK0C6hI3JjneNRVkUCDy3Z27Qn12-aMjC5nyFJ79O-MUZOyq2dTk
Message-ID: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:40=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> >
> > On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> > >
> > > Hi folks,
> > >
> >
> > Hi folks - thanks everyone for attending. :)
> >
> > I summarized the points we discussed below - please let me know if I
> > missed anything or misunderstood a point.
> >
> > * Control interface: Google is interested in a knob to cease zswapping
> > (which already exists and will still work in vswap world). Kairui has
> > a use case for remapping all swapped-out pages.
> >
> > Vswap currently bypassed when zswap is off; per-cgroup selection could
> > be added as concrete use case arises (for e.g migration/compaction).
> >
> > David objected that a virtual swap abstraction should not carry a
> > swapoff interface per se. Folks also asked whether making vswap a
> > mandatory layer would make the implementation cleaner (Nhat will
> > explore this direction and follow up on this).
> >
> > * Virtual space sizing: We discussed using vm.overcommit_ratio and
> > vm.overcommit_memory to limit the host's logical memory footprint. The
> > exact sizing formula is still unclear - Nhat will follow up with
> > Kairui on whether it is acceptable.
> >
> > (Kairui, if possible, can you respond here for your exact use case? Do
> > you want to limit physical memory usage, or virtual? My understanding
> > is you want to gate physical + swap, which would be closer to the
> > latter).
>
> Hi, Sorry for the a bit late response, got too busy with many other
> things recently...
>
> For this part, it's a bit tricky, it's the logical / virtual part,
> basically like memsw but without cgroups. We need one host-global size
> for the logical footprint, enforced by the OOM killer, I think it will
> be easier to understand with the usage described below:
>
> Lightweight VMs are very common and we have a similar situation, and
> nowadays they are increasingly even more popular for AI agent
> sandboxes. Basically, these VMs run without components like user
> space oom killer or cgroup layouts inside.
>
> In one of our use cases, we give the workload a fixed logical
> footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
> will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
> about same filled pages, just to demonstrate the usage, non same
> filled pages with high compression rate are also very common. And yeah
> it can't actually hold 4G that way but you know what I mean ;-) ).
>
> The underlying memory can be compressed or swapped. That's fine.
> However, letting the app use a much larger logical memory size would
> cause unexpected CPU time overcommitment or hangs. And leaking apps
> (especially nowadays with AI agents :P) are very common too. We do
> want to kill them.
>
> With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
> zram size + RAM size to a reasonable size to limit logical usage.
> memory.swap.max stops being a logical limit anyway since vswap entries
> aren't counted there. Alternative solutions like, reclaiming memory on
> the host side, is not always doable, e.g., some hypervisors force
> hugetlb, or we simply have no control on that side for some platform.
>
> Problem with overcommit_ratio is that it is limiting the mmap size,
> not memset size. xswap provided a size option here.

Ah I see. It's logical footprint, but enforced on an allocation/used
basis rather than mapping (i.e address space reservation, which
existing vm.overcommit modes regulate).

I think swap sizing is still the wrong interface for this. IMHO, it's
a crude emulation, with some downsides:

Say the desired logical memory limit is 4GB. We have 2GB of physical
memory limit, so we emulate that by setting swap size to 2GB. Now say
I have a hot file cache of 1GB, and 3GB of cold anon. That should be
allowed, but you'd thrash prematurely or OOM because you can only
offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
1GB of file cache does not fit in that 2GB limit. If we can just
compressed a bit more all would be good, but this requires knowing
apriori compression ratio to properly set this limit right.

It also limits the offloading potential of the system. On a system
that relies on proactive guest-side reclaim to overcommit VMs, we
could have offloaded 3GB, but instead had to stop at 2. This adds up.

Unironically host-wide memsw is correct semantics here: physical
memory usage + anon offloaded ("swap"), but irregardless of split. I
think this calls for a new interface. If we're going to design
interfaces, why not go for the right one?

>
> I really want to know more about the Android case here too, does
> Android set a limited zram size for a similar reason?

Zram just presents itself like a physical swapfile, so I don't think
there's even an option to make it unlimited?
