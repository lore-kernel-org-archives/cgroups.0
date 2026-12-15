Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344161;
	b=tRm0gitz+FOy5+zAUcxmrClXXI8iTCTyDCjeGkzfD8oB/Vq7G5iaCPiH/jY6PJiAKE5N
	 0UAtEPNYCr/vqpDCiPdsamCBTJmky/qi4k35o50Wz+sDV+dSfl7kYaCx6bBf7Q9SmEkTN
	 7Y9MqDednnmYeFd4R7p1OqaTa0y0NHH6yxceH3cc5MnE6UCFdUtV6eRjP94vM5FTyLJjl
	 2pYZ/lc08YPvbfCWNKgqWbElyCLFeQzHFj/BTcOWmy1kPpAU4/G/M9Qhno3mQTx1JXAWW
	 6QrxY4AAZ1MO2KYlZnEuHM8LYthwBLdLBYi/DCHIU3UNXxyuMBwf3B7wuWo9NNJDXcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344161;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ql+3vSa6aEqdti+6bo2hgO8QIKYkod3aBhrJD67+bTU=;
	b=1pUZBpc1jsMXhifspso/bW1a8ubBXJotwJ+oYEPoPQWzD5qM4E0aiu5eJUPRwlzdtKr1
	 wiCAiIYrmhr/Cirjall9DU0gQ3jl5LA1B2FNSAEFfD3iaCgOSacT5z3hmdGKb+NajB38V
	 y0X41PFk94qOdB22IxF8thl7zR9YESv4EGNCd9+zfTzFY4Na1PRvZZAr+/+KhD/zhe+UU
	 HxfX2l4/zdoZJlC3+TeIUBObV5KdIIP8/fyfZkIUDZwLZBwHROAmcDp1IPEfPXE429BtL
	 aPNRs9NXtQYQuY3CZt/71q0wmqS6CcnawHOSfdGsiYx2V/SbIDxB4kEf0/4C4NWca0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dBmrtTwl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b5j3yIu3;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B830606A31D;
	Tue, 15 Dec 2026 14:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B830606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dBmrtTwl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b5j3yIu3
Date: Tue, 15 Dec 2026 15:15:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797344158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ql+3vSa6aEqdti+6bo2hgO8QIKYkod3aBhrJD67+bTU=;
	b=dBmrtTwlkelEe3rkPRzgm5nCLzmMcZAAzHSQDXlMDvtnoXQ8CAHd5GUiM/5pfkqAPuChWQ
	Xadj+4kbex0keT+42dzQXyyTskSjgQ6vCAcXc3nQSLX8cPf4SO4Vai+Gw/wbo/E4sPehxa
	kXPdVA10Q1upX1V8Xg3QDUnVLoXXBXxnCXsydsTjiAuwp+Y8wCOFCIq8Vjo64muOnbqgDw
	S8zM86U9VqYdIGspIrfGYdF/2coQJIBviEXLrXRDTXT6qn0YUh7JSJuHxs5CY3tLsNc8Ph
	YfUIKrQYVgFk9ftBpUhObbiK+yOJ33rVx5Qqn6YA5BYqKDo3UaSEUpjz+vZacw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797344158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ql+3vSa6aEqdti+6bo2hgO8QIKYkod3aBhrJD67+bTU=;
	b=b5j3yIu340CPW32byLaFuHj/E4ClIGTrtWBJqMgYf1975aGfmLc4tEmZyVPghCfvTfkmu+
	jpHjjgZo6W+sLwDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Peter Zijlstra <peterz@infradead.org>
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
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <20261215141556.TA42_0KW@linutronix.de>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261215140421.GD2160990@noisy.programming.kicks-ass.net>

On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> 
> > > 
> > > I am all for it if the interface suits everyone. Not sure if we want to
> > > move both interfaces at once or one after the other. But they look
> > > reasonable enough to pick them for the v8.
> > 
> > Not sure either. Would be nice to hear what Peter and others think about
> > it.
> 
> I wanted to sit on the debugfs interface until we get that whole
> rt-on-deadline-server thing sorted. By then we'll hopefully have a
> better idea of what our interface requirements actually are.

What do you mean by that? Don't we have this already as the fair-server
or do I miss something?

> Moving the existing things into sysfs now, makes it impossible to change
> this.
Mostly yes. Unless we argue for grave error or security problem :)

Sebastian
