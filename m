Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050143;
	b=yv20Hx7eVnreBv5nvOZpNmsSsgN01G/DaNj91WX46zdyxkF0GqeoSfqGok52TEgZJtUa
	 Q09x/4O5lesrvnm56zZiC+zXL6tK0GOHWCE6zHL6IxxnSgOpLt8IbYZv9sbPdjDZUNezz
	 PMIK33n/zYfb/irzkpHEk5guv0YBwd2frD7YA8nWQZFeNdw+4qW+dvvLh+VRvd7lC+Tpj
	 80XUYUUYjCLS4Zs0HuQsT5xUO+mCSiqRBLTsFnh3jQ/ZY+C/G/Cd5ZsNRVurEwYJbKJe2
	 snidPxQgo0MIGUl2+51Tc1pLusQMn26EPy2lgYWUry5TIDTEt9dLymQk+vAYzHrJ7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=VHHA2ChHwYpZgE2COt1Ubi4UzUPtuwB0EJWpKK721gFv2VM9WO7WlT1ZfJzNAfR9A+aq
	 TMjxFCCpJ1a3MgF9rA81ztHqifd0JT/0tCLIEkan3DvcwFBzzNFiBaSVnaJEP9VBa0+tq
	 YMP6Y/N+d4lhOFUkG20SEZPiDDdAmMg4i/pv3hYFHfsbtVJ8k6gXOKth+N5EnCvCexTyj
	 DVoq/V3yRe+PmIyp62KP440rXzsUnLlgzBTQQaSz27CnIftIIDhkOnrlsVpGItN1kF2Xf
	 Zh0+rc4xJgSQWci65M5DTqAb+KYo+SDtHqVsMHm9RVwQ9HlbvLXn57Bt+Xn2Oj7HHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B1606A32D
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 14:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796050141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=QeHlVCqS8QKyea0Z+Mq5iK3dejlVcNa1KFY0VM2L/Wqd3mhXODAWC8XsLXRrl9UehgiyGD
	amZP4lVj63nC3cjGDC5hLNLnZuPqVO71tnd/wE9qgzLdiTzY3e+GstZYv0t6lmQgB73YGa
	ngHevAQJqx3BuDFnRfeNv7MVxBmiGb8=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-134-siswoTu0OEqcjA2Y54j9bA-1; Mon, 30 Nov 2026 14:48:58 +0000
X-MC-Unique: siswoTu0OEqcjA2Y54j9bA-1
X-Mimecast-MFC-AGG-ID: siswoTu0OEqcjA2Y54j9bA_1796050138
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b56221d367so3959847a12.1
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 06:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796050138; x=1796654938; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=GCfCBW7N46TwJMtPlRB/cmzu/YethSLKfjn12VIQbfOal3Dpw+aPBWwhdwS+BiLcSL
         TtynY8qJ1mr60HUuoPJAouw0dgE9nShmcvgMGvSr0xkM0PnGzDr1hvw+xM/jXfeWq7q0
         pHrDJE/vhVcDrbWbR6bIVpovUDgACjoiW7aGZ8seOljRMxrwQjhJgCDWLrRTA/aS1dHK
         EIQhJBj6iyjj77HNGhepW+dic9WMAQqwgogwdSLtmVjF55eYhoWp/tFbNxMrl9MpGP2O
         +vzVMlO1AREBEl6QVHmSFLxYfNQpzwT4mYldOad5nCkMHK9WbyxY4U/1Tisky2GJSHmB
         ULBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050138; x=1796654938;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=fkIX42ExIa87igAOrcXw/mXwz8/bGzAUuQa0p41WFtDat1cDM96NzmhKxhHWt6uHxh
         rfaADvkgCTSVMAPB12aF1jhk2JvPv8VfRVloCS1SvjC9YGz123dZxz34LfawHuAJEXe5
         beW2zWTT5ojK54JliswxUVNCWhfL7bc8s1MpLWBMDqyntSOMASByAzosJeEkYg4neyOj
         y7QVGoOGPc4gAVq6jINq3AstVF6+XeCtVoO0NwzCJr3A3jDtt7ETNIpggXRvqpqg0ZVO
         Zf6xtjlDZeeg9v1Kv7yzsolNkGrmV8jiHcUQwGXER0lVFzzIZGFo/VYp+RlegeTDrIR7
         lNeQ==
X-Forwarded-Encrypted: i=1; AL+hErExnD5CvRlTL5BgoXCqO2P+61btisFv0Tqmnt61fUu493KbaPC/rzRpwslBqBs1Exn8ZnMPKgBJ@vger.kernel.org
X-Gm-Message-State: APuU4Z81pd3z4zsLJ15tIv8u9F5Pg52n9XeWxRAXI8IvxenxiFIAKsui
	lPqZnrR/TAOlZ588AsKAna7wAa1r7+xMhZkUvhCp0jhtfG3mJnd3ISRVPA+pir5kFD9XYXIp5UQ
	t9m4R9PSpaw7RSVivWXoOAueMiAi/eX5YrcTtQOzzmyD2rVXZNyq3yotl9Ywt9sST4zq+og==
X-Gm-Gg: AZFdTZdcsxh/rXeawVu6DmUckxFBDYN0su4Y3OL7qzv/bkRLCvAh0Z3mw/xn8g9oKzQ
	hZzJFKKQBN0HFsDeofMOabwru11znLOBMvab6K+NOnXgBIT9eAXcfZluVRssnzE+l2ZNtC367Yh
	XHjTcmmGoU+wEE6ZD9VPdYrjlbNgI5gyYl9ogTWDT7ZPPxNRiu98JlP/J/nF6jqx+dSUcI8JkGI
	1aY1H92LzjvnI/mDJwpNi9EGeplrpHdce7aRCO5frE/4ZPwBFYtgO9it/8Kg4t0sQDFjxLfkLg2
	dFnRL/6MXn2s3J/tQd+Af08EjZB4uX0mqQPNEkTLofWxLvEAbZtX44lHmKL7JfXyBegf7sw97Q4
	XAmT1rGrYuw/gCNOZxMu4bK7hQy7lNlVBev+DWAo0oaRjazAR/MCY/AiTxFZAoCr2oaIujMVY1D
	rKPPol
X-Received: by 2002:aa7:df08:0:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6ba37d63d91mr17642065a12.10.1796050137701;
        Mon, 30 Nov 2026 06:48:57 -0800 (PST)
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr661892355e9.0.1796050126950;
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1280351045e9.11.2026.11.30.06.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Date: Mon, 30 Nov 2026 15:48:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 27/43] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> The refill reads the parameters of the donor, from the timer. So this
> relies on two earlier patches. "sched/deadline: Do not replenish a boost
> from cleared parameters" keeps the refill from looping on cleared
> parameters. "rtmutex: Continue the chain walk when a waiter's deadline
> donor changes" keeps the donor pointer from going stale.

I think the second one should rather be "sched/deadline: Hold a
reference on the deadline donor of a boosted task" (23/43)?

What the refill from the timer needs is a donor pointer that points to
valid memory. The chain walk patch keeps the donor up to date in more
cases, but cannot guarantee that (its changelog leaves a stale donor as
a known limit and points to 23 for it). With the reference, a stale
donor is still readable, and if it left the class its cleared
parameters are handled by the first one. A stale but still valid donor
only makes the refill less accurate, as for a boosted task that is
queued today.

The other way around, without 23 this patch adds a reader of a donor
that can be gone, from the timer.

So maybe 23 and this one can go together, ahead of the rest of the
series? If it makes sense, could you please fix the changelog
accordingly?

With that,

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
