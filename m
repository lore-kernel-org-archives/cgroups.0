Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415537;
	b=OLLaOESzoB4+nEE6Z22u2fJ9QU0qXaJRzFXFQlL9w5KKSRI+3i1ZXnznC3P8xlRXAPkC
	 a3j5cR/8/zVm/3RietgizQRe6WwoFYdY7P9M2OhxvfCVWIly6K7Gxd5jkVHqz5ZkSDx8U
	 svW9mqtJefSnw2aWzUekrztVRfB786TrqWpeo2667MKCzgbJT68C8dJPFfjCXXm20t3rv
	 lfRv6yMKOlJwHmTG0CxpXTJVFFrfNJ5rFxBnzmiblGFFZ2IAemPBr9P2mUp9zwcwBEE+I
	 /OAktJV3SeqOXSbttwmsStaAKubH49/RSejGaIaI3NUeXYsp9bYBlizMZsnvQ3p2Zog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415537;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=WLs/TVgZ7ap/gLlO4OL+XvFwM8qJJhfb5l0XnI1ZqSKIwWdXadQSX1W6/vDLL0AA9Bx8
	 YHLXx98kL1oIXAJJ/16mmJDsadKG+X+nH5DKsP0HM11aCoqq3OH5bQ+t9hCNvBPtBsF9w
	 6sXxYhSU4BuSpV0YXPjX+b/AK9Ue6vcE/SfR4UapaHmm4OpCR2gpFDxwEpCv54GMniiI2
	 +3SrpW3OMtzw2lQ77TJWMEbSA5ZGwWWZHt5d7ZqjcLCgXise+P9tYsNtO3vtnZ60K5eoM
	 YLgJ+hKu8GHMTaKspeBWb29IGAY1NdJoLL4Muh9qvrPzViHGY4x+w6qAoFJqVBZNXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qLB4VYvK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410F5606C08E
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 10:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410F5606C08E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qLB4VYvK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=N7tCuYhjt+sU/aG/3QQGkVwO81xFP6syVa2Nj3dzWB9JsgvW3dzPjZgtVld/9pJgqeV61h
	aSnoOevLdp7xRBhVDEcb6w9M/gwaUvFoLv2uSH2SzgR/5uhbXZ22EuWMtx46UPyzaF6x2F
	j2Y47g8whAKBwQ3L3kwBOfEDSLgYGbM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-495-M8gVFqsBOYmdyZm7z3wEuA-1; Wed, 16 Dec 2026 10:05:34 +0000
X-MC-Unique: M8gVFqsBOYmdyZm7z3wEuA-1
X-Mimecast-MFC-AGG-ID: M8gVFqsBOYmdyZm7z3wEuA_1797415534
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so17143805e9.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797415533; x=1798020333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=qLB4VYvKlCzZ3WyxZbsGJ33g+X8dyDzbyEMzdLVOwoJpOAsqTSt4i9JBY7S0Pu5SbG
         3b27fMAxGTsi3Vl4/TR0DKUyJCFtVV2xp6QCBWKp0gA2JWWt2UchQD+6oN8mAfHH3eYB
         mDivcNmqDF8p9RY5YxHMTqdnZ2DpTOSx/TSJr/CFfCBhxCmSt6bpsDfV9Cc/I5Yu/jJq
         /QrWbnapyLKTg92MO6atpHqZxrE3scpBRMF5q6LQK0ChbBZcV5xCRtWrqIuufRGNfY/f
         LQ/6TkMFQ4Vyuh3BhN9meqsfgJh1h3Rg1GopS6+VWfkBuPiLa5EvbX0f9yCRKo4xw7dc
         RCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415533; x=1798020333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=YIVpZXnx+3zJHR11GwgzgOKw5ObZILfgavGHQaB2CmpPfpopXdJwh6BEb5FAPKWFkq
         JKySPIih2dz6JrWnFaMU83OJbSbsBFP77ZFNOpavsb2pMsWTDH77P4fbIxm0f63D39rY
         njCfpFp0x7dUAFKFX91sPxXzNE7zlnqJpqGWdJPyEFWqK4KXlLg6k09kbmNWLpMPy1dH
         zQvA2Wmc835GJJ6+YDgnX5dbv7lW70Gi+htiMgb9TsNh0MbVwcVYTHJpjcbgc2SgAoVX
         fc4MnDqp2DG4yip8XrZs0sMllTpojPVvUCpvFY6byns/VOJgKtXehgmcvgY/0z0podBu
         Ka5g==
