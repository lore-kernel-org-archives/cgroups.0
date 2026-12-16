Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429044;
	b=rY1af1s+m3+5Kid6WNsgL5/S7v6bpaRXwG5hQNvi9au0/l3PblM9mMZPhgfjc5bJiFXV
	 1h9W/KGZBFdf2ok7w3bJIEzVTqX2fUQ7RsnJS0hSOO7pLFZvYneXcsqkDWA86fov7TIRp
	 g3qvAq321F+ZDOrkYBrMZMGTvcpAyHzZbhGspJkYQicCEbVKKGb8qy+46ZtWFL1GWJvJn
	 vFDqeLf6WqsQNkj+vwVJIAPdgoLX2vxIPumwIZqBa5qOzLyKLd9RFZJEr3IXjLH3jeaYB
	 c/F0AWXCUns1r0jikHZYm+M7E1C6R4IRuFBwRG/DwqbglxDYXbDBlQRNAXEVS2q6uMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
	b=i4q10P0UAmwd8Rd0RFPcRVm98e/DuEHIzwqbhowHPFk05JSccrY9p9IdcnhUIoPZN9K8
	 Gli3hwed3r5hrnty3NJKy89m0nMR8YYnb9xR1g8lcaegfuw3Fr8Mj2hSNdp5PCU+WtPY2
	 y7Y4nvO7PXxnZPS2gNhKECB8fbRWmu+t8Oe93j+99/egFO4bTBzaUPX0EUU9sgP85hU8E
	 t/IkU8T+NHeZT7d7Vhrfu9gK5NATJJXxkxEnWCfDV+o30rmerolPWTWr34OKl96b535zp
	 MF0Eu1CdUfPO1YadthrCFimIsnqZM27gtqchAv9fupEnEP6MzK/S3fst8Z42Mv20naw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MgVLm35K;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvqgnAx4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE27606A333
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 13:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE27606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MgVLm35K;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvqgnAx4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429042;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
	b=MgVLm35KO6qhk8dcUtd/+MJFiY7cz/wk+3y0VtlSzCUo+wghWcL9voLpdF9/lCJxOgkpjT
	8aPIXrIvflSBJ5VfKW2LnVLjO90TpqYC07avhJ38JXz3DlVgN9HczE9X26w+KNBfgiNV0r
	3KBxYgXJcmttJ4WgAaytdXgD4JPiNfE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-550-rnMF-ncYPv2Xyz6StAJOZw-1; Wed, 16 Dec 2026 13:50:40 +0000
X-MC-Unique: rnMF-ncYPv2Xyz6StAJOZw-1
X-Mimecast-MFC-AGG-ID: rnMF-ncYPv2Xyz6StAJOZw_1797429039
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so9296715e9.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 05:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797429039; x=1798033839; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
        b=RvqgnAx4mQyhdvKbns2JpyvXvcJOHCpAaiQ0Cy6vjixZf8leRyP8WktantqorJhtiy
         PkVE6ZkDTQwsQMNRK8/EmKfBoIBI1UrS6lzs9XU6JOIoPgEZe4HPa5GUnN7mNNOMgW8H
         4vQi4CQkzt9ZZBsqVDlR+W8nw9L5ou5Qv2xKXgAmaaQFc4bFHSn0++g+G34wetp3S/s7
         TXBf2ZN2Dc8NWJg2OyLCoi+cRwvbOqlRvWdt9XxkGcaPb+pAXEbumJxzfTuvRHGLLX0I
         Fe0bkfevNMR+Yt3BxtSspLppZVN9TS4mDJcbGLkLJs2o4YWGAGDxG+ucRNtudq4c+DE9
         Xvmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429039; x=1798033839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
        b=DY1CsRVxhtVpveKxcQMHLVsZPB668VZ/X+hg8xmwLqq/SWETEpzo4JSf9wFzAkCT/A
         PQ8RoLmPHYJQaveZOJr/tCqYoFnDFbsfd5DGSJkJyodLnvqpjwoMAwZuCF3lZufSzHrf
         s7ht3qJti2QynabbpxAhxUU1RYpKnsnpNXJlujQhyUdaQZ3apXLEMF87bIUxNQ43qNNN
         ovSCE9He4T63DD1L54kV9Erj5IxVvZYQ8GhBFkkyR6ZuItvZ4e/I2WIlSblQUpYCKAph
         aiU3KbW2xO6NWJqLZov2YYr9jq7S4vUVZK4hs0M5TCyThHpTydCZh23LzhEb2WpDZDc3
         Qflw==
