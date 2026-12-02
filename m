Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232331;
	b=Rs741KI1yCvT9rCOCsgJ9hLsYNVq754qwKTZCSP3TIX+iZ8oWFVRtd332Mqm+Qo1NLtu
	 EuPoDxm/ZHNIhxX4EmAFezzA28zt4m5TKRyy6XRBTyayzBikYjBiMbH0dMi0a6eHqlutl
	 JdvJH8vzkNm5rAoLz0dX8VReMsyAvJZf1g5H4g8HDvnHC/hXY+A49B6h7K5YZ3fOVL4La
	 ZfNCmINS0eoqFYAMSlvMqQRgVE/A26zyWc+AzgBLCIxa5oHq/GfFVSUrlfd07GCoi5N5+
	 3WNnQBUTC1+VAfvebC7YgNjpGeDzhQVD3acYI0wsGRU7Pejk93RU75Rf9M+ZYZi2GFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=I5/0w05NlO9FHI3n9PTeUdY6i5YlWAfQX3K1q7008Mk=;
	b=hCflngkBGPfKO1457A6ZgXhT+2JgxJlGqMvXDmBCY6kCQK1UhWK/qKpehmBoNkeI2il7
	 IWvCe1DwdIxIYtw4yor7CeleP1xH9tgaQ7C86nHkuXKSfZpzbTuHEb6RE2OeC473P23CO
	 /fhQVcvzYc5TsKrHyBfQcrvq6IwDIie1wRuA2SHYJeSYhMKFRkoz8gkrDVx7QocUtIscq
	 2mXS7ANogQpE+2VzWFvQgnYlfyBy+OA2NYw6JQKBb8Mw7TpC6EFzusi1nfYXHwxjhqQNq
	 jRW4mGyXWM1jeh8m3f9wlk9bSbwNqLK1NJPpXJVj603C1DMEOJ7J9jo6VcNTXU7xRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dGR/8l5F";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A382606A327
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 17:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A382606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGR/8l5F
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so3998524a91.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 09:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232330; x=1796837130; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5/0w05NlO9FHI3n9PTeUdY6i5YlWAfQX3K1q7008Mk=;
        b=dGR/8l5F4aa65vJrpKh7w6DLsnQl4O81xMLJmPEKtA/zm/yudNZ219j2gfFm1PpMuO
         M2dnUIpO9iGWT5ZkvDVOVCuOEqKHMbnE7jRp9LwRVlnfsp+iu6EQuaNHkbc5vC6eyW9z
         +AGanXGefBQvcPSQU/NtRNMVM4GI6Q+/T8sHRtX+5ocak91AabFXNL3zGNaG3Pk0W7XY
         MAAy4yRvKq2cHgKTTOppNodDkKdF9eLXQ3WBCviop7mnfxNCf/6Kkpdak/7ccUdVWmaQ
         0PnmRS5ZVPFZFq3wclSuCti7AhJBYtRh59qCzpCjVbmMf1NVCCM9zDUVkyC6HtgxYkBB
         0bDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232330; x=1796837130;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5/0w05NlO9FHI3n9PTeUdY6i5YlWAfQX3K1q7008Mk=;
        b=m5jj32bQ6PM9jEvkDGo/t543eOkweQfhBRub8mZJpxELyphF8VZABowhLKkXJ8+Bwg
         zWFkcuedl7h1RzOkGNLXxqBiQL4pPjgDoMHUpK+ULp/SEvKKmmQodOn6BiQTasVaIcuI
         9Gn7AfsKaAB8jUG1b9yU8m4eRvPtwEptlOv0+v3aLynmdb6OCHJpgkID8q5hqgjcHKlB
         rppvkiWCu1N0NFC7EXarVS7oDFX48sGt+Jcy88lvsfPlhNF0yCi9lK/6eGuVKfG8SIji
         lV9KC6aDIyBHEJhEfI7G5B8cjCbPZ/6Bdg/37EEXIPu2W8OweVJNOstthw25ESO1g8ji
         j4YA==
X-Forwarded-Encrypted: i=1; AL+hErGWc5z+nh4UEfb7pCLqgoecSRMhPKssHEL55aqhr9Lx0+pGWrLj/Ol9bGZsciurxmoUrdNxsXEa@vger.kernel.org
X-Gm-Message-State: APuU4Z+OGow6lSskMaifGawQI5kTG6JDwVqMIzfS3Ia1BXIflIFYahIh
	hkr2DdwxI46h+cjM/mQQdh+bbt//AbKR4q5cQCct4+TJngM8qK/BGE+q