X-Forwarded-Encrypted: i=1; AL+hErG/TUj5eu4n6mDN5x4YbAwUbaEHafs8+3GSwwuJ74sb1enU68f3iKNAD6rwkoB+QlhiEV/jFr5X@vger.kernel.org
X-Gm-Message-State: AB4q+uETvLgaXJWmq1KMSxUCPT1QR1c1NNb+0y4Z+w87FKKdYiR+ZPJ1
	aOG0lYWmBsWMjtU8bbqtHpW9V330vwNQpFHfw1te8vXB5h9XPUgAhXPXcwwiLwByDujcoNdRofw
	KB+/RBdZxdi+Tl+CjUPrrVyVkEjIzlFErzoEa9fr8FX4F+nxfHjPwHI9GB5s=
X-Gm-Gg: AZFdTZfoGG92SheBRr8+oMSnYPCpxJw2LvwP0RmV/ARP5WIC094B+bZOWwKKD3eshy1
	0KkD9Lqn7v6UkQViPOWTSV0l8PbzkphU8Etwj7gqYE01ZYdPedutISugro1aEXbEab/kTha3aIc
	epKXaAGyffyfVUuKCi7XFnT1NkLe9raRhfLz+sU5Gz9flWMF3v4qSVWdYeieaFiIe7PErhgoQrl
	pRLX1CSWvdwnum7k1XGGafa70bS6Z3p6GVIXOKn+ymyBmOjCuNUIm2QPuwE0A3g8RLc/dh7MWH2
	hMXPwa7ooeK47XNBBYUm08ba1A+RsgrcY0OnE5hOog9WyjKuUTTXYDZewrGKAkBOMv14XWhxdZ5
	FS5mq68ufh/91VfJPPUklqAATRqqEA0CkBdIc0FrfuR2fGwo68dQp65N/etIIYhdUhc6ZnEr9sA
	hHo3XP+OYorRQuFQ==
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803945e9.33.1797415533366;
        Wed, 16 Dec 2026 02:05:33 -0800 (PST)
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803345e9.33.1797415532665;
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm125362885e9.13.2026.12.16.02.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Date: Wed, 16 Dec 2026 11:05:29 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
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
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayJiaah7DHdkGxK4@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
 <20261215141556.TA42_0KW@linutronix.de>
 <20261216075633.GE2160990@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261216075633.GE2160990@noisy.programming.kicks-ass.net>

On 16/12/26 08:56, Peter Zijlstra wrote:
> On Tue, Dec 15, 2026 at 03:15:56PM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> > > On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> > > 
> > > > > 
> > > > > I am all for it if the interface suits everyone. Not sure if we want to
> > > > > move both interfaces at once or one after the other. But they look
> > > > > reasonable enough to pick them for the v8.
> > > > 
> > > > Not sure either. Would be nice to hear what Peter and others think about
> > > > it.
> > > 
> > > I wanted to sit on the debugfs interface until we get that whole
> > > rt-on-deadline-server thing sorted. By then we'll hopefully have a
> > > better idea of what our interface requirements actually are.
> > 
> > What do you mean by that? Don't we have this already as the fair-server
> > or do I miss something?
> 
> That all lives in /debugfs and is per cpu. This is one global control
> and then we get cgroup controls that are looking to be a single file
> where you can write granular (read per-cpu) or global things into.
> Something we can probably use for the fair/ext servers too.
> 
> It would be nice; if we're going to break things (like moving procfs to
> sysfs will be) to make sure they're all aligned.
> 
> Also, at this point I'm not sure what remains of the global setting
> beyond perhaps disabling bandwidth control entirely -- ideally we'd get
> rid of that option and limit it to inside a server.
> 
> This then completely removes the need for this global knob.
> 
> Anyway, once we have all the pieces in place, we should look at what the
> full interface actually should look like.
> 
> Have all the various server controls take the same format; remove
> redundant settings, etc.

Just so everybody following this discussion know, I just replied to the HCBS
(rt-on-daedline-server) thread trying to summarize the interface
discussion (including global controls for dl-servers):

https://lore.kernel.org/lkml/ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb/

Thanks,
Juri
