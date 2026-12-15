Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343034;
	b=CtgoCcE2soXXfoK7duCJvwOfycttAqMj+WqdvgE+lyUk4BLNFXJvC9KQHjBUE7nkW+wF
	 /cZ9BUvMXNjK2nSuQPAvtQFGrp/M0EIrQbWaIfwpZvUKP8KZujvEGbD8rRWsxuQe3K/kS
	 2Py+q1/uZBGidp/zWO/rMv1a7+4beTgM3nfiXerP0IUBAVH7/oZ98jB5mj+ulcQzT1TBc
	 88jhQozqftRZ3WSah4FvwVLS6X1oYR/XU2JAHLNc1Al4B5NVpoTySE+IxuS7wTUAzLvnX
	 FZ4sEamjhOur9kMMGoqgdB0EBWFW3lYrvq6pZkoUCMZKBMpXv8SaF91CzQFigbBGBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343034;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=e5SQTkvOLPL7BsG8ORxYTrQGD1brJQUii1OPsOHAsQo=;
	b=Ludif/OoDhKRdKa0ShphvU9YLY9EKCTMWJPWbiRItGrMR9Z5cox1RQ/LNo3UVCJwt+IF
	 A1taB0KY3mTdBRrKNVgtS/INUSypByCcI2iFPnjceMcHA/EeLDp1JPcwMgoE6s+JR4A65
	 nGHo2WhrGf0IQIsRBbuBmNrPT8/p6VI4SQM/lHzCAOrinnogIQp8DGVvB73JIxxHBUIHa
	 pC5m1gFXHNoFjq7QW6XHFgyU3vTj9W+Rr7AxBGG4Tg0AMwMT1GVgJBbZ8cdZbvRgvyciz
	 M3VG48eOA6+m9TEW4z0fQy46DhPykSjQ/BmGMs8UI6ZKL9QFBS5spebavrVEQpkh5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r4npmw96;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GLZkPzRf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBE8606A697;
	Tue, 15 Dec 2026 13:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBE8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r4npmw96;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GLZkPzRf
Date: Tue, 15 Dec 2026 14:57:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797343032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e5SQTkvOLPL7BsG8ORxYTrQGD1brJQUii1OPsOHAsQo=;
	b=r4npmw96ihPtbnCVsXG3NNrCT2e/GNpbM/MRUvqKO0yQxmtDOtUpZCm36SbI3yYWaVBlQ5
	666EHscOCtdYBUpLH8V13uocd01BNOiWwOQOVQBmXnsnElYtypXLTvip2tR1y6IO0Rf8yq
	7ljPxGv1RoahlMKPTXwucfAGjBHrumAmFb7ojHW8dkgZevu1HTdu+UtbI7IsvOQxYBxdb+
	vG141SXDUxeiHQ97cOymVnBLfUt2uXDQcm+41gPxLolDwkZKdQNZveL/WxXfHx7ih3uU/t
	HXkLvFl2WZqZ919x1x11PBeG8OMVIDITV8/RVm/SvhGrrW428CnzBzHkln18FQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797343032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e5SQTkvOLPL7BsG8ORxYTrQGD1brJQUii1OPsOHAsQo=;
	b=GLZkPzRfMm0iullOEbn3im4AOGC4QcpNG1vsYjgQC4eoDesbD0PC0wq4ra/m1mC4YsoYM1
	AojNMzi5hA8FjFBA==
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
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <20261215135710.no0iC4m5@linutronix.de>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>

On 2026-12-14 18:10:10 [+0100], Juri Lelli wrote:
> Hello,
Hi,

> On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:
>=20
> >    - Sashiko complains that the sysfs interface does not verify RT_GROUP
> >      budget (which is marked broken). Do want that? It also complains
> >      about the rollback in the RT_GROUP case which I am not to worried
> >      about because we want to remove it=E2=80=A6
>=20
> Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
> for it. If anything, I'd rather drop sched_rt_global_validate() and the
> rollback from the procfs handlers too, so procfs and sysfs behave the
> same and there is less code to remove later.

I rewrote that part actually in v7 and decided that it doesn't matter,
if we go for compatibility with proc let's do it correctly. Then I broke
a few things while at it and have now a v8 ready which should hopefully
solve all that and it got a bit simpler.

> ...
>=20
> I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
> since with a BPF scheduler in switch-all mode the ext server is the one
> doing the job. Not to put more work on your plate (and we can leave this
> as a follow-up series), I've put together a few patches on top of this
> series doing that (plus the sched_ext selftest update), feel free to
> take them if they look useful:
>=20
>   https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs
>=20
> Also, Andrea (Cc-ed), what do you think?

I am all for it if the interface suits everyone. Not sure if we want to
move both interfaces at once or one after the other. But they look
reasonable enough to pick them for the v8.

> Thanks,
> Juri

Sebastian
