Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697785;
	b=aPpYYxkCKjomoMcue+HEi4hTRLx7JSTn5T27742QXA06xQQSjKsYCgxWXWpEQoBO4qmG
	 beyE9LBA9Y6UqX+V7nSbdVJXT407MMua2vxQ0u+Rw+Y6o9TkMYTWrrNTVSQxSmPfS+S1R
	 hCNBntRJ4N1TbUwCBkXy6kA2Ut0s1EBYBvLDxx7Qb6p1lWdeynBJNqDqLA53Wps24teWX
	 OHn/EI+990CquPg0Fe2xsTa6k0PrqUhW0fQmH0IcdK2WIDMc5fHier/yjEgHCEhPzLQ+F
	 4pAXFdkpTsgZgYcfJba4wZV/LyWZy53g1Vqfi7cAqQToy6YObhZtXIUu7w8Uwz+ojUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697785;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zB/dhy+8N0oLzBqKuz5lvSLjrCqYztzOBLu2pVKv3ig=;
	b=qweGYNSjmujTzOGUXw1+pt7mtL9O1LdmjlAz9PegzCUEp2VoTWoNLDLeqyjz1EMwL43+
	 he9aZIIq8TqTTl7vaNobCXjNUNaybOZKHYE9X2ZX3S01YqR+rJ3lEi43gD6Jxix/8D/Hj
	 Uo7Q4Apun1gEk9NbB5L1r4o2At0J9QhSxbm3qn1eJLt17fImMJT/fG3wm2hbtsnU6KGvU
	 7bDVggXPhP7+gwhEcqisIkqooTPamcijFiv0GZ3maCnk6Ay+otF2NTYwcSh9dI85YNAdr
	 6WoQY1ma4KCiOceJMRsqNbjwWBxqKIblfS1uz1V6j5Yo606qZvzmajJ8r5dyIlhgBnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ipx/8mNB";
	arc=none smtp.remote-ip=95.215.58.125
Received: from out-125.mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A05F606A31F
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 06:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A05F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ipx/8mNB
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fncI1gcYZpvXuXmKB3hBf33NCVYeiPfyvYAWvpTfUKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798697781; v=1; x=1799302581;
 b=ipx/8mNB67ASq0iDPWFbLNqWXPXIu/nM5T2J9QlPzaExOjhgKnIHXyor1O4dfMb0xrjogOPD
 US0vTdgWwx2zWjjq+iVIYZoW6qQpuks8jrosa1MTr7joNoQ+iy6NNuJ/o2dg6J6fQAd/+AaS9UG
 UMxOsJkpLyG1n/L25lSQ8SmE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03f9012c8820ac11;
	Thu, 31 Dec 2026 06:16:21 +0000
X-Mizu-Trace-ID: 03f9012c8820ac11
X-Migadu-Flow: FLOW_OUT
Message-ID: <00a7ef82-20c6-498b-af1c-97b5912fe224@linux.dev>
Date: Thu, 31 Dec 2026 14:16:09 +0800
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
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
To: Vernon Yang <vernon2gm@gmail.com>, akpm@linux-foundation.org,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, muchun.song@linux.dev, harry@kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/30/26 6:37 PM, Vernon Yang wrote:
> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Since commit 89f1c798647f ("mm/mglru: make generation page counters
> atomic") converted lrugen->nr_pages to atomic_long_t and
> commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
> without holding LRU lock") introduced __update_lru_size_lockless(),
> updating generation page counters and active/inactive LRU size counters
> no longer requires lruvec->lru_lock.
> 
> However, reset_batch_size() still acquires lruvec->lru_lock via
> lruvec_live_lock_irq() even though every counter it updates is safe
> without the spinlock. This causes unnecessary lru_lock contention
> after each batch in walk_mm() and after lru_gen_look_around() in
> evict_folios().
> 
> Convert reset_batch_size() to run locklessly under rcu_read_lock()
> using __lruvec_get_live() and __update_lru_size_lockless().
> 
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
> ---
>   include/linux/memcontrol.h | 12 ------------
>   mm/vmscan.c                | 18 ++++++++++++------
>   2 files changed, 12 insertions(+), 18 deletions(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 886ca2fe6210..29bcdb2f77cb 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1568,18 +1568,6 @@ static inline struct lruvec *__lruvec_get_live(struct lruvec *lruvec)
>   	return lruvec;
>   }
>   
> -static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
> -{
> -#ifdef CONFIG_MEMCG
> -	rcu_read_lock();
> -	lruvec = __lruvec_get_live(lruvec);
> -	spin_lock_irq(&lruvec->lru_lock);
> -#else
> -	lruvec_lock_irq(lruvec);
> -#endif
> -	return lruvec;
> -}
> -
>   static inline void lruvec_unlock(struct lruvec *lruvec)
>   {
>   	spin_unlock(&lruvec->lru_lock);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 1dfc383c559c..1deab2184ea3 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3796,11 +3796,15 @@ static void update_batch_size(struct lru_gen_mm_walk *walk, struct folio *folio,
>   static void reset_batch_size(struct lru_gen_mm_walk *walk)
>   {
>   	int gen, type, zone;
> -	struct lruvec *lruvec = lruvec_live_lock_irq(walk->lruvec);
> -	struct lru_gen_folio *lrugen = &lruvec->lrugen;
> +	struct lruvec *lruvec;
> +	struct lru_gen_folio *lrugen;
>   
>   	walk->batched = 0;
>   
> +	rcu_read_lock();
> +	lruvec = __lruvec_get_live(walk->lruvec);

Ok, so this is still safe in the reparenting case.

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


