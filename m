Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050678;
	b=MuWBogLrtglNWt15htkF40CEeXTATbxgAkuXBR4gS0zhLhxpSBeJLDd5a86IHPUNewAT
	 fmONsfEmBHQJqT0l5NvkVjXWF/qxTdl2gl6Ai1a4mW6ABFM7nMLFEAV7nz5OHkh0hLsyL
	 IimEechlJj/jgXsD9RXG1BypPlS9TA3e3UlW0d6FVgpGgq0VpIend2MyjHM75Gfg5eRMw
	 D0+Jv4BwpDeJ51i8MbaUPGGa4is1AEw5beXWd6tDP3/oBW4v77Vjszc8m8UGsig3uLTwC
	 Oe5BRS9EmR0HCNKq265k+g+xH37KyQxFEcE2QxeGry8thv2KH+976eVj0W+70Ncx7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050678;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	b=Iy4nr/1u7cOCI2s1D0pjoLKuNojBSBWduAdFHj94yAJpwwicip7COtsJGww5dHor7Oxm
	 HIaLIQ7Pm4x1zw3Du5y4KaU9UZId0g9/MsUzqa8Y4FYaXzpC9VetRKuYRZ30r54OlCV0/
	 /KNuyU1vLxLMImeTbUm5k4/+823A/qGOqRNwYcdAIYDovkiGwWF4X7oDoJsa17dshHBdo
	 IL1eRsgLLVMA/5CrmfsnEkwdCucnB8EW893Y7UprqzcAUFgQkGGw8CFxAFcz2aeVVh96j
	 ISuu/9Br32uCWltMcTNOazynfCCkhlEstLHUrgI0LbDYS5gftriOr9AcUzqCHPAcntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIKDPfEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBC2606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIKDPfEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0E81F0156A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050677;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nIKDPfEhwSRyw/1Bo/fhL4awynuT49zARIXhx+sz/Orsti1zvNwLO7JZO3X4gHzGq
	 nBkPuVst+qN04gS0XPZI86Ws4Wpx+gqlfirlmoI2Q5Kujx5nEGyw4HQ8/lBNY/hSx4
	 8VNChNPVwx0wYd1CpAv50+9vWzKey6y+iMmuj70NSWx0RdEPa4qBop/pEOtl7DIQ/H
	 QL3Ma1FCHBmGK3BYvClyIKXo+KPxQ6D3xH2oU7D1KiBYqC4Fp8YVkYk17z51IFO/q5
	 mhdAHpo5+LBEkLzZ3n+NPDGoCDuqJrx/zXjjYlUl8zGUvvC7u/aHsxaN+aZ/27Pwbp
	 t1vp9YrSu4vzQ==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55b2b09e44so260266066b.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 20:44:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG06fvuXajtZjILOd7JFYygrn4IZbegkyPy84YkC2CClt+g+ixditg6V8S768TPOzY7ZhXHWULv@vger.kernel.org
X-Gm-Message-State: APuU4Z/NlKt4dZ7Y9K5fFR8yx+X0NeT6dHCTTwykpRRsmPkW1o9PMApk
	KrCSGPlcfRZZZ6eft34KOrm9h5YOAibzWsEP9UL5ScIPhVGoy6o+IXEWDt6bio12aTGaHLV8g3I
	4DVQaRZStM2ZCSMtblQ/b2z1pksyxt00=
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c55f3bf1f61mr557466b.42.1797050676558; Fri, 11 Dec 2026
 20:44:36 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083855.482119-1-hui.zhu@linux.dev> <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev> <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
 <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com> <axykLT7fJrLzXBG4@thinkstation>
In-Reply-To: <axykLT7fJrLzXBG4@thinkstation>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 20:44:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
X-Gm-Features: Aa3M54q7C_o6S78AbOlYLfC60vs1zUum3p4qrmTt-ATUIjB0oyL-GYVEELTsbug
Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:43=E2=80=AFPM Harry Yoo <harry@kernel.org> wrote:
>
> On Fri, Dec 11, 2026 at 05:15:17PM -0800, Yosry Ahmed wrote:
> > > @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
> > >  static inline struct mem_cgroup *
> > >  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked=
)
> > >  {
> > > -       /*
> > > -        * Fast path: the caller holds a reference to @memcg, so read=
ing
> > > -        * its CSS_DYING flag without the RCU lock is safe.  The RCU =
lock
> > > -        * is only needed to walk up to a non-dying ancestor, which
> > > -        * happens only while a memcg is actually being offlined.
> > > -        */
> > > -       if (!memcg_is_dying(memcg)) {
> > > -               *rcu_locked =3D false;
> > > -               return memcg;
> > > -       }
> > > -
> > >         rcu_read_lock();
> > >         *rcu_locked =3D true;
> > >
> >
> > Do we still need to keep rcu_locked around?
>
> No, we don't need that anymore.
>
> 7ee68fff2ba67 ("mm: memcg: redirect stats updates of dying memcgs for
> all hierarchies") made it unnecessary.

It was still needed until this revert, right?

> Sounds like a good follow up?

I would honestly just fold it here.
