Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608846;
	b=HRqQ2QaqKXf2cTFXe21AhlTpkkSv7UCfgXvhhtDGUqlo9cegGFLCMRm1z0Kea9LH2FJU
	 AMY0vdYKd8E4o1LnEWJdRzjteZIIW725nWcGcM2G5LYcbuJmsG18sP6uVKJGm/5QHnA5w
	 q5lkCNsXoqsFJJAYan5vLKuK5xrC5jb08KtuS2BYlIV/zByIKNCYc6bXIPAZoOyBlPbzz
	 lQfSFaHI/OShuyGtuZhsZQSZxbWMl77W9O4Txexc98uoN5w0NEVqk7egDECVMki0JEZ4R
	 MfANOBCRckov2wwrLLQLNvNKRcH5OrloBOolxqOC9TnTYdPA+b06u4NVmy1i/CZNcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608846;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=lZTfT9sBVEojvLYw8kMQ6KL2X8m/i/S52vjma2Re2JE=;
	b=LdloaSVhM53q0x/fUr98nLli4uwlWuEt7NRhFzsEE5QfAYqy5RD5kqknTOUqH/5hiTbi
	 xZlkEn912qABhxwCMJ+YzIfRIXunltF6JvNCdm9jAEBzkth0I3FJ/ST56L6xXI+nC9Ff0
	 xZz5/YZVEtH8eJQxZX821dCeIIWvAnshSpSBAzca3DJg/omQxrk2LmFSeFtQgUlGP73fZ
	 fGCdp/9e5rlUG9uITxSzQyekSIHun1iV4Ee7/Qyls47+jV+9+hi/lbpuSx2NxtvEe0nz0
	 nLEP18SIu6aSrFc1bWstDrDIVs2F+vUtodNruFb2Z3CnG5FvhDrkFksT8LhlNh/3K1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1quFIozq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=a7XFGo3Y;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B34606A68E;
	Fri, 18 Dec 2026 15:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B34606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1quFIozq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=a7XFGo3Y
Date: Fri, 18 Dec 2026 16:47:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797608842;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lZTfT9sBVEojvLYw8kMQ6KL2X8m/i/S52vjma2Re2JE=;
	b=1quFIozqbUO4oW6HtdUhO9eNykOJv5HFb/IRRkLQQ7j2DBlkns7C0k4ZkEpXXrTlcitJwS
	8YrjONNuEou2TpcfL8FuFVsv82pGnxIXdjXL35WNMN+cLrBe2WyONdOvhWhh/uqVytOUTN
	3lbZEzqZjwYzRI9fnaJ6G8+8U315G0FZGi5ekmomT7RvFjTi6Rguanen3qG40HNBDGG9zf
	NJWoNIdGVlZYbgCN31XiywS8A+6H0UHh9tOq4nywGlFn940wG9PSjtd/ZvcFOWFgZ/qPHP
	U6JzenHSdV+SzjdX+fgs4iJwPCFDZPziip0JlywmqAxHNKec43DNywAMcpA6hw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797608842;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lZTfT9sBVEojvLYw8kMQ6KL2X8m/i/S52vjma2Re2JE=;
	b=a7XFGo3YMJOZidPGUnZtrIYdpjjXkAgyjP7Vn2/X9zBFz2RilW3Fmzqa2/tAHyiSOsh4bQ
	p9J7DUTs82fLOwDw==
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
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <20261218154719.Xr4xPI1u@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
 <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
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
In-Reply-To: <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>

On 2026-12-18 13:34:45 [+0100], Juri Lelli wrote:
> Hello,
>=20
> On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
>=20
> ...
>=20
> >  The default values for sched_rt_period_us (1000000 or 1s) and
> > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-a=
way
> >  real-time tasks will not lock up the machine but leave a little time t=
o recover
> >  it.  By setting runtime to -1 you'd get the old behaviour back.
>=20
> Read on its own, this now says SCHED_OTHER gets nothing and nothing
> protects it from run-away RT tasks, which isn't the case. The fair
> server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> root and child groups alike. So I believe I agree with Matteo's v7

Ehm. So if the fair-server is also throttling RT-Groups-RT-Tasks in
favour of SCHED_OTHER, why does it have still have still its own
throttling? My understanding was that it does not=E2=80=A6=20

> comment. can't we say something like the following?
>=20
>   The default values for sched_rt_period_us (1000000 or 1s) and
>   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
>   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
>   server, which reserves 5% of each CPU for them by default, see
>   Documentation/scheduler/sched-deadline.rst.
>=20
> Changelog typos: "can no be", "distors", "is stuck can only".

Let me pull that in

> With that:
>=20
> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
>=20
> Thanks,
> Juri

Sebastian
