Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778855;
	b=XGQleLIoIqNTEt9fAQYNDNBb7e9G+sVc7V40ejoeCTWuZHAjGfDkKmprxSZlhzZsn4ww
	 ROhFtNJMbz940t7tDOQgAf4rwv51DxzVUBoux+EKm6HmrQgq06IkQhbiIXSxfjrpfuU0b
	 +gk4EWEklJPTpqRVT8psQ3whh/JNEwh3hS+OQmTVo63Qq5sa5P4cPglSft9KtbpDlORSx
	 kehmNRQs9fZow5oK++KZ1WLQMjeNeXRMRVPWu6YTZOV1k3qRlCkczpak9CL5Hw/FqxAjI
	 3KWUI28CCAUmcc6ASWBqOz99N1HyRHXd5LGpsck5lTgcmLAm/w1cAWUIHyx2WrSlplw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778855;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	b=AmY64XKZmL3rPGw1ZQoJI8TX6dTO9tZTmr2Gqtx2fLpT/gQgHWydhav4ciBUUyk44dzU
	 zUpxu77fR4mycbZ2eDND/p5No2beI3NuYvDI2yY5oVUGWfJvqiW403hxmF1fZ22Z6akPO
	 T/04BMtMJU8KKPAjVjvMFx8B1uW/nm245LQy+rfUYnCC9oEYbRfmvSiCOcAt4By98zxUv
	 QhS0GRh14t9ADlbSIz5pVTEyBp0cBR/XVJX8SH+EX9RnrK4VYWPn/djE3v9LyKAJcVKSD
	 SHSOUYwNOiCq9MkrDJt3YVVaCmprvIgeVuVSmDJz1FDmM+iE7SO/gzHTdpKXMzYSmEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEAxukbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7DB606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEAxukbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2A01F00A14
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778855;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DEAxukboIPI6UNyQZdoy19Dm7oBkFf4FMsCaCJNdn9clrPwWCWkN+27ZGz7bNJj38
	 aU6SB1ZlUISKvJXFwYnoj1SipN5cinY3MXOl+jAYT6u7nNF3jnAH/6iRjGhW7mBcE9
	 s6RazAHPmOMIscNuUAHU4QNC1bJ6Z/70/A/1p6/GdA920aolg+3kZ/t5Fs+r9MyvyB
	 ywtM/zOPjDJiRUjBeBluVsYWgDsaclXxnxZsAkltQSzLU6b+pV83DYyQeVNqw8qXVU
	 +WvjtpOX4wdvk5b0OiwsvtJqUsMdbmyhwNt3nWPq/kUxzAWIxzApBqh8lyNq4MADHU
	 e7xs9lNXiOK+Q==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so45917666b.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:14:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4sJ9OHxLde/u5fZDkZ5g+q8ixauEYD7qjiCso/514l0v+Q6pKd/NNtklZ3tJ5b24sWflNHiEB@vger.kernel.org
X-Gm-Message-State: APuU4Z/p2SeWJX3l70Ko8zc3j33TEbthyywid57+xIMVS3ap8xZK+LGq
	44ZovTvhzvczJDF+ncYJpIjY1glOlVtWdP7u3LaqUxDtkyyAZyGRzw36uXrH8jNiAwXvCL9YVKZ
	0Hoz/7QI2wXsu+bJwVGxkfB2Di2qB2T4=
X-Received: by 2002:a17:907:8521:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c5596236b1bmr85966966b.16.1796778854054; Tue, 08 Dec 2026
 17:14:14 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-2-yosry@kernel.org> <20261209011312.101191-1-sj@kernel.org>
In-Reply-To: <20261209011312.101191-1-sj@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 17:14:00 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
X-Gm-Features: Aa3M54ouMSgz_68yrY3bNYq8XCxRErKcdZZBk2d_gdjSgIUsd4v5N_up28xoj3M
Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:13=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Tue,  8 Dec 2026 22:25:54 +0000 Yosry Ahmed <yosry@kernel.org> wrote:
>
> > A couple of callers of memcg_zswap_writeback_enabled() hold the RCU rea=
d
> > lock only across the call just to pass in folio_memcg() safely, which
> > leads to annoying to read error paths.
> >
> > Add a folio_*() helper that takes in a folio and takes care of holding
> > the RCU read lock.
> >
> > No functional change intended.
>
> I'm not yet a big fan of guard()

I am curious why that is?

(Thanks for taking a look!)
