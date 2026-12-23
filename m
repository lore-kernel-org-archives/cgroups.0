Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047265;
	b=QSllXEBi/s2h0IbhF9mvHKAsHZYZlVWa750zMryudUY1sFPAoMVOu+GSNS0hnvFSDgEF
	 a6KGmntdvUzt49GdBONcYuUDpAmTAbfe0CNrk6/Ly6zAiIdlTPDnA3pziDmRWG0zuctz+
	 d0TxYf02LCjPA4ucekLz9EvT8KpW1VND0gCWR2Rqx93bqbJouRHw8PMudYvINZPBAwohC
	 S/anYuraoOV8j5TPj4H85DA1pk9CnnwL1maie7HlW/JYDNWticNCGyUPi0MyFPhuLDgK6
	 FtmV1hqbXU3/Xj4+yAtj/LuLXV1eFT9UtZ1PuumCj6Fo7wyQwWTMgarn+5RhkXpbIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047265;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ja2JXIY/ZSmBWwzf2SUBf3PFlq5Uovz6slwpxJfJXmY=;
	b=axGUtDHVh0BG3/906Ymue7zkSV64D47y5IhimGvQQqQAXSQDK11oVh0YovJhcBQQjrfF
	 LqE3vLjHSXnu7JtMeixkGQz1XW+sFXRnZ63ItzwU7v+fN4rhyP6WIC6uP1omfrOWHR7xK
	 P5HVQu1OslGf/MowDmEfFkaro453JaFzx5H25bgwlXyDZM7tggbi4hRtHD7LLNkb5CqB7
	 ammtp2Ugr/XKoayUJVkZMbsOzHcg1EVP+ZrZzd+tMWJsRRXliN7EWYBZn6ois8S98fh1n
	 rF/teAjA9XzgP4myi5laV6GAVIjJgZlFsEAQ/Si88Rc+w01qzr74utniNiAxbZS3W7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQPdcvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039CA606A333
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 17:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQPdcvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB3E1F000DA
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 17:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047264;
	bh=Ja2JXIY/ZSmBWwzf2SUBf3PFlq5Uovz6slwpxJfJXmY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OyQPdcvUWj3sM4jP8/mfPLWw3o90BNMxh5NkMpNBFrHnFqXM0xJlRnD8Cy2zSS6Xm
	 nBmoySUGoFnVYSgjXRoP1+7b/RRe82ZmT4ZaG4ssPLhsve+DQt3345ryFGmudRsJ+M
	 KGXQ0SGyBgaqYviv1FgzJj3uhpfw/AuVcZ1JytXzDAV3sku0HGCSX9Qs3r1nlcQP1S
	 zsKLj9aMKLQFSaRJiiM4HYvKhfCmVE21dgyXkAG8UvZL+TmApmjcR6jDXuVo5W5BT6
	 JQvMHQBuHfaPIi+rqhUg+wg+iyO3Ht16jqCIc0VJUi8YooR+qC+/WxVl80LFSXG9pQ
	 +z9goSKqJYk6w==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso355999766b.1
        for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 09:34:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuEjhzXo9HhuCixbMRHJ7YgiFmAw3ki07tIisvhesVKzfjPll9buTW9Jy6sbnopWSshhQ8m5GA@vger.kernel.org
X-Gm-Message-State: AB4q+uFuctbPEPTDomZK8Csc2De51/LCTbEHDYG1NIkLD14Ipwi3n4Cu
	lOlbc9DVj/C8EWrXpZiCZ5HtcOX7EbqitLPc3AibUISPzcjjoOCf/2kb0KyGNGjo29ErEqImqSi
	/lWBBVZo67wuhcG3tH90kyfn2ap4y3jU=
X-Received: by 2002:a17:907:94cd:b0:c59:9aac:59e9 with SMTP id
 a640c23a62f3a-c59ea5d8262mr487284666b.2.1798047263582; Wed, 23 Dec 2026
 09:34:23 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 09:34:11 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
