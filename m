Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795973151;
	b=eCTDM2teevVo8qT6GIzg5/ervmlACLhmAsbnlClhAYCx829mqJmK78Jby+BiM7lNhhHQ
	 ZFEIBBdOvhQE4nqFFPCDoHa6yrOH7rmLJe823KaE29H4dBPBCRslGY0k+LoDBM0k+rjdp
	 WoRvotaScb1y4NTPAwfTO8ovTX+B4DhRD7pHcEk/mabiSBFSZXO+xbHlVlhpvNjYsXkVJ
	 5bhKJPvyKYSeraizzym+yGznjLoLsmAAY0SqtvsyGPq37GHZQmxwoC4OmEbERPGIR7Z79
	 33M5odTn7CTYqIoJ38LnYbU5CBs1zzSat6nIrIVYzOBTCkndhE9H9Br5eMknq4TPifg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
	b=v7cr2KoSZ1f9irddKeXPBZs8U1j/mdcZ9N8YuHYclFyx57W8XUQMPySpEq2H4OyZ7jdz
	 q9dygffd6vq1V/weR9ILn3x8/QHSzMRWLAZ1ZWQWcuD1kQjkp04vxpDI7n4PuYRtw6mDr
	 ag+u7xSNfeprN2wfL6SLcgOrMxQnMef/ujkZ4p7jCbTupVl74ehFFMfSKL2KUEfRA7sVD
	 ELnEHX0N3R/xfWTy6rm9/8zkUpctpON2BXcWED+R5Q97i0j4tOTq46wmb4rMJwP8GFU2V
	 +Ao2PUj4CWzJgi0+z5GpZ9Ic8QLhCWx+fz59Sxnt4fEJvMm9+MzxnjtM7ENKYFUPQ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bG4zDJwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B16606A31C
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 17:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B16606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bG4zDJwc
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso18149462a12.0
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 09:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973149; cv=none;
        d=google.com; s=arc-20260327;
        b=b8y7t0SR4dgiqdJYBy/6uwqbEzHdTc0FurztJeXpFMsqYu2aKXijmizeOcnERRrWTn
         eW12DPTUHH4TL5n3xvPP46dHSPz1gxY2c7lCMgjbRIPl2C00n+lKpw64yDs2OZtqrKdc
         YehXUvXv0oqlI7f/YZo9Jw6JAz6owx4ilUKXYhMF6/WNpmTg9C7umfrku53+EBk+/lzA
         zVaaBPUFI2N0fE3/8AAowb3rQ5OcTLxy5Sljj5INIA7HRtEvzg942BbbhT36x9waEI6J
         KwzVtTK/TgodOk7Ee8Z1M/k4ZAxYVZ0eQ5pc7gyVyIPoEDWTxGeAyTJeNERSAYah0Eij
         CSEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        fh=+AwcGqWdQ8blR35h68yafl+upTAEc4vNGeD3zjNmMag=;
        b=LwB03AalriIJVr5EXRSfNDuRLjYNkjFEl63WMCryJ0c2lboJYBF/vGXYBKnrDPnpkv
         e6SFhPSHzMpzcE8lmBX842BA5HnDZJZawOTHb49booAQJhiWvbjxaK3E3zrIRu7L7vrf
         HFD3nPfjFkJf/y6wCi3SgVf+tiMnc8dqvX/NNfloAXmfHP1YKy4QETD3855q/B4QP1QQ
         qfkYZZIFSPcTo7W8bANd2zqJvBSJVnP2+oX0c2nmgrF+bC7odeFa0boaPuiaMSYhkKX/
         zFPyJgmF3JeKMHNRMnIgEvCdxXMMX1uOzug6sM2eMbw1rQAJL0I2C3HyfZV5kkqWCDp1
         dKsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973149; x=1796577949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=bG4zDJwcyeSIC/NQ0DOOMpjYutphEXICnXp+YheCXjFBdXt0eGzfRiTMDsnfSrkZC1
         91qKClPy8bzCn8DOX+njFT/6bASuRwl3co6Cm/YYb75vnFXz88IYzrWWOZ/8NV1iPvOW
         Vb1k4ukIVdCfFrF0dAuVMs/YL+IwwlrrCJTOLxJ4kiB28V8q4JZOB/PWyOmepwR6NEiM
         Nnxw9e0aW+Xf5mV7mzbf1K0n56Lng8oA/MRwBs80o1KEjAmrqD5yxE5RTWpZmSbv+T8k
         w7c9aBCzt3Bf4zoCWkRBTd378rGke24en4OUfbJxzX9hQmX4nwJERZOG+dQYg2JpZF6Y
         lbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973149; x=1796577949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=WdiodNYKWEoQ1QTfdx/MKY35HboEhqK6FjKLzICz0eCyhKngVQt2e4p4VH2tKYLSKT
         93joSA7ZS8+uSVWVobnwgJJ4F+swvbPiwDoNmTbB7L3N3Sg9HZ7KHA+T2c+GNApnfhvb
         /EDQc60WNFuCtJfWKGTrxyTLSs26Arwk5hnn1WSipHvPpDduYZQvVFhGGRWBA54L747R
         CymiszvkislN+F7LPQODPrLqapU86EqQM1oNiN541/9GYnA1fUZ86eufksUswBEpyTNv
         lQjMdS4dUQQX2o6OQFKMDw0pWdiwmkooRJYYlgq+WNpMJdG5a5w6WYcYqII+3kbx95df
         R3Fg==
