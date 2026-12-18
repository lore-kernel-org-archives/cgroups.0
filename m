Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598411;
	b=BqF5th7xNbOStBNQnUbiiFxZ/a4dk0PclnT4iwlblcRPsnzIVoJRQwUAmHNiA1YmoIBb
	 2HniuN8LMqo+WBGPOcPIo/XrrSWiJtrhUlR4HD2ninoit9Nh/oFTmZsBUnWgRhxyVCBOA
	 uQdbOXGlnhF8vkn/USSIqHH+qXUCzR5mZ2ME5D8Pud9kBo5XsQfTtXBlxttOGNUkXSLgh
	 Y/qdOscW7XeJamhB2MvkyLGxW5BTwmL6gJwYndJ2Et4Z6YSgMNY/3AtUomVdWGPUL7txx
	 VoMCFQ2fBdqKbFNuqavX3nj9wSG7PhkpPkABHSzl4558r0RCViKTuZcgQxreQ/Af/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598411;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dh+55KYH8qFAj7tOQ4tQr1iBp0MsdjoUuhT2BLbBtnY=;
	b=h9b+V/zIPaj6TwpBXig9X+m2KYyDiqXnXQC+Uh6Z2/0PZe4t2+AGt1l/1bH0Oe2g477p
	 ppaglhhKLP43Dn+BwxBz6VHe4+Tql+ddVX+DvlOi4F2TqBqCy+DtmG990WSrNO1b118BM
	 8q7aMhkQqOtM2N8PIaGCfCSkjAiNDnexKRF1GTvP4OdiVL3jc1AI0IhT3+bogRxWfeV7P
	 eKxqmTuyM4YYStMcPYHrIASWmS6EzVc7J9Pc3zvSV+31w+bAyzVGRIlS4bq89Pj6Hbis/
	 mivFi3X6AIoD9XphIKq+odnAUc0H6SVjeZa77WbD1QvVllsWdVFe1BxCAV/uD4DYa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=A2je3uhd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b6tv6nwa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2292560A262E;
	Fri, 18 Dec 2026 12:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2292560A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=A2je3uhd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b6tv6nwa
Date: Fri, 18 Dec 2026 13:53:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797598408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dh+55KYH8qFAj7tOQ4tQr1iBp0MsdjoUuhT2BLbBtnY=;
	b=A2je3uhdTDqpMXvLtMvykKaquF++T3BfQeXHAjeWCfa0KlL35yyMQ1JDXDJQZWivK8ub6Y
	jJ4V7YIBwFuBY+fmhLhyn/QIR9MYQSWgtTQu2rpC3aQxQwVhS6GuJr85hEAnNGlD5x/t7A
	qJ2mhvvd8flDJXZZ/PS/BzND8uIqGiabrrUfSijGxAJkvZHkznNlRThnaN5qu4N8cxgicF
	wuqcwqs1eaUZGwz2dN7EiUCdkQVCVUxVXge9o4b0EhYGmfc+fDyrIKJaLoPhUTGCbt1Uc8
	lHm48K1w3Sql5DreWn3zmpPQyH2frfufGKMVN05KH7eyj+ek1CuAj7lIGB3+Ew==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797598408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dh+55KYH8qFAj7tOQ4tQr1iBp0MsdjoUuhT2BLbBtnY=;
	b=b6tv6nwa5bg4Q+au+O6GPTjVtp7xac5TYXkcvFZQ1o1jfR3sn3+zbhTXjZhIijhQMbuCk9
	5gvw2WtwEJbv/TAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <20261218125326.KqYgPCpE@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>
 <ayUponCE1Kgc15ll@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayUponCE1Kgc15ll@jlelli-thinkpadt14gen4.remote.csb>

On 2026-12-18 13:40:02 [+0100], Juri Lelli wrote:
> Hello,
> 
> On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> 
> ...
> 
> > +static void sched_rt_proc_warning(void)
> > +{
> > +	const char *msg =
> > +		"sched_rt_{period,runtime}_us controls on SCHED_DEADLINE admission control and\n"
> > +		"it has been disabled.\n"
> > +		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{period,runtime}\n";
> 
> Kind of minor, bear with me, but my v4 wording [1] was for a warning on
> any write. Now that it is only printed when runtime is set to -1, maybe
> just:
> 
>   "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
>   "RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"

I was thinking what to do now that we don't split it away. I wanted to
avoid a warning if SCHED_DL are changed on purpose. But yes, this sounds
nice. Let me take this.
I also fixed a few remaining sysfs references that I missed but sashiko
didn't.

> Thanks,
> Juri
> 
> 1 - https://lore.kernel.org/all/awVi0VQJCBNYc8u9@jlelli-thinkpadt14gen4.remote.csb/

Sebastian