X-Gm-Gg: AZFdTZfu7RKsqVCY9jWH77IC3f/gtml6YYt6Ux8cbDtcc1ch6ntLAO537rj05gSSxNt
	9RcDRz0FHxlGX0RBWSnukCWaeQYgAerqWFsbF0YfAMGhZmRlEU7hSMCrknjo2wI7yoNOgT4cgRo
	r0L+9K/YIidtHl0tk/qyN8ZCjy3pMYa2SaWs3o/He+JDPy6NQhTxrCcrwWx/Xc/ISfM4EsCQnEf
	3/RIuXJyRrxMHz+PrtIEuc38g3NcZBo0myajRtaG/iqDFo/dHTNM1OazE0Dwwo6FQIg3XEwjZb3
	iXApjX/858N2TSNz9xHsY1hZ4NLbK29vr6eZRwapaO28YeEf9eNk+LoPr85GXd3rdlNdVQSrXIT
	OpMWlCPekv8W6FvcowBqoCCth2zPWrza6jf4AEZUyPPO9kl4zfl0lzBAl7uL/+y8ewlGmCZ/jxV
	pqco27YAdBpRChy+Zug05mTvKCyVt0HHjBSEJ8u0kahi/IMV/BagLWfS1eQMD8K6BMN0aXT5X0A
	I8D6hZxeHK/MMRrcRbFI/8IedtP89B5vrkyVKQAT0sWzxtAtr0O+nAfX/VLG0sKcsR/wvlBwHPH
	CcqKS9qpPNodECGAsZzek1fha5anWsoPiVxOCQK4zParRBt+4rnYMsuj/vakzhbbdFlPVmY=
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr28931049a91.9.1796232330321;
        Wed, 02 Dec 2026 09:25:30 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm62534a91.10.2026.12.02.09.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:29 -0800 (PST)
Date: Thu, 3 Dec 2026 01:25:14 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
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
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion (MGLRU-FG)
 and flag cleanup
Message-ID: <aw-9rUJdAUxHUOG1@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>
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
In-Reply-To: <20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>

On Tue, Dec 01, 2026 at 07:22:18PM +0800, Andrew Morton wrote:
> On Wed, 02 Dec 2026 04:18:40 +0800 Kairui Song <kasong@tencent.com> wrote:
> 
> > This series implements MGLRU-FG following the idea proposed at LSF/MM/BPF
> > this year [1], based on current mm-new. Depending on the workload, it
> > improves the performance or reduces IO by roughly 10% to over 50%,
> > fixes multiple long-standing issues with MGLRU metrics, and drops one
> > page flag.
> > 
> 
> I gave this a 2-hour workout on 64 vCPU QEMU.  Everything checks out. 
> It might have found one thing:
> 
> : The test gives a 128 MiB cgroup a 4 MiB file that it reads repeatedly
> : and a 512 MiB file whose reads force reclaim.  The 4 MiB file is the
> : hotset: 1,024 pages we expect to survive the cold-file scans.
> : 
> : With three hot-file reads per scan, the kernel before the series (A)
> : kept all 1,024 pages after warmup.  The 19-patch kernel (B) sometimes
> : evicted every one: in 6 of 10 cycles in one run and 3 of 10 in another.
> : Reading the hot file then took about 2.4-3.2 ms on B versus about 1.3
> : ms on A.  B also scanned more pages.
> : 
> : The result depends on access rate: with one hot-file read per scan, B
> : kept the pages and A mostly lost them.  So the series helped one
> : workload but regressed this more frequently read one.  The trace points
> : to hot pages being selected for eviction, but the run did not establish
> : a safe correction or isolate which of the 19 patches causes it.

Ah I see, this is the typical hot cache pollution vs code cache
pollution issue. Here it's trying to fit 512MB + 4MB in a 128MB
cgroup, so clearly it won't fit and if the 512MB is the cold part,
it will turns the memcg LRU over about 4 times.

Still TLDR (as LRU related things are always complex to explain):
It's a trade off and I consider it a good one, and the problem will
be fully covered by refault distance with no regression.

