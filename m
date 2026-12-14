Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261892;
	b=AlWRBNIie3VA/jnmVpt2S4kScOhnnoqp6Xt+JeVSDemu0a8FF4lOroZofQzaJ5Ou026z
	 2Gwnsxk3M62oQNgYRdcJAk7a4t7BL36SSVaITUShTMsIEkWXsMFHSjQVuYA8sQjpbXno+
	 Qx+ClbsJR/tzAIf32HVCzwQmNqsFZWgdSxlOFzuTy1R/558l74f9w+fm9GuClmpoBnBFe
	 mTZiuShu+vRk/ceVqvap6uORaLRBnpYvJTTh+ZV8tG6oUVb98J+07cI6BS6YfKrUeJqrO
	 0ImRdr8VTl/V6snidUq6BFlFYGX396qk1GkACvtLXQGXnh3T7mjpGnt1rqMMXB1Ccxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261892;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=FiOIKe6oRoTGZg3bM2cnDCwmKsV6N1q9XqQdM7FkZ9zewbvN9YPRppKp5mqSJnOlKmT1
	 m6S86FciqsJUARFwNdcPf/pIERaxOQ6Y+13LI7D+bGsj88oinoYX4FPH00GrtGXus2hKw
	 MEdKiW2IJVG3RGne+SUr63RVxbZK8NA6VoOiNOKjd8Wzez+bCrGKMBQ9fvo5k123uZGpa
	 h208S3nmdTk70tf5qU8X1WG4B6f1CCS2Ub3SyEkZsxT/sBy71ZCkYMbQzoagsQJQkuXLA
	 6e2x4VlRZTwx0fXIPijw6DnJne/2taAefVTTUphRbVUTXk6DGFgofFILHPoKnpWVURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VvHjXb0F;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0463E606A338
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 15:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0463E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VvHjXb0F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=hudvpiGfJT/qcRLZJRLbUt76TiEt2lBCO7BxjV0lk+yn5bfQC0+L/qLk39O6frBXYTZe55
	UVjGug1+u3rc75qNJqQ0kiXJuUWVIHPN2cbywI4YCt51n5EZdL1SATVyts6ZhhV+6F/otu
	cg3O+Edg5nCL5lrh59imaBlJtfpP2eI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-251-wbQ7KcM1NF2m5I7xS2cC_w-1; Mon, 14 Dec 2026 15:24:49 +0000
X-MC-Unique: wbQ7KcM1NF2m5I7xS2cC_w-1
X-Mimecast-MFC-AGG-ID: wbQ7KcM1NF2m5I7xS2cC_w_1797261888
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0461e040so2583242f8f.0
        for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 07:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261887; x=1797866687; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=VvHjXb0F3xKNz3X8osO35D1bHaXfnrs94rtE2IYTwMYlzwRRBviyrNB+7c3tPXBdjo
         CGs6ZNcMoRX5Kjx8WraLlhX0jKN/u8UpvfdS0HLoeRF08J67C7NSjdQAr2aWnDhxvFoE
         6Fk7PRrv+oE5CVqpVJUQXWtezVxO3kJw00z0U7JNQPfB29HSIS+v2QLO511RKSBP66um
         5BNbf+FDwukmIAb8KpEIc/2DZTeHXI9j/8O1dUh52MimpWddmH74137FTukYts/Ji80M
         UK6eQcC4TewlFW+khyJNJ2kaEuiWNKobQc+8ghXGhAYun5paQkVDmth9yTtoaRSSLG+D
         zTYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261887; x=1797866687;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=dE1UcZO9cPWDqLlERRcWLW79Mm91aJuh8IrtIiR9vjXjRGIShBMPsRXh0zvOauid/j
         16TpPXkXExwR6PXenYym6OZiVwzb1PHXt/9LXQWeW/BePuAxdfbtXtd8lPu/UwXEDRrC
         jHy4tar2aF2ywxfP484lZAhjBUEv1WHQWNwDiKgFCP0zEk/Kji6Peb+amDBCJOi4vl+D
         SrnJQV5GgV++AZfoANMLkMy91JPyzzirkxySY8N/odVS2yPlFn41I9BUBF2AiZFGfYwV
         LP5N14MNrtlC4y4tlopH21aXUwMh4E48zwUnHBDIt/3Zqdp4ayU46JtBboIYwZ8b5vjW
         gXuA==
X-Forwarded-Encrypted: i=1; AL+hErHfbK+HNLS7cLvYueWga50Z29NTzwVenBPm9QZGGPvrAgYFvAlL0elrPSXr7MKeG6LeHYy6KLWr@vger.kernel.org
X-Gm-Message-State: AB4q+uES3rDGacepUEQePGcpSDsJvomALuHe3N4ZtSMCtnRyxsb68Fyh
	534I92rzhMVK8fTyLF/3dP/fBWDFNGWX8ncYN/7XViHWvpfbUvXKkAZKFEeuWdHwCwJfZ0LuarT
	wJb252UhvtnF6GKNSk9I/b4o1aDiwL/kSr4vZpmuHtiMmlwrq/HDyXsWzTwM=
X-Gm-Gg: AZFdTZf5O1+POeIG/LgHCU2dda8Q7j9c6Vrvur+OVawoZ6jzHgTkutw7NNjPvtdMRvx
	23PfbCktYMiVo/tYP3jr6pXG+AZbGel648loTUYemaTXPtDHOtagNk2trUdlX0EE12zuXN/kSzx
	cVZWHS9W5zF1VHBXXGyfXm1n2NNysmrfOhf5BE1pfJcS2+kJHoq/WXkh8xRkMGxcQvqz6OH/OAr
	TDLTrDZQDVlvzTQ4l4XP6BM18OEAzuBMSthMUPTOQQAE5cpuQOuzSu3HB/BJ4XoHabWS/RFx5vP
	/YUZX9CZQot2QIPjaNeE69zNnfKuE9Kcjt52u0q/HGDKnZ76F0MoUtQLoBXDwQXP8n2eE8NB7y5
	HzFKknsSJA9Meer/zUTyl4sB6qxivEY72JryqG84LDXOG7ftHr6853HbUtaN2l4mTJakBahOx+S
	QBeWNXoM73AZ6Rcg==
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288631f8f.35.1797261887502;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288575f8f.35.1797261887157;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ced4sm11074105f8f.43.2026.12.14.07.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:24:46 -0800 (PST)
Date: Mon, 14 Dec 2026 16:24:43 +0100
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v6 6/7] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while real-time group
> + scheduling has throttling and real-time task have throttling via the
> + fair_server see below),

This is a bit hard to parse. Maybe "(while -rt tasks don't: they are
throttled by RT group scheduling, if enabled, or by the fair server, see
below)"?

...

> + By default, the runtime is 50 ms and the period is 1000 ms. This reserves
> + 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
> + tasks can use up to the remaining 95%. The reserved runtime is shared by
> + fair-class tasks on that CPU; it is not a 50 ms guarantee for each
> + individual task.

It might be worth adding that the fair server is deferred, so it only
kicks in when needed, which is the nice difference from the old RT
throttling. Something like:

 The fair server runs in deferred mode: time that fair-class tasks get
 on their own (and idle time) is counted against its runtime, and the
 server only runs when fair-class tasks have been starved long enough
 that the remaining runtime barely fits before the end of the period.
 Until then, and whenever no fair-class task is runnable, real-time
 tasks run unthrottled; they can use the whole CPU if nothing else
 needs it.

Thanks,
Juri
