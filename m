Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732533;
	b=wqm0JZTPU/ImDmFJiQUcM1fvMzBhox104EMdZfC1kNMDx6ZJjcr6svgIUdTl/6Rtgyer
	 CyjZTp8YB10yjUIOeWomBWlfg0Xmo9OmAI5xM/A33uS+hVlMunXm2R3d7KMMbv1O7gs6M
	 ybirpblIPYhLvR9yx0myC7fABamFjQ4vTHlIRNyDHwtPxI2MXIloMCRpDVC/Nw0o1Cwdw
	 pkkodkmOAgqu8wCmwxCBNyI5y+Pr3C5tuQuR/wQr5QkIh9rMhZ42LJiNH1oB1gK2e4fLs
	 tivB3mhsngZkv1a5LLnTsOixOcbjFNJP/bs2ku3lBUqXUD3BmVce/VIH0oRI1a0nZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732533;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aSa9ORIA4z9BiQN4ADablEU7G/deK6wqm+SK2XX4Rl4=;
	b=k3N/nm8J8f3LMJk3EMKrlXW4/RrEptLQvCYUtGOSAYpseWm2TFyZ8+jCY5hQ92thflWO
	 72zCzbEbEMyJETi2xXmibhT+WaU21P5n8jbu+rVsWkRKgbeCJO7E3d68RsWt8UNwAAOb6
	 57edfXAjSxQ5gNe7leNmhX3ArHz/MxpkrW2O053mTfOpMhW+L2V/YReZVoPcr+h06pdHY
	 Q5akOoMIahjqUb7u4ztp62KLVFR1GXiuFPlndF9Mh2psHNhVmcEc50FICsSdLi8vzL9qZ
	 GmQiTut+0hHLhRGx6HPqjOkoIGPCx5o6ZU4za7s416nwB5oaM5AnESns/M1bJ1FjHzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="dF7vrLj/";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C8A606A33A;
	Tue,  8 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C8A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dF7vrLj/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=aSa9ORIA4z9BiQN4ADablEU7G/deK6wqm+SK2XX4Rl4=; b=dF7vrLj/POqHkMIVWhxEBDmuEv
	Bl2rohiYyonwOgXK82Y7r8yDA5ToilqHTUZr1tq1dHEIHRDpQw4RO8DcO1GRp5QBV4EjeLkHiAycN
	B2Lfbyq0azRGPM78S3M3ZDIhvfIWYs96acClQX9/U84wMv0f8WvuIbFvpjbJiHVTjdKJmLom9edsH
	uL2akW1PTZRaR9UKpNTbCP9+KqNxSXeV8/EtUMZOH5zJw68OaBWEGEfqNHDJZM+0VM3eWV9znOrMt
	oEsieu6ePzZhbidh+arsKirUxl1IqbAJVwgYLaWSfbZdbW8N0BHq8lrap45JG7hrPqcqBwiWl6woy
	DHTeQHXA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCF-0000000Ay4n-1eFG;
	Tue, 08 Dec 2026 12:21:27 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E5E82300324; Tue, 08 Dec 2026 13:21:26 +0100 (CET)
Date: Tue, 8 Dec 2026 13:21:26 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Mihail Mihov <mihovmihailp@gmail.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>, mingo@kernel.org,
	longman@redhat.com, chenridong@huaweicloud.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, jstultz@google.com,
	qyousef@layalina.io, regressions@lists.linux.dev
Subject: Re: [REGRESSION] core scheduling latency with idle load
Message-ID: <20261208122126.GY2668564@noisy.programming.kicks-ass.net>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org>
 <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
 <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
 <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
 <axfvE38cSESrMvtc@lima-fedora>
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
In-Reply-To: <axfvE38cSESrMvtc@lima-fedora>

On Tue, Dec 08, 2026 at 01:04:29PM +0100, Mihail Mihov wrote:
> Hi Prateek,
> 
> On Tue, Dec 08, 2026 at 09:34:23AM +0530, K Prateek Nayak wrote:
> >  /*
> >   * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
> >   */
> > -static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
> > -			 bool forceidle)
> > +static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)
> 
> The comment above the function still uses the old name,
> se_fi_update(), and "in a CFS hierarchy". In cfs_prio_less() the comment
> also mentions se_fi_update().

Fixed, thanks!
