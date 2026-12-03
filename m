Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282875;
	b=xh52q72FVuIad/6c5R/804vwVDj0V1tfFMq+f0/13hLfTo33l1fRH6rq47FOPrxD+rqJ
	 yzjFf8TQyLaUEKdK6G7TY2rN2vHptb3ZphAMUlQuhC07B+dQh2SvZNxEZrLEjugqS3JGC
	 bJriku2m/kW/6h8o9K01fJ6d0R2/SBsQNhZ0UJNXftEz8rTA7tJj7LcidvkL8ySfD3lY/
	 DwPhq+ECG2AnbpDlosefIBwe63ar21J6oTZvMZeeZP3Pck41GSmtCfN7hjdx6wpLU5X9Y
	 TBXYI87ZSZGHZPaTuYevrxYp9G46IHR+jxeLo+YlzJ66nrbBMojKPrtYAcizgxV5SSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282875;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=yEH5MY5ht92Jdkww9hJSto2LnKDUTgDpi4xbbAZ5ckcgu/bwzVxdManvLYPQyv6c6eBA
	 DwGueTihlUMZW2tVagYv+9pBjD8Q6WyIEp710aFMOvdfgDoQCqftOjker7vDY6vxr/Npq
	 4oikwkWO0H4N4sd95606a2ZXwCCiruqLYwfmcPYSWh3B0rzWHJWdWzS74oPgw77YzCyUs
	 BtLP/R1ByzCxyCRjHocKNODnpqnP+xs+ZrQ2+8lJDBddhHYqOwXwvGKegTcHJSOs8Q+px
	 GZxdtAJRzZK0SnIWSeYvaOO6HBwD8E6xiV8xQjb11O0JXm2jLM4DJ9nnZ7Ff7bEr1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C78606A32D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 07:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796282874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=WeHaRnpmmEToS+UpJZHriHBFEtfNrm22crUN+Oq/MCWgC+nLDy2/dr7Iazxj03+fYRYS9p
	YUiBqk7eo9acSUgJlZMFpBi9H0qJ2UPkyqlb/qrS432p59BDCinefHPKYefF+8hDcXUGje
	znHM1aRB85xrSj1vpCm2qgnF9/sgBoM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-JfZBJK17Pr-2rXEGgFGYCA-1; Thu, 3 Dec 2026 07:27:52 +0000
X-MC-Unique: JfZBJK17Pr-2rXEGgFGYCA-1
X-Mimecast-MFC-AGG-ID: JfZBJK17Pr-2rXEGgFGYCA_1796282871
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so116502275e9.0
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 23:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796282871; x=1796887671; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=JVkjQNmznjTojIcqx/igGlc0WynZ417cEgF5S6OYqh8V1H/Ey1ha8wurvAZ/kElNG3
         sS3mnsRs0Yqy9HFS8YpidvIc4ccin+BAl05DUiLXwQtdHz19G97ybP/iV4Wvz93TsJ4t
         oEsn9h6SyIy4CaWxeOD7m4SpbMhW814aOMkZ8OySuc+e7R2zvNHz5mgiob3hbVTyu3U1
         EiCfKQjY2LCqVBpT3imV0enBgW6NGx37D9+rZRyf6/E8GU5+++4V647IutVbGJ5FEbhv
         WwUkKgctTsU7v/2Wm/0zpWdWWgB+7lJirngFuBtXC0FCRDQg2BdGQje+jwhjjcpx6QMd
         UNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282871; x=1796887671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=TkFCQAtRSBSBiX9qvO6rm+VyjKk4gb/2wytfyOoUEvD9SwFqmi5t1aHlEG+LQCmAEZ
         ue/Z8Ps0ubI9Rp32ssMGxvR8xenKEjJhUHEwf7bOZBh1ruiGQf6NDt7DK6r5R9LQ/P8n
         oBn2pnt3h5hIqFzq99mHuA//ugssmIRsNEVRw1QOhiOHGoUOia7WWpQbrW95OMiIHTis
         m1eKL88C5Xna8WPTFONCk5RUHY94ChBJ9FtZFAk4kpqpkY58PGnni0h0fiDj18OO9cVB
         GdW5JVzUuKqn9BPutAvSJfW4K3S8IHovNkoP3BfEYP5bkxZv8lvUKm96fprvha1Vi6JJ
         KQdQ==
