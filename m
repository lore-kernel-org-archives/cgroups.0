Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611550;
	b=ksn5+t1RMzCxdZfr0KEpBPE3zG9xR2kaHYP0Eu6jBzgi4Rrqqy6x+yTKH2vY5O4KfBC8
	 3dAr9s7pvCG2wrbSRZM3GJT3rH8/yGDuRLb8ifkc2giwJYvTW+jeLu1vf/4cjDEjxmFLQ
	 cAbmo+JIzTnzFpXnvCOpz4R06DjD/S0IKJQpzdqy5q9UNQ15/aM4f8NwlcVflpJDi351k
	 D8PdBdPj1N1eMzqBpGAssyF7a1gspm6XyiQR64PoJ2C18zLfrRWf7v9hxq0ZCD6qi+StH
	 3LopbnJldWUQ5C6wOpFrsv6RtYUHXUBhUiLs8iUtz02fdxySSL1JO6gBsSR1/JhcjlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
	b=EsdUEBw/WEfQztn6fHDTuggRanER3BoouLQwmxSpKIRmQwYmDTHtpPON+3MPU3Pq/ohI
	 2hJloLhe1OrIsmAREAulDveH9mP/Tsotu3uPlElVMSg+B3qApfkk3Pg8Shp0/m8fEfn3F
	 IaWjFG6RdCF6nx1mW5iT8AoascMWvpNbhiCQXsqCQRveinFVgLv833B8Sz8sIcke8m5im
	 qHeXzwPbONyDVFHv3lg0gYwbm8TBV3D4b8Y02uqzXmD0JJasOGjEbUMiE1mmmtR1X6JFP
	 tnDaczQxV69o75/62VD7ldDHDf0cpEJOcIMG0npmBkYaEe2xuCGGYa0i46JZEbyhVBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbDTMuHW;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BA5606A324
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 02:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BA5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbDTMuHW
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1764908b3a.1
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 18:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611549; x=1797216349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=gbDTMuHWHBJgERGyHkNmpmsTD88XX1YazmRPxFyNQx2xUAvA0RRiJKmXEdvYMpLTSI
         me9Pd2PvmRl872hy62i4Ea7LnjPHYcNHJpkyCPXGXKulOrrK41c4YN2w8s+WiXqvrbji
         S/v9gr+/R+2HQjJMev544/17T7+AvZvd50KK7zwtBDQreIgOUWdalmOC9ZMqlw7NtABY
         u/wglH0QEhgu/mWoaEE2sXzczMM/OFqSVUetsxLkrERgXK+lmKtGWL2NKl/JN45hpdRP
         4Gd6QgEbVITmH0budrTIZZGg8qHLVsImfIML0VA7Ym0FALvBCJBr6vESPItsT3o6B261
         KNvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611549; x=1797216349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=Z8W0O5xVLC2JVUGPj+0QRxTnOiB3rNpylwGlkAsHkFfjKKVaEsYeb+Z/Cfrlt1G0XP
         hb0ORcEs2ZFgVGEJKITjCmQ/hp8kuCROgTgNh0Qx6nbtCqY64GZ4W6bkxuxaBxu11luF
         HnMK4mc78hviX6qa1EIdOo1jAlMrZ2rC7Z9fZZMf2Ajbr6vTan5pOr3/jnXBuEgsZUyR
         8q2SSSuyXhXwj0Y9RTdadfJsr1RK17gKjSJaldFNzAjBZzpyM/8a2iy1P/es14tZpLl6
         bMSDGOurtyyVv7AGUrVDaDyVq8qLfRmm63L/uXzMAsPOcGqs0glCC2/0/TbBzZ4ereNT
         HuuA==
X-Forwarded-Encrypted: i=1; AL+hErF5/ddpo+Ufa/ULMT2+BcQqLVY7ZI3P+VlOxKwc3RpK1YzSn8mryk6mtxVSKedqLWKu5v7yJu08@vger.kernel.org
X-Gm-Message-State: APuU4Z/CksSb3e0N0G05UhAWjcE09ITG++5QBKLctatsl/5JzCfLN+ty
	/TQTkm0vo3oDEh8Miwip63zwEehy9Zg2xk4NhQOWbwzdqUGaIbqKfl4u
X-Gm-Gg: AZFdTZdvpAxy2unwdJLsRoU5/6XL/u/Gk3JzjiLrluCTEKr7r6M5OUgr+y5dL/iVazK
	m9c7gHEKQFIRHiaMnff0GUokhbO3/iaIVpqP8Mh6jFaBSGkZCe7wMgLzr2XNCj4OZhimh8tJDKC
	L/saL7PrlbOGN3nOcadD/19LMwCvP5GY2YLNdxkKp4ls6DJ9rNr284IfP+7Cd2uL2iTKs1xUs+q
	vj4sEYc4SgugZRtYA624FMDilcR4yvMlwHS+LS6M2CcgRmuzg7xFySOF3sdqf9i7N8HUNJhuA2E
	nuA/0Fo8IiqCptFsm+8luZI9ekO0/ojhYJj8zttojVv6RSSMTMRjkH2kqj3Hzw6kRbFXgHz3s+n
	HSs2aPcej9D/Gt0zs33MptaAFbroUAf5Xi6VliRO/jCEL5gVSgMOuNqOuHedRij93igmxH0BZK9
	zvRcQDkLKZNmkoiBe6jHFimCLOrfArV+OQfI4NUINyEOiqct3Z5P5ydeb/qaBJLe86Rs9uVc3CC
	KKzDFy8xcvKcWeC7yrHXsVStvFEovWuD0Dk2GJxCgt2t7aaSAWFJdQ7QFnvNY+2VeQXT5ZFsItw
	ecx194aCGG/a9LGjuWNy2s5m+MqOHIW7kLvnO4hOVpQ=
