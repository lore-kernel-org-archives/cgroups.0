Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607867;
	b=lYfpK7UU212JF0VtNyjkLickzZQfnCpSx+/XQng6da/ycnuV29JLUE+FEA6tiKadATbR
	 6bU6qnAcEJTAGclVMQ+6NaMzktsMvWmdY9Daycfed3ICjI2UmiNF7DCK9gZQf8wK6atWk
	 E0dzyNyvhIGRDrHisPf06FDu02EqMIYIRThrPyTZf7me+W9eKFhdiiutOksmxdVcClSLy
	 sXe+zBDrMKQ26xMepHlPSCsKMsV4Z1q39ndYB1T6owjEL7Gao41dboaIafs9O7w86eKvy
	 /7G9PuRf0XT89Jtbck1kaYHYJ9p0y+3Mztlq3JoRYQMCQbETuUfqrNF/vrdVMdwonuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607867;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:References:
	 Subject:In-Reply-To:From:To:Cc:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=H5Z3BSZIQTa4eLC0zgbcehptcETbVkeOPTWXpDHWWh8=;
	b=ln9iiWfYzEfdViqVs9NLE1uwHOyA57empSNCGB2wa7h6OuUcD5nuFOUImjP0L04zgT1g
	 LRjfTkJXEmt8T5dad4eP3DBh4I/xNdgsa7/KE64DrlY4UXnxKEo7APVxxv/VHq1PXF71v
	 QiAPcu37pMcDNDU+ZMe6jEnWQC4dCog+ynOTfaD3iQvg/VEP51tXwanApH32ulpjJUWbd
	 uRp0xQkSsz3kn8IeNsSBChFFOr3IQPUT/S0GMNkBRAXN/eNvbt5YoELFhumzWJpo7yY/O
	 H5W8V30yE1zqvuoEcb9dehZl9LBwc1QI7TR9uLpPafdpzCpOuHjM5ohcUOklpgPngYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=2vWSygR7;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6299D606A33E;
	Fri, 18 Dec 2026 15:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6299D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=2vWSygR7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:Cc:To:From:In-Reply-To:Subject:References:Message-ID:Date:
	Reply-To; bh=H5Z3BSZIQTa4eLC0zgbcehptcETbVkeOPTWXpDHWWh8=; b=2vWSygR7QAG6wDWn
	5s5I1REIibPrNvkedCAcWtj5ELN7ZUhs+Hebef3yXbXq+mSAi8lmDwR/54WVyNR/Fw+BkCp9yhBqi
	2A6wZdl/ozZYDySgyGbuv84aHHQq0GxhbWOchMXBRgpcXqV1WWynU4Uxw50cp7FNHASEbazdVWF8k
	c6e3CJR6eZwOC1IFqfQJaN+Us6q3t8Fz9vnlxRJPfq6H8F9KRjQJj2UzK49iSkEsJFmnpcrowte/P
	fypHSNoKxBQSVBF66eoiwejojGwPQgFgMYeSQojNgdMAa2PNUXZWkbSHA9I+DLd1CaoHJkb+DMivF
	/hxWTwsL1QSEwXSgBQ==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeZv8-009xqN-4Q; Fri, 18 Dec 2026 15:30:58 +0000
Date: Fri, 18 Dec 2026 16:30:57 +0100
Message-ID: <bab4e33e58f8f1a287a0320656e9c3bb@codethink.co.uk>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de> <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de> <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb> <bca333612357088af0bbb46c53cbd9af@codethink.co.uk> <20261218142754.QYrA3gCJ@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
In-Reply-To: <20261218142754.QYrA3gCJ@linutronix.de>
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Juri Lelli <juri.lelli@redhat.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org, linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal =?iso-8859-1?q?Koutn=FD?= <mkoutny@suse.com>, Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>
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


On Fri, 18 Dec 2026 15:27:54 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> On 2026-12-18 15:20:54 [+0100], Matteo Martelli wrote:
> > 
> > On Fri, 18 Dec 2026 13:34:45 +0100, Juri Lelli <juri.lelli@redhat.com> wrote:
> > > Hello,
> > > 
> > > On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> > > 
> > > ...
> > > 
> > > >  The default values for sched_rt_period_us (1000000 or 1s) and
> > > > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > > > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> > > >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> > > >  real-time tasks will not lock up the machine but leave a little time to recover
> > > >  it.  By setting runtime to -1 you'd get the old behaviour back.
> > > 
> > > Read on its own, this now says SCHED_OTHER gets nothing and nothing
> > > protects it from run-away RT tasks, which isn't the case. The fair
> > > server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> > > get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> > > root and child groups alike. So I believe I agree with Matteo's v7
> > > comment. can't we say something like the following?
> > > 
> > >   The default values for sched_rt_period_us (1000000 or 1s) and
> > >   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
> > >   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
> > >   server, which reserves 5% of each CPU for them by default, see
> > >   Documentation/scheduler/sched-deadline.rst.
> > 
> > +1 on this. It would also make sense with the rest of the sentence: "These
> > defaults were chosen so that a run-away real-time tasks will not lock up the
> > machine but leave a little time to recover it."
> > 
> > Otherwise that should probably be removed.
> > 
> > While at it, it might be better to clarify this too:
> > "By setting runtime to -1 you'd get the old behaviour back."
> > 
> > It's not very clear what's the "old" behaviour at this point, maybe it'd just be
> > better to say that -1 disables the throttling behaviour? If that's the case.
> 
> "old behaviour" means disabling RT throttling for all RT tasks. With the
> addition of the fair-server it takes over the throttling of RT (as in
> SCHED_FIFO/RR) tasks.
> The only exception are RT tasks within a RT-GROUP (that thing I
> mark here BROKEN) which are not touched by the fair-server.

Thanks, however I meant that it's not clear here what happens when you write -1
to sched_rt_runtime_us. I've just read the text above and in regards to
RT_GROUP_SCHED it's like specifying runtime == period, no limit. Also, since it
still disables the deadline admission control I think it's worth mentioning that
here too. So suggesting something more explicit like:

"By setting runtime sched_rt_runtime_us to -1, all real-time groups will have no
limit on their total bandwidth. Note that this will also disable the deadline
admission control of deadline tasks."

Then I've also noticed that the following point mentioned just above the default
behaviour section is also stale and it might be better to remove it:

  * sched_rt_runtime_us/sched_rt_period_us > 0.05 inorder to preserve
    bandwidth for fair dl_server. For accurate value check average of
    runtime/period in /sys/kernel/debug/sched/fair_server/cpuX/


Thanks,
Matteo Martelli
