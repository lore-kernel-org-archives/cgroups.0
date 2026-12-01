Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091126;
	b=fa1d9AbAUQwesJfCE4oM/39JCAL/jOZiAZlJXbb49MTvFDkuj6dbIpNFRfR6J6n8tFdx
	 oEGuRpq1zrEL4cDwBbnSCgo+i8DsPlFv2vaFwGpgUqjPt5sslRbaVdD0pEoG4ZnCEKcIT
	 e42bPgQtS7IC2VGrUnyRkWLywHtyzp0gGoFxRRyyrUGlZiUd5zrDI9lk2tIokcGenTTNF
	 e5q2hRXT4Cj4a7xoInpqhaIeetwuLCT66hV7joMWNZMvPv0iFbIosuxLxByUEIreJWXhg
	 tzSdBDy/hjAguDaYIjCBrcLS7Vikv/+5RFjAFQ/7MZ7Vh7rSg3ZS7vmuhFhCx7aIOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
	b=3QEPjY1/7m+7QAeBqtEId8T1J0qWvREhq0JksZ2QLJ+//o26wgFwZkwZ9khzupUK5c5r
	 ZLfcQ5svLrzABwpEva47RBQrwG2Ul/VRjCUqRtJ0dsWFbDiFfydblZsZ3pjFzXelFQwX1
	 oLuHGqpufU3lYD/3q7QJDb9ApkgDYHgrcBtHG7pSBfLDMCJPsfE3Vg4z04F4asNTXz22F
	 T8SBmz0iPusQDiKgVsz+6KdIJTLLG5YLJE01udWxbEtHz1odl/9BzA7n5qNNqMn68IedO
	 vrF4L/s3gTP65+DyGT9xPzdOl4q6Blqa+lIedxT0nNyDI3Yj+y8xmXPpHI/kAeUlrjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o946EJFN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C31D606A31A
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C31D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o946EJFN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so83086385ad.3
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091124; x=1796695924; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=o946EJFNkyV6w1yotXkjysRjiXl5uSlZ4W2GUD4l+OLsQI7DD1VApcckxMOHt8nB67
         ReFFdwV9cYtSReQH25e4l3szt75LnymHlLkfzOEtsNEEuMfKFgOiTakaty4KmoTmdT3z
         Kz5mfmHHYZs3KPCJr8PsgCVaOXvZR3S/8RkABVXKpbPPdyi+zh8SrbQFh4V5AZlbEHkY
         oqzQLMO3FLDXG2+qSS9ehiPEaEiBiiJEYan9RsYs3Pfeyoy/cnMdtb3aJKmc9Z7QoRMk
         ZfvRGbxLbBf6e6CKGvcs9ou8rv/chXPUB0Zrq2RcTGPDI9g2HHRwl/SJcfXMGskOkqdR
         I1fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091124; x=1796695924;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=s8dPgEWTltZPhj8oMNSaZdvHAqR+FXUF6Kv9Eo7qY991no0dSxdk3AG5VXK1q6s9YH
         l6y78Mb+U78H+rV2RvhCzbfX3mMXvAYe2I6NjGbHd5TgV9JrAzEKjR/TLNlnmaBTVRDr
         iIldpWxPQ+5CacJAbYtigqBRWUA0tWfuAv04LBxfAwStmQFchthAJPf3mbBLO5ihFwdg
         isd9sIjR5o5jMWc/kG5IotalFNgxzIwOLRg6MCvfnZGjLdqL/ueJklBSCodWqzieZWMp
         gYBDS+9UZXC0PlW0jfWCXMkkzR7T8bXBGeq157bljjDjJJF5muf9W2eIEL4MEjXTR11t
         CGxA==
X-Forwarded-Encrypted: i=1; AL+hErGLc/Qn4RNYRWWn3vGsB4FzuwdH4xzkDItMYegkrj1pzLAkHTcgZHqxU+SzwkZEX4J16Cm0bDi+@vger.kernel.org
X-Gm-Message-State: APuU4Z9epDcVyLHhLKaePMFJnWRy+FXZdwoas60KcHQIo4YeTbg0tTBe
	ixtKpUtAk8dv8gLhVUjfGlrQvGapUgKIw+I+dLmCh0Rrh5IvklIkTfp/
