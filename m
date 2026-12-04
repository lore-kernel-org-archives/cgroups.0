Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389917;
	b=pwOQBF7wHjItSRy008/efwH4lTMKwgKjl4Q30KwUFGISNqHxUPWcTwXNa0QjfXwFSnfX
	 ZYEUpZ0TcVsNtzSgrlgculPUBS5/h1dPHRGgK2T/2N5USM2gn/ADTpcw2GZAokUcQSJZu
	 tdl4VwqpXUF0s78+JoDFHBJsd4aLhU/ljM1US/ovEJPVzBE3KgUqX96AuDtJMM4XACXle
	 xW/RO8xX1c29GSC3qe9NPYEnDO3HFUvEnWxb7p+Q2t8R8scGfnvY00bUtLfwM0gVYJb18
	 L5STd1U3tfE8dbTg2n5pOLINTSo2E4F398E5ON8AguQ4Jh6Etkyw+RHxGoF8p4uGqqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
	b=jJm/XsqDo+uFIFdm7nMxD4xb09WX8+bKZJ2MVrgVXTyWyTTqGI73VrYpjs1MO33i8cod
	 S7kz7kng5ezs5aWxCUrWgHuTElMwGKrITWkCkSXd6fvvJM3NdYvHUTLpZAb1edGDX8maK
	 G2QFQpEnQS4bkem2Zye5oFQdvVVHxPowObwBa/H0x3twPnEUh2n7UawzSofiVGMkbjTxd
	 jJF80yBgwsms/Ze4azumiZI1ipF39PQuf8rmFujNGDtHbOfuZ1ra5hPmTpdzhxTUNwYP5
	 tZ7unVtVYY01Hw/mi0tJHpWJedqZoKdZEmoC6p2460XRvFBb8n+w+25Bi5LPv3BTbJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911DD606A32D
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 13:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50933bdf4bso187086066b.1
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 05:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389916; cv=none;
        d=google.com; s=arc-20260327;
        b=ZQvkcy6ELah8P48pK8quC8GLZLS4UfYe5U63fM2ocL8jJAgMiBaY2lgUuzHu8N7Snw
         3lBHvunJkkqOKBcpldeU5Gyp6K9Ebm4qF2iFsDuAs6BrzLzWlzcLwjF0vUKUKxlaNuHp
         26Sg0tBraR/3VAi5mCqXsIleBH7Yr64KXDLHqDbP2wikWR+Yh8ZoYr953LqZ35o60e5h
         xB8EtxdSjlupayCb3uDr6HjQESH8EEFZDp9v2Yc3TuVKC+mc/dtPPaohb4pQmk31htZG
         L9paxY33oH1wdOXLymgpzBgAf11xkQVsB+QENl8f0Uh+ghw0DETGFq6jpWKo8LKfVGWL
         Q+xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        fh=qIXBcduUOkb1KsPU0ZSAI+OP51+Qhs7WCcpn1+2y7Vs=;
        b=PC0CkF6uxgkENtsPt2B78QlHDDs4m9II2pbkyTa0a+a7DTe1EBK6JvDmex9aK1uU7j
         csW8afdrJw9lcdPpO/1uAtfouKlv7adX2J9Dccaj4UQ7bCasAXKnEuF5i/brV/+Xt8FR
         Y4g+Aiq9GhmtHbfxPmsBd0DNkgrKRWePnaREp+STxKzJiYQjYisLPBltY0oBKJkaESBp
         phHFddX+cDVoropsukWxkU4aor1OPApDiixJ5QJr5gj7VZ6oa8jCGfdLteEMoldqGg8E
         n820jFkb5rn4Las0dwm+IYL+VV87x45j3O41ORBtRFcJD9V7N+JuM1vOd1LeROdunaFE
         94Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389916; x=1796994716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=sThhCK+MWZs1rqS45kDr5AZV8Ddw3bPXxcuVS4QPLsvQ0KsRqscssKtkvtH3EK9ZMQ
         8Am84vHsMMWsubnJy1YKCh+ObkaCucGJvkQb02JQqe1wsul5tZchcSw6i0QcWKImN7Wl
         gaWWRQrF12PNiDpL1jhrSR5DFdV++aAiK0JOTv7eohw0cz4LH7w9Nr835XgrSO2hYvt9
         cvl5IwvF/6orQnMBf4q4unDEScX7kgk1brpMd+JstCUx4Mr5nJF1FVC6gMLha7Ka4IQq
         qeqF0F4S68TBPrhq3jnA4H6FpoVjmksgOzj7f7N/s7oxGAZ19diQsRCkkiF8OqCUr6Na
         wokg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389916; x=1796994716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=zgKF83reRwxzU1+zKzlA4Ggjlt5PjohOF4SlyCdE5wS/oFhn1g1nizHH1awkzGIRvl
         YCzCi53rvVg5ZqH7sQ2dRFH/IzYxnLwB+VsQzM2BVQczk0RWQVaK2POFcRL4/1MMfveI
         xEZkec1V/eY8MnVM74X/b7Di4AQNn8pUytiLfNBDy7eUQc2JrUJfDmsz0PlAtADOb5LX
         cQpniIeCBJIjMWai60HjrgKravzfQfL2nKgVB6t+a4durV8OnPGpb+Qkg/RhFDBt+W9T
         WMJ0wa4B063l4uPy5xWHIgW+hkHXL5vCe633KKnZSzYJ1a6APBedL0LDAJzyCTEwAx4V
         m4fA==
