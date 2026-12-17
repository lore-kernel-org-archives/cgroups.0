Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500056;
	b=suA53jLGN19vzeO6ZHvHuIIcfS3luFZ0mjqqd4OKPEmgAS8uTV/y54CH7GEBv3dpIxGr
	 ks+Y2TcFAK8TjTCMEGe164NrpJSmo+HLbg+e7mp9MHfiRr72vK7chUpiUSC3wYKyX1J2d
	 LWYbhFm26/xvje53My+0ttLldwkgpnJ47df5tR74BDei4W+i/OBw91kAacXTyHCsh8cji
	 zTp/VuA6Vm+aIYVrF8xJT6F1rnivwQQGuJtkjtc++/lbaUxT28jZkLJJWDD+hQv2XV2Mh
	 HGIGzbu/yM8mKiWMzQE2uC1jg5qsrOaHunnGBPCgjBi2TdpDLAD/9dOVdn/ILXG9Ifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500056;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:Cc:References:
	 To:Subject:In-Reply-To:From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=tMa7CwseVdBsLB6nMLQMR2f3pGvcBvGRykhGqo/HCQg=;
	b=2ElAulnIBli5VgNjdRoAPlH8A0XdWskHEuTY3+QGV4rO3REEcuTxE914oCjJ3waQqL2H
	 LxOYSltwdXDPaQWjPdE3d5hJfwe1IfcBvcQ166b5U0uEjhPl1lDoSKvnXEafA2g3GiSSi
	 gMxTXNcMjV2Q7z3rkIsHDoNbNZAcUcsDJe5ErQw0nWmL/W27ZyuZooVKZP2EvGqPyuios
	 ct62V5Nlrvi+wnml+CMECL6v1zPO7qakUw8tlMtzmuWr0t/6gJjNoO5NJEzuU8E3MPFxD
	 e8lFL0TuSDjpWRwY8T9lrbQBR8olx1JnHrorDgeb6ZKNLcdXLsz4GnpXH7DOCOEVH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=OZjSKKzO;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7665606A33D;
	Thu, 17 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7665606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=OZjSKKzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:From:In-Reply-To:Subject:To:References:Cc:Message-ID:Date:
	Reply-To; bh=tMa7CwseVdBsLB6nMLQMR2f3pGvcBvGRykhGqo/HCQg=; b=OZjSKKzOII8MD+O6
	Uav8AeLaP43kedQaVV8eeNRjFYpIIxCOpTe7cp7XIFDGPbrLN8N6Jf08xxejMP8OwwUU6tlnLf1dG
	5TyfSQP6xWsE9YJpPZoo5vuA8iscf5piRZHXsZq4/Jd5Ww4025GscWLf1n4AcgM1fBnuhxQvr08/L
	lPWMW2MZebbUK6SMNnv+Sfex3ySl1WZLqdrQUunNF1apiVA4WfDPaiI3utryJGxwDfdz6Fx9nrtce
	ISGKGOiLvZLJLx1o/YFFfGH+AQrWkLAGCnizGRR/eDBzT/AM4eiBDhl63Ul63u8cIZ9YkvE3RV3y/
	aUuN3sZBYMOV5zcgJg==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xe7rt-006Ouv-Pk; Thu, 17 Dec 2026 09:33:45 +0000
Date: Thu, 17 Dec 2026 10:33:45 +0100
Message-ID: <d6b810bf1d16aef0600a5ea27180cfc8@codethink.co.uk>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal =?iso-8859-1?q?Koutn=FD?= <mkoutny@suse.com>, Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>
References: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de> <20261214-sched_dl-v7-1-7f8335bb9521@linutronix.de>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v7 1/7] sched: Mark RT_GROUP_SCHED broken
In-Reply-To: <20261214-sched_dl-v7-1-7f8335bb9521@linutronix.de>
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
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


Hi Sebastian,

On Mon, 14 Dec 2026 17:29:15 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> [...]
>  ---------------------
>  
>  The default values for sched_rt_period_us (1000000 or 1s) and
> -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
>  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
>  real-time tasks will not lock up the machine but leave a little time to recover
>  it.  By setting runtime to -1 you'd get the old behaviour back.

I think this text is very confusing now without mentioning fair servers here. So
perhaps something like the following might be more clear?

The default values for sched_rt_period_us (1000000 or 1s) and
sched_rt_runtime_us (1000000 or 1s). This means that SCHED_OTHER (non-RT tasks)
would never run (0% CPU time reservation) if the whole CPU bandwidth is taken by
real-time tasks. However, note that fair servers are enabled by default to
implement RT-throttling, and they reserve 5% of the CPU time for fair-class
tasks (TODO reference to Fair Server section in sched-deadline.rst). These
defaults were chosen so that a run-away real-time tasks will not lock up the
machine but leave a little time to recover it. [...]

And then add a reference to the fair server section in your later patch.

> [...]

Thanks,
Matteo Martelli
