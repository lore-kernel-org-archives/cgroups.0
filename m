Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621920;
	b=YQ+EwwzUgHExHtf3wBd5aOCGIMPWam/WaQTtjRJQ40qj5oQ+K1y0lR6m3tUrSWjZT3rL
	 hJS0PRN4ntKGMAgJkc3MywKCtV7pxqgrN33MbpSCh5pDkEzN1NOYVyWKVxGgUZXoD5Iom
	 QCs6Wg5p4t4YNwikDn/hOz8o7wqhsAhL7Sh3e4eBBPPQb+wrXBYtVCy+89U1kCwi/028T
	 BbhWiNbWcKM/1AtVWSl9VkS2ZczDk5cIhHxukezmxpOs820JSdVYMP+hO9IUipo5ECF8T
	 1GYKxyxUvwN/PBPtUEqUc4lyZTxnXIoyYreLN5vUQBmwarkXrgu1cwJhuT/O/LvOxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
	b=hxCSfIr7HWlfqqNJLqZuzCo9oAH9AqH4qfF0PH4nnSPl0QBwhWuycII+FUh6xQlSxOP8
	 2lThjuf6Jb3grZ1v92t3gtOH/EH13atsRSfLMe+MrlfYTaPXuofxcT1NBcnVpr+R4I2Jc
	 i8pC2/ynynvyvtfEE1YmWExhSIB/toF4n9H+qvfwEfA50HVJcVIrPUT/6qQo9dWe7kJi2
	 Yblq6Wofm/XTbakf4cTpd37UaETxqSno2GU95emMcWCqnMT9rWmRQYimXSqeXwIiGirGx
	 Wto9/o4GqEE8dI9By5XdQHdpnuz2AaB2gcJV/Jngrd7S8p4/Gam4w0Rcs9fZpMxYMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JnKyUWg7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA16606A335
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 09:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA16606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JnKyUWg7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4186099f8f.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 01:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798621918; x=1799226718; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
        b=JnKyUWg78B3bRD0XpmgnekLo+DNlV0oAXQpoa8frY6E2vYKnKtq6wAiHt5CAQOaZYm
         jOOlqSaP4CySlhqCemRoF6HN+EWQFIFY4BGvIE/35z5BrpxRC/eonQQvDrprOnU16s8G
         lUtKWwNeAxQ+1VG3+xKLL4KHhNLGsP1sb0LyYefJORA802eBa3SotHyLKlUAh5RdoYAn
         OdIxpa4cQUpLTwGrrTXn8OsCZJxbEg93BgbL4o3v/ENLISP8HhLRX6Gx7qLmnTX8QJS2
         YdyIWBNXrheSo+sK+gnWOZSwXJ22RkejP7CGidWgdhFlDCU0vCVxeVdsuyGwALMCkClF
         Yr2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621918; x=1799226718;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
        b=ohY1hb3+7sDUxpI9+mBfseYI7mIzNFjNewdGC1CgifIiTBBQ6tBivyaaB4agOFlAww
         /fy3q0i+jFotZ9bhvoaw+HF5kkC2I80ib4f3XFRa8IQW0ZdyB1xqh1DUVvBScGO1w8kn
         /T6ZD33H6WcLwcdx1AXH6mHaXtPWHAh70Y3ztLN08j5xkCr0w8uqIYw9Sdb9kTQ2+Y1D
         OqSsWzoI8ah2UkTc8KCC2+cFZGwsNCaxRPu7zdQ01iQRV/hyodVQD761UOeh01PUgg3d
         g3Epvu9sJ95IX2c7kTlcvkKmjP8TRz92adiOlWrIc+lPpNNRgFy9nvTCvnVTaidI7Zo8
         78iA==
X-Forwarded-Encrypted: i=1; AL+hErFeNRY4d1rPZCq5HScWq7F3L3l6P1wz2ywnX4f+p31CPYHlOCy482Q4WKscmmzUGw29zlQpxHYn@vger.kernel.org
X-Gm-Message-State: AB4q+uFm+y9wFRL68y4TeED4Mt14qakxTVGpfV0+Vv1n1t/LPTzE330J
	VuAjLYZ1SMWiCUEyuMAQkb2PvwEbnlin0S2u9OEvfiO3KM1TsovyfairvD7uBWgEzR4=
X-Gm-Gg: AZFdTZeB+ubM3kEWHRGBMtFeiFsC8YmIYxTjfT2pfatRKOIT8hFPVMsc5hP8IpdylXs
	o0Az6xG/uykCmGaenQo5Hsw/sNu4NmZuSa/2i4ZK9TOHP2E9tdjbcpcx2vpl+itv0VGhg5JYH3C
	StzZP/LKcRRRBqvdxBUINzhFvzLeHHC8wa0QkrPe7UeIbMYhoU7UI0RqalhpM4Hq65oDOkLIwv7
	+K1sEu8xLr3/4dMBDlvgNMpZkdHALMVCl59FyzD7zfNOgh34B0CgiOjBhGk/PK4L+Y9CmicGnOi
	9jkZCiTuKBerWRLTeFV+Z1U01xwgw2yL9xwsQepyx7sht00ObOZ4vVAckWf4x8BztU8xuEBFup0
	xW4UwDNF40YZaooV5Ae0JZPv69rxFT6UgyOdBRnZKHZza5lmoSvpyHLdHe6xx8jrZJso/WBhoaY
	nAHiBCjEXk/IwFzo/V3VvIs5gLOQanH7Rc0sKYEVdMei6ghGSqOxlw5tER55wU+Tc7L99aMs+bt
	G1Gowp1lRaG+gpZN7IS5NVR8BWdZK4NwiRzGsazZAgYwmz6xGmNPoZEBP+BLqYSPKQLsM4DY6rA
	LEtGfb7TxtQLb0et0s7urJEO1zhH9NDINz0DiLGgbwBE4lbToBgWuWrD2fOH0g==
