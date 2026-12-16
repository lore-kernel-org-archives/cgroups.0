Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441569;
	b=m9xDqdyY3uhAB39AGPfsxRX3r+/LqDOdPApHLd0gXLJkTGQWu9sltg5jCmpDnNmrHZDC
	 X0Ydc0OHrJUl+WiPLhM4M9I1Ss+WuZnXwGCIEDD6zVV0qu6IcOKbxBJimxu8IoyLbrMjd
	 Hj+iu96tIvzy95AQ1/nR9Jgx4sejC31NPVr3d76059+7Ph+Baa7sCwf3Qm32V2v+1F11O
	 d6ghSlb1lVGLAlwRuB0OhE1NnKJWBGSfj6UPyeKQnmG0EG+eVV/xLiTV3i0Q7+CzfBYLf
	 Gu9zdSw4qKrnIDHCGEA4HS5xQn8rVi+LOB7USsG+/PYNKub7xQnuL3n4U+NLiO3/dog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441569;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WWxEgYRmzrPiZFEoj7l50+tue9PF27ekoHkF6VaOwgk=;
	b=DuDLfcqHTAOFkVxBiQ4VFRjtDQABs9eR6amu8MirIIsy3MzWLzbGBoc/vpSicjG8WdJS
	 FAyWgNMkLHvLXFRFwyvlegbYHUIw+TUadSm5H6UyPtIZ9XNWVJS6DH5OvNN+anARAcDgw
	 6CVlgDXmOkgqXol9558rpYMEdIykZ/fzKjble/z5k29qAfvUqX6v0pvzbrx9MMrUfqjQl
	 8UkS52wlmtxsIyMOj+NafaF6RfJSmy5CPIrrwQWatZli9zFkuhkoXHMimmMhlJ4N1PFPZ
	 9/GyoqHzNf3W52r/efx12XOa0Q3UkKFDkwWUkGphuVCrYd5WRjUxl5T1WPrtnS9OBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fmMV/I8G";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="mTn/Fr8/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24323606A31D
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 17:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24323606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fmMV/I8G;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mTn/Fr8/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797441568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WWxEgYRmzrPiZFEoj7l50+tue9PF27ekoHkF6VaOwgk=;
	b=fmMV/I8G/Rrs5w7Y2E2yljvZWhOlhNk23A05GL0MUd3hTXiOdp3xeO5eSV0BtEBBsnvW/H
	3jAzyLTrG48Ax4km7PtVAyczq3nwrpYt7K27jjHHVfkrGQ3h7GLhvK0IIxywlNfazgjDRC
	9PN8Vsq5IZ4MMm4LdULoPwQzP4aITIM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-nJAKDXcfP16M481mwR38BQ-1; Wed, 16 Dec 2026 17:19:26 +0000
X-MC-Unique: nJAKDXcfP16M481mwR38BQ-1
X-Mimecast-MFC-AGG-ID: nJAKDXcfP16M481mwR38BQ_1797441565
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso17195705e9.3
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 09:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797441565; x=1798046365; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWxEgYRmzrPiZFEoj7l50+tue9PF27ekoHkF6VaOwgk=;
        b=mTn/Fr8/MFcj9jxA1EyS0So+TQQulz5qN0r3TywvsnP7gPi9XCd53WdR+d2Sl05tne
         QbXL/8ATnWt9XZhCyQtQy2vKr41UwIQ1wriELbQ0yxYcSSU75k6wknWMPGHgSXLmCNLJ
         IvrDJ7kw3IxYoXqXSZvUh0KcmlOV7ZZL1tc2yHpmrCBix/PytRlI5BKLahNrOgVUMnUw
         pMmbT0pg1v4708zOn8plI2vbNhZBUEkogHvfWjiADJ7wzcEeihmTIGG17kkVQnSDckuH
         0ABl/NXfuHXWA/WRoy5ph+rB5dYsd1PryPA4uVp0bzvhdmzsgjP1zddnZJ7zsG4l0IY0
         jHMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441565; x=1798046365;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WWxEgYRmzrPiZFEoj7l50+tue9PF27ekoHkF6VaOwgk=;
        b=UmJ0yYsIUhH0cXjZbPuUfJXl2frQhiXZOkyFhVursdPteszP8ydqPrJLr9JAP3w8P2
         vw3MITyz10fSMZap67QA6MZxiB5X8Gob58CHAlQwQQPm0koL5i9SA8lJbn9xzE6LqJd8
         GWP1aSzTKTSSW8KGOpLpcnBXLLG+ODCRyembJ7QdmrKKZXUjHidgHPUD0aWBVi++x6H2
         YRk81sFSXTs1QZ3mYZrDRMse6aFdVKlLvBTLMVKE+iHWwDYM8RMDiIJYilQrQXPtAnaJ
         gDhg37sd/ppTe7TdIrQSKUk18BEK/6eoNMLlPo7sASj6NukzRbL6mHyTysZTFfpc0x5K
         px2g==
X-Forwarded-Encrypted: i=1; AL+hErGRwaDF1QgMCqozSTl5nZ3DXjGQF3FGX3QKFbuapoGE8wtSO6dr+uv9UHVxesr311f/Gv3v0ecO@vger.kernel.org
X-Gm-Message-State: AB4q+uEs4AtSGtH8um9R/IsJI755GWD8zOzTaWq3i35aTaquhMmG2ef0
	09yNRvLZ3YZB5TftW9wGrdET8rJbirBUQZWiSq52pdw2KeZMTXh0PxeHFfU7jLizZSwbfiUsM48
	6Ret/hHTaapFjGErdFRI9H3AGkt5JSUiWVh/x3eSpOvY4BS4ozTVpKnGwJtU=
