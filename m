Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149736;
	b=0YtP/Lfnn1JBceLd8yWYSX/zBxnQl0dgjEBHy6uVrdAt5UwrzBOBbJilWqZYyJ5GurTc
	 W0So2Jss25a0i7dHD1X26p4TRKmf+XZqWeqoVTQVS2lEPLdb+whjgcwETQtpfQByHITMI
	 w8KceAPlrw9B7tAnBAfqLlgcTh3V1zvn76XvACTY0KJdSQ2QLrrc2y9y2z8OWKai1caaU
	 dqSMtk3ddYMYAUxTC62rlxxyff96nHwMwXAprXuvQw7KAEOoqOA9CF3Bf/rvKVG4gECD8
	 UwFwwT00mAVPtuq2WIa2OgbJuW6kLV5i1qU+I4ySJ4IT4h2XXgfED8muqRqnKoQiQNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
	b=phVOQBK1wtNrXMc8XMN7qjjO6F9ANoHomcSkYTYCNr3qitiUtXTaktEaXS5CMnI7yPV8
	 fkmZP8MVaRPR/b6m53C61oyJQFUf2PT0VTxRfMnBEoBt2miDeSOvuUT9na0tgMYRUE2z3
	 2HBznAjGsszjZscGifNZ5LmrXtTpp6E+pvz9mD5eq4LdBCPGixNiSyGa4bf3NCWeiRGnl
	 LoFYnAJcsdWcrLgqKC9DKL9gntcidK5bcq4OX1MUxrkIFk0kNJ0+oSRN65vK0U0B3781V
	 hQa2ptIpa/2Qp1BglKZsLQWwcNAqDRJOdToZEHJPMWYt0GE+bCzTMc726Ziz4FhgL4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6D7606A33A
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 18:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6D7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c513a854320so999687166b.0
        for <cgroups@vger.kernel.org>; Tue, 01 Dec 2026 10:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796149735; cv=none;
        d=google.com; s=arc-20260327;
        b=kK9o3eM1jHD82golpjTDyAIS8lURqcv0a2MxtHTddCDal1BdokWcMqlpseLxqOoxha
         YmrsXCr2qLrL/QkDOomzpYJupdEFuttnrP2G16dufqjJi8Ct8BiDxPsb4RrEL6/g6ggt
         DPP6AMBVolKirpytu9mxWYoN3edLhrNaYp3SX4bFZL+EIMiTN1qRbN6qVM7E7NnnDvLg
         6xTIBIQL3D/RKkUPbQw/Tk5hhyIY6vdP65eEfaNRu5RQP4L2juiNz/xgtaSvQKFopkWr
         FVUf/pdoqKaQtp5B364GXy65aso2lRlrEp/NQS8PPCBia9hZFCeeasxj+b+FFQiW0rjP
         kq+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        fh=dqKEdhW6FAg6bz5zoM0TdAXthuPG3xUMnX3x0jzavaI=;
        b=j2t015eVcnMEujdtJ05loYFF0WWrz90BCRmWq2eEYsaFefmjbJ2Bj1q/jN/OSANcm+
         QZJHZv6unMwvWz28xT0sCyHVVNWzrqcxvVYRY/p/soR918SFe9cahFJc9bEa6FaX+zQh
         CJauymVjyqqNRJ6Ah3yfxfrYxPU8Iu3ltbZdjE0e1U/tS877CxYINAXM6HepKnke5CFw
         4CGQK/DmhSs8CF4Xo1+qpr/5GZzHU0LrEPIxlHimvZSH29BXMKQzb9oVyrftvVrNkK8v
         4LkoUVAYT8mv42B64ZetjFHLRVqjXhaq5YSR0zT3GLGCT1n0A0AkIAgbs4y+pfL+7kVN
         NcKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149735; x=1796754535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=QBhZF5+RpDYoY6LjFMGBekJlWqVybiMAe3yXxCVBE24l36boIBinrGkCMYEfzHwjeE
         JYtEHjZrXRk6/YPG1K2lPbDmQvAxH8fwD+5aBi4kN9HOQVHkMPdSCJVbAyV2I66gtsS5
         LAPNLQVEM3yP/B+RSZ1Homzz7ZIu0PDGX1MQQUSL1AIBj0iZlrXxX7HHozOkvQmYfvQ+
         LjH8PU5hAcP4qyMVRizKCIBiUK5eK81urNMken1VQ6fPIBJIPhXCeWk8SFEQzyV63ojf
         09OeIlCalcmMIrUkJ8HxIiJ0rgMda6q2g//rPOq3Im8r06OaH159zYKcnhoNGf7sELQi
         LS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149735; x=1796754535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=vS9QzYvzcqtGEI0Pesdpy5sK82oKdWmNTNMd7MXIe0yvWN69m25hbcQvS9PMBqQ2sA
         3zfHHOxrXJjLWWF+t8ijMfCGJ6LlCcYZgAQvO5Sq+jQ0a77nQ6naffiS0mTlbKTjGRYV
         AtygTEujUuSJXdhdPn7ah9lGQyUcqkfEhtLfBYMlPifNV0xs17kSd0cmTi8v++hr0y3c
         IWLfQa1TR0Lgo62vDPM35b7k0acNtnRbH7mtHQ0MlhgwoMFNtonwgS5bMR+umwhRumbh
         8+zdOAXw2F/33EQiuGJxRaD5d15BTH+IvDbcJ3GS6Jb46Jzm2PQCF7gasVolfJWh8zTP
         aieA==
