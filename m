Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061751;
	b=kaFOw0URqxs1pYapNYyo15zIIePVjjAK9kNAL5x6g8tG34KyIJgv5U75MGCNNuipeBIb
	 I6FD/epXK82eq6BbezrEAlHc0mjVDZx6TdeJ591OFHpSfmqVU1LO/GjgA9maKlODw5bNX
	 Rd2ZZWEckN3h0i55IkaLgyIIoem7JQxzr2DCiWRAjcrNSCHe45Eo2lW67SEjCTRTL5Vg/
	 NM2Tz9UC6dQO8gLu6XSvMlTjnS0ugLCo1PskcO28GmDmUml/QcVr3iTGwX2DAdTE99Pq5
	 fMzgPmwyAYV4zH2xFODNTNjvD6shzuscuJIcupi+ETmf4Ctcp72atEPXjnAj4YITBXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
	b=Ru9gzhdzOUPuGjWV82RM0lfy2Q/66yKuuVQMHaKpQp6spJbstdnnX9lj6DAq39XfEK3V
	 eERvdFAkrGD3R4hfG0paG9rZ6q0GSRM/zAqDeVgGasAzmR8UJzRphQYhFtwOEoRGRGBDX
	 Xn6CyBeVBwtLYATGO3amuZ/8gh6aLHsCByb/GKogxCSaHK9bw77B+HXtSejMzCyjTP1c3
	 TXxEImb68Xsh2CJCbbwXz3uyPhWSQjRgZX5G9inMVv3FNh54xhJ7TbXiPsQghsXz7Uvwi
	 /coLMqXbl+cgXZD06tUHJvbPiPsJ2XWQlpGKJs0Ne4Hr/xp47UdTlOqVlqHWzJmOJtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZI+RJJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8960606A331
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 18:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8960606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZI+RJJR
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c515369b627so1209843066b.1
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 10:02:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061749; cv=none;
        d=google.com; s=arc-20260327;
        b=bJr0MqgZDNGP7E37cK8lUIjfU2vhXQSnCAIl7iYnJt7/xC59EXnfMCWrRCzC6lvYlv
         2vu8HMd5XUJPhuWXMwfiIAiVgcoCoCFmUm9QSFSQIYt6OGjf3sCTW01gW3o2DKUGCSXo
         iVXmuWf1LKIRZNZIKecpHKJrGPAU7o/3hLeGQiUaIlo8rjwZTOnuychV/RUkt9FfZ8Dh
         3srw9v/Tx56zq9UEJDGVt1Nt9KX097rA+gXmDl7gFxRcaEYD5O3bonMZR16YK9JI+G1E
         4NV1tLYdeAyXXt7tbz9h1iPhLdFEYHTa3UMNSkWHT+UcB54JJ512kMi7lCtms0nSCMBK
         w/fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        fh=obb0MQnPrvKgEL3tSq0cH1HkUlBPtpxY75iTe2QXrD8=;
        b=Mim1EDjTDJNQIowM9xh3VJvtzHcWlAWYluHpsP1CL85EkdvOXMOipZyPSK1tngY94H
         YPto9uI3KsaDmV6+g4rarUWVZGdMm1tBgyfyftoi51LaQBAWEXQSB40j8UXzuIjTUBeO
         L71UiTJrPuPus9lTLIQ2a8ZRxxLcB6PxYqH0s57SnurLnk2CfzpDE4xpNzTOs9+EPhcR
         GUeDIfhSHZNEZVPRu4fiiNnQ2bRkmIWpwVbzrRn15G6OnMHFFuDHo+gl8KvJvW7sbDFE
         AHN1jkySN07JBY1GokNLc4kF5S1yevGvHBvlvMZUkyOxyT5fj/H/eLOCAdL2UxCXlKPA
         Ifpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061749; x=1796666549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=qZI+RJJRFETIwjAQimUKZd//d5VwPwuv48A/ftWYvMGGkZLaPIExL4eA20C7KCaVij
         +5xebmMLG2NxPD0NX9kjEpUf2Um3gATzut34dkLaLJA5tCJL7KUfjSw4HSw1Y5gem4km
         hZ1hjnbt4p47GcYB/7jZVtwM3PdBQIY2pFkwYYBSdCyDTihNmav8v0zxPKjagPw3n+nn
         74++y+pcF3E0GwXoluEuu8o2cUEc2fJx9GgPTdFFnBMSDYtt0VgaheoLGiUZwOuhjTpZ
         K8gEVh0/8EqR0cwyvVhsK3JzCBzFdXw9SxlAy+s9WPtcMEcEF/X/w4nC8aEHa/igtUkr
         WKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061749; x=1796666549;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=I0pBBK+Tsn7S65ZKbV7FxvECC6JyWKfz+Tv9yegr9EzXQ/fWmsFa0b9pKKKuzKeilY
         GSG8jfrqhmNOei3/Bsymw5PAxcSTDGeh9amlpTwTtVf3JdOtspMglq1K6ugIhB7L5srd
         ra49ohVLjjWzxhlKjey9C3aI+Ulqv9l21nmBPHjKNenfNaYLTgP12npddl6SxgQBSjoJ
         yClle4nEkRyFJlrW2AvTS5x7MuenIUBhnAiUh1uqT/HIfGJ7r1Mc+mByE82RkTK+Mhzn
         sXA9N8tFEZ+RPCNhUqhrkHIHZq8wzAG0OUZ3DTBkVxua11YCA7mAszq1zawg31lTVIpX
         vdEQ==
