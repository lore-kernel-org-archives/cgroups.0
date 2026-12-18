Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604080;
	b=pYCuMNbzPU0ey650jvNdWtaRaUqaqlcNe+3TMHiYgqSyMeGW6OLrWFEviy2s+HcKF8sO
	 xvXk4cnjhM/DRIDnegXvg3y6F/M/m/8P/HgJ9+vP29qegvLlB6xdKapFBFymQT51CoSNN
	 8I47gD8bJPQiCwl5UhQcfmJhYiZy+ofgPvK8c1rIJlhuZRtgoKYA1BvUbFWXboth+DWxE
	 rQFvIQcOyYPRBgOMBR+Re/jD2TdA5KUG8v/oYFQnOobZ1wV9nBLFVHKrOca4ITSUAI9j0
	 RGHHsFPzYoNTgy6NvhH2JLAkBkuLHvVN53uSPUXtMriggDCJqIm6vRQrW0yDtJn8uuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604080;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=P0z0e/n3z66+ZkI8TrGZaNy9OvC3WuRaHGQq4xtWmio=;
	b=W/qlKZIMrXZAx6wvaxz6CKReqe6cGgciHcVcXIHmvY4Di1LNdTE5HaKNBt2/FcAbB3Il
	 SYMJdygGRI9DVKFnd5ZZivDcSz0pxHs3lRRvmw0/5FUaPVhNkk1Vq+gPj+Cc5ar2sFsLe
	 jIoUNqOveall08ltLFwKMp/jB7/qHSZAY07UWT73vdstTRioxfFm7lQbikIXqWE+dUBam
	 gMAfuWyqKudSQ/2YyITKJvO1c1N+xOnENFamjse2V/cqt0vNS58xiaYr8yqDB4w7dR/06
	 pSja0pilbGw88lxPXDVhu1rjjcpDaqC5s4Y10487VtHa84An8fH+MPZb/30Q5EuSvzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=P9cshybT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UMREqhtM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80DF606A32D;
	Fri, 18 Dec 2026 14:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=P9cshybT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UMREqhtM
Date: Fri, 18 Dec 2026 15:27:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797604077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P0z0e/n3z66+ZkI8TrGZaNy9OvC3WuRaHGQq4xtWmio=;
	b=P9cshybT47PKOoHEwm3YjHY5CX8EVNBqSgu+iuGsmKQE6gRbZzBwduO5cYy6bpprqTGQYE
	CBLgcwcXBLsiajr96d9OT10KqXoQ62/+BGW3nsFy8NrKzj8ABI1VqC9KSCly7Hniui3g+c
	IPnbVUncc9/Bym9YWQA77Y8pTifLKQUsCXC4j5Digl7jIqCT3TARrtd+cf15k8I99i6JXa
	t+ediOB6sPOw8nRsIAWchBpBLjIvj1Jv1cJCrn9m0joaN3nQM50lYnRR/lpiQwhjti35H+
	0wUJbs3z/o5dlZToBA+3j92N5bANS4MLq1WIVaCzWIkNHjntRC8jYCizTAhEbg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797604077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P0z0e/n3z66+ZkI8TrGZaNy9OvC3WuRaHGQq4xtWmio=;
	b=UMREqhtMorHP/8pYgMoH/n4jduV0I5ytGwTACAmg0rOS0efwLzUJ1cNMwvL0cK7G5Kbyol
	e6QNNRJoSLZ3LXCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Matteo Martelli <matteo.martelli@codethink.co.uk>
Cc: Juri Lelli <juri.lelli@redhat.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org,
	linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <20261218142754.QYrA3gCJ@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
 <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
 <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>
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
In-Reply-To: <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>

On 2026-12-18 15:20:54 [+0100], Matteo Martelli wrote:
> 
> On Fri, 18 Dec 2026 13:34:45 +0100, Juri Lelli <juri.lelli@redhat.com> wrote:
> > Hello,
> > 
> > On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> > 
> > ...
> > 
> > >  The default values for sched_rt_period_us (1000000 or 1s) and
> > > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> > >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> > >  real-time tasks will not lock up the machine but leave a little time to recover
> > >  it.  By setting runtime to -1 you'd get the old behaviour back.
> > 
> > Read on its own, this now says SCHED_OTHER gets nothing and nothing
> > protects it from run-away RT tasks, which isn't the case. The fair
> > server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> > get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> > root and child groups alike. So I believe I agree with Matteo's v7
> > comment. can't we say something like the following?
> > 
> >   The default values for sched_rt_period_us (1000000 or 1s) and
> >   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
> >   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
> >   server, which reserves 5% of each CPU for them by default, see
> >   Documentation/scheduler/sched-deadline.rst.
> 
> +1 on this. It would also make sense with the rest of the sentence: "These
> defaults were chosen so that a run-away real-time tasks will not lock up the
> machine but leave a little time to recover it."
> 
> Otherwise that should probably be removed.
> 
> While at it, it might be better to clarify this too:
> "By setting runtime to -1 you'd get the old behaviour back."
> 
> It's not very clear what's the "old" behaviour at this point, maybe it'd just be
> better to say that -1 disables the throttling behaviour? If that's the case.

"old behaviour" means disabling RT throttling for all RT tasks. With the
addition of the fair-server it takes over the throttling of RT (as in
SCHED_FIFO/RR) tasks.
The only exception are RT tasks within a RT-GROUP (that thing I
mark here BROKEN) which are not touched by the fair-server.

> Thanks,
> Matteo Martelli

Sebastian