X-Gm-Gg: AZFdTZezpocDk7xFHbHiiBQeGtdK2oACdGBAXx1JS/4Kn5RI9iF377FETqCpVWccji0
	qqjdrvgEQEMcQ7uccz5G7l51CzGNafnkZXL+8ibkJHhaJ8/xLFxqfVpw8SbwM6WSkVR7fwVwrLC
	qOU3Dkc0jbA7fDBPvzQ9OY9R30wII4zKNkX7nKCEKSgUfuGK7W7rmYEKr3WG1nAJ8gq6Sd7cq1+
	89DKAIJXGtYEfOBtUOqhqjpgSog6xdysTvIopYWBAnio/fmE/b/qfQRGnLp2IriQFY6ZKIF1CHl
	QgkpXlOt79832g1I3AWxXGzb+wFO5c6h0hF+mf2ktWoEvAndgN/pzfdiKYCt7c9rdY7S5hJKHR3
	J39C+kjxq9/pd0aybL//Ke7vnJG2ZleFbzYzSn72N4Pa5KRQA2lZm3C68wq7i3COrGUhcQSkcZE
	0chJIwhOOvGTowzA/fmFd6oWhskffHVAa3Z8SOg3H3QY3zGCo7JjBAm1xvixNAkjBNvWmLIHFkO
	jmXJ3mAq86M8zoAHIeM8ou37vqx4qNn3Itc+4xxcuF25nB+BDiH+5qP6stPIe0USxxO/oZSfR7B
	w+mRpiN3pcQyGUHqwOisAJlrnXI2AfDorD5q/0HGv1IWd72fa56y+OqdyUGxgi5UvQ==
X-Received: by 2002:a17:902:d60f:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f0b9123089mr229446445ad.28.1796091124298;
        Mon, 30 Nov 2026 18:12:04 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm116891195ad.49.2026.11.30.18.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:12:03 -0800 (PST)
Date: Tue, 1 Dec 2026 10:11:52 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <9f9954e6-bc95-4320-bead-316423d9bbd6@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
 <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
 <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:55:28PM +0800, Kairui Song wrote:
