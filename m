Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866261;
	b=wFSGMtSKLI23fEWpFJU7ZFxQQ9TK/N2wn/X6qrsfjkOYwbOr7PZ56hxo5zQqchR2GF+7
	 92yX9sMC/BnTmpYLwx3kpfKSIZ8yTgchFxhn3YpHngOzJMGeIrjKaVstANYaFAq7RQLML
	 m78432PtV4lpU8Sp0+0yQft1vS66vY0UiqaCKAtTaKAbvQfdPOX+nG+cFiEzcqkd0KU/W
	 dtMCsiM1/aRjg186bw+7QJB4bs3p7rtA23b89thH5qZmGbMgnM/q36PFPC1Y2j0vzGv6E
	 jzZBsAyYg0qdKi5uv/FeBAHFe61pefhCESHQLA0Xrl+ZJa3lLdkZ/S6tUBYET6585kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866261;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sr0rK0FmfLjnDlUi2w5ZawCidsmUHSgLb9wZix5wy6g=;
	b=AJmnUMyKnroJ2WPj2veGZC1Iv2QF99rPrQKu3E/E+o4OM7hPlEugJqIfbgCBfTd6ZYCn
	 SmKZXhBxjwd+SyzQ13xNYqtVPpJNtPEmo7ligMXhSr5S3ibaEE49LderX3tRG4nM4WUX5
	 fuk9uuXmHrOrA8mOXQk4TElU3wHc6YvjsBr+zlAw29hz0sB0QTeF2RZwF9g+kTpfSS4sG
	 5g6n+LaNU9CzzbLA6igKOFJz+Jh1hlArgQTxJsT8fjhGg4xtsrWyZfI6/wIbXJDPed9Kz
	 kv/wtCRt2zO2+gVLC2bho+enHpYfrMPK3LoIGQSKVGRNP/YLQPYXuxuGg4j0Ord8tUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jMMDK2m1;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC5606A329;
	Thu, 10 Dec 2026 01:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jMMDK2m1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866258; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=sr0rK0FmfLjnDlUi2w5ZawCidsmUHSgLb9wZix5wy6g=;
	b=jMMDK2m1YuSZ11YN+IchgE4kotIGCN3kP63EdkxFP1BDA8VHPL4102vAnpDXtY+xsGSBygTgxqpMzdnyvSkXFocUjO9Ilt3GKU9boFCJyWndW+2sicenu9yo5rlwDkjFaij7Dtt6gARx6YfduisGZaTo/RZpOa4l2/XzLBoU2fI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGuvbJZ_1796866254;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGuvbJZ_1796866254 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:30:55 +0800
Date: Thu, 10 Dec 2026 09:30:53 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	cgroups@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Message-ID: <axoAzfB3NSBDWYob@U-V2QX163P-2032.local>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
 <axkFPXFc1YYA_nbR@U-V2QX163P-2032.local>
 <EAAC4E07-1C9E-408E-891E-00002B85A290@nvidia.com>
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
In-Reply-To: <EAAC4E07-1C9E-408E-891E-00002B85A290@nvidia.com>

