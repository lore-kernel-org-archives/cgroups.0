Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263324;
	b=wSH7qT4Ajob0SrVLEcEaTZtezHvGxnBdDxZvcx96tqa5Zc8ndgJD6HTn1umGIVy/YSU9
	 w38BZTB9QQaUv/cknGaYULE5QQ4tAV+kdESwSmNLjeVSX2XJgyPGM6RBakZ7YBN1Qdv3t
	 q8g5rYIdI1LgdZP1U8mNWI0c4DTrJEfsOGERyo8nK489iG+w/eXZLX3C+dHzPvVAlVN7A
	 Q0NzXhYUyukxyjaEkJ9f3obCx6OEhXus9EJKMy4jztbeLpiEs7gFmXeR3gKLxZpzczhwi
	 iln0DgoACQkod51IMWBSXoVJD+4Zf4/VWGy1uvtHF0mx9HXvaBMSFTJorvorlK5m7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263324;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LAHUAyKADv/g0ZUifhZ0UjRduthMq1FFj6968PvgsRI=;
	b=S5+0utnQ9lgIKbm56uRaGaxhGaHcBqfXYx7WAqjC57ZHvbuTxPFv9/5lQrLxuD1LDEDv
	 VA15bNDzr11ahw+D+Y7rHy/oMO+zl9+sv5kpQXnhVaaBiQ9a7WtRxyAbqH4q363SxnqCw
	 a1yYBzSR5HsG/AnkEtU/YT3DbKqhAOOW2oThtgawN01Wtvepv4Q2/58jn68KWCI9Afo3X
	 69dj/WnFreYfmkPnauvHsAF6165NIkzZSqK4lAs4yWmWVkAdLQn4wH6Y0N0ItfS0M45TE
	 cvAr6UaXckM//7GTVSmJsQluaFxXE+XiDjeGd/PJmeEkLJButa3kuV9q1D+Wrqv4b4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h8P3FvqD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HWPPFsJH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F78F606A327;
	Mon, 14 Dec 2026 15:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F78F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h8P3FvqD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HWPPFsJH
Date: Mon, 14 Dec 2026 16:48:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797263321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LAHUAyKADv/g0ZUifhZ0UjRduthMq1FFj6968PvgsRI=;
	b=h8P3FvqD7Rb7cf1sH1H4aXtfph4Py/u7VE2oOTtBEw8Mb5xMtZJTOCgOcnHJzYqAXarGyr
	s0LPF+gu4D4tbkLFGVDJUjuEG0biehZSqxVhxREYMrhsXIvTQAuFhWE5JS4CJL6L3I/uiv
	R+53RfgEmOHJjI4pBn7rcJWXFMFmiI3pToC7UZdHqAxPr9556WSmmSV4auXLnKDY9r+a2j
	mz3sbRHe+pS1kKXQtZfuELP1Cv6J+ZUR72yzIlfAiWZBtiyiRegd8zIqFo1wlBY68mQehw
	z888wuMHKbRmc3+W6LkPQjsQj7FDX9TRUHmdk4tCkZJGDHNW8C/8uh0f4Wuc2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797263321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LAHUAyKADv/g0ZUifhZ0UjRduthMq1FFj6968PvgsRI=;
	b=HWPPFsJHXFmJIwq/Uoc4Frnzaiv5ZBtOS90tHAZ1g+mVvTsLmn844imToPXsVo5dSxxvoH
	02jBWigIwbDEsgAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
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
Subject: Re: [PATCH v6 6/7] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <20261214154839.mnoT7jgQ@linutronix.de>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
 <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>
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
In-Reply-To: <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>

On 2026-12-14 16:24:43 [+0100], Juri Lelli wrote:
> Hello,
Hi,

> On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:
> 
> ...
> 
> >   A main difference between deadline bandwidth management and RT-throttling
> > - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> > + is that -deadline tasks have bandwidth on their own (while real-time group
> > + scheduling has throttling and real-time task have throttling via the
> > + fair_server see below),
> 
> This is a bit hard to parse. Maybe "(while -rt tasks don't: they are
> throttled by RT group scheduling, if enabled, or by the fair server, see
> below)"?

updated.

> ...
> 
> > + By default, the runtime is 50 ms and the period is 1000 ms. This reserves
> > + 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
> > + tasks can use up to the remaining 95%. The reserved runtime is shared by
> > + fair-class tasks on that CPU; it is not a 50 ms guarantee for each
> > + individual task.
> 
> It might be worth adding that the fair server is deferred, so it only
> kicks in when needed, which is the nice difference from the old RT
> throttling. Something like:
> 
>  The fair server runs in deferred mode: time that fair-class tasks get
>  on their own (and idle time) is counted against its runtime, and the
>  server only runs when fair-class tasks have been starved long enough
>  that the remaining runtime barely fits before the end of the period.
>  Until then, and whenever no fair-class task is runnable, real-time
>  tasks run unthrottled; they can use the whole CPU if nothing else
>  needs it.

Sure, added.

> Thanks,
> Juri

Sebastian
