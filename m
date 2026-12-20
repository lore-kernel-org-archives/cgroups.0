Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783142;
	b=dB741W+4fHtdHehx3jBGXK72NN8P1T9uFIF4480aSNNrZbsi9u2qAjMLjk0QCoDAe6e6
	 q6mIj2c1lRZOOYNBqepr30wzBYh/eo2jPHHfiaKyfQh+WgzHvFywzSSchQPbvV5UVF4N/
	 y2KI05gjC+eoK+BBpJ10hYP4kQTTOiXISjo54A0brjOnDmh7kVSJi3vAdCaz3AW3Sgypt
	 zpWwp9o0yrSgtjiT5UNMOhoIgNxFqDCRlylTQtU1f/J9adY4ikUeR+1Q+mmpx4iHYbOGH
	 howm6VJP3VTC52xMO7RJzyk6BltwiRlwHozRJG1aJeZeI6kwxW9iVf9ifoE4UO7919g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
	b=0a20jCrlk7plCdtUZYCcDAT/M/UJcxsxH85RtPiczOXGr76jQbY21n8RAbAw4MP3Tozq
	 O/a+QLwsqkRJcmXHVxM6SBXF6BDQWuGNb9dE369Eo/K5rFHuIFgv25lXu+tr6xMWgaSXU
	 n8xBtMpInLLaixdE2dmvPw3uwgc2SZuHoyDGcoZYhNGgb/GhAcTTvLFW+e3a+hl3ruVyF
	 d5HhAxo7gnNw+qF9UFWeAX5KPggZCMcrMpaeB28bIf+SkmiEeKI1syDZRcorszfWCXTLy
	 mgtkKCG8KE5sectYQ/zjWV2x+l2wEZPTIPn34GkLi6YoyWz6lvyEEZ/dEuX6wQ5aYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YDKaHJoQ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBAE606A325
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 16:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBAE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YDKaHJoQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so321370f8f.0
        for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 08:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797783141; x=1798387941; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=YDKaHJoQbOYPjRvb8nXajcPOJxvcIrJ3fdoxxVcZqbqFy/f22TUmYyqRCC1jlB47Dc
         rWPlXcXk2LTZ7Krl7iX+FMVqxbbfv9Y8ZCFzjVjYI9ETvlUaZaOlbiK1F0jmQOHLWpQ9
         i2hlVk9lwctq9pMfjK56H7Q0c1693aS3cJvJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783141; x=1798387941;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=JtH4r3ZKv79Nsils7t4EWm8yXVqL7ws3QZvgSBQwdZmfGqALo98DoH9uflTPM/OQTI
         g3Zu+eyz+QDUnrwCGsRpfInzMVJiAs/uVbA9TDZIoH3hSNnhQcvBf54/8tKGIntgtYT5
         oGibFn2TE/k1gnKTeOumSe8c5IdzC2cA4Ldj/N17RJLq7r2MfwfqOr4Fi7NBL2pA6jLe
         fwcKx56kHW+QJjFW1I39VoZYTGzMRUwVWFRcK9tbPwhVznTA3m1mYrYa4dbztyrrIkwK
         B5TiPT4lyrZIIYlajxg1DhMOu9E3YmUNax3/IxHrmIVrkE1DDGuqwKfoL5phNGx+s+pi
         svOg==
X-Forwarded-Encrypted: i=1; AL+hErFITSwm3pEFu8dsPkBA64mq6sZ6kbmTWcNEsisF5SrfZNoZT1IOFQ0Gx1RRdMSTOwja38S/di/o@vger.kernel.org
X-Gm-Message-State: AB4q+uFXMLt3OtF9GLXlWt/JAsVBUtlsyZakmMNcODy95jZCo44DCYrK
	bVTuVSuwhA34TLh5ZKyV9qdUjsVfOs5ekwHgzp2XG31YVPfiSVh0i3nvnM+vfdY7ERU=
