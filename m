Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434083;
	b=qZhRM5K4/X2WBifaCJitOT/J0pg+cSHrntLA4z6EgoPDKFEljtXCk4yZ/zwsfvCmn0MZ
	 PEpsREhXbieA7yV5ncidK29ivgRSDzbUHA+PNRUL0j+CkdWOLLla9jyzBZzyDHzHjDL1t
	 cEDeq8oHWl1ts5bD95qLzrwLbGVeegLPdP76Wk9SEF9v9xzqDKSZfbrC4bqMjrNL+/cOI
	 oReqdaZRELFmSt573BJBd3xx3s3EuUIZy2Y9RiD4Wu4t1TodBdMg2iyFEs8gUGJLOOUpD
	 4ZdejYHwexzUSSrgEzD3fYNfKJR8GGgl7dG0eXQOHvIWrIunPQAL4mFKpq1SEteQv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
	b=ckmeXqLAQitlJjiNz/i5fRfAPaFKgJwZycxEDGtbrgqUIrjMOhnfNFUE1Afr23Pf0X2M
	 1J5gs1q/6XLtCKzsprY7bRLKFKGoWk9wARun5kUhNkVlDnXM1RJI5dSOr1TFKiw+zLzW4
	 N2oOdJR2QUTCkhjFDVj5L5AZBH1Np2RoikRZFSVLj0D4mzAARx55tquxAceN6f9Pu9BT+
	 y29ERtMy/FWY8Sn7B8nZJmuOqT3D1y0kz0pXkNjM97dm5R2K+8Dnt13mNv++LkHpufPqR
	 F/hJUQw3N6sTDZqYWogWcbBoJbptHv4LvOPL5cr6F4A9WvFRAAQzz2YKyDKJQmCpVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bU0znrsM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F1D0ydcR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CB5606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bU0znrsM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F1D0ydcR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797434081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
	b=bU0znrsMQDUy+TSIYPy4yFOb2vJW0icTKzKWBW/00Aq/L8d6El4fYQMmV80a7kqIqNG0mV
	9dzJbJwWyD3MIHX2Sja37GBPTJJv66UsxR3+mgxzye5/WP35/dclTcIAui8eZGYveRoSC+
	SHe9gXhAqojBL5bibHpAMC2CEWYgsVc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-550-nyDBMmVlNhqxOgt19BKnNA-1; Wed, 16 Dec 2026 15:14:39 +0000
X-MC-Unique: nyDBMmVlNhqxOgt19BKnNA-1
X-Mimecast-MFC-AGG-ID: nyDBMmVlNhqxOgt19BKnNA_1797434078
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1350485f8f.2
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 07:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797434078; x=1798038878; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
        b=F1D0ydcRwmy+5Xg0r1pOPR9RhUbNlnieC3542PcACEkC/AzW4ROfPk7GTvM57wR7w+
         30rkKaf38sycvEyIta7XFLEIQmq9PdcosnLcAOPvAXYFlomqGdEwz6TG/hyvyjTIVYJ8
         u2Av5doIC89/+2SlZjdGe1AetEOR3ys1sLMY1WBqBzPhYOb5Jim2SS7LwUUDp1hJrAis
         iST7+j2grVAfsD8UYmqj+UhYp0A3UW7auZTIfm0kbK0ooyDOH/F4vpJ9nHjubBhMGE5i
         eBEDEbwJHoPIYpYOz+snf0JFsREuIoIRqWYgn3YDDU6C05pUtuWX70oQq1a+qNe1K8Xz
         WKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434078; x=1798038878;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
        b=JsDqOiwg/mpylcf+SFpbOo+9gulnakilKzI+8/NQDPoCbvg6GIvaOmrMD27Y6TvwKW
         o7aHm6kSTIMZCqcIeS7KTGHn6lboIzy6mnuiPp7ISJJSKH6Dtt4aBDB+Ya84G2FIa35R
         HkUIytw2seNwZknwmBYxtg5yzqMzkmQHCw6HTtcQ9/YolKKFUzd03b9TbOItLEkTT0J0
         ll+P+w6OGaSgTre4OjmmcvzaxjXB3CMIHo0lQvvm6gF2WnDwOPHjK9n3bdIv6haE+f4n
         5m/AH16lsFe8AJntYZhAAoa5b4kFfdzVIMy8XaOSMcv2g1i/uclQe8VFTlZXdkCgTBFn
         GjZg==
