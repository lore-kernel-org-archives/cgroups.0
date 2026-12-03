Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339663;
	b=uZh6CW7jyvEJ0zbSxD/ImcgsLmdp1auwk1ljcZDnaNJ1vqB49i4akw/S/Cdvor7lUKAT
	 aP+QhLvTAyuZ5nkmgokoJeP9T1MyNQZFmqAzELo1OPYInDjy2GclAFRmDHtB2543V6tPq
	 jGHc5Club2zF4xuNVQvj2LOOat1+/sjjxjGGN7XfrBasejSQvahVlbvNDC871NCZtux5v
	 U3jbDYfnXDc9aZll+BvEHBRYs/ENYq5Ue7e4AsuYNeRc2fayyL96w9Uj25pCHCHoPYVLY
	 8NpORFitQwTCGsnMtHEPI0EwYagQwpDdg0uL+Xadb6Wct8XR1WIgC7La4JgYoWj08ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
	b=rwgSTgHdcKt+Ag4SzxwlFEVK6q91lr8dpNV34Bip/+Pe2VOy87hgPumxvhitbi0ZxMjN
	 Qvefj4T9wv7pmHS6HcX0YETRQoUjo4w6ZdzNQR8iclWg9N8QEmKTmkbpn0Utz0lPABZrI
	 G6Nra03AgMyNQkF+wYiHS3+mlvUfWAAw0LvRXE8ZxTCgYWDpg7/gPJ5XUpc4Q5h/yepJa
	 4c36UY/mDhFRcoOm3TwXM/OA+h+XziIgb14coZMwH4wdiJx/cm85YSawAr+6kWy6Ua0Ze
	 /Vdj+Sl+YjNHpqjaezXSGA3VtezQBelrvoFztgY4K9ts0wc0KtTUnmcESsr0TbF3L8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479FA606A322
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 23:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso3370635e9.1
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 15:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339662; cv=none;
        d=google.com; s=arc-20260327;
        b=j0UY2xX5BQarrsee8kpc2QnJ1tVmwDsjQpkTnBYJ+RD2DuRR7ZqAAwhZ6NSJZzRpMa
         zTnfyS+E5uUwZicfgWOYs2tT+rFd94whOjblRrhQF7s2qZekYbm2kyxwMSy5YLEmzUef
         IDWF90Lm3aYQRhtXd0pd9v07eh4pZKZA8RjmoewAwJxNg4Gm4ZJaGLKJnVHXBCLKPq9s
         tRPqgDF8ydFlXSci8pHLmv30rC2QaMgBYsLF2nBcIsHYPu59uuLdw2vvIhep81CDuDlJ
         0ABxpelY5pnAoTOye/np6BAQJ38sPTRKjUSe/kh0Lf6eVDW+STCutmPLD1fAEcleJwg4
         kanQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        fh=H15vuL9onTHE8MaXVuuYpT+v/zoeITFUXoTasUN4L4E=;
        b=cGPRAGjsOHjRIRSJyLE/nLv6tjBBk+6JMLhGiX7BzZ1NKiLq8574RNXx1vmx4eCszB
         Q815dK3wi1/hSily9L2u6AgbralxoVOKL9Rumj3RyWWZXuZYomrnjTqHEUBeAFalXKms
         kk9zP+7gDY7JfS4K1Io2B0XwFjXe+qvU79rIbbnUcjz2BfqLagE6xLnoU7afBNiqbVi1
         clheYdL+3npjXUVIQhLALwTKZb8RR6MKy8L9/BwNauTVjtnBDhxMN1V4Pjj3VdTdL5Sf
         4Lc1Wd9pUXFrDEqQsrqp4I8VjFFn1uMtLZ7h76byunYmeefqdGdPphrT+bQNSG5a1toH
         2wrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339662; x=1796944462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=giBxcuMAHIeHzQ2ysprtHB+8LO/8Hb3HULN39mm7qllZXTx3Hwd+pFMxhuwwAM99GI
         ZTDCPneQJnY0qkFTliFP8FpiQ5ckyv2x/X3iLN79fW/5k7jkOraDuB0BbOi5E3ide3tU
         9ttcYFsfvBp8jxZkjTneO9poYfiY6WTaD/LTfx8fftyuplXLciT4q3hN4IWuX4cQkaKS
         0UZ+1YUVBMdtBz/gT6YFBJTxWpEeN8reM9ih4WJ5BDkvLznTRpJ4DUfBsdIDSMq59OBC
         hrd2FKIuY11+4EfPzfzkrTxgrLfyeSSDGXKObyypeTiB63ACUsBQCfAKMRswXSfxWelJ
         GDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339662; x=1796944462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=mUJMhfJOcb0iU0j549uP7hmMa6jWaLP+gqnVGLlDc0H8m7+/NFnXd4ORTiQwDmLFT7
         LF3zplcM1Fz2Y45Dpluy/oFac2M+eTDeVBTIWZ21OCs/h60hXZauwHjRzH1TQ6d7DOS5
         utnmz3gsUMAkEZoqpQnt0nCwNXNHEaVJUNIc8JjPDb+aTK2v8d1e/I0k50DZCNA3brJz
         x5H0HNIF8pBUMLVgFnrityAZomi36wrhY4qvduJDTcOZZsMPnmP5oKEQmrsfZ/E2MeMq
         WolrJ31Of/aDjsdsKZiTIcAkLNJxy1CrOMl6oj0MWsOFLuqYl+rvch5DW+nqdgpEj2P+
         vc9w==
