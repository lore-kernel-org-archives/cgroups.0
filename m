Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603670;
	b=m5SxwYjoxPtHHKSBOY9kSD7RMHonf2oXw8ykJrsghXFve4iBjOKbaZFzcBm+GVurTQML
	 rafHKuw6FYkIUbPVVF9A7yoGjkER5NYSVVPUpFbFeMehQUzPF6PuqD/kdGDL+zS+lapot
	 Mvel/uB6Y6ILvHvUW/qGuNO4bRqwoWeSyCJPgdiXGlxWCfOALmHI9xZG5BFykVi8kmgeE
	 z1vn1P2zFG15k7/66SdMj/j22K6PrVTJUUuACJGhTRz0ZRLPkM9R9/C002JceLWU0CaoE
	 n5OlWCj1CMJnuNVcLssSQ70gC6zcKJK9foYWEQTRo0CMfMoxHwVrtF01rZODo4Rpp5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603670;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:From:To:
	 References:Cc:Subject:In-Reply-To:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=HwdJYYKFOx7aQ4rCP4MSZ8mo92pfmBQaeLL5cRDtPIk=;
	b=sxhOLo1G+04x8wjwugFpWd4oZ//unCJnclWDoubcgf5lUcjSTtms0PiIGajfCQ1UnF3T
	 CIA+tg1jDEUNCazVl3RC2xROilxIsLTKwpJ37bv4xMcgBXSpCZSv+K/a3pvng4WUfeNrk
	 jYFa1VLaarfEjjP4cUOyZ1cnTB3WpXHf9h6idFyon2R4VxaMbY2an22TVPB/hq6I6B3yQ
	 P2wWWfciJWNG4vhS9UzofCmpGReEmMochHdf/Mp4p0yLbB4hAJ42ZjEqUzihQXhDRGw95
	 K27RNHbbj1RfC03pomlxwxqDObudIjYq339yG+A61WYKbx6Fk+9nYFqG8j2GoU6vFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=LKmI1atM;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20C9606A32E;
	Fri, 18 Dec 2026 14:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=LKmI1atM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:In-Reply-To:Subject:Cc:References:To:From:Message-ID:Date:
	Reply-To; bh=HwdJYYKFOx7aQ4rCP4MSZ8mo92pfmBQaeLL5cRDtPIk=; b=LKmI1atMGfdCElwP
	fw3uzVYQnZDgiURZsCrpwmeLhTZk/c4FIFjjBBaYM+Eu1Hk6eDAn4YoWoyFA60joLXdRZTGelJ5jj
	Wp5MxyPyGyHQQby4nDGCm+ZfLC1grBsqhnqma5iZ18KbgdXAjXofX2iDjBSntQpr/dJ1vchOL3anX
	Bs7ll0qTq5WVQRSd3leN+rXqBRnfy9wOxZIkqItFGcb0Mi0jI5gS20U02O+QJAi+MlTkEbt66PFVn
	nPF7yESuxtdPp5HGufUcrguT3JMAu0gbINvks98bO6o9RY2R2THRRSFPp64nUHSTPBGVXrm2S58J0
	J+ubdjzd4lqXV3gVFw==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeYpL-009mvo-Ai; Fri, 18 Dec 2026 14:20:55 +0000
Date: Fri, 18 Dec 2026 15:20:54 +0100
Message-ID: <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
To: Juri Lelli <juri.lelli@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de> <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de> <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org, linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal =?iso-8859-1?q?Koutn=FD?= <mkoutny@suse.com>, Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
In-Reply-To: <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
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
Content-Transfer-Encoding: 8bit
Sender: matteo.martelli@codethink.co.uk


On Fri, 18 Dec 2026 13:34:45 +0100, Juri Lelli <juri.lelli@redhat.com> wrote:
> Hello,
> 
> On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> 
> ...
> 
> >  The default values for sched_rt_period_us (1000000 or 1s) and
> > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> >  real-time tasks will not lock up the machine but leave a little time to recover
> >  it.  By setting runtime to -1 you'd get the old behaviour back.
> 
> Read on its own, this now says SCHED_OTHER gets nothing and nothing
> protects it from run-away RT tasks, which isn't the case. The fair
> server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> root and child groups alike. So I believe I agree with Matteo's v7
> comment. can't we say something like the following?
> 
>   The default values for sched_rt_period_us (1000000 or 1s) and
>   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
>   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
>   server, which reserves 5% of each CPU for them by default, see
>   Documentation/scheduler/sched-deadline.rst.

+1 on this. It would also make sense with the rest of the sentence: "These
defaults were chosen so that a run-away real-time tasks will not lock up the
machine but leave a little time to recover it."

Otherwise that should probably be removed.

While at it, it might be better to clarify this too:
"By setting runtime to -1 you'd get the old behaviour back."

It's not very clear what's the "old" behaviour at this point, maybe it'd just be
better to say that -1 disables the throttling behaviour? If that's the case.

Thanks,
Matteo Martelli
