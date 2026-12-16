Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431733;
	b=txZn3ZX2CkEUxf8MCV3swVz1/ZoeRXPLW6wHQ94yw/2osBwyNk1Ls/+0AFVi7V4iQ50F
	 OMRm96rWrDK1PI3KxucPYcQjAQXw4l1FZDY01fW27VK7mYtyEcP6jQe9/LJ59N+QT3qUq
	 qp4nLmZ5Z7TLIMaP9boMJo+vR/wQAQ/raqBc/iWvve0yphBGmBBQ/g3DRx7WcPRtGHXWx
	 5RKjLhlj0Xv1IR9S6SRYOF6Op3okimRNOF4qAHqCoO2ys4UIrtwzI9zFWdC60icfcL6OC
	 dU2b1L6X5caDNan8eaDrS6LnXHBhVms/PhwsknwnOHisv55+JwSnsRcN/FR1CE+CmiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431733;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=0zUV7Hh53+S5i8pmDNK/kvxfK7dLdKfJFVQdW2ZJWo4Jrl9tIbbRc9rTy1t/4o6jIZW2
	 3H9KiJKp0O8YD7zgLscmxedr+N2Ir4zgYI9Y8QZczyNjixEjUeW14q02YWIzCJSbMsyvn
	 97mOUvkUxiTLIzXtVFD5haVTGZMeDpykjP8AvyRSq8kfXuhC0QYC5jJb3vMuKqJSngUfJ
	 oF2LKhgdeqb37hT/8rLXPw1Lj4T3gYazOSe1a6jKwkij9A9q608+xjyVvRAzDC55ZGfyc
	 wCzLSf32ffZzEUu9N8xtX8IE1SpfxpDUY443/dDkeV50yB20/HiprC3PUjfJgKXhdhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB594606A32E
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB594606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797431731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=SLpN9eFfB3ViiSE0LFigH/BvA3CtNXps5PZka1NgCdVSeflKYpNBSY4g9IGkqD6RCqqQnj
	KQ725sV1jLE5S2dpf6qkOgVfYIu44UTg2RmlZjMWRpQX8fjgOHqJo9ssd4tFPaoU9P6rpO
	LrGvLmJCXCOjZOiWG5y3kKzQvmfQzH0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-440-f375vGbzPpau6doKiUMDEw-1; Wed, 16 Dec 2026 14:35:29 +0000
X-MC-Unique: f375vGbzPpau6doKiUMDEw-1
X-Mimecast-MFC-AGG-ID: f375vGbzPpau6doKiUMDEw_1797431728
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e011829easo1310615f8f.3
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 06:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797431728; x=1798036528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=AIQr6Cbuc0vIw10m3shaVHa/2A/wk3Nv0sDIgVAKC9nyMuKmSywMfDQ1gLM5cO716N
         DYIOD2nRQbuJEcWytb3k5u0uOxIW0vbV1MHzPSAnvRGLlk5TK1isMl8wu7FOzlQjJoUv
         jGBctikQNFeZ78DZdEee1xJr/YL3r96W4QYToww86Dh5Z2WYUvM2oun3PaLzcd9TnCBN
         vZPxMcbR6BtbP3PQnhBOW3Sw/gdkjXsZwUM2IK0/QLmt6b0wwbVsT/D8uflI+XzcN9F3
         BWkzt0ruYNQlu0OjfEzcyoUoMpFW+MpuzTFdXwT1iKJRLTpHpq70K0F5T2Jcmo4GP0W/
         grUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431728; x=1798036528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=Z0xfEfJuwr29aTXNX5FB2gekctPvF0oDHn/LS1G6CTuglu3nXuKqaTb/URmOPs1Jdv
         kKjYZa3SzMvRxxI3dSGee5/W2Eo7YKk+mpH+pCKkxY3PTR2cuFvM8neE3tfMVqSPe3bF
         3PngQpCj+J4gRmSlnNDMhjV4OP0KEqDuBRsJq7GUMkUyyyKDTQRFj44DiyxLOQgzekds
         XmUZr882V3FJWsN2e1bKecuKrqo+9bV0gfRlNWcxh/1Z5hksOAvx7vPrYXn/dIXPI8Uc
         3ZBPynovaexJpHMevDmXBrWOI7XOPZesnpiz4kuktnFzhsQrvbe8DOM3RZxPFf0/ljLl
         s1BQ==
X-Forwarded-Encrypted: i=1; AL+hErHl3NasE/53f+WnI4XucqtM8pFht6e3pzifl/jUCm0ulTExspsc05xnZN540pabqpa7uUnKbPYS@vger.kernel.org
X-Gm-Message-State: AB4q+uHRJPsNwZBPsbRVmDh9jn3H5jcTru/qg4IjKhKjqt4yNkTdH/6L
	xGfShA6igHi1SfBJ5JzruF2vQRmA0WHYvBlSomQOx/GPzwxlyPA/X1RztpMMq2G/Jwd0NrZvTUh
	ToP4nIrn+NdcCPyui3Llq0VjMT8dB3eQ2Ge4A5uN9BVX0QkHmYgPKK4VTLk0=
X-Gm-Gg: AZFdTZdttR0OyDh12uppgI71TPMlzZWMIZTymWM+HxOp9kiSTOOoEXo0+lWL8JCxGwQ
	MhrsosUePfvS1jRor9amT5m8599XlfejD5Si/xElSxMROd9xMaqMSxjuVVKcZE+PLaBm+syqufI
	28a7N9an24LPwdpYpwhMniiJm5gL5KPEMlTezk0kklqn7zz+8wRyCfVHsZBYXQxpiJwbeX3fc1h
	zGNf2WQeX2UHf1k5tnc2SC35DCajGAfi4mL+3E48+ZszhWrUrvcqU4FlE7zDPyHkmGFXxTh4NKQ
	ZvgQITIgW5k8DgheNz/Oc8UuUih97vAZSw3yIZOGghCWDAJJW1/TLluvfPLmMqti1R9qdkj9NY8
	hFV57EuXCY1dUsRjZZ5sSzPLRsIQ8wamGYPG4o5vqqTJT+dUDyC65607T/OwRO60EEh2+nd9dm8
	3ssaqcY+9RDmVuCw==
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986605e9.21.1797431728267;
        Wed, 16 Dec 2026 06:35:28 -0800 (PST)
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986185e9.21.1797431727889;
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm5916370f8f.46.2026.12.16.06.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Date: Wed, 16 Dec 2026 15:35:24 +0100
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
Subject: Re: [PATCH v16 11/58] sched: Keep the exec_start of a running task
 in normalize_rt_tasks()
Message-ID: <ayKhrLn03NahRkNu@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

..

> @@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
>  		if (p->flags & PF_KTHREAD)
>  			continue;
>  
> -		p->se.exec_start = 0;
>  		schedstat_set(p->stats.wait_start,  0);
>  		schedstat_set(p->stats.sleep_start, 0);
>  		schedstat_set(p->stats.block_start, 0);

Makes sense. A task that isn't running gets exec_start set when it is
next picked, so the reset only ever hit the running ones. It was also
written without the rq lock, so dropping it removes a racy write too.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

That said, it feels a bit out of place in this series: it fixes sysrq-n
for every running task, and the deadline effect is one of several. It is
already 1/7 of your sysrq-n series, where it fits better. Could you drop
it from v17? Feel free to carry my tag over there.

Thanks,
Juri