X-Forwarded-Encrypted: i=1; AL+hErG7FcRbu/Ol1pGT8U1rTjY2kMh0UEvbXABc0u+yAwh3wCQBBnd7piGZ60rOuOcIW0hLwxWcbcJY@vger.kernel.org
X-Gm-Message-State: APuU4Z8DC86p/+ntAfjQT3phjBz6akOghMpucnnQiWuRAATBJLBXSy6K
	UBJe8P3ooeNxbKkva8E3d0vMzIqdLwfvMeIAhQKZAEHMLz7YZ/pWZnAFxO0nQqqfQdEquf1O3mr
	L6TapjONLSMoMfXmaa2b9N6j2LqrRC+E=
X-Gm-Gg: AZFdTZdwnIB349IKTxGNvMonwh1MOq2cxaWMpVijHR3lbWZy6OOEb9Bb1DhUg/QHvVi
	uPLKFYUD4D/UvvT/W9dYUhO130X6XmSciSFy/CAq/XoDqqUOsdGdKmV8keGcgk3DYNUZRk7ZJjk
	rWOppD1aSYaZCQd5W/Dj0qmuZ7pWygVVl+yuCh6etK6yuk4xHT8uqP0DwoUTlHK9vopT7cUoPyL
	MzDSWhiEVWLL67pCoigfSHqNstlzv8gPzd94GzvaB2+YJF4vUbP6tq7GDySvORZHehwpM+H7DKT
	aLyvCsdPW4P7ZJ85JR/0C/QLeMpu2dyoCXar0uiBAGWGDlnbb/aA4soT0vsidJZOKW3IxkO/6+L
	8d8J0Y3QwxiC2RWGVmLyxdAthKa3XttjYroYg0WVtJ5chUo2U4lcBeiaQtK5wXgyM8koq0i1GJM
	C9y4IPEr4f7nM8Fb4Y
X-Received: by 2002:a17:907:8745:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c513a82fa27mr2272432166b.12.1795973149045; Sun, 29 Nov 2026
 09:25:49 -0800 (PST)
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
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
In-Reply-To: <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 01:25:12 +0800
X-Gm-Features: Aa3M54qTZ90ox8-Vzz8q6tqquBl-YHIcCJJs6R4KWXbxoXsCrGlTI4k6IPahK3E
Message-ID: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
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

On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Wed, Nov 25, 2026 at 11:03=E2=80=AFPM Baoquan He <baoquan.he@linux.dev=
> wrote:
> >
> > On 11/22/26 at 08:31am, Nhat Pham wrote:
> > >   - Orthogonal use cases and concerns:
> > >     - Cgroup-level logical memory limits in cgroupv2 (memsw?) - swap
> > > developers will follow up with memcg maintainers.
> > >     - Static sizing: Define the host-sizing formula and decide whethe=
r
> > > another interface is needed.
> > >     - Swap tiering for cgroups: Explore backend selection when a
> > > concrete workload needs it.
> >
> > Youngjun's swap tier comes from concrete use case of his company, it's
> > been v11, he presented this in LSF and LPC.
> >
> > [RFC PATCH v11 0/4] mm/swap: priority-based swap tiers with per-cgroup =
selection
> > https://lore.kernel.org/all/20260916183437.2946306-1-youngjun.park@lge.=
com/T/#u
> >
> > This is xswap road map I shared with you when we discussed about workin=
g
> > together. I also mentioned swap tier in road map because Swap tier is a
> > very important feature we swap developers plan to add.
> >
> > https://lore.kernel.org/all/al8ohWshSSZ64AtT@MiWiFi-R3L-srv/
> >
> > I thought you had read them.
>
> I put this as "orthogonal" because I don't think swap tiering should
> block virtual swap development. It's probably the other way around -
> swap tiering makes a lot less sense without a virtual swap layer.
>
> If you want my opinions on swap tiering, you could search on lore :)
>
> https://lore.kernel.org/linux-mm/CAKEwX=3DO-_OZ8x0UC96a_k+0eZfAE+mWMWDdn6=
8uy1LHRq=3DJC0w@mail.gmail.com/
> https://lore.kernel.org/linux-mm/CAKEwX=3DN2XcMHN1jatppOk6wnmz-Shab5XMtTt=
zgYOzRvU_6YFw@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
>
> I did review Youngjun's code, pointing out some deficiencies we needed
> to fix eventually, but I did not nack anything.
>
> The problem with that series is that the memcg maintainers are not
> satisfied with the proposed interface, and the lack of writeback
> support (i.e data transfer between tier).
>
> I also raised a similar concern in one of those comments. And it's not
> just a nice-to-have either. We can get into LRU inversion scenario
> because of it.
>
> FWIW, virtual swap IS a step to resolve that problem. It provides an
> indirection layer that allow you to change the backend without having
> to do PT walk to update the backend, or repeating the logic at every
> backend level. The "V" in VFS, so to speak.
>
> Similar with the other items on the list - memsw for e.g. I made a
> best effort attempt at least to make vswap work with memsw, but memsw
> in cgroupv2 is its own conversation.
>
> >
> > I don't know why I couldn't join meeting last time, I tried at 8:05am a=
t
> > my side, kept waiting for people to approve me until 8:30am I was
> > added. Not sure if you guys also talked about this.
>
> Hmm maybe I missed that notifications? Apologies if that's the case -
> I do remember letting you in but I wasn't sure at which time. But you
> were eventually in right? I remember you commenting on some
> overcommiting stuff.

TBH It's unfortunate that Baoquan missed about half of the meeting :(
, a lot of shared context was lost there. We can have another sync to
get everyone back on the same page.

On the tiering topic, we've recently seen an increasing growing demand
for swap tiering, due to LLM sandboxes. This is fairly new to me too,
I mean the underlying tech stack itself is nothing new, but the
requirements are quite different, and tiering fits really well there.

I do hope we can collaborate better on this.
