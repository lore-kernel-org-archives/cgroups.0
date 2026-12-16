Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407811;
	b=lmTjkP0XxKmPDaAm2mbAO5DncJhjl0E+OaFbAWCB3It3dg8nAluwnMphIgMzzWGUunMa
	 43+HiO002dUEkQ/5Z8i2WLe2Zl9Q9EC2kTTzqfUtfG14SxGguo+dJeYUM2k1i0ofnPS7j
	 HUF8FzQduD9dR+IardaElsHLv4MEoCXhZ8iTVPSDPd0C2BEdSHZA/FKKVCXPLpUaTxqzc
	 VItOjrf0J91nrfPY24zMuA3pCrCkqzt5dqOhN1FWoLJCwclegHStR8jPlR3RpN1Gvs+ki
	 bwgFNgxJ7sszxQ/PRPNNbuPXQ1P6o6FAnDP4Z201XdKIwOyV+7g1KsJwBFLn27AuAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407811;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kGIwNx+6aedQ8j6nR68gg4tItZZFgqvLEMNpKEv++FQ=;
	b=XWCL/YXnxl4wL2KU/mocaOevl8uOX8XU7fpeGpP5VhlYHN24eHvYaxCwAJWncA++S3Te
	 0EEbhQa8HM7GUmtD3J8RcjYxXg6nL+13X50/sNqPm/nyP4+XjKlDTHuqj/Gir7q/lndUS
	 lxsXVvjY3lv+8cuNPINy0z5jPFrWoo3ALF+Tl4InnVJyEt/nsXMVF2hKduByL3Ol9uG1E
	 7pqGhNXGt9C4ux1k3eVIp8838AkgM3FZ4tVXeasO4aHLjas3TenhUa6e0CpVgSCGuVolc
	 /KQ+jTFqBUuwhUDUuRA1Co3xWiZllY/sK/aYAHMwJATDYhbd8yIrcOr6zxpZcgUEd2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HJLNjl5e;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B82C606A327;
	Wed, 16 Dec 2026 07:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B82C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HJLNjl5e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kGIwNx+6aedQ8j6nR68gg4tItZZFgqvLEMNpKEv++FQ=; b=HJLNjl5e7XwfVf5hjBx4I4a3jp
	P/W2mScBDcKED3+J097CSos2kWiKfKEPtdTxWwvUMboAFTlDJRKHeFgExDB1vd/dwbRLNcnmFeDLi
	+AT/16wi8ZsOk6sYV1Kc7MPajt+seyfjmGlGRfrDnVcrR9iP7CtbRE5EkHu31QiHQTNJi1PzKFLv2
	IRTBM0HnHetGJB2ALtVOdIN6XY8EHVtYWlPREhVnDZyVGmnE33qKMpc9pzx7IbAEArQ96m9Jv2eRs
	1iVvaq8sgJ7RYr4siWL0LYFZr9eJymhJ1LpQmGDKHdCYY9y+3zxeRsVKdwCXrpNKHq39oGCoujc6Z
	DYvTYw+A==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjsK-00000006IK0-0lgl;
	Wed, 16 Dec 2026 07:56:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id ED951300462; Wed, 16 Dec 2026 08:56:33 +0100 (CET)
Date: Wed, 16 Dec 2026 08:56:33 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Juri Lelli <juri.lelli@redhat.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org,
	linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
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
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <20261216075633.GE2160990@noisy.programming.kicks-ass.net>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
 <20261215141556.TA42_0KW@linutronix.de>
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
In-Reply-To: <20261215141556.TA42_0KW@linutronix.de>

On Tue, Dec 15, 2026 at 03:15:56PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> > On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> > 
> > > > 
> > > > I am all for it if the interface suits everyone. Not sure if we want to
> > > > move both interfaces at once or one after the other. But they look
> > > > reasonable enough to pick them for the v8.
> > > 
> > > Not sure either. Would be nice to hear what Peter and others think about
> > > it.
> > 
> > I wanted to sit on the debugfs interface until we get that whole
> > rt-on-deadline-server thing sorted. By then we'll hopefully have a
> > better idea of what our interface requirements actually are.
> 
> What do you mean by that? Don't we have this already as the fair-server
> or do I miss something?

That all lives in /debugfs and is per cpu. This is one global control
and then we get cgroup controls that are looking to be a single file
where you can write granular (read per-cpu) or global things into.
Something we can probably use for the fair/ext servers too.

It would be nice; if we're going to break things (like moving procfs to
sysfs will be) to make sure they're all aligned.

Also, at this point I'm not sure what remains of the global setting
beyond perhaps disabling bandwidth control entirely -- ideally we'd get
rid of that option and limit it to inside a server.

This then completely removes the need for this global knob.

Anyway, once we have all the pieces in place, we should look at what the
full interface actually should look like.

Have all the various server controls take the same format; remove
redundant settings, etc.