> On Mon, Nov 30, 2026 at 10:43 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> >
> > On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > > From: Kairui Song <kasong@tencent.com>
> > >
> > > [...]
> > >
> > > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > > index 4e85bb520f76..27ba7fa6ddd6 100644
> > > --- a/include/linux/mmzone.h
> > > +++ b/include/linux/mmzone.h
> > > @@ -453,57 +453,103 @@ enum lruvec_flags {
> > >  #define MAX_NR_GENS          4U
> > >
> > >  /*
> > > - * Each generation is divided into multiple tiers. A folio accessed N times
> > > - * through file descriptors is in tier order_base_2(N). A folio in the first
> > > - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> > > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> > > - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> > > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > > + * Each generation is divided into multiple tiers. A folio's referenced
> > > + * count maps to a tier as shown below (with one extra refs bit):
> > >   *
> > > - * In contrast to moving across generations which requires the LRU lock, moving
> > > - * across tiers only involves atomic operations on folio->flags and therefore
> > > - * has a negligible cost in the buffered access path. In the eviction path,
> > > - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> > > - * infer whether folios accessed multiple times through file descriptors are
> > > - * statistically hot and thus worth protecting.
> > > + * MGLRU (frequency guidance)
> > > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > > + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> > > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > > + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> > > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> > > + *   4      2   |
> > > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > > + *   6      3   |
> > > + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> > > + * -PROMOTION->-/
> > >   *
> >
> > Excellent design! Unifying the scattered PG_referenced and PG_workingset
> > bits. Thank you very much for your hard work.
>
> Thank you for the review and comment!
>
> > >
> > > [...]
> > >
> > > +/**
> > > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio being accessed.
> > > + * @flags: The type of ref: FD access, or mapped access optionally with
> > > + * executable access.
> > > + *
> > > + * Used by both cache access (flags == 0) and page table access (flags ==
> > > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > > + * Context: The caller must keep the folio alive by a reference or the page
> > > + * table lock of a mapped folio.
> > > + */
> > > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > > +{
> > > +     int max_gen;
> > > +     int type, refs, old_gen, gen;
> > > +     unsigned long new_flags, old_flags, max_seq;
> > > +     struct lru_gen_folio *lrugen;
> > > +     struct lruvec *lruvec = NULL;
> > > +
> > > +     type = folio_is_file_lru(folio);
> > > +     old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             old_gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             gen = old_gen;
> > > +             if (old_gen < 0)
> > > +                     goto out;
> > > +             /*
> > > +              * Lock the lruvec if the folio is on-list. We are already
> > > +              * doing lazy promotion so in theory we don't need this,
> > > +              * but for now, concurrent aging would still corrupt the
> > > +              * size counters.  This is a temporary limitation and
> > > +              * will be lifted very soon, so the lock here is not a
> > > +              * performance concern.
> > > +              */
> > > +             if (!lruvec) {
> > > +                     lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> > > +                     lrugen = &lruvec->lrugen;
> > >               }
> > > +             max_seq = READ_ONCE(lrugen->max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             if (old_gen == max_gen)
> > > +                     goto out;
> > >
> > > -             folio_set_lru_refs(folio, 1);
> > > -             return false;
> > > -     }
> > > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > > +                     /* Promote second page table access or executable */
> > > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > > +                             gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > > +                             gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             } else if (refs > LRU_REFS_MAX) {
> > > +                     /* LRU refs counting overflow, bump the gen */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = LRU_REFS_PROTECTED;
> > > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > > +                        lru_refs_is_workingset(refs)) {
> > > +                     /* Defer eviction of just accessed workingset */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             }
> > > +out:
> > > +             refs = min(refs, LRU_REFS_MAX);
> > > +             lru_set_refs_flags(&new_flags, refs);
> > > +             if (gen != old_gen)
> > > +                     lru_set_gen_flags(&new_flags, gen);
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > >
> > > -     /* Promote on second access */
> > > -     if (folio_lru_refs(folio) > 1) {
> > > -             folio_set_workingset(folio);
> > > -             folio_set_lru_refs(folio, 0);
> > > -     } else {
> > > -             folio_mark_accessed(folio);
> > > -     }
> > > -     return true;
> > > +     if (gen != old_gen)
> > > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > > +     if (lruvec)
> > > +             lruvec_unlock_irq(lruvec);
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio.
> > > + * @lruvec: The lruvec the folio belongs to.
> > > + * @vma_flags: The flags of the VMA being walked.
> > > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > > + * @type: Returns the folio's type: file or anon.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> > > + * look-around. The LRU size accounting is batched by the caller for
> > > + * better performance.
> > > + *
> > > + * Return: The old generation the folio belongs to if the folio is still
> > > + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> > > + * the folio should not be promoted and @new_gen is not set.
> > > + */
> > > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > > +                                const vma_flags_t *vma_flags,
> > > +                                int *new_gen, int *type)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     int refs, gen, max_gen, ret;
> > > +     unsigned long max_seq;
> > > +
> > > +     do {
> > > +             max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             *type = folio_flags_is_file_lru(&old_flags);
> > > +             new_flags = old_flags;
> > > +
> > > +             if (gen >= 0 && gen != max_gen) {
> > > +                     ret = gen;
> > > +                     /* Promote second page table access or executable */
> > > +                     if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > > +                             *new_gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > > +                             *new_gen = (gen + 1) % MAX_NR_GENS;
> > > +                     else
> > > +                             *new_gen = gen;
> > > +                     lru_set_gen_flags(&new_flags, *new_gen);
> >
> > I see that when folio_inc_lru_refs() sets gen, it checks
> > `if (gen != old_gen)`, a similar check may be needed here as well.
> >
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> > to check that as well?
> >
> > But I also looked at the implementation code for
> > lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> > operations, so I'm wondering whether the check is really necessary?
>
> I tend not to bloat the code too much for too trivial optimizations..,
> aging produces new gen, so a next aging is very likely to have to
> promote privous folios IMO :-)
>

Yes, that's my thinking too. Trivial optimizations are not necessary and
instead make the code more complex.

In folio_inc_lru_refs() sets gen, removing checks `if (gen != old_gen)`
that as well would be better. It avoids someone else later being
confused like I was.

> >
> > > +             } else {
> > > +                     ret = -1;
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > > +             }
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +
> > > +     return ret;
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > > + * @folio: The folio.
> > > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> > > + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> > > + * isolated, folio promotion needs to be done by the caller.
> > > + *
> > > + * Return: true if the caller should activate the folio, false to put it
> > > + * back in an older gen and wait for a second chance.
> > > + */
> > > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     unsigned int refs;
> > > +
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > When the old refs already be equal to LRU_REFS_PROTECTED, the following
> > checks may also be needed.
> >
> >                 if (new_flags == old_flags)
> >                         break;
>
> Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
> folio in newest gen with max refs frequently, while here we are
> evicting cold folios.
>
> >
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> But I think we really need to have a variant of try_cmpxchg later, to
> skip the barrier when the old equals the new, speculatively.

Looks good to me. Thanks!

>
> Anyway, really thank you for the careful review!
>

--
Cheers,
Vernon
