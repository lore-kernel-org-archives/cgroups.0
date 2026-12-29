Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533759;
	b=v7ZDfk6J1Ive2Uf2TOcdS9MtMtncIYbM/jw0cGPNlnW7wYC/0ETvix+xEcFQKg4ihW0K
	 3afH28gwNq+ixgGxsDAOG2bct8RCwgDNDUUxLp28U28oKKFbD2smT5cAwCVCeXsK4DsJu
	 2D77dntUom59ua4fl4ZLzCwEXkybUin4Kv3m1vsCnmTI1PvsiMOB00JXPB3HuRhvumcg1
	 A5rzb3UPyOvu2JKafB+nD1MgRxX6fohdnafp+xLiDLQwGJ39EOyB8BANKr/06eVxJCaGI
	 HCXDw5DSjazXYpD2xNqeqjaCwiaRel92opX/CLWSk1S9Uf0yypNndIRaiD4og7FjCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
	b=m3xZFV3kd5UH1J7OV6G6ewdqCFHnWM8zEv16MTwVKq85dL++y4wUrCc4b4KB9MOK8hub
	 O2mlkiR24pXyS+jyS+jRt5sF2e9zw4VgKFmLXlS4GzLrSNUfjA4TwldlOLBBIS9x/xA5L
	 VbFbr6GdHfqXKcKZ0rA59tULoNgLZ7+q/zD9T41dLQX8z8pTPgnYQKqJnOa3bAt9fYrau
	 BPlcJ7nKZgaEUz/qbpDpCyO1c5wfY3dasN8twCL3yOGB4/svU2Dc/kT3UJeyzPPJlhj1t
	 SEF3OCQu7sGOlrSlBbKTTZwuHpDOdW1stD93Qwy9frZyM3Dgm+qw1nAANK8qINKJtWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="H/QL6qB2";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE19606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 08:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H/QL6qB2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso11023705e9.3
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 00:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798533757; x=1799138557; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=H/QL6qB2rxDqogwUaRykIshPIOBsiB2F1oLJVVhaYyp/i7ns5JSAll91NDHHmfGlhc
         xqzdV1XLRdGTHgMjmeXzyj6olT3hklbVVty+A6XCXrp2DlfaaK/mlZ//tnb73JAnSsHT
         652TW9FCPBzNQxE4rXF4nJxjEOMzJpyXBUhPsxJGIEm6ZrQzSnuG5OlAr+rpeBk78pKu
         Q77UTu2iHrsmQ7ozfk6bXdAsRvI5LbUfH18blo0iac1B3hUMdHhy3+EGjTrhLGPPMwBw
         xBcnrTf+igAN8059kE+hMb85TLlScFIQM89CPh4Td5sDpt++qJyUdbls3ri6Zh6CjjXo
         XRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533757; x=1799138557;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=P4tdfrZESqseihpOG3fontubaEUV6Gkp6q1+hBaa7WrkDtj+oha9TIZvtFv7KtyvuO
         Iif3p3/v5Bz3iWdrB6M+MkljYG6pQVv60eNJQf+7lbppWg4VLjnjS8tY5DwyLGE3npRf
         5fQErvmboB6CkenTSPfeUG59iU3RVl30JJe2HmgiBxloEkvDWNOAgmLmKfgbBrTdnRDP
         Sv5/PjtDe/2UdePQpHcRjQ0Z4CUO/JGS/+LqghPRGU9Ct2+edNtD0joFHveZaEBcc1AZ
         uX3sZDKTE27uYEhKMBCK3C99sLRLXugk2Jstdva5R4ldsblLDpfkeajZxGnKleCUuKU8
         LCIQ==
