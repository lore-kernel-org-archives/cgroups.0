Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654837;
	b=Qa1ICKNKIxXgBplx0e6NVQs2v9Ntg+4l2vzIaNwF8fK47d9iHsGjC2GkclR5sTjiF1/m
	 NFUZEtdDcydEyiWjoaAkQI6v1Q8wG0RVzj/IIWEdHHkn4rkU5cZEWw9+Lvir968v96m/M
	 77olIsQZ4uUZzqXhQ7a4nFJIIc1cBswOfI+uWvcAM2RAlGFo8Z63Z2sX9DHtefMNemHpw
	 2Ec0BIvAN8TSLyKhU2QLdHS9Gi/bocKLrb65PwozXhTQi3LVmiMeFIXNUJoFGM1ftKsMD
	 EW1RMSCTdS1PpYDpqic5UIE+BYaN/iwaC2cSKoYH0iGGQ443lnld8NLtIZQEXrM51HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654837;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l7Tafd5BjZsfIHGHk/qqSgDWDs7iBxCPfUlEetdDZbE=;
	b=JFfSbLsXHrOasF0srORLqixpAF5bHFOEJzNgWaodyTZB2+lbGU1yymCOpD5vN/eRLBzE
	 vtb8Gxw1PVqe696RKUv0bRStGZaq6ahWIb9Fgm3LUBvuGad/eSWFik3sM9Y/+2MVy4HEq
	 QXEd6k+Ro8zfeGnAKIsq65DyO+iBxT9YmHCggpQSdL9JNq3GLERCnfHskUe61sDYRdgEe
	 zS5ThLKoZjolq0zvLiuNdLCdkSCAvVyqLOFOib0WDq2UZKQ7yKoFR0ot6E3iac0BTlJmd
	 UNA+5T+OKnw7r2VUmq3lkOpXM42w3JLQ14uup9RNAQBJY/aekxlhe/JCrqbqpIyejPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CpIsRffX;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7166606A337;
	Mon,  7 Dec 2026 14:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7166606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CpIsRffX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=l7Tafd5BjZsfIHGHk/qqSgDWDs7iBxCPfUlEetdDZbE=; b=CpIsRffXAubzVaenDlXYucHqNb
	g2CeIFpLn+xVNV+uwreLzAqBBZmfGi4/NbQCAg3arFaCpm9USMQcy0ynMp4jSBrX8dRuqJajZxhQY
	Wn0jzeBp1Ki7xqBgVoJVpF/n3Y9GnCoY6dyWNUDVkrH0UfYfII7TMMRVQxOQ1c2m66m3nY3iFezS0
	gqbp6/e6XOwDen1UvNH85JCHhcs2O70xSR8tWV216vX5b3yo5bQnUr5GpLTG9LBT+J61HOAXOW1D8
	/IYhuxQa6V2AUgjTpQAWAHwEOZoqxmMy+iWoocMV54bq2r4zEJF+bKlZeodiNN1Z0TiJeyXl7E48x
	VEFksRbw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZzd-0000000GVGR-4Aut;
	Mon, 07 Dec 2026 14:47:09 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 4207D3001E4; Mon, 07 Dec 2026 15:47:04 +0100 (CET)
Date: Mon, 7 Dec 2026 15:47:04 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Mihail Mihov <mihovmihailp@gmail.com>, mingo@kernel.org,
	longman@redhat.com, chenridong@huaweicloud.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, jstultz@google.com,
	qyousef@layalina.io, regressions@lists.linux.dev
Subject: Re: [REGRESSION] core scheduling latency with idle load
Message-ID: <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org>
 <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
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
In-Reply-To: <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>

On Mon, Dec 07, 2026 at 01:14:21PM +0100, Thorsten Leemhuis wrote:
> On 11/17/26 11:22, K Prateek Nayak wrote:
> > On 11/17/2026 3:52 AM, Mihail Mihov wrote:
> >> On Fri, Jun 05, 2026 at 02:40:20PM +0200, Peter Zijlstra wrote:
> >>> @@ -14893,30 +14803,8 @@ bool cfs_prio_less(const struct task_str
> >> [...]
> >>> -     se_fi_update(sea, rq->core->core_forceidle_seq, in_fi);
> >>> -     se_fi_update(seb, rq->core->core_forceidle_seq, in_fi);
> >>
> >> In case it helps: adding these two calls back on v7.3.4 brought the
> >> cookie p99 back to 55 us.
> > 
> > I can confirm I see skipped cfs_rq->zero_vruntime_fi updates for root from
> > cfs_prio_less() which would have previously bumped up the zero_vruntime_fi
> > at common ancestor.
> > 
> >> I don't know whether that is the right thing
> >> to do, only that it changes this result.
> > 
> > It might be since cfs_prio_less() would have compared the zero_vruntime_fi
> > at common ancestor but now, everything is driven at root cfs_rq.
> > 
> > That said, perhaps se_fi_update() could itself be optimized now with
> > flattened pick. Could you try below changes a try:
> > 
> >   (Prepared on top of v7.4-rc3; Lightly tested)
> 
> Prateek, Mihail: was this ever applied or solved in a different way? I
> nopticed that there were changes that address bugs in the culprit for
> this regression, but from a quick look they look different. Ciao, Thorsten

It has not; Prateek, can you write a proper Changelog to go with it?
