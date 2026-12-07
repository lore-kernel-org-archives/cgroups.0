Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614776;
	b=RJxQlm24bsepb0hk9YhjxdyoBkDyLdw+Urzm0QzbNq2WafLXezBt0qv+kz73A3XnAgaf
	 E+S8Ds3slDy1BkgAL5wo2voNXtxXV7Ki8t9HLL55T6lfMbmh8jEUNyw78rqk2qNXeJMF8
	 lmV8+ioHfcxzHoVQ616w4/aN4rVvwKuwzF4MIXSDhI14+AoBNEYCVilewwy+FMWM0LI+S
	 cANlEKMAZwCFRUO2LmgboSSOTbe/hs5f6CLQ4eWnT5mG/TlT9phFb6viyKHz2zuTMxN78
	 i9D9fAD+z82A/TDDD+lEH/JCkS1mZcDZ61p7wOSPQlyV4zbtdQUBdjaNwcz254DEgCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614776;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MLtT0pX0lK9Irlo8m+lE8C347e66ruq0x5EQ7tk4qMA=;
	b=O4RDQlZ9HattuoC0RqqEO641imm9nO8URvVnZXB4RoVmPPCgY+SRH7relyRoFy0xa3EH
	 +XUPI2fHpa5YSG8moMUE86Bg8phbMjiSANQXnor2cHd12fpejJTLB4QG9+cI2L/JmuS3/
	 ed3LlJs7UiXlFSwKsAPeKwjEbqG8r6+L4FgKiKZmTJiHF3ZFY5U9f+Og17k/A33Vbp+ej
	 g8xzlaoKUvR/BqRoJFpxjaVqOqTZfmP8N9XCO7rj8l/HGC3A1eu73STuDzpXqVuxxlkd1
	 7KA0nM1i8bihu79dsyq7X/vt676o7sn67WVZCB5XcvJ97okiuIU1BTg/2owGn6wGSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uWXkVE7K;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4784606A31D;
	Mon,  7 Dec 2026 03:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4784606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uWXkVE7K
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614766; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=MLtT0pX0lK9Irlo8m+lE8C347e66ruq0x5EQ7tk4qMA=;
	b=uWXkVE7KSjrKAV3/VcKnWvNMIlrqLBArjjOOha/ieSk8nyU4eCdIt07hDjqHKzlR3diDBi9aX0f12nbHAyrbIr8euSKSXo1L7+2WRL1IMnxUrUo4smZq9NhAYfAZgrwB7lIuK/MBVGL/Y3lyJKQfbh8ZKwqo+ItQEZySGxtvmqA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=22;SR=0;TI=SMTPD_---0XGN7VvU_1796614761;
Received: from 30.178.69.127(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XGN7VvU_1796614761 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:39:24 +0800
Message-ID: <4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
Date: Mon, 7 Dec 2026 11:39:20 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: akpm@linux-foundation.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, muchun.song@linux.dev, mkoutny@suse.com,
 david@kernel.org, ziy@nvidia.com, baolin.wang@linux.alibaba.com,
 usama.arif@linux.dev, david@fromorbit.com, qi.zheng@linux.dev,
 yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
 xlpang@linux.alibaba.com, ryncsn@gmail.com, gourry@gourry.net,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
 <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
 <axLPxM7DUjURvh1T@cmpxchg.org>
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
In-Reply-To: <axLPxM7DUjURvh1T@cmpxchg.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/4/26 10:35 PM, Johannes Weiner wrote:
> On Mon, Nov 23, 2026 at 06:53:34PM +0800, Qinyun Tan wrote:
>> With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
>> never invokes the zswap shrinker: a cgroup under memory pressure does
>> not write back its own zswapped pages to make room; they are only
>> written back by global reclaim or once the global pool limit kicks in.
>>
>> The zswap shrinker is registered memcg-aware but without
>> SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
>> before commit 03375203e1da ("mm: do not allocate shrinker info with
>> cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
>> check in shrink_slab_memcg(); since that commit it is demoted to
>> non-memcg-aware at registration.  But the zswap shrinker is not a slab
>> shrinker: it tracks zswap entries and resolves the owning memcg from
>> the folio's objcg, independent of kmem accounting.
>>
>> This was noticed by Michal during review of the patch "mm/list_lru:
>> don't copy stale shrinker id from non-memcg-aware shrinkers".
>>
>> Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
>> under memcg reclaim with nokmem.
>>
>> Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
>> Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
>> Suggested-by: Michal Koutný <mkoutny@suse.com>
>> Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
>> Acked-by: Usama Arif <usama.arif@linux.dev>
>> Acked-by: Nhat Pham <nphamcs@gmail.com>
>> Acked-by: Yosry Ahmed <yosry@kernel.org>
>> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> 
> This also fixes
> 
> https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> 
> Would you mind adding this to the changelog as well as
> 
> Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")
> 
> please?

Thanks for pointing out the debugfs issue, Johannes. Happy to add that.

Andrew, since this patch is already in mm-new, could you please add the
following to its changelog?

This also fixes a NULL pointer dereference in zswap_shrinker_count()
when the mm-zswap debugfs count file is read with cgroup.memory=nokmem.

Closes: https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

If I send a v6, I'll include these changes there as well.

Best regards,

Qinyun Tan

