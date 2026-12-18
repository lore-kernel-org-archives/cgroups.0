Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604115;
	b=khHGBj8fnslmH0cnz73mBgM3FLgwzpOovbXu2KODWS72gkXxS0/TpJ7K2v1bZLTgJqsH
	 KYen3W+QdsY1CycNftHoPaf9W9PF+hYudnHxwzdtlyoaMzRm9+olJ/7Tw71BlJj4yrJaU
	 QagfQFYyFfLWpku2WZYFOP7Z2aMbM4vO+BSF+pg66MClYFgZX7ESo5iG30vwl9Rhaxwxk
	 469NMJjZxU68E9m/sX1aeenB0FvviS8w8ixHgNUxC4rAxL+iVBhBoLtZtF1BLXvHkWLgD
	 uMH3gzASHRE6PT7DSQtx/ib3XaA//AB187gHB8i+S1Cngk4aNXkECNVwJRoQ4b41jVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=yb57jbF2IvVVfi4fst8eT4pT+FC4rHZA12acxrHeOK03NbRoeLcpdR3fsX3/DFWVxTWq
	 ybduYS3eVY+oR/yHG85L3p2AbsqR1+R3olH2iGFiBc2589qQjgXseE+LqlHiRhlWlVpMG
	 jXeTsemh1dum48JbJjphSQe5ZYL9+zBROG3FWWnS6IbYZK8w8xakLQwVpYwCccXziYula
	 YJROVIqCURPohvc2Ezuyq6s9CyZZnzupLZFtqhbdDTiLoGmCXlN0asPJFdTGbUXaZe/y7
	 nLKvSMDIztVL+wPIlz/eQJjUXY73AuQmR5K0qPkYMXTHYu1Y8NAByYDGgPyIEGUZmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jr9UXHTU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="J1G91H5/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46E2606A32F
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 14:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jr9UXHTU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J1G91H5/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797604113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=Jr9UXHTUTWoK9qc0xK3KwKKAas1EaNGtjVELIDYIzXe5XkMcCjcWyUFiM7cfBb1tm/L1Ff
	Bh5Fr7zcGpnv9RS8dT9Zogmf8kyDagfvOGlCKHME2nrXHFJVNCxfoBO9Xd/MnZXsxXYQuV
	JUn+NMiLXNLzZ8ECmtuH0eqPjF93xkU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-9lpo_lbpOjeeET51LFeEcQ-1; Fri, 18 Dec 2026 14:28:31 +0000
X-MC-Unique: 9lpo_lbpOjeeET51LFeEcQ-1
X-Mimecast-MFC-AGG-ID: 9lpo_lbpOjeeET51LFeEcQ_1797604111
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so16016135e9.2
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 06:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797604110; x=1798208910; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=J1G91H5/xn5US6V4FUwjx9Ad0FO+UHixWJ+a5sF/rYRsohc5NCQhgDZu4VoI7DYgGe
         kGpXr1IP5fVt9p9fF5S/GZKbeT6n6eZ0nxxnkUJtXu7n3KshbB3sWE4DIaDocaz2hjeL
         u0ztlo4fkBluaC2/iutJVLd44+Dkl35HQq/oJR5U0a2JwCpCYWYPIcRUdliFBWHgCCtR
         nb4kqLsUUeQSEhKY2T7Yr3IBAO5YzI1Z7rLlPxmQc6RU9Iwa7jw7mbN+A8WeCYBKkXti
         Px4Zaajj4DJdn+vqe72ikJu4ciE1udPxvTY1NKa12uYkTSLXp0iY3JkWINHJ9F9Js5IM
         gZjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604110; x=1798208910;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=x0go1GD2tIk7K4z7/gIW1XExrKvgb+4kydnWiI4cvNJzHv6eWstytFmXsKA4cKjJKU
         iUFzybYy9IodclWqPYxpTc4VQK2b1s66Xo6Oga3R6s8zvks3gfNmpw3x96u+sQM7Fn03
         t9L8GfBjQdIeoQYbz6rCoTdEE0rLdNp3Mkpnsu92eVvswcE/74uvowL69ESDH/BiHMcr
         04Jo/yg6hs+xnamZX2nqJnhYRnJ7Kb3zXj8upWlEs3wKlmCtZhWVdDntLJps/itN349P
         jti/DtP4IwcQYYmJlufF4sFmvcCZl52V9ir3UywgS3qJkIrGwJs1gb3RWTI/BHMbtGlw
         t2rA==
X-Forwarded-Encrypted: i=1; AL+hErEix5Z3nOk65o/EMWtraSPS7XdXQ9xCor0avgjBbPheQnawkYr9UKwOgZ7TQt09+PSjD8Ny2vb4@vger.kernel.org
X-Gm-Message-State: AB4q+uGYCd0Z+hFU34pwLJgNgf/Qq1VIH0oqHm3NOxuEdrTHzCLMAVk5
	7auIDJOvQvHQ3KRbG3BbTtNzHbYFIp9MuSiOWg87v1jckIGOf/yXxB3rVyj+JYvd+WuVyRWTERR
	WJY0um9/psy/uAijbonRqG4HMjdGwfM+VF8HPjWuzFxlCu6JQlXMBjsT7zf4=
X-Gm-Gg: AZFdTZcSepYf2klEFeqdmN1MR3mkFKIeBSu6AlgJI7fRLaAlyYKf18lyPU+oeE6V8GS
	wnbx+07pzG2Us45mi5ADNLk5q0KsKNMr4RTMlug0N+e7yP5HCgpmCMO7ZLYQJ6vuZhNqynfCxkP
	+6Ass/SSSVGebzeDUjJFu52OCj8vDof+CS67GmAanYdtkYgTGTPPZMAZBvHRBHH02dj6e8eyfL5
	LTqTx8+ARh0aE4va4kJo/1d9m1ZnkDX059HmGs3DmGdS6J3ckW0c3pVaos+bDG9t2/g402MewSu
	VgmNgl7MQBooXMuPOKg/DcaWqcYlvELxteerQTQRC8zWrG1rbkcdJKSU1aFNrRHGZOnRh8m0o4u
	pNyARObfU+f9WLgnCw55+7IpdSY6iuq8csOvw+IPtwWe5icdNdYgAf4AqXK2vf6AcjV2AgD1iOH
	ZxMQ8e4l0bisB7PQ==
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83615955e9.28.1797604110503;
        Fri, 18 Dec 2026 06:28:30 -0800 (PST)
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83615355e9.28.1797604109893;
        Fri, 18 Dec 2026 06:28:29 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm19249253f8f.43.2026.12.18.06.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:28:28 -0800 (PST)
Date: Fri, 18 Dec 2026 15:28:26 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Matteo Martelli <matteo.martelli@codethink.co.uk>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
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
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <ayVDCmjSHEyViP3M@jlelli-thinkpadt14gen4.remote.csb>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>

On 18/12/26 15:20, Matteo Martelli wrote:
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

I'd remove it. It explained the old 950000 default; now the time to
recover comes from the fair server, not from these defaults.

> While at it, it might be better to clarify this too:
> "By setting runtime to -1 you'd get the old behaviour back."
> 
> It's not very clear what's the "old" behaviour at this point, maybe it'd just be
> better to say that -1 disables the throttling behaviour? If that's the case.

It is, plus SCHED_DEADLINE admission control, which shares the knob.
Something like:

  Setting sched_rt_runtime_us to -1 disables RT group throttling and
  SCHED_DEADLINE admission control. The fair server is not affected.

Thanks,
Juri
