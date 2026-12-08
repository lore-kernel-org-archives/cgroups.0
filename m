Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761137;
	b=4CiWTvasVW3DvfYAJOYsj+LMdWW+I1abyPsu/OslV8xYxxDKTqfv0P2jMNYlMuS3BMq+
	 2I5AcxpJsUUzxP71ZPzhcz6jSbovyKm0umplVKSKuRShYv5dI/l0939pjwPf5GK5oh2Vy
	 4HsmLWCgsU7KXsz23xe8E4i3Bhq41WCo6l+9Fa89nNJqRyPg+YI2Zh8oH8DeIu/wfSSKE
	 V058LNqI9nFx4TfK/zvGDeFgYaeDrJEN2O4/cdPdb6td48FY61tKkwxxhlH7Ucb7F9xoz
	 YPYmsePI2kvlP5LW1w7QYl92wZaC/v69fcl8WrCGQTNbpUY3N8jZ/DDvw6HTwJ1xjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761137;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R3a4dqHu1tRUWPZ3Ca0rNUALWypiFkaWdsjnyseC6OE=;
	b=lvSt5frleyJmJN0+hSLSbc4z0FeKFFkyHysWkiEXeturZ1qws44wmIT0mlFIubCLk3+p
	 ihp35blzI8elGpW2ZXitX4birUY48HzCetx61aCvQhyrvZVUEGs+o/dGYGURj8F0OVEo8
	 b+H8LcmboFXB56uxLviGdEMyv7v9l13zif/2Ny0N/QVVo29AiKvrGvJPmaCa9ckZJl3ac
	 dWKa9l+ZVdF6/hCS0KFDBHGPut/Wz9lGkzczOiGwK/buCR8drSWIAjf0DdenoHn8sIyvt
	 NOV4rigBPorBF1pTToqcfo1Iof7ElWb8hbjWmkH+SfysnCX20Mbh+keUoUtYPJ1pViQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxYQrNb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE43B606A330
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 20:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxYQrNb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546C61F00A1A
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 20:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761137;
	bh=R3a4dqHu1tRUWPZ3Ca0rNUALWypiFkaWdsjnyseC6OE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IxYQrNb+NpVT5jeEykzdAVmtXLlPQ3+0GEjFtnO6HEIa4qbxDZA7kI+hZb4Z8TAdp
	 QW7CMeWvYpGEqQbf/88a/Tox8p4QnD9b9EXzBtR1vzkPYjcIe/kxgZWBOlevWw3jVq
	 6b+rpgpQSTztdu3Cr0e30XLSUZbtwMQzjNi7cm0V6wYYv2H/Xc4j0UFsv7f3nJAsvt
	 KA9OMlSp6Cxk8EiC40uhqq4UOq487uFc7UQpo7FVMqYamq5sB5m1x+ith7qDaqJ+wY
	 JxOiDEX/KNePpa77qDQZaj2wbRWnc5YytKkoyNik3vYPfFvbDYKhgYwLt5yC65BGg4
	 RwxQw0tabpOtA==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d1820958so15280786d6.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 12:18:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBXUMEekYcLFiUOKA/4dSzbTD6CbmOqgHVPvRK284rv9xiP0o4rJ2qOppW37NOB0mAyd4j/Nxr@vger.kernel.org
X-Gm-Message-State: AB4q+uFLx4NzCIVJnPKUQGx9MtbnCAmqr0ucmCg/nbhIvbrLwUeE1796
	wmTdnz2AWufBAfnjn1fiAT/pXwR1S3KgZ3gjBPLOtNaldspZVYfHuqdxErC3sjp9R9VQBHHVHBH
	i/GtDglxbGaBOIH9Rf93v30tOlMzABm0=
X-Received: by 2002:a05:6214:1c46:b0:921:7c97:3f9d with SMTP id
 6a1803df08f44-923b48b5099mr55138476d6.15.1796761136532; Tue, 08 Dec 2026
 12:18:56 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org> <axezbfycwzxsFa87@KASONG-MC4>
In-Reply-To: <axezbfycwzxsFa87@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 04:18:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wRL6JH8RAr8Fd=Vp825LBO5FarHNu-E3cfsVRPor0ZDw@mail.gmail.com>
X-Gm-Features: Aa3M54ri8nYDtYWb6IVNNEgigiFLwLUibu8gmhla4E9N5FPyRv07x0iiqKwlsik
Message-ID: <CAGsJ_4wRL6JH8RAr8Fd=Vp825LBO5FarHNu-E3cfsVRPor0ZDw@mail.gmail.com>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Harry Yoo (Meta)" <harry@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, 
	Chris Down <chris@chrisdown.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:09=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrote=
:
>
> On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> > On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> >
> > > > ---
> > > >
> > > >
> > >
> > > Hi Harry,
> > > Out of curiosity, in what scenarios do we actually need to switch bet=
ween
> > > MGLRU and CLRU dynamically at runtime?
> > > This has turned into quite a monster, with tons of corner cases.
> >
> > Very good question.  Claude:
> >
> > : You asked this in March [1] and so did Michal [2], in the thread for
> > : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching"=
).
> > : What I can find:
> > :
> > : - Server fleets which can't reboot to change it.  Yafang said they ar=
e
> > :   enabling MGLRU on Kubernetes production servers that way, and want =
to
> > :   turn it off again where a workload gets worse [3][4].  Kairui said
> > :   they keep a fix for the switch downstream, as a fallback in case
> > :   MGLRU doesn't work well.
>
> Honest, at least for Kubernetes, using MGLRU is just a terrible idea
> until the FG series lands. We have disabled all MGLRU deployment for
> public k8s services last year due to the workingset issue:
>
> See some report from other third parts:
> https://github.com/GoogleCloudPlatform/cluster-toolkit/pull/4255
> https://github.com/kubernetes/kubernetes/issues/127844
>
> Which I also described how FG fixes these issue in the cover letter.
>
> Switching the LRU at runtime is usually a even worse idea... Basically
> it shuffles the metrics and leave almost *every* folio and shadow in
> a wrong hotness status or with malformed info.
>
> So I hope we can patch it to a actually usable status and make it
> usable by default before others :/
>
> > :
> > : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever th=
e
> > :   persist.device_config.mglru_native.lru_gen_config property changes
> > :   [5].  That is an experiment flag, so it happens on a running device=
.
>
> And android don't switch it at runtime, right? I think Barry know more
> about this.

Right. Android doesn't switch between CLRU and MGLRU at runtime.
It uses device properties to configure certain settings at boot
time, but those settings typically remain unchanged at runtime.

There are still some phones on the market using CLRU, mainly for
two reasons:

1. Some older products are running older kernels and have already
   been tuned around CLRU.

2. Some relatively newer products have encountered issues with
   MGLRU, such as insufficient anonymous memory reclaim, as Zicheng
   pointed out at LSF/MM 2025[1]. However, this issue should largely
   be addressed by the swappiness fix series.

Also, CLRU doesn't work particularly well with the per-PID memcg
model that Android is moving towards. Unlike MGLRU, CLRU lacks
an LRU of memcg LRUs and the associated rotation mechanism.
With several hundred memcgs, reclaim can become quite inefficient
under CLRU.

So I expect almost all Android phones to eventually move to MGLRU.

[1] https://docs.google.com/presentation/d/1hUogz6InyLn13c8CjHuvEIzE4rT7saV=
RUV6xpWZoNfQ/edit?slide=3Did.g3ddb7916804_2_27#slide=3Did.g3ddb7916804_2_27

Thanks,
Barry