X-Gm-Gg: AZFdTZd/q1S8k2iHksAQcQoiRQ0YmLYUVWBnRlzyAPaOUbGbOxGY934a8mIlfmlKwDa
	3Gocuwe/M9jNmoV+S3IuQHLf4HoXyNtgGHucG5bUWLzJTmQ58fmQWPpLZpyii3cwjLkaw0mWqss
	wxsbOAZ9DA7QcGKH9T0fo2/IH05pJN8G7vS7q32NxJMacqsy5jCEH6mC0I0x0aWt3i2THxoG2q9
	vlCe34OzoDEbxaJF//3BfZsSxoSsRRv3LgtKJZrAEgGr5FoH1DLBquSvIqB82OXfSvb5jE2liYD
	wOwOYlbDkTQn5dTM70jWXxRnR8YWsDVU3fKTCWcFzu9JP0JOxGzndcPSpH6237E4SLx3DGoFH/t
	W81ikwPqUFFGYpQc9p8+YMpvc9YlRr3Whd6kulc1kWG5OAJhPVDxPPYLiA460lNcZzrI/MpZtjj
	orStGDRZm1E4JCyss7WhmI7cnD140JhpiyHypfkJPaTy7tPuyjXQe0c2K2ZQeG+JCjwkDbDvQij
	tqrzvbg2NyYDYUl0WMRCkz4FM8RR1CUj8kFfGFSIY1a9sdpveB+UnFz9Sa+yAyxnR6dTx8b7U9f
	E/xoPoR/8gxhpBsyWNdrhpkfXZmvqzM4Jr6Jds56X/XMueur7EqTZxQEBfrAuHcZxGHhBC0Bwzl
	rAP1ttmjlEFE6AfST5jSYBdzwaLmFetvNmrPPB935tzFA25MwnFBavrX1uJriD0u7gaot9G9eTH
	lGm/ord7epFKepHAYiabG5WayxGraHcspZYWcJmsquvYf1X511hX/WlpnGBCFcqO6gRPc+AefIR
	Yb5JrX/YFDcMABlgxa1BIYqdVOvRIz64sqoPHzA3XPnTFGasHA0/0sN9o9uIX5A
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr12135219f8f.21.1797783140722;
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2518623f8f.7.2026.12.20.08.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:12:18 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <ayf-YkpDE6ri1vdV@chrisdown.name>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
 <ayaC06NldhdRF9uh@kernel.org>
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
In-Reply-To: <ayaC06NldhdRF9uh@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Christian, Harry,

Harry Yoo writes:
>[+Cc Chris]
>
>I believe Chris Down is working on to improve this :-)

Thanks for the Cc, Harry.

So for some context patch 2 in the patchset I posted makes uncharge_folio()
hand kmem folios to __memcg_kmem_uncharge_page(). Or that is, pipe pages go
through the stock like other kmem pages. Patches 3 and 4 then let the objcg
stock keep whole pages and then the next allocation on that CPU can reuse a
freed page's charge.

>> - Any reason why uncharging a single kmem page in
>>   __mem_cgroup_uncharge() goes directly to the page counters and not
>>   through the stock like obj_cgroup_uncharge_pages() does?

Not a good one as far as I can tell :-)

That came in with 5e8d35f849b1 ("mm: memcontrol: teach uncharge_list to
deal with kmem pages") when no kmem uncharge used the stock, and
3de7d4f25a74 ("mm: memcg/slab: optimize objcg stock draining") later only
converted the page allocator's side, so it's probably unintentional.

>> - If that should change is that something for memcg or should callers
>>   that free a single accounted page at a time stop using put_page() for
>>   it?

memcg, I think. After tee() or a splice() to a socket it can be another
pipe or the network stack that frees the page, so the pipe can't fix it
alone.

I ran your pipe pair program (now that's a tongue twister) with one pair in
a cgroup three levels down and counted calls to page_counter_uncharge() per
million write()s:

                                    mainline  with my series
    writer and reader unpinned        320209            3648
    writer and reader on one CPU      883026               6

So hopefully the series I posted should help a lot.

Thanks!

Chris