I'm not sure how the agent actually conducted it, and maybe in the test
env LRU_REFS_WIDTH is shrunk? But right now, FG does tend to be more
proactive to avoid stall cache pollution, while mainline MGLRU does have
the trend of (over)protect stall cache in some cases.

Note the case here has a "warm up" which generates shadow, so the 512MB
is not actually cold but more like "warm". A "warm" scan will trigger
aging, and by trigging the aging 4 times, it will replace previous
hotter workingset, as that workingset is now considered stalled.

Without that, in mainline, stall cache pollution is a sometimes even
worse problem. Many people reported that issues in previous discussions.

See this table which I collected from my VM (30 rounds):

setup    | 512M warm + 4M hot (3 reads)        | 64M hot (3 reads) -> 72M hot (loop)
baseline | keeps the 4M (27/30)                | keeps 64M, FAILS to cache 72M (fd)
FG       | LOSES 4M (14/30) try cache the 512M | keeps 64M, fully caches 72M
FG+RD    | keeps the 4M (30/30)                | keeps 64M, fully caches 72M

The 64+72 column is to demostrate the stall-LRU problem: 64M is scanned
3 times, then it loops on the 72M set. Mainline over protects the old
64M set, so the new 72M only gets 64M cached and thrashes every scan
(cost ~473ms per scan).  FG demotes the old set and caches 72M fully
(only 5-7ms per scan now). The stall LRU issue is harder to handler
as it could get stuck there forever.

Clearly for the 512M / 4M case we should not try cache the 512M part at
all since it won't fit anyway. To solve that properly we can use refault
distance, which is described in the cover letter (refault distance
can help the workingset shift go faster too in some case, in this
case is can help to prevent invalid shift). This RD code is also
what I posted previously:

https://lore.kernel.org/linux-mm/avd5bI-b9y1nKWw5@KASONG-MC4/

Also results on Maxim case here:
https://lore.kernel.org/linux-mm/CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com/

With the above refault distance adaption, FG + RD behaves better
in all rounds.

The idea of FD is when the cold part is way larger than memcg (random
or scan), folios faulting back with a too long distance should not be
protected at all (the 512M part). And meanwhile if the refault distance
is short, consider protect it more proactively.

I have to say we are still trying to tweak the refault distance part
better, but I think we are good and in the right direction.

> And it proposed a little GUP speedup:
> 
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/mglru: skip refs decoding for already referenced GUP folios
> Date: Tue, 01 Dec 2026 17:59:24 -0800
> 
> GUP-fast calls folio_inc_lru_refs_fast() for every folio it pins. After
> its first reference, a folio with PG_referenced set still incurs the
> generation decode, refs decode and static-key test on every pin. The
> v7 GUP helper is measurably slower than the preceding queue endpoint
> in this repeated-pin workload.
> 
> Test PG_referenced first. If set, both the MGLRU refs count and the
> classical LRU referenced state are already nonzero, so the helper has
> nothing to change. Otherwise, check the remaining MGLRU refs bits and
> atomically set PG_referenced only when needed. Reevaluate all tests
> after a failed cmpxchg. This retains the original behavior for MGLRU
> on, off and during switching, including a folio still on a generation
> list after the static key turns off.
> 
> In fresh 7.4.0-rc4 guests with the 19 v7 patches, GUP_FAST_BENCHMARK
> pinned 16 MiB of 4 KiB pages in 64-page batches for 8192 calls per
> thread. Across two interleaved baseline/fix pairs, the single-thread
> median kernel get time fell from 52.9/53.8 to 49.3/50.1 us per call.
> The 64-CPU medians fell from 88.3/85.7 to 79.8/85.8 us, with wider
> run-to-run variation. GUP selftests passed 60/60 with MGLRU enabled
> and 60/60 with it disabled; MADV selftests passed 24/24 with MGLRU
> disabled. No kernel warnings were observed.
> 
> Link: https://patch.msgid.link/20261202-mglru-fg-v7-10-5965a96d86d0@tencent.com
> Cc: Kairui Song <kasong@tencent.com>
> Cc: linux-mm@kvack.org
> 
>  include/linux/mm_inline.h | 15 +++++----------
>  1 file changed, 5 insertions(+), 10 deletions(-)

This one looks good to me, thanks!