X-Gm-Gg: AZFdTZfK0WwGTOjQlINXB0WCRIYVrdJjvWcjwyJydzixKIGjfuMFRVN8Yp+jd+9tYNK
	ja6t5ot3Y77wRdT9KAFCFWQuadoalHqucBY1DkYvopFRZomw5HN8wtjbobujTSYJzlYIeSUPtd8
	hbp/0RECR7GxiaxLNt5ygeMhukD6NE5fPD64LxwoK2a23/vnvhsB+oxaXW637zOAAUHPtKn32TF
	IKDm/Kw9+IRVN19C12e8QrbV4BPUsBGEmkPu4QL8g6Cb/V1yOd/8tcZxtfQ8nJGsoK+JY+/V1Ja
	BE5wtF64yueGgo8UjfX+Kf1Sd/XB2kHPD9lGQzo+zrHvI+uX2OvOG/zI9liSePAvg3h8fNQfnMr
	ntQp/XGVdS0xayiwknx2pVKoQODtE7shzuYFoK/H9jZ10XuvQrDf3XAn5ftlP3q/uuZRsTGUcQ8
	6ZzUQA15b/cVqKeA==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr52824875e9.25.1797441565200;
        Wed, 16 Dec 2026 09:19:25 -0800 (PST)
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr52824535e9.25.1797441564785;
        Wed, 16 Dec 2026 09:19:24 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm48836185e9.1.2026.12.16.09.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:19:24 -0800 (PST)
Date: Wed, 16 Dec 2026 18:19:21 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>, bsegall@google.com,
	cgroups@vger.kernel.org, dietmar.eggemann@arm.com,
	hannes@cmpxchg.org, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, mgorman@suse.de, mingo@redhat.com,
	mkoutny@suse.com, rostedt@goodmis.org, vincent.guittot@linaro.org,
	vschneid@redhat.com, yuri.andriaccio@santannapisa.it
Subject: Re: [RFC PATCH v7 00/29] Hierarchical Constant Bandwidth Server
Message-ID: <ayLIGUNGOO_9tU3b@jlelli-thinkpadt14gen4.remote.csb>
References: <20261120212418.10221f2e@linux.fritz.box>
 <06f4c157677f99fc5386dba4c9d68cd2@kernel.org>
 <20261123084345.4e24e3ca@luca64>
 <awQTy09VbrDn9RpA@jlelli-thinkpadt14gen4.remote.csb>
 <20261127114828.GS49833@noisy.programming.kicks-ass.net>
 <awmVSkc4T0AuFntw@jlelli-thinkpadt14gen4.remote.csb>
 <4f3afbc84c522f9477d62a35ad01d5a5@kernel.org>
 <20261130133822.GE2668564@noisy.programming.kicks-ass.net>
 <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
 <20261216162251.VA_7a2W6@linutronix.de>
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
In-Reply-To: <20261216162251.VA_7a2W6@linutronix.de>

On 16/12/26 17:22, Sebastian Andrzej Siewior wrote:
> On 2026-12-16 10:55:28 [+0100], Juri Lelli wrote:
> > Hello,
> Hi,
> 
> > What I think everybody already agrees on:
> > 
> >  - unprivileged FIFO/RR in cgroups is dropped;
> 
> What is "unprivileged FIFO/RR"?

Patch 24 of v7 ("sched/syscalls: Allow unpriviledged tasks to set RT
priority inside cgroups."). It let a task without CAP_SYS_NICE or
RLIMIT_RTPRIO switch to FIFO/RR if its cgroup has an HCBS budget, on
the grounds that the budget already bounds what it can take. Tejun
asked to drop it: cgroup configs limit how much of a resource a group
gets, but they don't change what a task is allowed to do, which stays
with RLIMIT_RTPRIO and CAP_SYS_NICE. Luca and Yuri agreed.

> >   # cat /sys/kernel/sched/fair_server
> >   0-3,8-127 runtime=50000 period=1000000
> >   4-7 runtime=0 period=1000000
> > 
> > where a write without CPUs ("runtime=50000 period=1000000") can only
> > mean the same value on every CPU: there is no cpuset to divide over.
> > That seems to me one more argument for per-CPU entries being the
> > primary form, with a global write as shorthand for all CPUs.
> 
> Is this read-only summary of what is configured? It looks hard to parse…

It's read-write. It is the nested-keyed format cgroup2 uses for
io.max: one line per key, and the key here is a cpulist. Reads merge
the CPUs that share a config, so a 1k CPU machine with the same value
everywhere shows a single line. Writes take a cpulist and the keys to
change:

  # echo "4-7 runtime=0" > /sys/kernel/sched/fair_server

and a write with no cpulist applies to all CPUs.

To get the value of a CPU you have to find the line whose cpulist holds
it, which is more work than reading cpuN/runtime, indeed. The upside is
that it's one file instead of two per CPU, and the same format as
cpu.rt.max. But this is exactly the kind of thing that should be decided
together, so it's useful to have it raised now. I am not sure myself :).

> > Peter, when you say "granular (read per-cpu) or global things", what
> > does a global write mean for you: the same value on every CPU, or the
> > runtime/nr_cpus over the cpuset's effective CPUs you suggested
> > earlier? The latter only makes sense if the bandwidth follows cpuset,
> > so it ties back to question 2.
> > 
> > Once these two are settled, I think Yuri and Luca have everything they
> > need for v8.
> 
> Let me then hold off the sysfs bits until this settled.
> But we still want RT_GROUP_SCHED broken/ gone and this HCBS as new
> thing, right?

That would be my understanding, yes. Luca and Yuri are fine with a new
name for HCBS. Since the series already removes the old implementation,
v8 could introduce its own Kconfig symbol and delete RT_GROUP_SCHED at
the same time, instead of reusing it. But I would like Peter and others
to keep me honest.

Thanks,
Juri