X-Forwarded-Encrypted: i=1; AL+hErEUh8eG50316L3mPncRT12EgWkyMj4BcJkPegGU57VNAvW+hRxpGe8yFx9dtRn6ANj7GlHyV3Id@vger.kernel.org
X-Gm-Message-State: APuU4Z+8xmPDf9TwYPWGvlE/UW4AvFv3x78Nf8k7HuqWLDpmlwN6QXVZ
	Wd6ciDLOAHcRu6W+IAGQbmeUmN9W87g/0noLA0l/ez61I3/XUZCDiRDOYVBwjPI2X0Uc45QkiIb
	7D3+J53JwsXf+pNp0AC510oqV3jiag6U=
X-Gm-Gg: AZFdTZdyRA7v7H2zyJ83PJQxW7/e+Zy1/GugrKUgW4XRZ5Qd5UNDBkEFJO65tDhE40z
	YUYYBygO4C5uIR3EFoA5wZ7F59x5Ce4Oz05WbKU7LZAIUnjsXAWZVmZLK0tYAtDnmogQvJwsxMB
	PJiuW0wdEgV4l0QwMjWs09Y8eFQsNCxgzNW6L8zuaOD63hHKrxD8zV4p534rdtwp0jZTviWwg/4
	gd0lkWJfDIQUr39IomiqwR0Ai/lB4RZCMSHS03YunxO99oiYZfwX6xUuj6Pil10xY891MVpLbDx
	m9m8oea24EREUY5+0g33HNDCcA/EObuanag/B4rSRqFj5J/4EioFrc/7jUhpykAQNj/yIUxxqmP
	qjEYPQfc5OhCLD455o7G0HZ/iqUhXDO2lWcUAicqbJQD5qKlSkOgfgG+bOXyxKYU3HJGFjNE9FH
	jxezczEjrbNr+oDGy/twhYln8cKPVQWdYM0/X3UZu8pZ2SvEOv+dfOyPjdjUmAix56Qts1Gk9zf
	A==
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id
 5b1f17b1804b1-4bbeb879e24mr2897985e9.13.1796339661800; Thu, 03 Dec 2026
 15:14:21 -0800 (PST)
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
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com> <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
In-Reply-To: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:14:08 -0700
X-Gm-Features: Aa3M54pwlo55isSsEnNsikiEsnNgQE1gmbUbf_2F6xltIF6sNu2kg4SnnjElpQA
Message-ID: <CAKEwX=P6CY9W0dRqRDc-o-jy3SHPztSL-aMjiQWkVAccY_+hgA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > > II. Design
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > Patches 1-15 build the optional vswap implementation, roughly equiv=
alent
> > > > to v6 in functionality. Patches 16-20 then make it the common layer=
 for
> > > > ordinary swapping.
> > >
> > > I assume that if we decide to go this route we will fold these patche=
s
> > > into the series (i.e. start with always-on vswap to begin with)?
> >
> >
> > Let me try that one first. If it's easier to review then I certainly
> > can give it a shot.
>
> I would expect/hope so. Thanks!
>
> > > > III. Mandatory vswap
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > In the v6 version, vswap keeps separate virtual and direct physical=
 swap
> > > > paths.
> > > >
> > > > At the last vswap sync, we discussed making vswap mandatory to simp=
lify
> > > > the implementation. Patches 16-20 apply this conversion after the
> > > > optional vswap implementation.
> > > > Anonymous and shmem swapping use virtual entries throughout, with s=
wap
> > > > counts, swapcache and cgroup ownership held at the virtual slot.
> > > >
> > > > Physical swap supplies disk backing and raw hibernation slots. Its =
swap
> > > > table records reverse mappings to virtual slots, so backing reclaim=
 can
> > > > find the owner directly. Compressed zswap entries live in the vtabl=
e,
> > > > removing per-device zswap trees. Initialize vswap automatically whe=
n
> > > > CONFIG_SWAP is enabled, and move virtual-only fields out of physica=
l
> > > > clusters.
> > >
> > > This section should call out the extra memory overhead when zswap is
> > > not used. More generally, I think the cover letter should call out th=
e
> > > memory overhead for zswap and non-zswap cases (I believe the former i=
s
> > > 0?).
> >
> > Yeah the former is 0.
> >
> > For non-zswap backend, it's 16 bytes per entry! For the forward and
> > reverse map. We can get rid of the reverse map, if we can get rid of
> > cluster readahead, and implement a different scheme to do
> > swap-cache-only freeing. We can do it as a follow-up.
>
> This is per used swapped out entry, not for the entire swapfile size, rig=
ht?

Yup. Per-used entry only. The reverse map uses swap table
infrastructure, which is dynamically allocated (i.e on demand).