X-Received: by 2002:adf:fc47:0:b0:4ef:b417:8a91 with SMTP id ffacd0b85a97d-4effbcc94b9mr30339290f8f.38.1798621918212;
        Wed, 30 Dec 2026 01:11:58 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm49594170f8f.15.2026.12.30.01.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:11:57 -0800 (PST)
Date: Wed, 30 Dec 2026 10:11:56 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTK3GA1F9AVwcYs@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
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
In-Reply-To: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>

On Tue 29-12-26 12:35:32, Andrew Morton wrote:
> On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
> 
> > This is an interesting side effect of the change. Pcp charges live
> > longer because multiple cgroups can cache at the same time which is
> > obviously good for performance but more caching also means more
> > consumption. As Roman said in his reply we do call async drain_all_stock
> > when we see a memcg over the limit. I believe the right thing to do here
> > is to wait for those flushes to finish before we are getting too close
> > to OOM.
> > 
> > Something like the following should help. We need to think deeper when
> > exactly to wait for those syncs. I have chosen to do that before retry
> > logic. But we can certainly conclude making it sooner. Or maybe even do
> > that synchronously for the try_charge path. Waiting for all cpus might
> > take quite some time so I would prefer to do this in a real slow path.
> 
> $LLM got upset at this change:
> 
> : I'm concerned that drain_all_stock() can simply return if its
> : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> : memcg is being drained.  The caller sets drained=true anyway, so
> : wait_for_stock_drain() can end up waiting for work which was never
> : queued.  Particularly relevant with lots of small memcgs running
> : into their limits simultaneously.

Is this really possible? We check for eligible memcgs in the cache and
flush_work should just bail out if there is nothing queued IIRC. So this
is not really going to wait if nothing is queued or executing.

Now trylock might really skip to flush and that is a real thing and
something worth addressing. Something that could be fixed by
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 8ebfa5386cde..d50dd4304960 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2405,13 +2405,13 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2448,6 +2448,8 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2903,8 +2905,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 
 	if (!drained) {
-		drain_all_stock(mem_over_limit);
-		drained = true;
+		if (drain_all_stock(mem_over_limit))
+			drained = true;
 		goto retry;
 	}
 

> : 
> : Similarly, schedule_drain_work() skips isolated CPUs.

Correct and deliberate. We just have to live with those caches stuck.
Ideally a sensible workload is not mixing isolated and non-isolated CPUs
in a single memcg.

> : Also, wait_for_stock_drain() can perform 17 additional scans of all
> : online CPUs and both sets of stocks per unsuccessful charge, even
> : when there's no outstanding drain work.  And a successful flush_work()
> : doesn't necessarily mean that any useful progress was made, yet we
> : retry without consuming a retry.

Yes, this is why I want to execute this in a slow path. How much we need
to optimize this remains to be open.

> : memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
> : synchronous dependency on that workqueue from the charging path,
> : particularly when charging from a WQ_MEM_RECLAIM worker?

It should have WQ_MEM_RECLAIM, not sure why it doesn't. Will ask
Frederic about that. Worth a separate patch.

> : More generally, this leaves us with inflated memory.current, potentially
> : premature memory.high throttling and unnecessary reclaim, as well as
> : the separate OOM path in memory_max_write().
> : 
> : I wonder whether we should be looking at the amount of caching itself.
> : With 64k pages we're permitting up to 4MB of unused charges per CPU
> : for a container with a 50MB limit.  That's rather a lot.
> 
> One problem is that try_charge_memcg doesn't handle 64k pages well,
> mainly because MEMCG_CHARGE_BATCH assumes 4k pages.  A batch is 256 KiB
> with 4K pages but 4 MiB with 64K pages.  This affects charge caching,
> memory accounting accuracy and premature reclaim and OOM kills.
> 
> I reproduced Robert's oom-killage and when looking for a minimal
> backportable fix I came up with the below patch.

Minimum backportable fix would be
MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
sugested by Robert.

> Problem is, it has "reduce oom-killings", not "fix".
> 
> There are two interacting problems:
> 
> 1. Excessive charge caching.  Unused per-CPU charges consume too much
>    of the memcg's memory allowance.  The below patch reduces the
>    maximum cached charge sixteenfold on 64K-page kernels.
> 
> 2. Asynchronous stock draining.  The charging task can exhaust its
>    reclaim retries and invoke the OOM killer before the remote CPUs
>    return their unused charges.  Your patch seeks to address this.
> 
> 
> And that's as far as I've got.  I'll have a poke at 2: today.
> 
> 
> There's also this:
> 
> : Potential performance degradation on large machines.
> : 
> : On 64K-page kernels, the frequency of page counter updates during
> : sustained charging could increase sixteenfold.
> : 
> : The concern is cacheline contention on the shared page counters,
> : particularly with many CPUs charging into the same memcg or its
> : descendants.  Emulated guest testing cannot adequately establish the
> : magnitude of this cost.
> 
> Which I've yet to get my head around.

I would rather go with Robert's trivial change to the batch size and
deal with the async/timing nature of the problem first.

Quite honestly small containers have many more problems to deal with,
caching is all over the place not just at the accounting/charging side.
We've had some reports in the past before people understood they will
keep struggling with those low limits.

Now making caching more dynamic is certainly a noble goal. It certainly
makes more sense to cache aggressively when we are far from the limit
and the limit is large. I would much rather wait for Joshua pcp move to
page_counter first though. If merged that will change things
considerably.

Thanks!

-- 
Michal Hocko
SUSE Labs
