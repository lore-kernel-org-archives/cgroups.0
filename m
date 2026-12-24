Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079694;
	b=4KCzPj+S/DOhxcT4p45bqsF1yiRb90aUMaJ6MojVXJTVB/DfOE1BL+/7XsQjHUNvGapH
	 CUwVgjzGqSyLTcXdgmOHFtgHYtotEhzje5bgAF22BsO94CkpSb9almdDICvI3187BxYBU
	 J1XAZjdiTXnS2ZPotxqsLLPYNR+TfrTAqqIwoxTURJMqmi45d4y0OF3e7CS/JyCgfuW5H
	 aT2688g3xhXgKBaXUit/79F5m/ty7mIhwb60Qd1+EILWTDevGabCXy7eN41cHVIv+GRCJ
	 KX/DW47eKtfRoEGn12XYB5Iwp7g76P5ExAT6qjXFRX0fC62te4/sg1uvmc3L4Ik2aZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=qbeFs09MBokvFQWoN22NbvK5pED2XaCnloclu6o4xGY=;
	b=XjbISbqESo4RluM5LrQ2AL7tIPiC2XaZa3pgZJW7pXWqmQWzEWnrw7SqI0qUpg7KwC/e
	 X5onymv5qikAidZBe7Hd5s5W86wJYtgQklR6+gp3RwnOM7CTUHtfQbZ/QVSthkVW5sOGP
	 mMG5k7oNoMjxD0BtnY6k0+glZkY8lnRcUDu1sL3nlmPrrZWe6uTO1xgdW5gYWyPPY0CeQ
	 aofNE/XfJZ3lUrYYE29f7DOnWw/lS4FILB/lgGbcEYI3v5eB1kvZ5DDJzgOPK2EelRyh+
	 GXq0eRvHHUtyvhVrweAMmgjzndVVZu/X830JQxpP5f7nwCEJVfn7mKtkXJk8TRJXYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epv+JbIQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C055606A31A;
	Thu, 24 Dec 2026 02:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epv+JbIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AD91F000D9;
	Thu, 24 Dec 2026 02:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079694;
	bh=qbeFs09MBokvFQWoN22NbvK5pED2XaCnloclu6o4xGY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Epv+JbIQ6kt0NFDohle4IYFgHzk8weEdg9kwq3LdS1OnfSgAM5NqBnIqVEDNiwtdj
	 IzcUZSy01LkkWyTtJboH4pY3LbRKaXquzZfQgXe7tn3J8JjVdiQNyfJF7Qdl4HLZzC
	 rirhchxk80jlBlV10NDlo8EHAa4LlnutVQIGyc7LsVLOeXHSFrjba6wPkdpXIkJSt8
	 rk3KB+z1ZqdADPqVTT27i6n9PwmOW1MuHZaeZ8kpT0M1Auu22lxNfub+Llf06Lj6GF
	 qpBBfwOpoNnJWeP50KVECACh/BjE0V9sgBb4mk58TE77+QhTtprBh96uhB8uDU19Mo
	 IYtttnnULi42w==
From: Roman Gushchin <roman@kernel.org>
To: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,  daejun7.park@samsung.com,
  David Hildenbrand <david@kernel.org>,  Matthew Wilcox
 <willy@infradead.org>,  Zi Yan <ziy@nvidia.com>,  Kiryl Shutsemau
 <kas@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko
 <mhocko@kernel.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Muchun Song <muchun.song@linux.dev>,
  Harry Yoo <harry@kernel.org>,  "Liam R. Howlett" <liam@infradead.org>,
  Vlastimil Babka <vbabka@kernel.org>,  Mike Rapoport <rppt@kernel.org>,
  Baolin Wang <baolin.wang@linux.alibaba.com>,  Nico Pache
 <nico.pache@linux.dev>,  Ryan Roberts <ryan.roberts@arm.com>,  Dev Jain
 <dev.jain@arm.com>,  Barry Song <baohua@kernel.org>,  Lance Yang
 <lance.yang@linux.dev>,  Usama Arif <usama.arif@linux.dev>,  Suren
 Baghdasaryan <surenb@google.com>,  Brendan Jackman
 <brendan.jackman@linux.dev>,  cgroups@vger.kernel.org,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  pdaejun@gmail.com,
  Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
In-Reply-To: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
	(Daejun Park via's message of "Fri, 18 Dec 2026 18:47:21 +0900")
References: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Thu, 24 Dec 2026 02:34:53 +0000
Message-ID: <7ia4cxqrxv76.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> writes:

> From: Daejun Park <daejun7.park@samsung.com>
>
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
>
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
>
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
> For example, s390 maps memory at address 0 by default, so with more
> than 8 GiB an objcg can sit there. Non-kmem folios charged to that
> objcg then read as uncharged, and the hwpoison memcg filter skips them.
>
> Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Suggested-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Tested on x86_64 with KASAN (mm-new): six threads read
> /proc/kpagecgroup at head + 1 of THPs that are faulted in and
> unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
> of 4. With a test-only udelay(200) before the load, base oopsed
> after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
> 120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
> i386, not run on big endian. The allocation race was run only
> through /proc/kpagecgroup.
>
> The decode is from Zi's reply. He wrote it with an LLM and tested
> it on arm64. A folio reference would miss charged large kmalloc
> pages: they are frozen, so folio_try_get() fails on them (David and
> Lance on v3).
>
> "mm/huge_memory: set memcg_data before a split page leaves the
> folio" and "mm/page_owner: also check PageTail before reading
> memcg_data" are still needed so that a split reports the memcg.
> This patch updates a comment the first one added.
>
> Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
> so a backport to 6.15 through 7.0 needs a different decode. 7.1
> through 7.3 also need commit 877c1d0059ca ("mm: memcontrol: make
> obj_cgroup_memcg() handle NULL objcg").
>
> Changes in v4:
> - Start the _nr_pages range in memcg_data_lockless_objcg() at 2, as
>   Lance suggested. This changes the result only on 64-bit big
>   endian, where an objcg at a power of two below 2 << 32 no longer
>   reads as uncharged. Update the comments and the commit message to
>   match.
> - Keep Zi's Reviewed-by from v3. The lower bound is the only
>   functional change since then.
> - Rebase onto mm-new and test again.
>
> Changes in v3:
> - Decode memcg_data in the two readers instead of setting bit 0 of
>   _nr_pages, as Zi suggested.
>
> Changes in v2:
> - Subject and opening paragraph as Andrew suggested; drop Cc: stable.
> ---
>  include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  include/linux/mm_types.h   | 10 ++++++++++
>  mm/huge_memory.c           |  3 ++-
>  mm/memcontrol.c            |  4 +++-
>  mm/page_owner.c            |  2 +-
>  5 files changed, 61 insertions(+), 3 deletions(-)

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks
