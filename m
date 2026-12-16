Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438176;
	b=1/jKENXaXHObETI0fZauaxx+B04ns0LVAHbko5sBHjaBg/J2uoyCuO/ZjiqCFEvjo3HM
	 XOo8SL4w0BvsQcLUMBItlEIU7kgQzD/qwxLB9aleSS392YOaqCmjguXfEDGdeiA6LxvEx
	 I22c3u5uGtN+cCB1CsOhK+pBFYCZnMc6mJX7azoT+RVbTo3tbFcARdh4wXGEcYV7B/kEg
	 0hjK35hGihIrnk4v9d8HsJZjsvyfz9T2GZH/18uSA4CZ0DIxNXNiHDKnLJNPFyqel3Wx/
	 b15vU8hv6vpLsyoMKtvswi6SI6AC8xplYPZTc+eDjNmn86nmURsjiMiN6ZZSOfkphHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438176;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UZ0pP9ZepdKeN7HMOtOss1bVUESIBJH8HpWN9VFUShc=;
	b=Clw8uhEtlYxFPzgXF11uHrc+EQkTAXJxm1oCfLRzQ2IR8NkcOCxcEZ2348TeFIlhOk2F
	 aoI3u+hmlvSDYoR2u7tI19y2irDbM0V+Z6B3gSA6AbCjlaremqT69EovsmwIAw/Kutq/d
	 pUIDYIkOzP+rAbKjgw13gruyA3TkMMoO3OgKsn/do5CUqdqexc49rhbspgc70kngCS46f
	 T8ZG98D56XZtpLGndAK6n4CXAr1SFijIivS7yflGyv74IlyLshc9hAjFuIYrntnUG5XD+
	 jNeHe46RujKP74WmUAmQaVs8zdKlTZNaR1VZYe+nMQLR3luSN9QEXbGMoPg48ZOjBRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UdtHUo14;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Zimp8mro;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D60606A31D;
	Wed, 16 Dec 2026 16:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UdtHUo14;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Zimp8mro
Date: Wed, 16 Dec 2026 17:22:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797438173;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UZ0pP9ZepdKeN7HMOtOss1bVUESIBJH8HpWN9VFUShc=;
	b=UdtHUo142V98Lkh71TuOpckStcwZROU4v3PHYaMEe0Yn/UW0NBo6wyis6/uSuaz/hI62db
	5GKlUZPuBRqCYqGwrh64rfKft4guExpH9LyEVvdBOeFqYCrU4apoMBxeXFSR+zMqe+zSSv
	odP5cI1ROJLSnlKoUksLmg2QqhOhkVYVe3dzJb7h+miJP/6/M8qPn9TIu2vYRZu0alD5AB
	WrE8R0uT4S4OkDeu+JZmNugDz2oLrXHwgFNq7AYbUdSDZltcLQEBmUGzjS3SWekQ+SnUf3
	QhmYXBFjrrgxEYELMnZING9niF0Fn3wJorPAjEefWKQ6VlChXgGITh3VHaxfow==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797438173;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UZ0pP9ZepdKeN7HMOtOss1bVUESIBJH8HpWN9VFUShc=;
	b=Zimp8mron6IyEELk9ilhIMfsQK2sgZtCDFULvpYES4GLnDnla3HX0DvqReHC746CzxGPyJ
	1kEoG1f5lilAJGDA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>, bsegall@google.com,
	cgroups@vger.kernel.org, dietmar.eggemann@arm.com,
	hannes@cmpxchg.org, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, mgorman@suse.de, mingo@redhat.com,
	mkoutny@suse.com, rostedt@goodmis.org, vincent.guittot@linaro.org,
	vschneid@redhat.com, yuri.andriaccio@santannapisa.it
Subject: Re: [RFC PATCH v7 00/29] Hierarchical Constant Bandwidth Server
Message-ID: <20261216162251.VA_7a2W6@linutronix.de>
References: <6fef47e08a37079c08806b3c57994778@kernel.org>
 <20261120212418.10221f2e@linux.fritz.box>
 <06f4c157677f99fc5386dba4c9d68cd2@kernel.org>
 <20261123084345.4e24e3ca@luca64>
 <awQTy09VbrDn9RpA@jlelli-thinkpadt14gen4.remote.csb>
 <20261127114828.GS49833@noisy.programming.kicks-ass.net>
 <awmVSkc4T0AuFntw@jlelli-thinkpadt14gen4.remote.csb>
 <4f3afbc84c522f9477d62a35ad01d5a5@kernel.org>
 <20261130133822.GE2668564@noisy.programming.kicks-ass.net>
 <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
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
In-Reply-To: <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>

On 2026-12-16 10:55:28 [+0100], Juri Lelli wrote:
> Hello,
Hi,

> What I think everybody already agrees on:
>=20
>  - unprivileged FIFO/RR in cgroups is dropped;

What is "unprivileged FIFO/RR"?

=E2=80=A6
> On a related note, Peter wrote in the thread for Sebastian's RT
> throttling cleanup series [4] that he wants to hold the sysfs
> interfaces for the global DL knobs and the fair_server parameters
> until this is sorted, so that all servers use the same format, and
> that ideally the global knob goes away. So whatever cpu.rt.max ends up
> looking like is likely the template for the fair/ext servers too,
> which have no hierarchy and are inherently per CPU. Something like
> (file name made up):
>=20
>   # cat /sys/kernel/sched/fair_server
>   0-3,8-127 runtime=3D50000 period=3D1000000
>   4-7 runtime=3D0 period=3D1000000
>=20
> where a write without CPUs ("runtime=3D50000 period=3D1000000") can only
> mean the same value on every CPU: there is no cpuset to divide over.
> That seems to me one more argument for per-CPU entries being the
> primary form, with a global write as shorthand for all CPUs.

Is this read-only summary of what is configured? It looks hard to parse=E2=
=80=A6

> Peter, when you say "granular (read per-cpu) or global things", what
> does a global write mean for you: the same value on every CPU, or the
> runtime/nr_cpus over the cpuset's effective CPUs you suggested
> earlier? The latter only makes sense if the bandwidth follows cpuset,
> so it ties back to question 2.
>=20
> Once these two are settled, I think Yuri and Luca have everything they
> need for v8.

Let me then hold off the sysfs bits until this settled.
But we still want RT_GROUP_SCHED broken/ gone and this HCBS as new
thing, right?

> Thanks,
> Juri

Sebastian