X-Forwarded-Encrypted: i=1; AL+hErEMtfWXytcd2KONcD7iw5XNQJkpG7C4FtTNpzHyS1rmvuO4fjBDDeYZdT1XvyaE70PLolXW+Zja@vger.kernel.org
X-Gm-Message-State: AB4q+uEoqo6SJDYTRoQQPe56Var9AyoYLh7JbshJrNviwJknF+X35oaL
	UkApLylhOsvZ7yYbkTHTRJ6SSiz4pDItYfUXTAgjos+78GbqZNQ2W2Vkv1kYYHzzwAih6GvEAKS
	x7BK9/4CCnsfPvkgpDnNv1rKe4EZIOSqEEm8NHnI627kZHHty1F/rcPwfpseJtfrPMtPJ2w==
X-Gm-Gg: AZFdTZfwPv4pNSohWxTa5gsief27/rZLj/XcA0bLDOy1H7xkV6HqA3iHCH16JmYSwBY
	pEoxL66ZinLYZ0Uab7UjQMtwROlASymfuKgwvG2Xyyvo0tI/3ogKBMoZ9AkKKWRW7/OFTummoKX
	y6ssZ5hmYpKznuXkPDRktTt7PM56zHDvsYH2j7jaWJe2QoYOFFwgT3wfjRopxpLtksraJq1NOQt
	uqXUa/5QhgHT+QEIuYWV2hWe6i1CEsKOpOJH/BMyRK56mkb89amj1Y/vAK7hOyrzvPDBrB5QewM
	H/oA4kdCDOHhvenKZQH7qv8b57/3e3Si7aNOEn77amdb3cOIkmuXH1x3ocZTz6K+hF6iyRVrDxH
	ORvUurYhO0SnNe6fdPJfpynOL6IY1CRW61e4q3wn2q63zEj55/BcrAvC6De10ge55/af1dVVlLJ
	WqfzlnXpN3BU0mTg==
X-Received: by 2002:a05:600c:34cb:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd92e4b579mr51846935e9.26.1797429039094;
        Wed, 16 Dec 2026 05:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:34cb:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd92e4b579mr51846415e9.26.1797429038694;
        Wed, 16 Dec 2026 05:50:38 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm5901440f8f.6.2026.12.16.05.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:38 -0800 (PST)
Date: Wed, 16 Dec 2026 14:50:35 +0100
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
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a
 departed constrained task
Message-ID: <ayKXK7pWudfW_tlR@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +/*
> + * Clear the parameters of a task which left the class, once its
> + * bandwidth is released. A task with a constrained deadline keeps its
> + * deadline, so that coming back before its next period gives it no new
> + * runtime. Back in the class, it waits for that period:
> + * - between its deadline and its next period, dl_check_constrained_dl()
> + *   throttles it, as it does a task asleep in the class;
> + * - before its deadline, it has no runtime left.
> + *
> + * An implicit deadline task keeps nothing. A task which stays in the
> + * class also starts a new period when it wakes up after its 0-lag time.
> + */
> +static void dl_release_params(struct sched_dl_entity *dl_se)
> +{
> +	u64 deadline = dl_se->deadline;
> +	bool constrained = !dl_is_implicit(dl_se);
> +
> +	/*
> +	 * Released already: inactive_task_timer() waited for the rq lock
> +	 * while the task left the class. dl_deadline and dl_period are then
> +	 * 0, so the task would look implicit, and lose its deadline.
> +	 */
> +	if (!dl_se->dl_runtime)
> +		return;
> +
> +	__dl_clear_params(dl_se);
> +	if (constrained)
> +		dl_se->deadline = deadline;
> +}

Thanks, this is much simpler than the v13 version.

On your cover letter question (a boost that starts while the departed
task sleeps): yes, I think its wakeup should start a new period from
the donor's parameters. The kept deadline doesn't survive a boost
anyway. A released task has dl_runtime == 0, so at the deboost
switched_from_dl() takes the "boosted" branch and resets its deadline
and runtime. Keeping it while boosted only makes the lock owner wait
behind tasks with earlier deadlines, and its donor with it.

So I'd drop the kept deadline when a boost starts on a task with no
parameters of its own, sleeping or runnable. Then both cases behave
the same, as for a task that never had a deadline. Fine as a
follow-up, I don't think it needs to hold this patch.

Nit: I got a bit lost in the list of limits in the changelog. They are
in the cover letter already, and they are about what this patch leaves
open, not about the fix. Maybe keep one line in the changelog, and put
the ones about the kept deadline in the comment above
dl_release_params(), where whoever touches this next will look?
Something like:

 * The kept deadline does not cover everything:
 * - a task that comes back between its 0-lag time and its deadline
 *   has no runtime until its next period;
 * - a boost replaces the kept deadline of a runnable task, and leaves
 *   it in place for a sleeping one;
 * - the kept deadline does not age: a task that comes back much later
 *   with a longer dl_period is throttled until the kept start of its
 *   period plus that dl_period.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