X-Forwarded-Encrypted: i=1; AL+hErGy6UBcEAZgrU9/8wTKruTBWXgXLFlZ7Ye1PQjBeo5saCn3oFOXQFkz2Z/oRt6fHApw3AlhGS+y@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qop5Ih3yk1wArHF4EJubxsKUUDAE24HBb/KA5/HA5Z6/aCAGp
	mtZze3WBzq4leu/Wq1ucR6T7ZegOJ7SJHFxTAQQZXfOYCX5xqE6H409YI7ByVdjzuKlns50Ptry
	7+WkRI6UmlCZkyUTtQob5Yq2t4bzj0XU=
X-Gm-Gg: AZFdTZeVZQNdt8aaulJfNdPht5SGscxQsQaJTPFY6k4QBTcDF8pHTCvCitC9ynsx0fo
	qZ7DeXwsU+JvzgXTEjJbqSH7YlTcvCfEgHm1N1nfLHY+jMVMJtyYXueUYtD38HymYDCuHSDxfmB
	ojTuc1vkbtn+fjSP5nfjw/1wnp6s1dyedjcDUS3uiVuZ6P8Lu6VNfBy3dkRUQC3R8tEubQi7JrR
	WNNHdptzlNjBQLdJe8+oNKJsnWyVWZIM929tUCv+04mj22b4gYxzkN/zIb1M1zfJTl6xrtHoYLk
	WiqG1muc3/pdbpldzGOGwJ79wMlLSMu1AK8gteXfeJFtO1PFWxpn6jhDRkk3S+PD5NV2aeglYMz
	NuYKNCBa/91ON/pJdNfoqUfWpt7FYIq/XpHSaNAb7a0CiQRbmWJjuOKJ26wQIhSOYbwVOvQ==
X-Received: by 2002:a17:906:1553:b0:c50:576f:b39e with SMTP id
 a640c23a62f3a-c513ab0cf13mr1915326066b.26.1796061748703; Mon, 30 Nov 2026
 10:02:28 -0800 (PST)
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
 <20261124-mglru-fg-v6-17-8ffea39934a6@tencent.com> <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
In-Reply-To: <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 1 Dec 2026 02:01:50 +0800
X-Gm-Features: Aa3M54r9FNifyaYwFQGYPGZ2Kiva6GpJVv19L4IQB_JBLceAkSEBg8OPIgQSdG0
Message-ID: <CAMgjq7BL8b6acm_y-0gK5pn+v2g-UQ8s1t-7NTd6ho0iGkJnLQ@mail.gmail.com>
Subject: Re: [PATCH v6 17/18] mm/mglru: folio LRU refs based active/inactive
 number accounting
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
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

