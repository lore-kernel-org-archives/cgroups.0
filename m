Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960070;
	b=2gFcKVOlSbA7hduMZ1WBxwa8Rgae8R2wV/xlEDRHPKHdfmj/rDjj4feSkyZXlVW8xJmy
	 ChIcs48SFVitdVLycrlmO7NctMsA5lBJdSaenHPN/nAdJwB7zNFiTm6P1QocWc7Yw/Xff
	 qliUFGLs/ZtCZfVgtq6IcYZv2XtVaJnpnIxpLbKPtb1QXG6R/qBYCb15VbldqP0vg9xfG
	 wo3RgONytBsoC1DWeT0TMsY4BFWqRu4AaWdn41YDJMwm4xelFahkeq2gXH6EK4ssqRrTv
	 wMhucRLDIHqkW13XyELksdVaGcxbS4jGREoeAU0CP8X9thJR/Js+2FZ/O/mNG+Fbe9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960070;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GiZsaWdw2WGu6QSaJwe54fmjIib56LvU1RTTPRczXD4=;
	b=w84lNoVTt9hzwmRx+MQlY/rVBLEorUkpiNBQc5IDM3EcOmHYcUloWwkMIwXQMh0aXRWz
	 g60A75VGCJIzJq05AUVnwwBYyTPCTx5f2TdrFO4Y3BhjRipGBPI7naFMt3uGSYbvqAgGZ
	 5qzpNFHJl9xj7vwHNmL6wq70ZmiXGlu3mmET+gG56KD3o9S+EjcOeLibtI0TeGChPq+m5
	 oKL/WnHriwa1fOUCKEOsVtb73Hy1CGnUaUsIIyZtWM/6J/jnaokgROWLzWRKoqdT0yTJX
	 BOCw5OMMDnTvAn3ph0EVjvw7+CsfpC8sIBs/zwRt5tP0j3cHCAFXFE1lZFE+uS/zgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=038IJpm4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BM8earwk;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F070606A33B;
	Tue, 22 Dec 2026 17:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F070606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=038IJpm4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BM8earwk
Date: Tue, 22 Dec 2026 18:21:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797960067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GiZsaWdw2WGu6QSaJwe54fmjIib56LvU1RTTPRczXD4=;
	b=038IJpm4NhQtOERXx3yjCQR7xN1dvFhaEPUklNrBUO5mX3F1K0FborYUQw+O0mJW9x3gF5
	oNQVsn/JU7MDlXf3R1WoCpY/V/hYoWqvRZwRm4MAW/1b/8+7njWZHMmP3Ou7+iIZ2eLGmx
	3xocdCstqtpx35GkVDhymH8up274oWyAKzPavI+jpqH1KYffIS8FUaaVtSSme3BbhgeYbJ
	DczldpIz+1bHlyzm6yx9X2n69Grmfd1ki3wExgbkmC5iIhXYNcbpiL/ItatjrRGt5Oo0x2
	aUZHzbkAjxLLmq40eMWISwvFT26lIq5LavGjaEnmp9xvX6ajrw8BIdQQ6MeWig==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797960067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GiZsaWdw2WGu6QSaJwe54fmjIib56LvU1RTTPRczXD4=;
	b=BM8earwkdQXHnaob6T1FHaxVXg3jaCNo8cKjn+QScn+lPTHX9P4aECenNMoykhROtGUA/6
	c79Hh97rNm/WZuCw==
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
Subject: Re: [PATCH v10 0/6] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <20261222172105.hy4ZOg7-@linutronix.de>
References: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
 <179795776061.295849.75148836471834947.b4-review@b4>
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
In-Reply-To: <179795776061.295849.75148836471834947.b4-review@b4>

On 2026-12-22 17:42:40 [+0100], Matteo Martelli wrote:
> On Tue, 22 Dec 2026 16:38:22 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> > [...]
> > 
> > ---
> > Changes in v10:
> > - EDITME: describe what is new in this series revision.
> > - EDITME: use bulletpoints and terse descriptions.
> > - Link to v9: https://patch.msgid.link/20261218-sched_dl-v9-0-df55d88fc581@linutronix.de
> 
> It seems this version only fixes patch 2 (sched: Issue a warning for sysctl
> sched_rt_runtime_us on !RT_GROUP_SCHED) by adding a semicolon at the end of the
> msg declaration. Can you confirm Sebastian?

Oh shoot. Yes, the missing semicolon got added and 6/6 subject line
contains Drop instead Replace. But this is it. There were no other
complains.

> Thanks,
> Matteo

Sebastian
