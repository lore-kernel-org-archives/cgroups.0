Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518133;
	b=rxvMG7H6V2M+AJJjAklNmZVLO2TanlkJ3hVvuzbAZPFj3clLLxJAUJwIozNfgnyuPstg
	 fluOH/pD5684PK6d0iT+pqGZbL8A9UhfQOLMDBp2PBYBX2wDOHUNExXLCZD274qt8UeJG
	 rWRyoJowyjVCoT6cURkFKyMdvzu+kiOoW3BHWG6Z9eyNBSGB5Emr8tqdAAllU4b9SUjCu
	 dTASDAlaQnCzD84mP7Ags40ksk1N9hLJRDjm8q7YkGQ0AuHYVac9Dft2WJCpoJnDfy9sb
	 B3RTcL3rVfDSfrKAmu7HwQnsbFnFHMVEbuiqhytv8XQQ0YWHDrZENbLSgwpXYRE11kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518133;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YMXOn6N91L8sZF3/9o5mYLVowiQ0GGRpdUMFglUIpig=;
	b=yyMCA7t+UIv0OFGg/Uyqs5nahYuOTecWR8XS/BZ1r1VsmywYXWdpl8ZaOnbTk0UfHKz0
	 OGPwOh1c06f0AP7nqlKgPR6uQK+8/s0a5TDZhHPpEWn0f10I2lTYj8dQ5mmdcwIBJrVsH
	 YP+F5aQgvUvyslCGaAivf3mXXaePefVQXJ5lJBHPtfiH3c89/rAXIa42nDi4EiAQ69wXR
	 Oo2bDekyNVXBWEvpmrd1I9EYwueQ7gerLJaMNVB8GlKT+ruvKhwByY0S9ru/BSiKlwD/e
	 sPSK+NJ71bgoVCiqPVjVgNiR/j3atSPikfbjrRmNKOCDUS/J7ge90c8t1RM/a+uFjZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fkJ1aYnD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f0rW7Lmm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED0F606A32C;
	Thu, 17 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fkJ1aYnD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f0rW7Lmm
Date: Thu, 17 Dec 2026 15:35:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797518131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMXOn6N91L8sZF3/9o5mYLVowiQ0GGRpdUMFglUIpig=;
	b=fkJ1aYnDVW2p+8KSNU6lcFrsJTWyYHZ5ayGF1MGUF8qmrmU/jIsHvMysGLjdsjoRQ5Mxh1
	QNbf/Zv/HsI07Hs8fbFW1fTY+FjNTbU3mXkCeOqp+ckkNpT96HQ30L2H6DbfOeRgTeoqTW
	ZvVpX/WRIeph6nYo5sknSjj+wjnAl0fAC2zefX7JQVBCkjpkPyZfHrwIhxlFIZJ9huZR3O
	UA1anUgYmQSR20wPvSVPdW8Gdrk7siAHlJKwf5vkzHDcgVgzhwwnHYLL45pBD5bbijEsZa
	/UlmzST6skZjOql0E790ZX8MUMEZqvK7uzXS01I2eECT8JFkCFb605iWLKCi8Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797518131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMXOn6N91L8sZF3/9o5mYLVowiQ0GGRpdUMFglUIpig=;
	b=f0rW7LmmEeSKZDrZRQpyDjqwExw5ndzF4PBDOCn6TXXT6oxFOjnUp1pZYwAHbA8TvQ9pmW
	pVbC9pHdnZa+nkAQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Matteo Martelli <matteo.martelli@codethink.co.uk>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v7 1/7] sched: Mark RT_GROUP_SCHED broken
Message-ID: <20261217143528.HDn3Jpgr@linutronix.de>
References: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de>
 <20261214-sched_dl-v7-1-7f8335bb9521@linutronix.de>
 <d6b810bf1d16aef0600a5ea27180cfc8@codethink.co.uk>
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
In-Reply-To: <d6b810bf1d16aef0600a5ea27180cfc8@codethink.co.uk>

On 2026-12-17 10:33:45 [+0100], Matteo Martelli wrote:
> 
> Hi Sebastian,
Hi Matteo,

> On Mon, 14 Dec 2026 17:29:15 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> > [...]
> >  ---------------------
> >  
> >  The default values for sched_rt_period_us (1000000 or 1s) and
> > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> >  real-time tasks will not lock up the machine but leave a little time to recover
> >  it.  By setting runtime to -1 you'd get the old behaviour back.
> 
> I think this text is very confusing now without mentioning fair servers here. So
> perhaps something like the following might be more clear?
> 
> The default values for sched_rt_period_us (1000000 or 1s) and
> sched_rt_runtime_us (1000000 or 1s). This means that SCHED_OTHER (non-RT tasks)
> would never run (0% CPU time reservation) if the whole CPU bandwidth is taken by
> real-time tasks. However, note that fair servers are enabled by default to
> implement RT-throttling, and they reserve 5% of the CPU time for fair-class
> tasks (TODO reference to Fair Server section in sched-deadline.rst). These
> defaults were chosen so that a run-away real-time tasks will not lock up the
> machine but leave a little time to recover it. [...]
> 
> And then add a reference to the fair server section in your later patch.

That might mix up things. _THIS_ rt-throttling is only related to the
group-RT scheduler. So if you never add tasks here then you will never
experience it. Also the fair-server will not help here if your RT tasks
run away.
This is one of reasons why I want to nuke it away because it is
confusing it its current form.

> > [...]
> 
> Thanks,
> Matteo Martelli

Sebastian