X-Forwarded-Encrypted: i=1; AL+hErHWB9n24t8N0FNm+NYiI+rx1R+hlMscvX8cHv3bregvy5NHgLm0w9++Qnc89xmjRjUEPXLYnrkG@vger.kernel.org
X-Gm-Message-State: APuU4Z9dJhRB/MBl64p43Vu+hIOld697xwhLM6sWpM0U2RjwdsEHIU7H
	b/PkJyHqrMKzglQxSlzPbFHE2vrScxjoATaRgqJ4hsXlKeqYh1pM/vCJXjV3eL4VLROhKHNZ9+Q
	IPFdK/5QlNRt+yaMDDWWxEoef14sQUoBkiy4DKUnm1/RFNZbOM9NPKhvGhqI=
X-Gm-Gg: AZFdTZd4mgjYjAvRSn6wkB+Nc7YZt6WMEW4bFuPff8wwWJAe9VVOjur3VLzAuYVvbmu
	OwylH1S0QWq/yzHwa6ptYWWn8UiVuyUmaRNA5gvDuTkocugrowwmqLOcBoVQuQrnaFw9k5x2f3I
	AsE+NgZunt4NdyoHYwPN2bxPqSCl/8Ib+MjMXgtQsPSmU/phRZnJond8UBEWeJ/Urt93Wbpp2X2
	gKeL79jNLY5Q3uIK9WY4ip82v+TRqJs9JnMfuER5efq48Z5ee/Ty2bV2j6p2rLSNFY3m7xiCtZR
	/seGNc7TJjltvnDCdDWwMWBWTg+kmTiPDLFdd+jpvKwcdYB+zI0vCyValJLa4dmhuZGdmwrIMgW
	HgVLWq+j4uB/+kS4kuUWUeH/T95y9ruw60qpiCLM14ddnuh1RbB3Ci6ZOD0tmV0T2Sw6UcZGeKQ
	/JMIc=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688275e9.12.1796282871114;
        Wed, 02 Dec 2026 23:27:51 -0800 (PST)
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688025e9.12.1796282870739;
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm679589125e9.3.2026.12.02.23.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Date: Thu, 3 Dec 2026 08:27:47 +0100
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
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 05/36] sched/deadline: Keep a departing constrained
 task until its next period
Message-ID: <axEZ88Ol8IJdCGBv@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
 <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
 <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>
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
In-Reply-To: <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>

On 02/12/26 13:02, Mathieu Desnoyers wrote:

...

> One question. The inactive timer can be armed in one period. Its
> handler can then wait for the rq lock while the task runs a new period.
> If the task leaves the class then, task_non_contending() releases the
> bandwidth at once, as on v7.4-rc2. This is before the 0-lag time of the
> new period. The root domain can then admit another task into that
> bandwidth too early. The task itself keeps its deadline, so it gains no
> runtime. v13 closed this window with the timer restart. Is this window
> fine with you, or should the planned next version close it?

I'd leave it open. It is on v7.4-rc2 already, the rework doesn't make it
wider, and it is hard to hit: nothing holds the rq lock across the
wakeup, the run and the class change, and once the handler spins on
pi_lock/rq lock the queued spinlock lets it in after a few short
sections. The handler's CPU has to stall between __run_hrtimer() marking
the timer running and task_rq_lock(), for about a period of the task (a
preempted vCPU?).

Maybe we can list it as a known limit or corner case.

Thanks for picking up the two fixes and the bail as separate patches,
and for the new test case. I'll look at the reworked version when it's
out (but, again, it might take a while as, after today, I will only be
back for a week on the 14th before disappearing again until new year :).

Thanks,
Juri
