Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625089;
	b=Cvb8v8u7AYjTA6BEGexINMtlRg3ZZ7hG/aGlC0tbS3VHRz4GctUyNWDuySJJuYW54sBC
	 WfRohkGsxSBZtlYWl37zeLofiNMhKK1g7tCk91UMQzKBAuEZztrIYiUu+6/letQr/uvLP
	 WZEU6LhmELAqZU+GB+C5W8dwKiD8h9N76WIVPV1bm0fgn5pHjoAu5Jcrqb5QKsvsknVGk
	 EqKPJaH/8LRZi84u/vzQPB7YVv2hA4D8RUWXMgzv4JHbM0kV1xuoctBtZK5fBoHKLp7Cg
	 r6oLygJq4L51lmeDaTvRBo4HG20anVzPrnltmY+QsstmHE5C2tzSfycKgYKWSem5iHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cfNvadIobCukZnNTzzetiyTPDd2JdA6UUwYpwY2tDg=;
	b=kOB0P15GZo0Uj+kYRZn4TaHJE7knalMR94WD9yWHwytR5vs8wy7p43deetl9Ya28eQTQ
	 tvXLXsKkXpP/w7S3HmwiYxuxu3UZ1DUuRS3LITbqSULdeNXnWKOfXQZcVOdxbG0LcjF4I
	 zH7cfpLwAnFnAuK0aenyzqGNMGrY/ALryadDIP3y6mIkLZusyc6QPGUVZe45MMbY89bvG
	 PqmyVwpx3bDnu7XrpRu57YFtd6kaknbo6FYaaYpDtyFwUlLfuOk4/TIwp7V0+mnx7rmkf
	 EqtRN0uqIxOKCFSC5G7XW5tTLeueGJJ4R2/9uJr+HNTJnF8a6YYvRVK1T45Qwnlpl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f6mMr9Vb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDB8606A31F;
	Wed, 30 Dec 2026 10:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f6mMr9Vb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380B91F000DA;
	Wed, 30 Dec 2026 10:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798625088;
	bh=1cfNvadIobCukZnNTzzetiyTPDd2JdA6UUwYpwY2tDg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f6mMr9VbaVvxU+DyX1u1EALfbLHTe2L1pI5cggGcJ+/PnCPCiL80WKv3uJjyGP2yN
	 W3AybELlffC40EPFr0l9DeOiNRt448NsgVSKktkoEt49jAEkkE+qG92J2aII74PNop
	 YY6JQxJT9iwaed8NMbcb3J77jytns2l7gOyeWPxU=
Date: Wed, 30 Dec 2026 02:04:47 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Robert Kolchmeyer
 <rkolchmeyer@google.com>, linux-mm@kvack.org, cgroups@vger.kernel.org,
 Shakeel Butt <shakeel.butt@linux.dev>, Johannes Weiner
 <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261230020447.1a1e3310bc39de2e40b1045b@linux-foundation.org>
In-Reply-To: <7ia4zetnrep7.fsf@castle.c.googlers.com>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	<7ia4zetnrep7.fsf@castle.c.googlers.com>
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

On Tue, 29 Dec 2026 20:53:40 +0000 Roman Gushchin <roman@kernel.org> wrote:

> > Cc: Waiman Long <longman@redhat.com>
> > Cc: Anton Kuchin <antonkuchin@nebius.com>
> > Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> This looks good to me!
> 
> Acked-by: Roman Gushchin <roman@kernel.org>

Thanks.  It does seem sufficient to address Robert's regression.

I'm looking at this:

> 2. Asynchronous stock draining.  The charging task can exhaust its
>    reclaim retries and invoke the OOM killer before the remote CPUs
>    return their unused charges.  Your patch seeks to address this.

And every "proper fix" is shockingly extensive :( When seeking some
stupid simple backportable hack to get us out of trouble it came down
to this:

--- a/mm/memcontrol.c~mm-memcontrol-give-stock-drain-workers-time-to-run-before-the-last-retry
+++ a/mm/memcontrol.c
@@ -2931,8 +2932,12 @@ retry:
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
-	if (nr_retries--)
+	if (nr_retries--) {
+		/* Give remote CPUs time to return unused charges. */
+		if (!nr_retries)
+			usleep_range(1000, 1100);
 		goto retry;
+	}
 
 	if (gfp_mask & __GFP_RETRY_MAYFAIL)
 		goto nomem;

Which I'm testing at present (takes a long time!)

(It works, well enough.  But it's hacky so I changed it a lot.  But if
we want a minimal-backportable-thing, this works).

> The only thing, after applying this MEMCG_CHARGE_BATCH is not charge
> batch anymore, yet it's used in several places. Probably deserves a
> follow-up renaming and cleanup.

True.  But how far do we go with this?  LLM went nuts over it, surprise
surprise.  Unfortunately (and after a whole bunch of arguing)
everything it did seems sensible.  

	10 files changed, 96 insertions(+), 71 deletions(-)

Permit me to park this patch for a while - I'm overwhelmed with memcg fixes :(

