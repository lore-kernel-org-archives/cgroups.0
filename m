Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625079;
	b=y+DhVhNVdYW09PYzhVx/40IXMLWrC9WLSfyBoddamN70O+qeVa/PaQeFzy/tHmnLdcih
	 CCCH7eP0s3fat3On9+HSzkA/51EnH+ewJTqrqMOAisFB7mY0LxsVGDGlDiRkxarGWERKk
	 XtpTMTP3kV+hEGOr9ti6VhHy2XURjB4yfO9AClrzZtWr/wLrRzUYjowYbdL7UtKOTN4Oo
	 D3mPI4jch/FxCnS5Buyiliv/qVl8pZH/WtIYLuTte3MnZdhv4qEG1iVPpUj41E4BhIdE8
	 Sc/OPEm6tkDJ7rzvWTbMvwXgNp/mZmVfqAdwH0mEf3b8lfx1sGa+h9nNIGackrfdhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4fkR84HpYBBfoJA7+n8XUfhx60LUeHb1k/9puqzU4U=;
	b=CmR2ICVzHr6+2B001o1EWD9Ajg6Oh/UXCKVGg0aeFc3y8Mv5kTZxObwKj3Eb7B9E7Pbs
	 szLio++cHLbplJXogZjsvCxzqVRGYJ3kiVG1s0q8j8NjPw7ciKnzCXZq/u5t8cKxmNZI+
	 ZahgYt/K3V0gBcSEvED8kC3mbz+mQ1Wkl5XVX24R6FNLy9575TatTLz2VetPYKkR3+SVx
	 CIKDFmWAYaO8WrLRPfrRJ1jUjpkWblY/ei1gdNxqpKvv9kKO2qugJrNJma+DW2BOe0lkq
	 reUPoCufqMuSgo0aGROoSq7rK+jittlBGWKywfETxutSGv7A1YjIVcYhhG0M6ufDLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZZCl10qM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2217606A31F;
	Wed, 30 Dec 2026 10:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZZCl10qM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317D41F000D9;
	Wed, 30 Dec 2026 10:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798625078;
	bh=w4fkR84HpYBBfoJA7+n8XUfhx60LUeHb1k/9puqzU4U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZZCl10qMuq4ha8PJKw6kdXabMi+m0tTXs9gIt85N1v6A8abRqs05HW3d1FOkhEFHJ
	 dNLmxCedw+EP6rncWKc9j0QZMdI9c5Z91cOWZP8/71uKLdb80KdWF3KhiNU/JfqhNy
	 NGfq8D5fhg+o5IakNa0Zr98JzgsPCWHFLzHbiVdc=
Date: Wed, 30 Dec 2026 02:04:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, Johannes
 Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
In-Reply-To: <azTK3GA1F9AVwcYs@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	<azTK3GA1F9AVwcYs@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 10:11:56 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Tue 29-12-26 12:35:32, Andrew Morton wrote:
> > On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
> > 
> > > This is an interesting side effect of the change. Pcp charges live
> > > longer because multiple cgroups can cache at the same time which is
> > > obviously good for performance but more caching also means more
> > > consumption. As Roman said in his reply we do call async drain_all_stock
> > > when we see a memcg over the limit. I believe the right thing to do here
> > > is to wait for those flushes to finish before we are getting too close
> > > to OOM.
> > > 
> > > Something like the following should help. We need to think deeper when
> > > exactly to wait for those syncs. I have chosen to do that before retry
> > > logic. But we can certainly conclude making it sooner. Or maybe even do
> > > that synchronously for the try_charge path. Waiting for all cpus might
> > > take quite some time so I would prefer to do this in a real slow path.
> > 
> > $LLM got upset at this change:
> > 
> > : I'm concerned that drain_all_stock() can simply return if its
> > : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> > : memcg is being drained.  The caller sets drained=true anyway, so
> > : wait_for_stock_drain() can end up waiting for work which was never
> > : queued.  Particularly relevant with lots of small memcgs running
> > : into their limits simultaneously.
> 
> Is this really possible? We check for eligible memcgs in the cache and
> flush_work should just bail out if there is nothing queued IIRC. So this
> is not really going to wait if nothing is queued or executing.

yup, sorry, poor wording on my part.  The concern was that we can get
all the way to the OOM killer without having attempted to drain the
relevant stocks.

> @@ -2903,8 +2905,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  		goto retry;
>  
>  	if (!drained) {
> -		drain_all_stock(mem_over_limit);
> -		drained = true;
> +		if (drain_all_stock(mem_over_limit))
> +			drained = true;
>  		goto retry;
>  	}

This might permit an unbounded number of trips through direct reclaim
if mutex_trylock() keeps failing.  We don't even get as far as the
__GFP_NORETRY check.

I've been looking at remembering the failed trylock and, immediately
before the last counted reclaim retry, performing another scan without
taking percpu_charge_mutex.  We already have per-stock exclusion
against concurrent drainers.

I'm also looking at waiting for outstanding stock drains at that point,
with a timeout covering the entire wait across all CPUs.

> 
> > : 
> > : Similarly, schedule_drain_work() skips isolated CPUs.
> 
> Correct and deliberate. We just have to live with those caches stuck.
> Ideally a sensible workload is not mixing isolated and non-isolated CPUs
> in a single memcg.

OK.

> > I reproduced Robert's oom-killage and when looking for a minimal
> > backportable fix I came up with the below patch.
> 
> Minimum backportable fix would be
> MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
> sugested by Robert.

The reason I didn't do this is that it's too global -
MEMCG_CHARGE_BATCH has acquired a bunch of different uses.

On a 64k-page kernel this would also reduce the thresholds for
flushing memcg statistics by a factor of 16, reduce the amount of
reclaim attempted by high_work_func() by a factor of 16 and alter
both the frequency and the calculation of memory.high throttling.

In particular, calculate_high_delay() does

        return penalty_jiffies * nr_pages / MEMCG_CHARGE_BATCH;

Some of these accidental changes might be desirable, but for a quickfix
we should separate those out - changing only the charge caching is the
more conservative backportable thing.

> Now making caching more dynamic is certainly a noble goal. It certainly
> makes more sense to cache aggressively when we are far from the limit
> and the limit is large. I would much rather wait for Joshua pcp move to
> page_counter first though. If merged that will change things
> considerably.

Agree.  I wasn't planning on getting into dynamic sizing.

I have a 3-patch series (2 are cc:stable, one kinda gratuitous), doing
final (lol) testing at present.  I'll get these out rsn, promise.

Geeze there are a lot of issues in there :( Every time I fix one, 2-3
more pop up, many quite serious.  I have another 10-patch series which
fixes ~8 of the ~16 issues I've found.  Again, rsn,