X-Forwarded-Encrypted: i=1; AL+hErFK6zfLRF1GQ/H5dVbAx//36w1wyyCd8EES/ks1P62NvkL+CZF+vDw2hDooJpib426IvY8xvHiR@vger.kernel.org
X-Gm-Message-State: APuU4Z9r+XBMjyV5C8DobRLNQQPZ1kz0aaBSzny2aF2W9VOCriJe0Jqs
	Ne4dmNTvEou9tmgZFh/k7SdX03J/XZVC72Jt6J2keZ/ypIGqVWSeicbC1rgRjJGNM/ecrUNZJ1B
	Yu65DEXpRo94xvsD/nG5Gw8YNOaCs8nE=
X-Gm-Gg: AZFdTZdbH4JVawMmC0qyJKjwdwVDfehB/1Q6RgMH4v6aq2ShM3Kf3XhYSHP5VjlypB8
	hdeaEPXh1RMoQb7gser2PY3U8jv8ECpomYZJaOs076y8DLY7DpuM88T2jeohtCZY7GTDtOR/UrT
	ZIF1oUs33bLcBbnpq4XHc9gYmjPEhAD5Zwor9azSZYSZk2JpG5Wnn1wtUzGtEAMAdH3vEI+suqd
	MOjrw2XCNyka5yKs7oXh+negtoVZkc/hQyCm0Likfy+yx9xYCislBLr8kKtky5GXIbqTu76wtJM
	oFAy8/UnQYWd/cmCI6iajnYeBg8DTtyUaImtXywu78W4lpim/e2x4j44MpzVskhTkgIjIQa1huP
	O4Ia9GjBsAK1NFzJSiJ5wO65GH3eq3XqTMHLMoaWB4t3zJ07KWKREr/ambQLqr0ORMTLoVk0=
X-Received: by 2002:a17:906:1c11:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c513ab38967mr2208813666b.49.1796149734380; Tue, 01 Dec 2026
 10:28:54 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-14-8ffea39934a6@tencent.com> <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
In-Reply-To: <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 2 Dec 2026 02:28:17 +0800
X-Gm-Features: Aa3M54pTpAoHfuW6dSgL8Rb2cuZFIL4fUwOgcuHVyD-gV1RVIVWRU_bFaAmHdFM
Message-ID: <CAMgjq7AX66wi8YPqrkqaPQ30YwBoULT6RUEBVY5B+vRLHafSEA@mail.gmail.com>
Subject: Re: [PATCH v6 14/18] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:10=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 11/23/26 19:53, Kairui Song via B4 Relay wrote:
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
> > ---
> >  mm/madvise.c | 54 ++++++++++++++++++++++++++++++++++++++++------------=
--
> >  1 file changed, 40 insertions(+), 14 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index a36cfe98dd81..7e562e78d52a 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -360,6 +360,42 @@ static inline int madvise_folio_pte_batch(unsigned=
 long addr, unsigned long end,
> >                                    FPB_MERGE_YOUNG_DIRTY);
> >  }
> >
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +     /*
> > +      * VM couldn't reclaim the folio unless we clear PG_young.
> > +      * As a side effect, idle-page tracking loses recent referenced h=
istory.
> > +      */
> > +     folio_test_clear_young(folio);
> > +
> > +     /*
> > +      * For the active/inactive LRU, a folio demoted out of the active
> > +      * list should have PG_workingset so its refault is still account=
ed
> > +      * as a workingset refault, and the referenced bit always needs t=
o
> > +      * be cleared even for inactive folios. For MGLRU, MADV_COLD clea=
rs
> > +      * refs in folio_deactivate(); MADV_PAGEOUT handles refs after is=
olation.
> > +      */
> > +     if (!lru_gen_enabled()) {
> > +             folio_clear_lru_refs(folio);
> > +             if (folio_test_active(folio))
> > +                     folio_set_workingset(folio);
> > +     }
> > +}
>
> These are all not things that madvise.c should have to worry about. Can w=
e have
> some call into folio/reclaim code that will take care of this?

I tried many times on this and found it's increadibly hard to do so
without changing the behavior of CLRU globally, as the whole if
(folio_test_active(folio)) then folio_set_workingset(folio) here is
actually a "workaround" for CLRU, and we have two LRU...

I managed to reduce the code left in madvise here a little bit,
though. I think we can clean this part further, later. It will be part
of the work to better seperate CLRU with MGLRU, or making MGLRU the
default one.
