Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527211;
	b=pBgq256nLsp4/vaRsQDP8fRNZc05B7qVSBuVabd6hsIkTvLGwdYaEqM2P2uJwiPJlhY1
	 p19e4u0Brk/9jOveg6oXSsYJXeLJA3q0jy6TcObuM1a1+demKyQZau0J2TB1quZj9CvHP
	 CSvkbzuQQzLcVuYimfTieB8xYQ5///S7HuY8fzU0hLk+UC7O7oWFYevvuBndhHVj5oVoT
	 uROeAlOY1FZKWn85N6f/SN1G9eDx6vhWPmQPSdnJvl7Cs78HJrPsWTP52zJvyEjbDi44M
	 v9LnXUxk9I4fEM7UwMe9ghjjbZnN7kofrJA9DywoCdZgRPfubrRB4FEJpWwTBEcBXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
	b=bpATVU9E2IiW86RHnlhv0c9Vq7kR99m79gmT3rIza5YTYUNy0occ6wGusHxlMvbcls6N
	 MwZGSXuki0Ep7A3/oLTS0PKnwhGAdtDFTghJ3hbsp4HujdQ3ycf+F4466ABK0rQgUKJFZ
	 9uO3NgwGnIdl7zzavy14dBZNxv7RxM7Znf5QpjCLLx+T12vmQwyWhPnIV2HrfjqoX6OGd
	 CwMmfjTbkkMWm7a0kG7dTqFyKjbUKVpyq2JqohKfoalgAf0oorwICrH4TrWaZEA8ohGfe
	 IUUwo0nLmwNclCe0awkA7deQFpBQY2+bx2bPyKy9GcqRTvWwOTTYB2CleS5UMuAH77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DYHw+N3u;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816E9606A334
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 03:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DYHw+N3u
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b6fc6923f7so6968527b3.3
        for <cgroups@vger.kernel.org>; Sat, 05 Dec 2026 19:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796527210; x=1797132010; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=DYHw+N3u66mvGdxtaQvuqHmOxEzgWzYNZzWN49YUGBDhaCK7vBbhtwmHXqSQF5hOB+
         jwQkQqmeLmuTHsfk3QWKrCGSyX3wKS8kWLHnar6VNEFdlYlRdUv4wIl/c4vTR2pZjxGa
         n69ekhyNTgApTdkoLT/R8wOgZoFuqmwxvEN4k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796527210; x=1797132010;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=R4M8/sLdR74JZs0DxlV/gMkrx2p83agyBmprgUYYZWi4nsjdU/KqtwtWJ8VvsO18/1
         LGEPLt1k7KJnXov5ONNMcj/n5kxQRrkyEEVV61iSpFXnh5ExgVGW7VsOAl2SwhIJUW2l
         XH1m9OULMhone9YyQkuJLZfxsi4T3RqPvPkYTYyVmRab7Sgy1oTOlK1AjwFCxvL9f2nN
         PHgTxsNPBjPSqPbM9cIbWXeGkhp3U7Y6YUH27nN6hTUYS7KSTe6zRnXpUUQC2cY29def
         aeDM37rqxKgqzfcvaPsjEOTQiNOcsO38jjnKEFzHeReiiAa4U0AkK0eAKIrPJ6/9zYpL
         08AA==
X-Forwarded-Encrypted: i=1; AL+hErF/vWZVxEK1vXQhyoyuFEKhUEoQqAzclvpPwl3d5i8whLrH56CWc7VzPkPFqe/+fNjItJXot2Qx@vger.kernel.org
X-Gm-Message-State: AB4q+uFy0weaa67w/5XLdVoSHzvxH7L4mZT6JTBBSUoL79HBudx03zqh
	4kkQNP3RqkRZHZpxDqfu3JEfYme8ZnoOW+mRsGpjsKOYQLqEbMeNEVndA0vs5xyUnMk=