X-Gm-Features: Aa3M54qjXWt7No4z_zW3CEC4gs2kZ8Ew17mbrl3gYjwubW1__-T8sWmnfUHZsO0
Message-ID: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
To: daejun7.park@samsung.com
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:36=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> From: Daejun Park <daejun7.park@samsung.com>
>
> memory.zswap.max is documented as a hard limit. But when a cgroup is at
> the limit, zswap_store() stores the folio if shrink_memcg() wrote back
> at least one entry. With single pages the number of entries then does
> not grow. A large folio adds one entry per page, so usage can keep
> growing: with a limit of 16M, reclaiming 2G of 2M folios took it to
> 260M.
>
> Check the limit again after the writeback. Do it for all sizes, because
> single pages can exceed the limit too, when they compress worse than the
> entries they replace. That case is older than large folio support.
>
> More folios now skip zswap at the limit: 96% of those 2M folios instead
> of 75%, and single pages while a 2M folio keeps usage above the limit.
>
> Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Limit 16M, one node, lzo, zswap shrinker off. In all rows but the third,
> half of each page is random and 2G are reclaimed.
>
>                                                     base   patched
>   2M folios, peak usage                             260M     17.1M
>   128K folios, peak usage                           186M     16.1M
>   4K pages, later ones compress worse, peak          34M     16.0M
>   2M folios stored in zswap                          25%        4%
>   256K folios stored in zswap                        46%       26%
>   4K pages stored, 32 next to each 2M folio          66%       34%
>   4K pages stored, 8 next to each 2M folio           40%        8%
>
> In the thread about a zero limit, Nhat expected the excess to be bounded
> and self-correcting, because the number of entries does not grow. That
> does not hold for large folios. It does for 4K pages: in the third row
> the base is back at the limit within the next 64M of swapout. There this
> patch is stricter than what Nhat described. Checking only large folios
> again would leave that peak as it is and give 66% and 52% in the last
> two rows. I can send that instead.
>
> Yosry named this second check as the simple way in that thread, but was
> not sure it is worth fixing there.
> https://lore.kernel.org/CAO9r8zOeR-t6PC2DutwuciVn5S4DYppEEo4Vquqt8gR4SaJ=
=3Dxg@mail.gmail.com
>
> At the limit, the second check flushes the stats again for 3 to 7% of
> the 4K stores and for about half of the 128K, 256K and 2M stores. With
> one reclaimer, swapping out 1.5G of 4K pages took no longer (5 runs per
> kernel). I have not measured many CPUs. For the flush that is already
> there, Joanne saw 0.6 ms of CPU time per store with 20 processes on 80
> CPUs.
>
> Scanning one entry per page of the folio instead of 32 would keep half
> of the 2M folios in zswap. But with a limit of 64M, swapping out 1.5G of
> them then takes 504 ms instead of 121 ms. That can be a separate patch.
>
> Not changed: each concurrent store can still exceed the limit by one
> folio. And after lowering the limit from 256M to 64M, usage was still
> 256M when another 484M of 2M folios had been swapped out.
>
> No Cc: stable. Before commit 6f34b4126b8b ("mm/zswap: support batch
> writeback in shrink_memcg()") in v7.3, one call wrote back a single
> entry per node, so this check would reject most large folios at the
> limit there.
> ---
>  mm/zswap.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869a..033f72840879 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1636,7 +1636,7 @@ bool zswap_store(struct folio *folio)
>         objcg =3D get_obj_cgroup_from_folio(folio);
>         if (objcg && !obj_cgroup_may_zswap(objcg)) {
>                 memcg =3D get_mem_cgroup_from_objcg(objcg);
> -               if (shrink_memcg(memcg)) {
> +               if (shrink_memcg(memcg) || !obj_cgroup_may_zswap(objcg)) =
{

What if shrink_memcg() just returned the number of freed entries? We
can compare that to the number of pages in the folio to that, and only
proceed if shrink_memcg() >=3D nr_pages. This should be much cheaper
than checking the limit again. WDYT?

It is possible that the written back pages were more compressible than
the incoming folio, but that was also the case with order-0 folios
before. We can revisit if large folios exacerbate that problem. We can
also try to shrink more than what shrink_memcg() does by default, but
that would add synchronous work to this path which I am also skeptical
about. So let's just do the simple thing for now.

>                         mem_cgroup_put(memcg);
>                         goto put_objcg;
>                 }
>
> --
> 2.43.0
>
>
