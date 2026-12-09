Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850674;
	b=hZ+xcW5VKOjOiTerYnrCRzQY93clEXRIwx6c6+yA2IJInQilInvD8Ldj9VprE+lexz6g
	 cgB1QfSE0Ee5o8QFTBUDaXYDolq7wjdsp2yR+ncC5ZmR/KzwBo9dZROQ86R81eBf//HM5
	 FWFtQJ9yQ2bHiBCA0f7qaibCXxR7/FHl4ZhflJe8Hkg0wo+d2nFaFZV8AZTDkXdDKrDkd
	 DqejUT5OUKPRPPQ3mub6sSbytw7OvlU0FmyqlUbwMrLX6OuqwFBmpVnC6jvZxmOlLYlnd
	 ZygOK91EVpih8/TPA8LSS80yh+g4krddQVnGksbY2PzgF/d5UYAKMutdYkWYysMDqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850674;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KVwJO7Op+IFl29qKM3NiiBjvdV9IimjDl7c+x/1FfME=;
	b=IC45hQHiL4Oa2U3NVhcY+SGL81sQHyNIz2ksitrM0abLNF3TCXnhWRahcL0f0LNs6esj
	 AdT130J5teXZdOF0xglyeLO2rpsOvIfh21LMzd3B31nuA5uedyfu90e5QXoPRkA9I/adO
	 xVzaTcvS8buZAcaVoxrPYDduRbBXCOgiYSy1ozrr+wJ1rxvtMBAalzC5EIWKXZZKjQOEN
	 u+y0NT8y4O3KfMYcrVSPA/Lx50n08lMDLCYWLi2E62xlJCmpgG/dSi3CsoPaQ29Hnc2wD
	 AwyaXfx/xkm2khX52aTd8E+tCg5PGGfO5JkJSKT2oPEPjJfvPyyFP3e8QX18S3bjN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="uj/o5YHZ";
	arc=none smtp.remote-ip=95.215.58.115
Received: from mta1.migadu.com (out-115.mta1.migadu.com [95.215.58.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CD8606A325
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CD8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uj/o5YHZ
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QPx22bd7XM+qJGefiP/5meCKRH5+P0lt3wVb8LfBCyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796850671; v=1; x=1797455471;
 b=uj/o5YHZL4SHdFuHhupla4LTuLc222QW1ZoqrKDV0Gin0jJq6bbVuTibUGf62YHwCqzw0+vX
 Z2GY5TafhUPWIzV8i7RPbaOzBtB2sbagVUXuPgOdJOZxcdQ/IAUQqLt8k217LYfAS8VFtsed/cL
 QPQCztxMu5B5AgioxneVI61E=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7efdf83f7b6abe0b;
	Wed, 09 Dec 2026 21:11:10 +0000
X-Mizu-Trace-ID: 7efdf83f7b6abe0b
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:11:07 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <axnD0aX7cuRJVeVG@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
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
In-Reply-To: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:07PM -0500, Chris Down wrote:
> The per-CPU objcg stock holds less than a page of charge per slot. When
> a slot is short, kmalloc() charges a page and leaves the unused charge
> in the slot, and kfree() can then push it over the limit and uncharge
> the page again. A loop can therefore unfortunately hit both slow paths
> on every iteration. The same limit also unfortunately makes whole kmem
> page charges bypass the stock.
> 
> To improve this, let's let slots keep whole pages and drop
> allow_uncharge, and trim to 16 pages when a slot goes over 32. That
> would constitute half the charge stock's per-slot limit, and be enough
> to cycle all 16 pages of a default pipe through one slot once the next
> patch uses the stock for kmem pages. Cached pages then stay charged and
> count towards MEMCG_KMEM.
> 
> Offlining a memcg reparents its objcgs before draining the stocks, so
> obj_cgroup_memcg() returns the parent by then and the descendant check
> in the drain scan never selects their slots. Let's have the drain scan
> also flush slots with whole pages on dying objcgs, so the offline drain
> releases pages cached before offlining. __refill_obj_stock() checks
> percpu_ref_is_dying() under the stock lock and uncharges whole pages for
> dying objcgs, so a refill after the drain does not leave pages charged
> to the parent.
> 
> The drain scan runs without the stock lock. If a refill sees the objcg
> as live before offlining kills its percpu ref, the scan can then pass
> that CPU before the refill updates nr_pages[]. This can leave up to 32
> pages per slot charged to the parent until a later drain picks them up
> through the same dying check.
> 
> In the same setup as in the previous patch, kmalloc() and kfree() pairs
> take the following times in ns:
> 
>                                              before   after
>     2048 bytes, straddling a page             82-98   40-44
>     2048 bytes, other runs                    40-47   40-44
>     256 bytes, not straddling                  40.8    40.9
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