X-Forwarded-Encrypted: i=1; AL+hErHz2qEQGiC1GYsLMQ8cmgzmijXAXmhqMtSZ+s1HF/DuDSkOCOaogpYfp+GGD0ckPu7/aAq8vy0E@vger.kernel.org
X-Gm-Message-State: AB4q+uEk+Yq24c0hdI1+qj7XcS+mHhfl9sy+XysLOgL1pOigeoQa4Dor
	r1uORz1YwTxcT9dSpOCyvqJtNfgGv/oG/LUi4Nt3SK8u/c/az4hFmYGnhcBCFiIb5Zg=
X-Gm-Gg: AZFdTZdmsMeBNYVAx/zSJ/SSEC/f+8Mh3iCKoc0W3twqBupUpXf/khnQ98uKWW5mNJX
	FJQCXwchyHWl9crOp59lhtgblJ0enijYRSBkc6RN3TWh9zlNQ5YsCXuf5SiVJ3hlDkm0PjoK3LE
	gQDkuR+6ogSkAKwJY7MM84HF6dHvG9jJZ6Y+tis3YrxZoEtOVSEf7O3Y3J9tbR9hsGRI3Y+ogvY
	vjLNsED7KC9Et0hBixTSiNiB693JkbIpMQ8MOJDcLcvtDj4ojftFzAVuixzTtWAFYUK2USvud0J
	i/ENrpROKhTaPeszIFqqDS2zXXptz+RA7Kj5iJd+ZYlO5Uuozz6Ar7t8F46OJZn2xv6UFitlYoY
	8HhDu3OocvV5FPTPertdcNTne6pMCH64R8jj4HBsmdnLVNWWMBPBynWP8MxvKysYuCDKzM1TsFV
	nrwRkh8m9yDuZpmsJM3h1GzwuU7bsdFJ8VAgcTErZ3yNqtcQMdB2hqBftBYdZaR9lrZXxVpZeju
	UgazspJsZbG52bBlf9B6L6m46A80xKSC7fkW2qzc9bmnT3HjY4b1VcZdME43avUS2XVzJbT3j3A
	ctO/o0GnjTx0iq2NgZyfg2Z6quOq6VisWAwTbTC2gtfhP5PzrtdLMW590lGtYw==
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr359305455e9.28.1798533756928;
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm409627575e9.3.2026.12.29.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Date: Tue, 29 Dec 2026 09:42:35 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
Message-ID: <azNye9WykvCsSPzI@tiehlicka>
References: <20261228233155.4193992-1-roman@kernel.org>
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
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>

On Mon 28-12-26 23:31:49, Roman Gushchin wrote:
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

LGTM
Acked-by: Michal Hocko <mhocko@suse.com>

I will push it to the memcg tree in comming days.
Thanks!

> ---
>  mm/memcontrol.c | 16 ++++++----------
>  1 file changed, 6 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c561..def1a3e93376 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -1930,17 +1930,13 @@ void mem_cgroup_print_oom_meminfo(struct mem_cgroup *memcg)
>   */
>  unsigned long mem_cgroup_get_max(const struct mem_cgroup *memcg)
>  {
> -	unsigned long max = READ_ONCE(memcg->memory.max);
> +	unsigned long max = min(READ_ONCE(memcg->memory.max), totalram_pages());
>  
> -	if (do_memsw_account()) {
> -		if (mem_cgroup_swappiness(memcg)) {
> -			/* Calculate swap excess capacity from memsw limit */
> -			unsigned long swap = READ_ONCE(memcg->memsw.max) - max;
> -
> -			max += min(swap, (unsigned long)total_swap_pages);
> -		}
> -	} else {
> -		if (mem_cgroup_swappiness(memcg))
> +	if (mem_cgroup_swappiness(memcg)) {
> +		if (do_memsw_account())
> +			max = min(READ_ONCE(memcg->memsw.max),
> +				  max + (unsigned long)total_swap_pages);
> +		else
>  			max += min(READ_ONCE(memcg->swap.max),
>  				   (unsigned long)total_swap_pages);
>  	}
> 
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog

-- 
Michal Hocko
SUSE Labs
