Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268219;
	b=ZkSFEczr36gAadKsrr4rnu7LG7FBsKBJXqEX581R2Sr2Mq8kbZAqPwS4ZTb6SQPSegiD
	 nz+rsrgSFTmLlR5lJV2D3tedBTYRQr9STzypbd8lLflPyf0EVBYR6mNUh9ZGaF/CRtlSk
	 JWkg8aWKlCkC/ywWJWH/AmniG7j0TvuWpUelAtBDzAt6Yt75Y9fnJj6Wty9afORkXQET1
	 OU80NID5TubLbivsQDyvPEQLUAeXTPeT4/Nwy3DVH7N10a9sf95R/VasXLWH6lV83LV9n
	 B0L5fgjTrISOvkf0RwgJ6KQdHJ5KRlvUmo1hU5OQcN7dh84LcT/p0CgC1AajaCF4AzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268219;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=137xzGOr5PTcGSOuERUdfSSKe6dDfu/FV/FpPl0d0F9o0teH/RGLbptbF9G8U9mGsirF
	 1o3tBZOMBTKQ4H4kUSve7GGk/x8SzzZK7699GWzirfSjGQbYPkrt2H1Gg0WxEw7sgtvrg
	 EFCuLUAIzSafBdI/8Evpx5oXbzqiICVK+Aq0OMEWGV7Rt35f+70y/UCzvmlhICuUSrKDW
	 JtA5/eJWehbnha7aOB+P2LzrZFmQrjRkkfVMIl6OLcWchj6kY8+0LNQle9An/Og8fl7pu
	 ADjZzOGs/CYdCjyeO8Ua6oKg9w39+4n5dxE1R1xH0U5lUEaJIrIravPE1bJ7rYhZJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O2ioIB0E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fUOOm7wE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64712606A31D
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 17:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64712606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O2ioIB0E;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fUOOm7wE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=O2ioIB0EeykUDNQbdwPEKWAhK+GeM0JsTO7XlaYT1ZPj9Z/ZfeWjbGogOQxAQZ3XNc5hEg
	FHO72OUckqW1wiTRhvC9fXfTp7TU5MU8ILjrNdfrN5ICFaErDURbuSZxnc24PZgboi7sX6
	Yzst0RkrGh0cd1NLuDi8nA8tgR5LR/c=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-655-PoQAxwQBNnaneqYZBG59UA-1; Mon, 14 Dec 2026 17:10:16 +0000
X-MC-Unique: PoQAxwQBNnaneqYZBG59UA-1
X-Mimecast-MFC-AGG-ID: PoQAxwQBNnaneqYZBG59UA_1797268216
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4aae099f5baso2059916f8f.1
        for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 09:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268215; x=1797873015; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=fUOOm7wEqPFxEPwl+A/vQKXClR1umBvzGNtFfY5vU3EFD8abYdiYbfpQYGg+b93S9d
         v6DKQxUPbsDDT6ljz93KJY46xpv1XyNIIIobpw+FPMS5HM7jCpwl5R0HSaonKtItBW8L
         PKJoqXrL1MP4N9pCtC0v5uU4++2UQ+lKDr11xnenQL8OzgxAXXQ9fYqEd43QuTXSiIBP
         H4dWf9bfi2sNoc2kjbHXrFL2Ua2c+zfFrrmyRyY4OVaMN19LNyWL9JoeuuHZ4ZhK/TtR
         NPbFt5HezPs+OhUjnAKHtKji9WtlxXs9PYu61E0RLPNRSqgaBb2pl/BrBpWH3GgNL34M
         3kEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268215; x=1797873015;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=dTeodKvGZYj3t4hR9reuonbGkjpz1UWrgQWQbLj/n0XaABB8J0G0Pa5RiuARINMait
         PCfHQOfwWTc+JThDdMuxHpAioFMUGB5kcfrZI0Hv4eTf3eP4oMURrHhbHz7DG0CuPgRk
         KLlgK0G6bSQ96WxbkKBjUsgPpY/Yekfdvoq2vS4oUPTLwUJAbkdL7yjVy76zK5aqrOJE
         PozhNlO5PS4hBT53VXvliZVoXnVF8SkibOKoxMmqTEzoXibYgkpRUmQ8412Cc3J7gnDl
         pCdfyfFXkCDw0I3ktO3zXwU9P+axECUus50xfsa3+aKGMp830QTm0iMhWrY/DRsajCEH
         W00Q==
X-Forwarded-Encrypted: i=1; AL+hErGUTZrV+HZAnb+JvV+3F2C8bwxNTV3BkEXMvOmQyJ+Bopj+B4hC71fIrO16fdxxw7NzEg+CrMxT@vger.kernel.org
X-Gm-Message-State: AB4q+uET37mN59QmW2EMINLsgu347a13uvBgCgGOMgn9NtQVAHotaqXB
	DyDnjKjhMaoxkrb3U0HtJTKb3vL7tzFeJf2z+BQ+FIxlaRLL6bKWuXIZ3VruanPo3buy0IlKVa4
	5d8+LJNwyBKlN1uBcAcNDdodMloglE5gcH9By4nI5/Lv5yiwpWLzn00mOth8=
X-Gm-Gg: AZFdTZfH9mC5fS+5VmSjL2zQLxj9l0ESPoNicxvcD7NxMYU1z7I0lUqS5pnwD8Z3PIg
	L5vQ7tGwvaIbH7+hVxHbPzbKA/4QmGJKWcBH3vbrsCpuMFhLOfkRD05FafzFrRx+cAeknAOS0oL
	CcX0kUFu/bFuBJmCsOpzQL62ZZFgfwfmjzAE0Zuz3hiodUPj9BjO1TemvVtg32qmBdc8DUlYdKn
	8YhkGZatJumhsHgGw9TLj5E/12KjnF3US7OZEzRharjhNALT0fkE7f0Szp4qDnCIt400L7mfkVK
	6SQe4SZQwxkoqtK3cBWsLR5GKlg+hadQGkkudRJ4aGBKLS3kIS+p55Ut2xPNMFWQFFvR36fMntR
	7IMpGeBKzA7dQfI1B8uRcxSJRv8KQ+Wib3dAFzMj3luEG96JXlgR4tDDPMeA+GGXDCFP7cpg57Z
	U=
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060633f8f.15.1797268215089;
        Mon, 14 Dec 2026 09:10:15 -0800 (PST)
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060592f8f.15.1797268214665;
        Mon, 14 Dec 2026 09:10:14 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm10442380f8f.20.2026.12.14.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:10:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:10:10 +0100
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
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>    - sysfs init is skipped for !CONFIG_SYSFS. Sashiko complains that the
>      kobj are allocated on per-CPU and added to rq and not allocated
>      at runtime and miss a release callback. Given that the rq is never
>      released I don't see why the kobj should be allocated at runtime.

Agreed, embedding it in the rq is fine with me.

...

>    - Sashiko complains that the sysfs interface does not verify RT_GROUP
>      budget (which is marked broken). Do want that? It also complains
>      about the rollback in the RT_GROUP case which I am not to worried
>      about because we want to remove it…

Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
for it. If anything, I'd rather drop sched_rt_global_validate() and the
rollback from the procfs handlers too, so procfs and sysfs behave the
same and there is less code to remove later.

...

I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
since with a BPF scheduler in switch-all mode the ext server is the one
doing the job. Not to put more work on your plate (and we can leave this
as a follow-up series), I've put together a few patches on top of this
series doing that (plus the sched_ext selftest update), feel free to
take them if they look useful:

  https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs

Also, Andrea (Cc-ed), what do you think?

Thanks,
Juri
