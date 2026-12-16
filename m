Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433079;
	b=l2bpKx1eb2uvSWwTRHqs4Z7CU2yxlcAWUQHEui6p5mMD8FN6QUfVrjrw/glrNowQ86ZC
	 S32Mo1nbj20IzGpXiTUFSwdsYpH/FJH7xe/1l52K8xx5tOC64qa1diQxgvZqRLg7LERut
	 CDPdt5YyS3gUz+Fo6P5sjGqYD7os2Vo7fY9UiW15/hXCmZ7CIHKjYphR5VssbvfhqumNp
	 si6Xf5/mlTQG0EQX0hXMaGAPk7Kaa8o7nTz6djDFTMGqdA7InUamVFjykGdgSCmbVsHTQ
	 DUhuPTArBQwtwCpedXhH6Z8KopU3RuT0uYi2zZdrf9O3PYV25+YRw5R6zwR4OOkSr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=bzqKL2qQOStDnE0USVOY2JN2fd/6E9nzagKGH0Q7b0L9mb4fc+FHeSCXTqBZE+4Ngs/P
	 ZbL8bg+Bysm4EDLXStc2wdIB9a4kRErFU6tPCOQLagBHCkPsImcxR10g5S8pEdnmklIzf
	 i3b8ae/RJTVznTw7x08DeBZeGKss20Wji41MwcB5BY3sWz0Rjc3wk7ApIpNqTpI434mBK
	 Iq/ZoT8ewKjy9lR8e/qNoDJwblZCQVlnTnx42vlsyOhl8tRdok8cQ2f2xGbCyB1ZOJ2iu
	 QBV/Iicxf5/Y3l/XxdzScVoSaXD+9vXjRSV4sPezlfQTZmntwX4cVrMLiu35UZHBlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DCVCyQbd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZVSwgcnC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F54C606A327
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 14:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F54C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DCVCyQbd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZVSwgcnC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797433078;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=DCVCyQbdbopXsapI7klp+ZIxiS5e9LLJKmEd8ykQpTslq1tdhmJUKxDxV8OMy3LWXVDHXw
	JF0CkH+GR+ERDefAWw90Wuda9imLs4VxVRcyDbBoGV47EeuGkBVLz+lZuq0hrxn3V9f34e
	RzPSg+3SMlL5u1KMDNSFD7oBC1/kxzw=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-u0l4t-fHOtaHPwQ_-DEX1A-1; Wed, 16 Dec 2026 14:57:55 +0000
X-MC-Unique: u0l4t-fHOtaHPwQ_-DEX1A-1
X-Mimecast-MFC-AGG-ID: u0l4t-fHOtaHPwQ_-DEX1A_1797433074
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55f02be983so219749466b.1
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797433074; x=1798037874; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=ZVSwgcnC1V+ffl+W0m2YMtxgP++VsN/yElWpVFtg6CnMCyfwUfXf5wOTpTONfMhhAM
         WSVoLl2lPagIcB9knSZVuSzIYa63LhBdlEgqSLZB/OxNVvITe6hVv/I3TtD+hWUXB8Aj
         njI6NgNlSWNjZn8hQ322jAQNIbAgI29aU23RE82YjFCN3JqxdLQvdluy5/QzBsJZPx6D
         +z81fkxNujetDoU+zDoGjIS0viZQqKg/4uxhyiM6nOkbPmUR9sze1K0jClGSyPn9TGrq
         /Z8p1mU8ELnCf1UgqgqUvIFvEXrYACfgJ6wRDhvYP2/yGfHvpuYPKee5F9Mu8+etd4eA
         jnPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433074; x=1798037874;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=lLHAWmr+yXVSmk4eN6Xysfcv6FGX0X15n29HferzAqHDmVhIoDwSKI+U4vOEIOMxYY
         qfHvtzmpntrmBYm1mubs6gELIYUieJcxZaw/VRhj2qCCkwLiq9bQrf0IPJ7gDjiv+ZbU
         KV9vgJZ6gDqFuq6eXmxIR1zo1HByypCP3oHygr1yl4MorUMkjc4ByNJHRtYfjSThYP4y
         lS2FTKKNHugaSQUB4dQ+a8LoANze0ljVKtFe1AfuQZgBjFa0yswg2c47OqAx0MurVxoy
         4QdEn2TQJKhOFneMa97oaUBCmf5zj1Ipn7XEAACR8XGgvHSHT1AWfFqQFkK8BruFx2ie
         wx/w==
X-Forwarded-Encrypted: i=1; AL+hErGNJcXBjVMVbQEo4jjy7S35IkI6UiMJMCwPST4DUKbPbZ2ZbgWOluoY+D/eDu0VBtwsMyGHKruV@vger.kernel.org
X-Gm-Message-State: AB4q+uF6/oEM/+ixcYMUex94UpdYNyKjbkj8BGqMb78rqZhXA3VEK9pF
	Jb9KaObc+uIKxGbHiV9xvd/wmso8pyJ+VTQRZz5pCt7tqNmLUtuhHxG0pVjFXgWXDKISMtJJxFA
	R9oTdxzgbHeOTDXVo0xZ84vHnP2dekvecppl5TIOga1cyk5BhjfQdHazkHPA=
X-Gm-Gg: AZFdTZdGJ/geZweWF9aLVnEgQmOPBlklwQEBeMBm5z/SwBjfD1V46cjyeR7nVkS51Q8
	5Ial17u+VgGnlVGgG3DJ6I9urL4OmC8cWzU1HmHQ9MVcLt/5vlZitjVwmBuu4cVO0/RPPipFBUm
	o7ObHAw22tJXu3lvK7s4DxGE6+rSTV3boZc5vGA2OZXw2TXDfuIh5bXF8FkDPqTgmuUKPDmsJ0j
	n/oCB61BhuB+vopCtyBV4UkDWzkgQkxBTrA/KJCLpLaAuhdBqykGBfl6oTFJa9C70rp84mc6CiA
	qzJWeuaF//oZykNKX6CD7G8zPcOaa6EbGyNAJJtasC2uho10SWsCzUUL2JJOi1/usNSldCnA9Ci
	X8BR4Ax01wblCS0ACrDW9xZrQCSniTI45soX4lSD3LnBiLItbuuiUgp+znLyScutx/fZXS7E8F5
	lW4O4B5dpJzyfRNQ==
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192262366b.44.1797433073566;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192259666b.44.1797433073127;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm86529766b.57.2026.12.16.06.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:57:52 -0800 (PST)
Date: Wed, 16 Dec 2026 15:57:49 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 43/58] sched/deadline: Check the runtime of a task
 that comes back runnable
Message-ID: <ayKm7QFJvKbvULDz@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +		/*
> +		 * The task enters the class runnable. It may come back before
> +		 * its deadline, with the runtime left from older parameters.
> +		 * Check that runtime against the new parameters, as a wakeup
> +		 * does.
> +		 */
> +		update_dl_entity(dl_se);

Thanks for fixing this one. Treating the return like a wakeup makes
sense to me.

ENQUEUE_CLASS only exists since v6.19 (commit 637b0682821b ("sched:
Fold sched_class::switch{ing,ed}_{to,from}() into the change
pattern")), while the Fixes: tag goes back much further. Could you
add a note for older stable trees, as you did in other patches? They
would need the check elsewhere, e.g. in switched_to_dl().

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
