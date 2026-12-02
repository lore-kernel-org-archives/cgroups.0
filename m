Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189264;
	b=N+k5AsMLTsBoXe36rNGAUlrUi20DYN/VqffvbcTLNTwja3Av9DMJDnR2fWAQm1imPjuP
	 WnR40GN1hvl7fo5zMqvPOlVeOh9rMVCFFhqGdQuKYavqfQhlhPzMXRjSUOPwLNF4c0Sdr
	 ssSms/8CGkP9RGNfpdXw8jXtJsr+NEM7kX+hPXT0kJi4cm1nw7jZ1rKas+iyFYa/Uo88H
	 h0ZmvCLMX3vWnaHC2wxY6JWF9secdK8jKdzevowHs8ahes6qWSZzRBM0UXIKgzFQK/yix
	 VegkcapaMvDAV5S2D5d4DCVnhDzo+p6M0Bax5KIlIuuZw+G3h/Bbrhse/716mhoFvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189264;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	b=z9d20TNy0Bn6mxkW8GQvb/KX63n5bxE2Wv6w2mvBmS+rIVi3metYKk26gd9mUXCI+WA3
	 c16OwvXly5xDneFZe8GELZ9slncrW+HUmWQHeSzFsqAaywR60w7UxLAxpERfxz3mGmE30
	 R4rSd++6dnve6vMtn9O33omvFUQCauwIlfjwqiqPfWDWk9VtB9lx3dNRkYEmoUN2HxQHF
	 YzW3YCGpLf8JNRbJ8zaHPI1ni5bQ04VMee6D4h8TXcdmLt17UxhllQLNloJZD85+ErtVt
	 HBxIZYRpLhWBa6PJgpkA9+nSbEEk18woug9gz1PbRqIqhjKlm12ZdjiAl/P1P78bDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXdzYGWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843C9606A32D
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 05:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXdzYGWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CDC1F00A22
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 05:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189264;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VXdzYGWTCCCvtk3kX0ewmKhLYEsJYR9SmV1PRbCa4R/XAZ6S5VAnUxh1excOZwLhE
	 Rph6B6QS0uHgL6LtDFKNcz6otEA80TQ3N8mtWodccg70xyY4MgKp6OjanYFf9ULNaD
	 ri7AoptnTkpFWmumsGDFZhAJgc+/ExcZM88n3ivvJ79SWfsb8ya/Q1gM7zzvlp77Xm
	 /Lsha+bbtwXgEm8tK17y1bf7o0phHHYrWT1qtuUrsoFbQ4alTlbnhpISqi4QbdLruP
	 QX9IFu4vdWlot27I4ztZhgM4vRFn4PZUDmyo9+EhsNkJDPn+uue+/CdVCUE7J8gvAK
	 S6EoBIgn/iCeA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a194350so58144366b.3
        for <cgroups@vger.kernel.org>; Tue, 01 Dec 2026 21:27:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHioHzY1e8EKF8ULDOUWLsUtXR86MNe00lWYnheVwgJuW95txED1TF2BM5/0nK23qDXraX+aiJ6@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vc/GDe8TczaM4iEb291U99C4+C9HCuU8Wa1K58X7yPGmTgZhL
	ZUefMrDrGiWZ+UQnArbOLl+guKRxDbuCZGG+LxN7E+VktVcArKKmJ73JeglNW2OaDA/r6YkhHw8
	aLAaZUNjgDTUW/wN3NmsMptGnUXFgRnTLLhritKVs+Q==
X-Received: by 2002:a17:906:390c:b0:c51:214f:760 with SMTP id
 a640c23a62f3a-c513a9aa575mr2192932566b.33.1796189262759; Tue, 01 Dec 2026
 21:27:42 -0800 (PST)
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
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 21:27:31 -0800
X-Gmail-Original-Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
X-Gm-Features: Aa3M54o1PHtnuMKGJI7okXFTLLSmQg702DnRd1Lz7o22_B6QmZyb7hf_33_8htg
Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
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

On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
> Ah I see. It's logical footprint, but enforced on an allocation/used
> basis rather than mapping (i.e address space reservation, which
> existing vm.overcommit modes regulate).
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:
>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only

I think you and Kairui have different requirement and assumption in mind.
You seem to want the maximum compression. (Max memory savings).
Kairui's usage case cares about the consistency serving quality by
limiting the total amount of swap (a bounded performance penalty
caused by swap). My read is that, page faults have a much higher
access latency than RAM. He is trading less memory saving for more
consistent run time behavior. The compression ratio is determined by
the workload, which lacks consistency from a job scheduling
perspective; he does not want a high compression ratio if it causes
too many page faults in the worst-case scenario, which would impact
serving performance. It is OK to OOM there, because if you have too
much swap, your worst-case performance is trashed anyway. In this case
the solution is to increase RAM not increase the swap limit.

Both requirements can be valid use cases.

> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just
> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.
>
> It also limits the offloading potential of the system. On a system

Yes, that is the desired behavior for him because you two have
different constraints.

> that relies on proactive guest-side reclaim to overcommit VMs, we
> could have offloaded 3GB, but instead had to stop at 2. This adds up.
>
> Unironically host-wide memsw is correct semantics here: physical
> memory usage + anon offloaded ("swap"), but irregardless of split. I
> think this calls for a new interface. If we're going to design
> interfaces, why not go for the right one?

I see different usage requirements; there is no right or wrong there.

> >
> > I really want to know more about the Android case here too, does
> > Android set a limited zram size for a similar reason?
>
> Zram just presents itself like a physical swapfile, so I don't think
> there's even an option to make it unlimited?

It is just an example, the goal is to discuss the desired behavior he
wants from the swap system. He does not want it unlimited. You do,
that is a different requirement.

Chris
