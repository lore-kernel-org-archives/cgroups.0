Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620345;
	b=jwa6KPmDgoGhEnMixzFHyCoeZ375yxnTTZjzdHOR028+qDI5ZgL3lsf+bjU4fTS7HDdx
	 mEOOAClbszlvIx6WA5Y+BbjcTEaTVkXJFSCMu/MgWv4JS4Ea1kxBMuN9i/aeBtz30xiiR
	 jOdQYCyyLRm4Q4DCRT2vGF6elbrJE9xcB4lHwPQhXA0+A+sDfausM+Aomj1IHX0UKj87w
	 rYLlTXN+qu4qiyxjqrTZTp5WEdQqtEHqsdSlbIQrf16QQDSxfrke73iD6kr2wMuuaxNRt
	 nirz4ZaoTVXqnQBCkhPampyY2UZmATVYREuHEzQkG995y/V7UMrCuwdzdqGNb6n6wBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620345;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9lIJ1OMA7+UBBfC9KF83q+W+LoFBonFqMKSmscLme3M=;
	b=vl4/U4rumgSKRkYRBW6tBMdUxD6iezj0YvAzFR+QCsjXudGB2t//45qxoG/NRuG7wzX9
	 ikY4G1lZUlutX6P6jJmaMDA/DNG6hH8YMxB1cJMxWIqfctoTQL8vXYXv36d3NxVOTbFfx
	 W44fycR0r6PhRhReeLgzXHgGDI8s/AM9MLwDr0pQxrnu3Vto5YwBNfpGMDByQa2XMhUEq
	 LnCEPYioOaB3/SjtJjz6wX+j+xk9Jx6FEmx0DREZw0lZyidqpS1KHVqap3BBY2ObnrwPE
	 DeJ+31s0cA0PMibMiwp9kquPbliRgcbvTEgeJqJ4XUJCxdS6ezNl6xrJBoY48AXSLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Agtrd/lb";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UcpSstVj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F77606A33F;
	Fri, 18 Dec 2026 18:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F77606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Agtrd/lb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UcpSstVj
Date: Fri, 18 Dec 2026 19:59:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797620342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9lIJ1OMA7+UBBfC9KF83q+W+LoFBonFqMKSmscLme3M=;
	b=Agtrd/lbT+fT+54Jphxf+W5CNnWSXYCBffH81asQ7DVBG+5Him1Hci7FEYwW6Zm6MT8RyV
	fcRlsMl4gjsLcwzL3i/0Mz5tv0KPJJ6bpqC1cocdgDVMYiNvKeRkUvpLiNjjDADDTbNhVG
	x4G/hLMhMwhd937jd961S4P35pykkQ0mss30SZlnY+0cZz6ApH7R2Sxq5XqAlli5zJUzWs
	gsI3UQ6ZfbQIuhyvUfcfRiNzU3bVipYv83Kq8ujNbXnYPCKkv9Ip5ZdnV35OgvBKp7bXzJ
	NZYI2/2EQiw5bEEwEvh1i/mh0ex5mH8LAX7qkDkJxwasSzu9Prsml1X+crTIUA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797620342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9lIJ1OMA7+UBBfC9KF83q+W+LoFBonFqMKSmscLme3M=;
	b=UcpSstVjvN7dChDQeuR5Ie69NTCAeQFtIHbHtE+Cdv6Hn2gmLJKoa4gMy3d1KYsy0/Og0x
	UuK5mGLgZeac8YCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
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
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v9 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <20261218185900.jkknf7Xh@linutronix.de>
References: <20261218-sched_dl-v9-0-df55d88fc581@linutronix.de>
 <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>

On 2026-12-18 19:13:13 [+0100], To linux-kernel@vger.kernel.org wrote:
> --- a/kernel/sched/rt.c
> +++ b/kernel/sched/rt.c
> @@ -2855,6 +2855,15 @@ int sched_rt_can_attach(struct task_group *tg, struct task_struct *tsk)
>  #endif /* !CONFIG_RT_GROUP_SCHED */
>  
>  #ifdef CONFIG_SYSCTL
> +static void sched_rt_proc_warning(void)
> +{
> +	const char *msg =
> +		"sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
> +		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"

If the remaining wording is okay, I would repost it with an extra
semicolon.

Sebastian
