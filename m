Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598217;
	b=NEWGrzPIPVN1eT7ChJxpQj1JXMY/hxTRbIUCtKFGfsJ2kcvRR/lk1qhweD3vme7sDLYm
	 PG5EjE5C8lgRP6ZwwGqESd7pvIlu+5PtJExalYcVh3BI2Rwxtq0r2410Vgq+nB2tWrqmz
	 z398PL9YJkKK/xlcnvt0K80wk4PHIP7wXCBjnPgv8f8Y7uMzbdkw9w8IY0hrR17tx8lIF
	 290ObRfHPZ27fCKpfHFrIM+9cEEcMALf76UZ303+rlNbLP+FBWNqSk0PmrxmcHEgCmsg5
	 f2WfIsxyGbk2EQ8ejTdyA2sC4xYPSJaznWT6c/Q3SAKmF+NIScHGX5QW7C3xTD2LPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598217;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=nqyMneen9IgtRAyZXMUeGpsLKfCJZL3hT9zjlwSEv0NkPAik1CchqbMPLQffJxRxMhIO
	 KU63B7CeytOdhMJkZ2XkMgkX92vMVhAmX3IAQCs/cTNbKKQCLaY1DxXaacANiu7jStVrc
	 Cw0dxjXhaYP9qjn3QvAnsKHCv/twm7vNxrf5WtvQ5QCNczZ/1JlZ8wNMSEZ7xR64HraUK
	 p3rYZq8Q1C+olSmWtWVrxFs0ALVCdfLVvolBlm1+IJLIsE11hAMYZqU87tHGd/esnDNbj
	 yBEY5ArvYQY5+Bz6cVZw4IGlL61hC1LPhcbZUNSvbMLw9g/rAy1E0WK1zpH1rwYWCKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RvNlSgVn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C5606A6A2
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 12:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7C5606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RvNlSgVn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=RvNlSgVnMUSYOwjAAOf/BQHTc0A4yZE8da08LTPN+rjXxH/JRoGTLY7o1zDt1hwtRAR5AF
	c1qW/PFSR8+onNvbax3k+gUKTURnlAIVEFCAXnFKITxWw+Uve91aQkbEh3UVIRnT0tCjfW
	YHoN250mCgiVOnggtk0zm7cLi5E5Nxg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-evTplzkOM_qXx5idl1_7Bw-1; Fri, 18 Dec 2026 12:50:04 +0000
X-MC-Unique: evTplzkOM_qXx5idl1_7Bw-1
X-Mimecast-MFC-AGG-ID: evTplzkOM_qXx5idl1_7Bw_1797598203
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1e510632so17950935e9.0
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598203; x=1798203003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=c6qpvtKYdBVl1sFbVbCZQi2uBwgIJyZZOeganBrijtFe3MXblbMhj55YrOuzWXZes1
         r1oNmyRurIketv/IAlYhKuNsv3kYkdayCIN9VguGyQgix7I2V+6POY/V9fAGpBgNyUt/
         ZNhOewx504FBqoF/6iHUEvAPbGiwQ2FFy4a6p5rBRf0R627f31makI/n8MG39+65A9NC
         7cvuPKnj3drh9MTQ48u0H1u6hkwZw+eEAmOfrOgUWUNpg0SDSkTnacZdRJlTeSL+QKxw
         Wlse1cuq1BeaLCfNroE06RHS1Nqr7TbEgaWHoSM/mk7n2Dui7LXKxQlHSGjbXCgNuXdN
         3LbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598203; x=1798203003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=XXOffgnoyUAjVgZlsqHqm5p3DTLPcqvhpk3Id7MGg1xepsrI9k+Ayww4KU0/DHrgtm
         pR4XK+FupD98H6F5MB1PvCAGnUYk0MhO2uLcDiVUu7suyjsQIIu+b1xCZ1vHiMBmKjnG
         2IfgGKHB9x8jHOH92XZokm5arcQF2K4+JXNfTpZpCzOiLLoFB3XZZALMhtjEYqmrvWBG
         dexSo58ukUqU1WYGw+gsJ+O5l9AoDvsLxL9PuRo9Xef2t3ReCsTF/mprkoCYAgjwMSnY
         kbHadReeYXCKZjWAIV7G8gtCvBhxVFgASgHtGhwuN6WU1P6zzz4S3Efk0u20vI3kfUhX
         Qhjw==
X-Forwarded-Encrypted: i=1; AL+hErFag80GNp5tSSsK1nkAFQqZ26hrfTV312492iz6ow9WW9LeMlc3r6srXJsGZZhE/CUZIXBCTdtV@vger.kernel.org
X-Gm-Message-State: AB4q+uGTZF//IYZMhZW9B+mZfLX2+B3wF7XWeuvsSsglrCj827Xboz3w
	GVzva0T3mFJwbvyH+OXjdJeq/slFn5BNu4gzncriK80aRJAdIQVzGhACDI/LwJufVwRZ28otwN2
	9K9CRiE9swlS6P/Jxt5R6YQmqSv/GJk2Yl5B6wqylpkUNsF3VMY44tuv1oag=
X-Gm-Gg: AZFdTZdFjsWG8GbzB7RXNu9nBfpQXb5W0l3G4o3+qHPCbvYvZpk4VhQv3KU5zFExi+T
	EgYPV41R4rvdeBPQWb7/68F/KBOR3TssoDqrlQNZHdZErLrkvWc3PSN24TRO/R18mMuttbLbaNU
	LVzGbrbazfAcEvUiolEc2FN99D1pUGy9SRy4UutJfdmu0/qWAewZ0dHTqD5tr785yQ+OhSnhQdy
	L/MISOjIZFZvY5e5Dwk8U+nDbP4Hmxh2MabHh9BC9jkyeFu6Wps0JQOnMVdsH+4WHDLI9pE+cgc
	SM/rTSjAhyNSAZe9kB3u1Z8ZyVhAhsAjuyu8voLWA5Cbv5Bk8+jnK7loxfSBNn/pb0bsR/E338+
	C4RYk/pnAuLff8/j49OVEWqrG0br7Ecw7gSn1XtSVY3azZsnqC7iqHwclzJKaR7EMG97pBdKK8z
	SLmaivYZdhQwhAtw==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32675345e9.17.1797598203064;
        Fri, 18 Dec 2026 04:50:03 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32674965e9.17.1797598202652;
        Fri, 18 Dec 2026 04:50:02 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm300741315e9.11.2026.12.18.04.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:01 -0800 (PST)
Date: Fri, 18 Dec 2026 13:49:59 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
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
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 5/6] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayUr90WNe9MDV8On@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while -rt tasks don't:
> + they are throttled by RT group scheduling, if enabled, or by the fair server,
> + see below),
>   and thus we don't need a higher level throttling mechanism to enforce the
>   desired bandwidth. In other words, this means that interface parameters are

Nit: could you reflow the paragraph? The inserted part leaves "see below),"
on a line of its own.

With the Sashiko points addressed:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