X-Forwarded-Encrypted: i=1; AL+hErEzg/rkBqdZEa6avmmGgTp0vWnolkoSSb8d1IHKaHMIPCFJq0s1uuvqnFg4ghKbnkz7jFJ7BxwP@vger.kernel.org
X-Gm-Message-State: APuU4Z9JYMKye/FKeN7Tl/x9g99+BDZXzPGF0icrVCcuzRvEQjrQviiY
	jCxP+0Da5An/NRUPPq98yG3KCQ/vaydDQTRcARO/3ZCOLYNMNGiL5pXrd0X1nl1GQARfbIsIemU
	Inq2NRrChhni5vtE57NE0XjbpZ1TW/nY=
X-Gm-Gg: AZFdTZcSVG6b+Dfukzgby4kyBpgqj8npZ0tbIglWCpiT0GW5sGrjYjmmA14FLAo8SDU
	ceuNrfO+4Kgv4DNac/ie7QYuISbZopGAAleVgguPxj7+LmQW1YF15ImiKwmZ3JAvbxohrLrpwNp
	VJfRsCc6r7gM0G+0S1vlEUL9WR4muD2BTajFJTqbqh5wMo28ybFXdhryQJcUUQ8RIY2aEfe/1Ro
	4hfRnsiWJwNLN+YwDHFIVkfs5MmuRDoR2PNjXNu0uUmvh8UvOvUeUDfLaV7Pk16ngs8bsjnQQiU
	P6LlDqq2ab8FoOE7BgNiWl1wVi0bGyjOHEsaJP/zzLFQjzQJ5t7nmw5lgK1Xx2LzV59LUaT+mJL
	8yLkp5Jy8iCmiN1em1ahA8ZDI3iORiZtm29mrhiepNrJEddJy9Emh4CFRBBUT+ybzyRunfmE=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c52624a4bf3mr135822166b.18.1796389915760; Fri, 04 Dec 2026
 05:11:55 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com> <axKudfuJamQd_i0G@gremlin>
In-Reply-To: <axKudfuJamQd_i0G@gremlin>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 21:11:19 +0800
X-Gm-Features: Aa3M54pR5pfgRMySiedf1Px3VZKM0TAYxcYquQCrfsEIjrxldzlHG5L2JDRXuLE
Message-ID: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:19=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> It'd be nice for us to figure out a way eventually to make this modular r=
e:
> reclaim backends.

Don't worry, anything that looks not so nice here won't stay for too long :=
-D

> The implementation looks sensible and you're breaking things out sensibly=
 also
> so not objecting to it though :)
>
> Also hopefully Gregory's rework of the cold/pageout bits can make this ev=
en
> nicer (I realise I owe review on that, swamped etc. :)

Totally understandable :), BTW, any spoiler available for that rework?
I have quite a few ambitious plans for maybe related parts, mostly
included in the cover letter and previous discussions, hopefully,
there won't be too many conflicts.