X-Received: by 2002:a05:6a00:4149:b0:8e1:e58e:75ba with SMTP id d2e1a72fcca58-8e1e58e76afmr1085390b3a.23.1796611548300;
        Sun, 06 Dec 2026 18:45:48 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5517csm173753b3a.3.2026.12.06.18.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:45:47 -0800 (PST)
Date: Mon, 7 Dec 2026 10:45:35 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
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
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <34630c50-3448-4afd-b69f-fc3ea7d5e20d@gmail.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>

On Fri, Dec 04, 2026 at 01:02:38AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> Complement MGLRU's eviction-time tier-PID protection with access-time
> frequency-guided promotion.  Introduce a unified set of helpers based on
> the referenced (access) count of a folio.
>
> Like LFU, this uses access frequency to distinguish hotter folios, but it
> still reclaims by generation: the generation and the bounded refs together
> form a "logical refs" count.
>
> Accesses increase refs; refs crossing a threshold trigger promotion, which
> moves the folio one generation newer and caps its refs at a lower
> threshold, so a folio in a newer generation with lower refs is hotter than
> a folio in an older generation with higher refs.  Gen aging then lowers
> the logical refs without updating every folio.  Accesses from the page
> table and from file descriptors are balanced with defined rules.
>
> This limits protection from old hotness at close to no overhead, and
> enhances MGLRU's ability to distinguish hotness levels over a much larger
> range.
>
> A folio's refs still map to a logarithmic tier just like before, but with
> more formal bit definitions and more finely defined thresholds:
> LRU_REFS_REFERENCED (1), LRU_REFS_WORKINGSET (2), LRU_REFS_PROTECTED (3),
> and LRU_REFS_MAX (7).  The PID controller can still operate coherently
> with the new FG promotion, but the protection ratio is softer (2:3 -> 1:2)
> since proactive promotion is mostly good enough.  The setpoint now also
> spans the cumulative mass of the tiers below the candidate instead of tier
> 0 alone, as the new thresholds are fallback tiers that a folio never falls
> below.
>
> By making use of the newly defined thresholds, simplify MGLRU's usage of
> PG_workingset and PG_referenced: they become the low two bits of the refs
> count, with the higher bits provided by LRU_REFS_MASK.  This reduces
> MGLRU's original refs count bit usage by one, since only one extra bit is
> now needed to record a max referenced count of 7.
>
> This doesn't affect classical LRU, and it addresses several shortcomings
> of MGLRU's file-descriptor cache protection:
>
> - Long feedback loop: protection is only activated after enough re-faults,
>   by which time the hot folios are already evicted, or no longer hot.
>
> - Limited tier resolution: once the refs count saturated, MGLRU could no
>   longer distinguish hotter folios within a tier.  PG_workingset also
>   forces a folio to stay on tier 3.
>
> - Eviction hotness reversion: because PID protection activates upon
>   eviction and always targets the LRU tail, it tends to protect cold tail
>   folios at the expense of hotter head folios.  Once the tail folios
>   consume the PID protection budget, head folios lose their protection.
>
> - Additionally, the PID cannot distinguish the access time of folios that
>   share the same reference count, and there are only 4 tiers.
>
> To achieve a frequency-guided framework, this commit introduces and
> reworks the LRU_REFS related helpers and definitions. Most of the work
> are done by the helpers below, check their inline comments for details.
> They collect references from different access channels, following the
> same rule but different context:
>
> - folio_inc_lru_refs(): Called on any cache access (folio_mark_accessed)
>   or page table access.  This is the main helper: it promotes folios
>   according to their access frequency. This performs lazy promotion.
>
> - folio_inc_lru_refs_walk(): Used by the PTE walk path during aging and by
>   the batched look-around, both without the LRU lock.  This also performs
>   lazy promotion.
>
> - folio_inc_lru_refs_isolated(): Used by the rmap check before eviction.
>   The folio is isolated and hence this doesn't perform promotion by
>   itself; the folio will be added back to the right gen upon return
>   according to the refs and PG_active placement hint.
>
> Refaults restore the saved refs, capped at LRU_REFS_PROTECTED.
> Fault-driven refaults with prior references also set PG_active, keeping
> the stronger protection for page table access.
>
> Consequently the placement hint for newly added file folios also uses
> LRU_REFS_WORKINGSET instead of PG_referenced, so a folio accessed only
> once now starts in the oldest generation rather than the second oldest.
> The previous one-generation grace was an artifact of the fault bias which
> is well described in the cover letter of this series, and it depended on
> LRU drain timing.
>
> PG_workingset and PG_referenced are no longer independent flags under
> MGLRU, so existing raw folio_test_*() callers need to be adjusted, which
> is covered by the following commits.
>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
>  include/linux/mm_inline.h | 107 +++++++++------
>  include/linux/mmzone.h    | 126 +++++++++++------
>  kernel/bounds.c           |   2 +-
>  mm/folio.c                |  49 +------
>  mm/vmscan.c               | 342 +++++++++++++++++++++++++++++++---------------
>  mm/workingset.c           |  47 ++++---
>  6 files changed, 418 insertions(+), 255 deletions(-)
>

I carefully reviewed each patch, and the overall design is excellent.
Thank you very much for Kairui's hard work.

I also tested it on my Fedora workstation, and the performance gains
mentioned in the cover letter (SQLite+grep, FIO, build kernel) can all
be reproduced normally.

LGTM, Thanks!

Reviewed-by: Vernon Yang <vernon2gm@gmail.com>

--
Cheers,
Vernon