On Wed, Nov 25, 2026 at 6:03=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Tue, Nov 24, 2026 at 2:53=E2=80=AFAM Kairui Song via B4 Relay
> <devnull+kasong.tencent.com@kernel.org> wrote:
> >
> > From: Kairui Song <kasong@tencent.com>
> >
> > Currently the active/inactive LRU sizes exported through /proc/vmstat
> > and memory.stat are derived from the generation window: folios in the
> > two newest generations are accounted as active, the rest as inactive.
> > This causes several problems:
> >
> > - Unmapped file folios can stay in older gens despite repeated use,
> >   so active files can be under-reported, unlike classical LRU.
> >
> > - The reading is jumpy: on aging, the second-newest gen, previously
> >   active, becomes inactive all at once, causing a huge drop of active
> >   folios without any change in use.
> >
> > - The reading is reversed on swapless machines. When swapping is
> >   disabled or unavailable, MGLRU ages anon by moving the gens directly
> >   without walking or touching any folio, to reduce the overhead. So
> >   inactive anon folios can suddenly count as active, or vice versa,
> >   despite no change in their hotness.
> >
> > With frequency guided promotion, hotness is already tracked per folio b=
y
> > its referenced count, so we can do folio level accounting instead: a
> > folio is active once its refs reach LRU_REFS_ACTIVATED (currently
> > LRU_REFS_PROTECTED).
> >
> > On reaching this threshold, folios are accounted to the active part.
> > On forced per-folio aging or PID protection, refs are capped at
> > LRU_REFS_WORKINGSET, dropping active folios to the inactive part.
> > Note that on swapless machines anon refs are not reset by aging (the
> > shortcut skips the per-folio walk), but the counts no longer oscillate
> > as the generation indices wrap.
> >
> > The accounting is now per folio and lruvec independent, so no size
> > adjustment is needed when reparenting a dying memcg: the hierarchical
> > stats keep the counts in the parent automatically.
>
> I'm still struggling to understand whether the local LRU accounting
> is correct here. But if there is a bug, it wasn't introduced by
> this patch.
>
> [...]
>
> > @@ -4743,7 +4823,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >                                      int zone, int type)
> >  {
> >         struct lru_gen_folio *child_lrugen, *parent_lrugen;
> > -       enum lru_list lru =3D type * LRU_INACTIVE_FILE;
> >         int gen;
> >
> >         child_lrugen =3D &child_lruvec->lrugen;
> > @@ -4756,8 +4835,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >          */
> >         for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
> >                 long nr_pages =3D atomic_long_read(&child_lrugen->nr_pa=
ges[gen][type][zone]);
> > -               int child_lru_active =3D lru_gen_is_active(child_lruvec=
, gen) ? LRU_ACTIVE : 0;
> > -               int parent_lru_active =3D lru_gen_is_active(parent_lruv=
ec, gen) ? LRU_ACTIVE : 0;
> >
> >                 /* Assuming that child pages are colder than parent pag=
es */
> >                 list_splice_tail_init(&child_lrugen->folios[gen][type][=
zone],
> > @@ -4765,11 +4842,6 @@ static void __lru_gen_reparent_memcg(struct lruv=
ec *child_lruvec, struct lruvec
> >
> >                 atomic_long_set(&child_lrugen->nr_pages[gen][type][zone=
], 0);
> >                 atomic_long_add(nr_pages, &parent_lrugen->nr_pages[gen]=
[type][zone]);
> > -
> > -               if (lru_gen_is_active(child_lruvec, gen) !=3D lru_gen_i=
s_active(parent_lruvec, gen)) {
> > -                       __update_lru_size(child_lruvec, lru + child_lru=
_active, zone, -nr_pages);
> > -                       __update_lru_size(parent_lruvec, lru + parent_l=
ru_active, zone, nr_pages);
> > -               }
> >         }
> >  }
> >
>
> The old code also skips updating the local stats when
> lru_gen_is_active(child_lruvec, gen) =3D=3D
> lru_gen_is_active(parent_lruvec, gen), as we skip
> __update_lru_size() in that case.
>
> But we do have some code in mm/workingset.c that relies on the
> local stats:
>
>         if (sc->memcg && shadow_nodes.memcg_aware) {
>                 struct lruvec *lruvec;
>                 int i;
>
>                 mem_cgroup_flush_stats_ratelimited(sc->memcg);
>                 lruvec =3D mem_cgroup_lruvec(sc->memcg, NODE_DATA(sc->nid=
));
>                 for (pages =3D 0, i =3D 0; i < NR_LRU_LISTS; i++)
>                         pages +=3D lruvec_page_state_local(lruvec,
>                                                          NR_LRU_BASE + i)=
;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_RECLAIMABLE_B) >> PAGE_SHIFT;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_UNRECLAIMABLE_B) >> PAGE_SHIFT;
>         }
>
> So unless the local stats are transferred elsewhere during memcg
> reparenting, this seems to be a pre-existing bug.
>
> It would be relatively straightforward to fix in the old code.
> With the new code, would we need to account for active/inactive
> pages on a folio-by-folio basis during reparenting, or is there
> still a way to transfer the stats in bulk?

Hi Barry,

The local stats do move in bulk, and they're moved after the lists:
memcg_reparent_objcgs() does the per-node lru_gen_reparent_memcg(),
then reparent_state_local(). reparent_v2_lruvec_state_local(), which
reparents NR_LRU_BASE + i for every LRU list (plus the two slab items)
via reparent_memcg_lruvec_state_local(); v1 does the same through
reparent_memcg1_lruvec_state_local(). I also added a fix for that in
this series, and the comment above that function addresses exactly
your case, without it "the ancestor would only receive the negative
deltas ... and its local stats would permanently underflow".

The reparenting race might look ugly before this series, but there
will no longer be any race after this commit as the generation number
is no longer bound to active/inactive counting.

The old conditional __update_lru_size() pair wasn't moving totals, it
only re-bucketed pages whose active/inactive meaning differed between
the child's and the parent's gen windows. With refs-based accounting
the bucket is a property of the folio, not of the lruvec, so it no
longer changes when the folio moves to the parent, the child's local
counter already holds the right bucket and bulk transfer is enough.
Nothing needs to be worried or walked per folio.

And here for the lockless updater: it resolves the live ancestor under
RCU, so its -inactive/+active pair lands on the parent while the
child's counter still holds the folio, and the later bulk transfer
cancels it exactly. That's what patch 3's raw signed read keeps
honest.

I'll send a v7 shortly and add some comment or commit message on these
too. Thanks for the review!
