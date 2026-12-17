Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498106;
	b=jWJdZhYSxj3p7widV97bA5aaQKEPkwPbP5iMHqslb+WxUYeA4uU6tPrNy25KY11Y6I0k
	 qBU0MN9qNvDEP2qSdQm4bNTv/aiB4jXVMaSmpCR8ZlGKC95PHIOkgz5KcYX0g1XovpANN
	 9UIOFNgoCC7PCRzPSeJF4NLwYG6nWf9F/nuonSjRvNsiNXhwYPrDpKvuNHQ8hm44Oex25
	 SBYC0umfFQPeIu86HvhhQiQBg377L06r3nN5uXzFgK8flWXXsvBweGmBERTVBKcb1cjWE
	 WByxaM1yvB2uBKMIctg+IPwV/uHe8O2Jim3yiGsHgYwIWK4uIy+GCfs9/Kvj6iU+D1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498106;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:Cc:References:
	 In-Reply-To:Subject:To:From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=8xTdTHd2jK6r00kQSjKBBp1BA5Yz2rTK7UdMsFKqOYg=;
	b=DyYMr+jW89qNQ5g5AxB5ua/x4kCTEXRVQ1wD13pq4n8DmtmUBchIs50B9bq/Dk9hLkMY
	 7VVHI8e9GTksD216tX//UopXUzdgVDSuagwoqhBormh1sU50wokaY3g34Kfwf9T2wcqkX
	 vj7P6/JPa1CYKK/z8pEqhfmBsO6vwuo8SKrlZJZg26ue70Ixqs9hlNzYJgfop+GNts4pF
	 NQoFckbUnk4QrA+vJybZ31o7zLH13orvyowMa+jSoAWQS3JQ0DiYiCKUINwOAdkLYxKlf
	 J7dEJgLc0OpTEfWe6d+xMIMWN9YQchK1rloQqRKNzyemyZhCWHKvRhHtjIcTjkk94AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=ofEVGIt0;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC2E606A31D;
	Thu, 17 Dec 2026 09:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=ofEVGIt0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:From:To:Subject:In-Reply-To:References:Cc:Message-ID:Date:
	Reply-To; bh=8xTdTHd2jK6r00kQSjKBBp1BA5Yz2rTK7UdMsFKqOYg=; b=ofEVGIt0wmmSYReN
	jzKZREVoIPrCnE/u2cT1A6RQ+vN1c2A8pFJIMfr4+LOMu15EE2dQArppTtn9cQTp9xWfUyU6/7AV1
	2l/bb8q0j0qMyUeOsu/jO9GWC6wlN3WP+pAD19IWwZga7tsVWSOTgVdqi1VAGS86UjaLs+sig5FVe
	c6mOvCHxEUHkNRTrKfHBNzejK6GM8qH/nGiI5Ep3veNfyzIRzxMPVJTWnHoxxtd6LXhtteikdktB9
	4jGoeCwdW6BxoVwZFyNHSZBEyfxwx7lZS0txTgercJC+pzpbbidyuLDjXkzRX9ciOyQM+z/rcJIiq
	RPkTwQTndMyu37rpjA==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xe7M5-006Kap-HO; Thu, 17 Dec 2026 09:00:53 +0000
Date: Thu, 17 Dec 2026 10:00:52 +0100
Message-ID: <08176d3ed30c926c54754af6d5fa5226@codethink.co.uk>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal =?iso-8859-1?q?Koutn=FD?= <mkoutny@suse.com>, Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>
References: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de> <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
In-Reply-To: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
Subject: Re: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org, linux-doc@vger.kernel.org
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

On Mon, 14 Dec 2026 17:29:16 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> [...]
>  4.2 Task interface
> @@ -648,11 +643,11 @@ Deadline Task Scheduling
>  4.3 Default behavior
>  ---------------------
>  
> - The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equal to
> - 950000. With rt_period equal to 1000000, by default, it means that -deadline
> - tasks can use at most 95%, multiplied by the number of CPUs that compose the
> + The default value for SCHED_DEADLINE bandwidth is to have dl_runtime_us equal to
> + 1000000. With rt_period_us equal to 1000000, by default, it means that -deadline
> + tasks can use at most 100%, multiplied by the number of CPUs that compose the
>   root_domain, for each root_domain.
> - This means that non -deadline tasks will receive at least 5% of the CPU time,
> + This means that non -deadline tasks will receive at least 0% of the CPU time,
>   and that -deadline tasks will receive their runtime with a guaranteed
>   worst-case delay respect to the "deadline" parameter. If "deadline" = "period"
>   and the cpuset mechanism is used to implement partitioned scheduling (see

I think this text is very confusing now without mentioning fair servers here.
Perhaps something like the following might be clearer?

This means that non -deadline tasks would never run (0% CPU time reservation) if
the whole CPU bandwidth is taken by -deadline tasks. However, note that fair
servers are enabled by default and they reserve 5% of the CPU time for
fair-class tasks (TODO reference to Fair Server section). -deadline tasks will
receive their runtime with [...].

And then add a reference to the fair server section in your later patch.

> [...]

Thanks,
Matteo Martelli
