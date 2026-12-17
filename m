Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522834;
	b=rq9UbSAkVljhPEbXNTDrHFWIiat1c9TW1ysswPeZdkChgv1YI5SsKWWPaPCef4Dr96MH
	 6kGYIJh5cMt25kG0mYBwbOmIHdXCbdBm0WZxYqEKgeQUFchRGO1EgJGycALf3+6NgFNj+
	 XjGQsbUsWVTd/L58J9BXkoPPpularw5Fv9+kTS1dQ711TTpngPURNOpLFFsl1HgHfI0uk
	 dvugIqjDpxLAMmjM3RHY7E8Ar2/JJ5XqPf1p9+8RRZ8B4tCbK6yQWktx1L8kU70g4ZP0P
	 VIVXw8WbP0rhAP5vllS8CPjCxWdgu8MFW/Bu6PoglIFRPYPv8x4RKIpk1I0lnX/Sc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522834;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=PRqvX+zQKh+Tz4IvY/W75vTRJrkTT40Q9E0czsJJGpY=;
	b=LI9o47CMMiQp6jxXKLUudJsW47roHHSpKEc7X9Css3w4P5p6CgRVPlezzs/M72hcQ/q+
	 1MwKwiwoIjiE825ofyirt38fgLtq0aELW3Va6boanFl1jVsJNr79Nl2wp59DLk3Ld+5rW
	 daouthBcnHODUu43ZNWi7Z9KBbV6BF7iMXxptwxDKyJTHT3rSvrrgWZoFoB5NKzKS+Qqt
	 TesRyVmuhgsYhGiLc+pQEgnEvLQFIwC5xVNIKY5m68wlVEHoAHflHordaZnNsy6EqzBNL
	 /97PDAxQqTySAMHX1EAzXmB5XYPQOqOIKSKIc1rpk7R8JjgQKBohLDllMrLS/5oEwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J9cfgTiK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MsQw4uNy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD8A606A31D;
	Thu, 17 Dec 2026 15:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J9cfgTiK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MsQw4uNy
Date: Thu, 17 Dec 2026 16:53:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797522831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PRqvX+zQKh+Tz4IvY/W75vTRJrkTT40Q9E0czsJJGpY=;
	b=J9cfgTiKEssQux8bRh3jUVpNRwzZKIWV/ZqPCqCKLpz5RBtoJxLA6LJinyHEdsYNCKa6sV
	t1wqddp6xvfOqkhA9avHccMkwJk6Bb6JZVbsQa3ItPFmU0RdP52S/lT9J4tivxFa270ibK
	jB9KJ1cGzhuibvGUw7GA/37p5f1vcBVPHBqr2uJ57yaf66hZ7p7t2MwKYwFy3n5BsTxaLf
	almKiwD0KgxPBVjOe6RHj7bxMrnktMNH67RALVwrIF7ihjUS//dBcpCXBDf1WgqL+71FBD
	ehGKoQZQkeYtoXzE2LX5cR3nzC/Tvclt6TUu5VXEvhYELcC49J1uLHmoTDIhqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797522831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PRqvX+zQKh+Tz4IvY/W75vTRJrkTT40Q9E0czsJJGpY=;
	b=MsQw4uNyAvEDy/KrWmfGIgZ5EIJ95ukdHfe0c+bFsFDtJrosSsNaVxRZ3UUfFua1oQUgwJ
	D1lDd2EqHTieOACg==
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
Subject: Re: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261217155349.HKu5Xv2O@linutronix.de>
References: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de>
 <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
 <08176d3ed30c926c54754af6d5fa5226@codethink.co.uk>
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
In-Reply-To: <08176d3ed30c926c54754af6d5fa5226@codethink.co.uk>

On 2026-12-17 10:00:52 [+0100], Matteo Martelli wrote:
> 
> Hi Sebastian,
Hi Matteo,

> On Mon, 14 Dec 2026 17:29:16 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> > [...]
> >  4.2 Task interface
> > @@ -648,11 +643,11 @@ Deadline Task Scheduling
> >  4.3 Default behavior
> >  ---------------------
> >  
> > - The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equal to
> > - 950000. With rt_period equal to 1000000, by default, it means that -deadline
> > - tasks can use at most 95%, multiplied by the number of CPUs that compose the
> > + The default value for SCHED_DEADLINE bandwidth is to have dl_runtime_us equal to
> > + 1000000. With rt_period_us equal to 1000000, by default, it means that -deadline
> > + tasks can use at most 100%, multiplied by the number of CPUs that compose the
> >   root_domain, for each root_domain.
> > - This means that non -deadline tasks will receive at least 5% of the CPU time,
> > + This means that non -deadline tasks will receive at least 0% of the CPU time,
> >   and that -deadline tasks will receive their runtime with a guaranteed
> >   worst-case delay respect to the "deadline" parameter. If "deadline" = "period"
> >   and the cpuset mechanism is used to implement partitioned scheduling (see
> 
> I think this text is very confusing now without mentioning fair servers here.
> Perhaps something like the following might be clearer?
> 
> This means that non -deadline tasks would never run (0% CPU time reservation) if
> the whole CPU bandwidth is taken by -deadline tasks. However, note that fair
> servers are enabled by default and they reserve 5% of the CPU time for
> fair-class tasks (TODO reference to Fair Server section). -deadline tasks will
> receive their runtime with [...].
> 
> And then add a reference to the fair server section in your later patch.
> 

Sounds good. It took it.

> 
> Thanks,
> Matteo Martelli

Sebastian
