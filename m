Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178083;
	b=AUBP+73Zx2pcZqcI8lz5dXfskZs3gs50KytWaSgdZwSJKPqV75JS3GzJwcDpC01W/8mv
	 oUKFjBUwIs9Eh937COAr8PiVnqlkuq7w+ECpLM484ip//IHn/Q3oFf8uRyNchM0arFUYK
	 hPXwFxyXgA6MQq2vSWPFUKbPF7OgMa3DvAk52comlhRy9/pxp2KirhrT3oI1mpaXS1Fk5
	 fc0uKXB0qiD4c+kCryYCkrHidffHJDY/NOoiL8XDJ6d76fDVLCLKHr45asg5DZ7kjjBcY
	 SFR0uO4+Llyu1FiP9zjB05mCJAtLmbemmg79iMN3DAp7Flx7kM+L8edVPyktuUrsZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Co5RfTBj6VWq980lyZfDG2reFYsoJ3sG5Sly+0WPYI=;
	b=iqa8Kt0tcmP5x1Yr3BshDma1woIKwLbZJdre9oJhyLVv+a29IoC7fly17CoPzotVbI2i
	 SfSfjhaUYHZRtNUcwimMqnLrOT4/yZCErYQkt7Iu2+GXvPvB6E72jeTsrwQ1BeE9Qx+i3
	 qMc5fH7KXpgkqIDd+hyjDxISlUnPh701CQ7Pb0840viXqkt4LFw3itHzUdglk046eVJ82
	 OrHeZZqf0ktcA3Go/B2CA11WXG7pT/2uacI4nDTZG7zDC2KjEgXPxSJcSRPusbNChLjr0
	 QqXkItL996EB8nmyWtQwkLEURg+1P3d7Ni7wjSwQVZTtpxPj/IXkTOvjCuNFWiqPCbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXthz2rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D884606A322;
	Wed,  2 Dec 2026 02:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXthz2rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C9B1F0089B;
	Wed,  2 Dec 2026 02:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178083;
	bh=2Co5RfTBj6VWq980lyZfDG2reFYsoJ3sG5Sly+0WPYI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HXthz2rvLRvzX5z8HPnJjQOBZRyxlscicp1luQZs5ZqzocA3pmj24JzyH2O+xMuUR
	 rajSSI5A7VpM5Bv/rh31R6nb873lqVhY8WWTvFclOQu92j+WCZpOTlalgIiP6xZi/4
	 IkPnKjYR5nmrImtPL/c6aoH4neHDHm/+W2DeOUsEWtCk/7TxhrR/sArrUT+7GlBVwX
	 kmlEBKFpKo+2ZiE2m/DGPzBe9DnaS5v31eiZE0b1N3MT1tRIG+Cp0FRirRCZLfSTL6
	 p/bjye++gWYhHf7eBT4XUYQUPjUlXhTAqHdGtcDSwABrqUmJR+C2ucgTvz+Rej22pZ
	 1Zj0qY4HGJHIA==
Date: Wed, 2 Dec 2026 02:21:21 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Message-ID: <aw-AY7_ID68gJj-Z@thinkstation>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <16696177-9351-4c36-8f32-23e92c08b736@kernel.org>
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
In-Reply-To: <16696177-9351-4c36-8f32-23e92c08b736@kernel.org>

On Tue, Dec 01, 2026 at 06:43:48PM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/1/26 17:04, Harry Yoo (Meta) wrote:
> > Looks like I have decent amount of interest (both personally, and at
> > work) and some grasp of the page allocator and the cgroup memory
> > controller.
> > 
> > Let me add myself as a reviewer to help reduce the burden of reviewing
> > them. I'm pretty sure I can't review everything as my capacity could
> > easily be saturated but guess I should to keep trying ;-)
> 
> Great, thanks!
> 
> > b4 prep --check complains that I didn't write proper commit descriptions
> > but frankly I don't have much to add in the changelog, sorry about that.
> 
> Ah well could be also a single patch with the first 2 paragraphs as commit log.

That works for me if maintainers are fine with that.

> > Thanks!
> > 
> > ---
> > Harry Yoo (Meta) (2):
> >       MAINTAINERS: add myself as reviewer for the page allocator
> >       MAINTAINERS: add myself as reviewer for memcg
> 
> Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Thanks!

-- 
Cheers,
Harry / Hyeonggon
