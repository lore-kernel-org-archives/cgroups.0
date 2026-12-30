Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645852;
	b=FFCI7BlzzIDTPG1jPEmfE+Oe0IGfg3mSu5pKzkwwasx1zO0vWKssvXG0bsJPMOGCqb6N
	 NrI0NZ2bna1/zbJ/yUo3dZA6BcJXVLLfLK52cf7wBJPBzZKsRPYvRj1jYUCXW6ndWvGtR
	 2Jakdn8ZaBrjEpMhKzgqJcZulW3rwhWmQo41z7Vv4eqHgd/R5EGMxKL18+ph1r6mtiz30
	 +ktWmRab2712Z8AKxWLVl+ENgFLi8l8EJ4EeVJNodkiFv33AdxfFvMU9Y5LWZbEm04eoo
	 AnOZEr1PUeQuMBxxN6BEK35gXQcthbjtTJL2JRycz5T9NhNCpu/QM6dFpPI8/PMylUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645852;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=R4Gdf3/drkUpOW0ErtGpBUMxi8XruYk84iKXpIuZeJg=;
	b=G7RNuF9mkpsP8SvYDBqpEhDfisDg3drOrPAT68rB6YHPyGXsWoYRu/9ZANHhRYw5VhZz
	 MuG87o/+LVz1X7N5M32z6G5J+nT2isndnVOXgl5UkV+BiwEdagbyjSx2mOWqGOKRZHZJt
	 7TkjEJAyI574I2xRmY9N2qq4iR9iDQNQMNVzZRgO+kUjJow/HkEmMIJ+RAf0rdhuLxDuW
	 J6It10hMeZDP/6vVvj4stJXpuvPrrETonhFbungXX4V8VUt0jBOVGzbAzWPEOtu8LeOSG
	 y6rFLlGPwLnNOWGrgl7V9vxtkBHTwNoZeGxgHkvugwVvULrSIgAcTLHzSwL9jh2kQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3E7C2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06821606A683
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 15:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3E7C2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35B11F000D9
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 15:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645851;
	bh=R4Gdf3/drkUpOW0ErtGpBUMxi8XruYk84iKXpIuZeJg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hf3E7C2Tz/egOG0n/gEfrzIk6yEp+ff1CDc6XTDbRw+nVP1Mwkm6zi8ETRe4kNBtQ
	 t1F995PCC96qYj14owC2K5bm1klGIfhs1f1MHR5ZXHxFJ75kPX7/29zQtwvZlnlFdQ
	 wYM4GJLu4Sk9FEorbEh2tw1QyN6Gz0HNT34lHI+7lC1XzG7tm6CUbeY/TN5/56Y8vn
	 xO8y+6W7HC3H2dKTCA7C5fq1lfm1ooeG0iYtrFRFrFgU3wP6BToqsy+atJd1KQPsWp
	 +gC6u4TQjjD/XEv2nP+mSdnSd51gvvdXR5FEf+JqGYHqUU+RTCvsXARpZTpPdOAQpi
	 XbufCZ8lW7ciQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso11858574a12.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 07:50:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWITFaH9IXrspivUPyCIOZaEY1KMZN3Ek/QwAWoSY6DWKYai2V9HHsFs5AZO9+gJMa7t4ygPc3@vger.kernel.org
X-Gm-Message-State: AB4q+uFW5o0l6dkGqXEGxP0Za/if6MBKEt2XyCKh3S4QoFvldHZfxUw3
	1yN8Z9/ts4mFWL3OtXy1joI48Owm0KGitQ17s2DlDd5Fk30xuvdu30DhbdgowUrhTap9NUjtLix
	BrqVc60nAv6h2Szie0pXu2Cq4Xhx3qNM=
X-Received: by 2002:a17:907:a287:b0:c51:3b7a:f0b6 with SMTP id
 a640c23a62f3a-c59ea5d5928mr1698387366b.3.1798645850514; Wed, 30 Dec 2026
 07:50:50 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com> <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
In-Reply-To: <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 30 Dec 2026 07:50:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
X-Gm-Features: Aa3M54rzaUq25FtgzuhmqFnB0VBMaUp1zPzY0nSXd8JZgMsmK-rbt56rgpg9980
Message-ID: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, Cai Xinchen <caixinchen1@huawei.com>, 
	pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"

>   I'm wondering if synchronous writeback in the store path is the
> right thing to do:
>
>   - it adds latency in the reclaim path
>   - it cannot guarantee the number of entries being written back which
> leads to a lot of rejected stores (LRU inversion)
>   - it only makes room for the current store, so usage stays at the
> limit and every following store pays again
>
>   In addition, global limit handling is not synchronous: it starts a
> worker when the pool is full which writes back until the pool
>   reaches 90% usage.
>
>   I tried a solution that triggers an asynchronous worker in
> zswap_store() either at global limit thresholds (global-like) or at
> 90%
>   usage down to 75% (early start), here are the results on some
> synthetic workload:
>
>   0% THP                     v2     global-like   early start
>     stores at limit         226k         695k           562
>     rejected stores         100k         695k           562
>     time at limit          26.3s           0s            0s
>     alloc mean            10.0ms        5.6ms         5.9ms
>     reads/s                 2956         3550          3474
>     pages bypassing zswap   2.7%          16%            0%
>     zswap peak              128M         128M          119M
>
>   30% THP                    v2     global-like   early start
>     stores at limit         171k         482k             0
>     rejected stores        82.4k         482k             0
>     time at limit          20.6s           0s            0s
>     alloc mean             7.9ms        4.2ms         4.4ms
>     reads/s                 2935         3233          3202
>     pages bypassing zswap   4.0%          17%            0%
>     zswap peak              129M         129M          117M
>
>   100% THP                   v2     global-like   early start
>     stores at limit        30.4k        19.5k           105
>     rejected stores        27.2k        19.5k           105
>     time at limit           1.1s           0s            0s
>     alloc mean             1.5ms        1.6ms         2.1ms
>     reads/s                 4124         4007          4056
>     pages bypassing zswap    79%          53%            1%
>     zswap peak              129M         129M          128M
>
>   Both worker versions have better allocation latency (except with
> 100% THP) and better or similar throughput, but only the early start
> has almost no LRU inversion.
>
>   What do you think?

I thought about unifying writeback due to the limit a few times, but I
wasn't quite sure this is what we want to do, mainly for two reasons:

1. The global limit requires a single global work for writeback, how
do you handle that for the memcg limit? Do you spawn a worker for
every store that hits the limit? or for every memcg? It seems like we
can end up queuing a lot of async work and I am not sure what the
ramifications are. Maybe it's fine, maybe we'll need a dedicated
workqueue, I didn't look into it.

One idea I had is to keep the single global work, and have it handle
both global and memcg limits. It will need to either iterate all
memcgs to find the ones that need writeback, or we'd add a list of
memcgs that hit their limits?

2. Synchronous writeback is the right thing to do for the store that
hits the limit, right? If we fully rely on background writeback, then
any store hitting the limit gets rejected, which also causes an LRU
inversion.

Aside from that, I don't mind the early start part, I actually also
thought about using the same acceptance threshold mechanism for the
memcg limit. But the overlap with what the shrinker does is getting
larger, isn't the shrinker more-or-less doing proactive (or "early
start" writeback)?  Maybe we should improve the shrinker and turn it
on by default instead of relying on handling the limit in the store
path?

(I haven't played around with the shrinker myself, but some numbers I
have seen on the list make me wonder if it always does the right
thing)