X-Forwarded-Encrypted: i=1; AL+hErE6HiLuDF/LtCyLSOZGkUbRBoXeY1D0wb/vRH1cmlcKEo+j73Hly2AcAnz5pWOW18BxvYtZYDNM@vger.kernel.org
X-Gm-Message-State: AB4q+uFpFwBiE1K797v6abUhjM41tvGv2ExvVOcfRoqohBjNLrJ7v2xj
	yHHhDFq7AnZnIchrROzYVfOh2WSrg5+wl5ENgh/Zp7ZN5flRPftX8/ajHraDsDUO5mmOgnIqJe5
	OTPr6Ez0v++o69tYeOT66Jf3cAXh9/w7WOhbFJ71q49/Lf56dmnxC5M7se2c=
X-Gm-Gg: AZFdTZcn+FMh+s9fb/pUripgIaB69rWkoMmh7WYcHm456W4dnXh0QSYS/FwgnEQKgtL
	+6PRCsjeHr1hzGk1Oz0PLUs0UCcVxHMnDVyRoQf2BBQfuATaDb4zI4FJ2brgGDZm719cVpFTclj
	yqkhiofqGXkrAPWIPi5226wTYwSZirdtDA9/N8X0CDE/4cZU4T5OTw231aDr+ei1guC0srI1w36
	E1K9a+HRQD/oyyajC3mtsCMQSEUonq7VsPvKIv7FJkwyHPGFfqCPyWcmTZJwoF10W+xcN0ocjmP
	Yxiz1Ongu+h7Ouu77OsuqnTCV4fAsquKb2HSmysWGdaNHMLGCWu1DQepjGo/zUUlfN2eaSumwxt
	+Imm4zysPXlJEF06LysGWGY6uUg3DBAwvpGDK4vdz97zbtsq005Z5CNKB3y5n/x7kC7WH8DrJql
	1B+l4KlpFUYl8s/Q==
X-Received: by 2002:a05:6000:2911:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ea7f19e6fdmr5073114f8f.23.1797434078208;
        Wed, 16 Dec 2026 07:14:38 -0800 (PST)
X-Received: by 2002:a05:6000:2911:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ea7f19e6fdmr5073047f8f.23.1797434077817;
        Wed, 16 Dec 2026 07:14:37 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6421118f8f.40.2026.12.16.07.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:14:37 -0800 (PST)
Date: Wed, 16 Dec 2026 16:14:34 +0100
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
Subject: Re: [PATCH v16 00/58] sched/deadline: bandwidth accounting fixes and
 selftests
Message-ID: <ayKq2iHgQ2WNoImr@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>

Hello,

Thanks a lot again for all this work!

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> This is v16. It fixes bugs of SCHED_DEADLINE in 42 patches.

...

The first set of these fixes [1] went in by splitting it out of the
bigger series, and it is now in tip sched/core. I'd like to try the same
again: take out a part that is ready, or close, and get it merged
sooner, 1-10 plus 42 and 43 (the Xmas edition :). They are all fixes,
apply on tip sched/core as they are, and add about 330 lines.

From the reviews so far, for v17 of that part:
- 01: the walk change I proposed, pending Peter's view on how far we
  want to go with rtmutex changes before proxy execution.
- 03: lift the throttle instead of the refill, and the
  hrtimer_is_queued() check as a patch of its own.
- 09: the new version, which I'll look at again.
- 11: drop it here, it goes with your sysrq-n series.

It also needs its tests. Could you carve out of 29 and 49 a small test
patch with only the cases these fixes make pass? In my runs these fail
on tip and pass with the fixes: params_return_full,
return_running_new_params, wake_constrained_new_params,
server_write_vs_rebuild and the five reenter_*_in_gap cases.

The rest (12 onwards) has the design questions we are still discussing,
and can follow as its own series.

Peter, Ingo: would that first part work for you?

Thanks,
Juri

1 - https://lore.kernel.org/all/cover.1795115075.git.mathieu.desnoyers@efficios.com/