On Wed, Dec 09, 2026 at 10:35:41AM -0500, Zi Yan wrote:
> On 9 Dec 2026, at 2:37, YinFengwei wrote:
> 
> > On Mon, Dec 07, 2026 at 10:53:16PM -0500, Zi Yan wrote:
> >> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
> >>> From: Daejun Park <daejun7.park@samsung.com>
> >>>
> >>> page_cgroup_ino() can see a free page as a folio and then load its
> >>> memcg_data after prep_compound_page() made it a first tail page. There
> >>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> >>> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> >>> print_page_owner_memcg() can oops the same way.
> >>>
> >>> A PageTail() recheck after the load misses a folio that is freed
> >>> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> >>> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> >>> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> >>> page_owner tests the same bit to print "Slab cache page", so also
> >>> check PageSlab() there.
> >>
> >> Alternatively, can we limit the changes at reader side? I am not sure we
> >> want to make setting _nr_pages complicated because of reference-less and
> >> lockless readers.
> >>
> >> I asked LLMs to come up with a reader-only fix. Since the overlaid
> >> _nr_pages is always a power of two and no larger than
> >> MAX_FOLIO_NR_PAGES:
> >>
> >> 1. 1 << order on 64-bit little endian and 32-bit,
> >> 2. (1 << order) << 32 on 64-bit big endian (the other half is 0, since
> >>    memcg_data is 0 when a page enters the allocator).
> >>
> >> the reader rejects memcg_data if it matches either value above. A false
> >> positive is only possible on 64-bit big endian, for an objcg sitting
> >> exactly at such a power of two, and then the folio just reads as
> >> uncharged.
> >>
> >> The patch is below (the comments need a cleanup). A test on arm64
> >> similar to Daejun's has shown that oops is eliminated after the patch is
> >> applied. Two udelay(200)s are used in two separate runs, one in
> >> page_cgroup_ino() between page_folio() and the memcg_data load, the
> >> other in __split_folio_to_order() right after clear_compound_head() of
> >> head + 1.
> >>
> >>
> >> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> >> index 80a24aad35de1..a85952c977824 100644
> >> --- a/include/linux/memcontrol.h
> >> +++ b/include/linux/memcontrol.h
> >> @@ -15,6 +15,7 @@
> >>  #include <linux/hardirq.h>
> >>  #include <linux/jump_label.h>
> >>  #include <linux/kernel.h>
> >> +#include <linux/log2.h>
> >>  #include <linux/page_counter.h>
> >>  #include <linux/vmpressure.h>
> >>  #include <linux/eventfd.h>
> >> @@ -24,6 +25,7 @@
> >>  #include <linux/page-flags.h>
> >>  #include <linux/shrinker.h>
> >>  #include <linux/irq_work_types.h>
> >> +#include <asm/byteorder.h>
> >>
> >>  struct mem_cgroup;
> >>  struct obj_cgroup;
> >> @@ -508,6 +510,50 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
> >>  	return obj_cgroup_memcg(objcg);
> >>  }
> >>
> >> +/* Where folio->_nr_pages sits in the memcg_data word it overlays */
> >> +#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
> >> +#define MEMCG_DATA_NR_PAGES_SHIFT	32
> >> +#else
> >> +#define MEMCG_DATA_NR_PAGES_SHIFT	0
> >> +#endif
> >> +
> >> +/**
> >> + * memcg_data_lockless_objcg - decode memcg_data loaded without a reference
> >> + * @memcg_data: page->memcg_data, loaded with READ_ONCE()
> >> + *
> >> + * A PFN walker that holds no folio reference can take the first tail page
> >> + * of a large folio for a folio, and that page's memcg_data overlays
> >> + * folio->_nr_pages. Rechecking PageTail() or similar after the load does
> >> + * not help: the page can become a tail and stop being one again before the
> >> + * recheck, and a split makes it stop being a tail without any free.
> >> + *
> >> + * Decide from the loaded value instead. Read through memcg_data, _nr_pages
> >> + * is a power of two no larger than MAX_FOLIO_NR_PAGES, shifted into the
> >> + * upper half on 64-bit big endian. A real memcg_data is 0, has
> >> + * MEMCG_DATA_OBJEXTS set, or holds an object cgroup pointer, which is a
> >> + * kernel address and so lies above that range on 32-bit and 64-bit little
> >> + * endian. Should a pointer ever fall into it, the folio is only reported
> >> + * as uncharged. This needs nothing from the paths that allocate, free or
> >> + * split folios.
> >> + *
> >> + * The caller must hold the RCU read lock until it is done with the result.
> >> + *
> >> + * Return: the object cgroup @memcg_data points to, or NULL.
> >> + */
> >> +static inline struct obj_cgroup *
> >> +memcg_data_lockless_objcg(unsigned long memcg_data)
> >> +{
> >> +	if (memcg_data & MEMCG_DATA_OBJEXTS)
> >> +		return NULL;
> >> +
> >> +	/* The overlaid folio->_nr_pages of a first tail page */
> >> +	if (is_power_of_2(memcg_data) &&
> >> +	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
> >> +		return NULL;
> > I wonder whether we can use memcg_data < PAGE_OFFSET here without caring
> > ENDIAN and 64/32 bit?
> 
> Are you assuming all kernel memory pointers are at or above PAGE_OFFSET?
> BTW, I happen to find that on s390 PAGE_OFFSET can be 0. That alone
> makes the check useless. I guess PAGE_OFFSET does not work all the time.
Yes. You are right. s390 (and some others) can have PAGE_OFFSET set as 0.
PAGE_OFFSET based check is not reliable.

Regards
Yin, Fengwei

> 
> 
> Best Regards,
> Yan, Zi