X-Gm-Gg: AZFdTZdplXeDexW6hdD4MbUooyu10MIBpxC1W/HrXuJiZVGLdQQ8nd/X4QWrJNwDVkJ
	f2PmMFxBRuxRdSJmGdjNuqyuBRtsgSCWMAuX3u/d3LUBWNyXYKhZvRmxFALw4hIqwiyUGryKdbN
	NN7UdIqPjc0SFgidOD9YFhWAgEzaejsyVTPp+hwnj8SmlInJq+7+if3nQcLs4M4tT34In9sm8hE
	Y+HBYjU9N5p6Mv8DTBdZIsdPR5DPxz9kfmPtB/38kRX7sSV3OnBIDJoFNO7Ao2XQydtuOHhDsGK
	s16sh6x6a08yohAU1hYCYTElpk0jswUgW04D2AN4Qv3ltcwLLLcuMY+Pn5t8d8hA31/l+oLGCxQ
	6qWZDKGR5haFfW+ay39swIZB/hrLEHpvboUPlWjNBgelcwoDgHbxdxDu06hyDmJrlFrCiJa5TsN
	8LJ3RiH8wsXToFbTIPZu/w6EhPb/jUGCt368tzQ+tTVVb82e8wEgC90ES9r+4WomIdFdkB3Ph3Q
	MSP8ViK4oiucl2pkfMauBovSXKsUGjC1/3olFwmyth6K7wfuIc/CIIsau0EWc4hbR5Y18p0qe0h
	lErITNuXcl4ixHGntvJdYXg66zqUtyXfGcmXMPGcqSqwF+RhHGQEtKoa2F5faBLMEgbRT6wyJXk
	Wf2daSs1GwMiAVdQF11LfOcxM+ODM4TV3QEWZwxFICIJedjb6z7fbTSBM9KN5pFxUkUY0zx0FUM
	2C9uJbbcJNssplFVsZZJgHWJL6Fp+tVlUF7sPS2l22m8EmvBd25RqlOnmqc2mVXbrM8JtfZYNaC
	s/mjo9FCEh+IgQ4oDBW1+k=
X-Received: by 2002:a05:690c:2612:b0:8b5:6e9:217a with SMTP id 00721157ae682-8b660d4fb59mr34435887b3.31.1796527210575;
        Sat, 05 Dec 2026 19:20:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f9873297sm10395807b3.41.2026.12.05.19.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:20:09 -0800 (PST)
Date: Sat, 05 Dec 2026 19:20:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Joanne Koong <joannelkoong@gmail.com>
Cc: akpm@linux-foundation.org, david@kernel.org, yosry@kernel.org,
	mkoutny@suse.com, shakeel.butt@linux.dev, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	nphamcs@gmail.com, chengming.zhou@linux.dev, sj@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, cgroups@vger.kernel.org, damon@lists.linux.dev
Subject: Re: [PATCH v3 3/4] mm: workingset: skip the root memcg flush in
	workingset_test_recent()
In-Reply-To: <CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
References: <20261114002822.1043378-1-joannelkoong@gmail.com>
	<20261114002822.1043378-4-joannelkoong@gmail.com>
	<avvhF41RlOQSYFq6@chrisdown.name>
	<CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
Message-ID: <axTUZhf4OQp9Q5uY@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Joanne,

Joanne Koong writes:
>Thanks for reviewing and testing this series. When I was updating v2
>-> v3, I tested out what adding the helper looks like, but found it a
>bit overkill. It adds two new api wrappers (one for ratelimited
>flushes for workingset, and one for non-ratelimited flushes for
>damon), each of which has only one callsite.
>
>Maybe it would be clearest to add a comment directly at the callsites
>and above lruvec_use_node_stat() to document the dependency? I'm happy
>to add this in, or if you and Michal prefer the helper still, I'm
>happy to add the helper APIs.

Fair enough, two wrappers with one caller each is more than this needs,
so comments are fine with me.

The comment above lruvec_use_node_stat() is the one that matters most,
since that's where someone removing a stat from the list will be
looking. If it names workingset_test_recent() and
damos_get_node_memcg_used_bp() as callers that skip the root flush
because of the list, that should be enough. At the call sites, it would
help to point at lruvec_use_node_stat() rather than lruvec_page_state(),
and to say that anything read after the skip has to be on that list.

My Reviewed-by and Tested-by still apply with the comments added. Enjoy
your time off!

Chris
