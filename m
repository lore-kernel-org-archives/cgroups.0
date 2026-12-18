Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598577;
	b=NI9Hd0MFbK76PU+Nm33Ayu2NlddhFS3eYemXcLZn8p+GamKg6tf/s3/P5EchHp78OHXx
	 Hbg43d1M/Rhl+tzu57Hwv0NYYDfRCraWFIbI8lMDc96YRPsqZOZNQnjXYTmD/wTuN6neJ
	 hribfCDU0MeGxlqcop8Oglqj8wqizlYuLL+Giri5W0TN43w1hSR2SybLm7sGlZvmwqsDi
	 jZrM/JUDeZtLcJ7gdfWP/TxdQjsFs7sOHJ6ctDIFwrlUALB50AVmxxS1C7orS18s6/t6d
	 34KoyZ4DFyA4xSJLvAS9ELICSWHwpYokQHFbbEyE0i8rlLIQfkdBkjI+9k0/LR/e8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598577;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=zWXmahhS0cRZd1Uz1Y0aexjQel5IA9cO6ejIIjLnCKbueR3FW46d++FyYbZpkKQbh39m
	 S/9AKHUB2fhPqMCmRQbZiHMubsFlOPujbe9jb3b/bfnk3cPHJp4GSiF1P9R3qxJoTVdQL
	 Ob4RZvWBLJqaMNLBTSvPvlMS7YrqMvvD6xIyMF0KsFw1Lfq1NXs6NYiEhDJbAvvi6LJew
	 +mQSxdzs4AXLCDRaIiiqwogm57bKcQwrtctJoWPPlYEYQsz+ACmKljpYrKMe4DpiqE9Xj
	 S2fr6XNG2Ug5xCzN8jKieGmV9ZH5it3rrS7Qu7Hz8Ubeftsz0RftLMTId1M8oxO2xjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5IFiWNj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C2606A6AE
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 12:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5C2606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5IFiWNj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598572;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=c5IFiWNjHa2vAfmo4NTZNPnEPUQZfBvC1LBvxjg+CtwPbm83pxs+7J0rMBEui1XVeIk7qG
	urnwR4dy0xUz9t+eYdjxKkSQ8Aa69mr88Jaiq4G+oxDR3L11bNbJ0B6PIvSDruPrm+Q2lU
	6BBVOu9m2xZcl+m/Aded6l+4z4w/t/c=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-530-Od2SC7QJOAi-Vm4SLQv2Lg-1; Fri, 18 Dec 2026 12:56:10 +0000
X-MC-Unique: Od2SC7QJOAi-Vm4SLQv2Lg-1
X-Mimecast-MFC-AGG-ID: Od2SC7QJOAi-Vm4SLQv2Lg_1797598569
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-490c1867460so1256308f8f.2
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598569; x=1798203369; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=XbErnccycPy0ty56GAMWfMjjHFWGdvbrqSUJqxBX7zNdkz9BpxER+daa+iW2kM0mz5
         c0YE7f/+rv8cD6RudFZhdS/iPTYV2ZsMPt5cfZv6A+FAHukYDOeT6KAK25lLrdpgQ9b0
         jJASSTwb+YxTe16xYnPI60uE06/xp4mEw8a8MYxzJZj725Z6IdHEG1sduPNPqsIPSh3c
         lvhprFPuo1zYqvhxiJ/oJN4qeApz5Vbm4FxaDGgsm3imKbiQkIuQJixOnF0WS2KEcqGf
         Qww6mHXKoGtO9eXZ4q8kO+4FaBWXIK8ZBcobUn7avINjq6uSjUqoGzgIF9pdZQLqs4z/
         5+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598569; x=1798203369;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=211tB2h2Ouk/m6uTu/lsWT9K6bMdEAIzrrHvr/SyQKntp5HaomTZxiLDh0jmhVk3gB
         7LZAWHXdQiMFGRytB+kNmyZVajvJUoBn0k7bvy95fqc5ot8nqUK31l/oRmg72Mwq3hXB
         5eAzS+/K4uvpK06ls7AycOjtRMVabCi4TrQZIa54jFqRTutOTb2M9x5eTWiMgapX/Mm9
         qRx4VX1Sc34I7IAVJzyinJtzgVAhqFcLFaKZKTqsux9ddQMlBtPggMbXkiFQJ/HoGogC
         KuRkGyON7uRYNZ6QtK9r0Xdn6ghWnyMh0lx4YYnVN79ej4XhBfHIt/+nKR7WpUxKuFa8
         V5nw==
X-Forwarded-Encrypted: i=1; AL+hErGRbcoSCCrv2A5yUm3GJVf/BMCuCzmqVP93uWwmmbji4fYk36+dHivnX6hNL32fV5V2Q/MU0x3A@vger.kernel.org
X-Gm-Message-State: AB4q+uHByeub98EU8o3zn/qjaT0eoeJuUvkcM/9piukIkgpV9VtnMlT/
	fHKEFX9MvF52tglFDWAgkU8LwKpoi+hJMKrIQwjR9XMTct44HxmgPd2X8KQQVJGblBRWqxFgVGj
	JGxoyJ1mi2/ok4eXspykXu8M2JHPe3DIw33XneRLYDBgzTfHyunMYCD46Frw=
X-Gm-Gg: AZFdTZceGRx6MG7g7Y5D0mUNDOKAz/cQDNhyHc7AL7Q7Qg3mxGNynovNJKadXb03Ol+
	/IDc4T++iVgHKHhtDtVLCEoBvvo6m6ngv1apdf58ukPw3pBDUGEnt8wE0oW7ERrr656WOQGQb5q
	CpG2zVwcPbZPuwg9/rWX8Ce98Fx8TXJHZ6f65BEQXgmTl7mUkV98AJdnyWvzQ3ZerYPJsQU19u+
	bUSr8e+2prwuPLIPkrnUWTHFzA4uBCQKstzCoSSGSVtq7axmpV8oH0EGSk4Q5+3J8HggEmbsL58
	yci/OIqi5cbLpcWg31LXZJfd4bfjOhoj/NtMmPbC4IwZHYGCqtxdNScbkLkXYgw6Iy3efmBMwYS
	iQ0mQYM0YtDBv/MSrH1bx8f7iCYmf3OhQ36PzAfmBi3bjZ0te+v3fxrBrxdmpZFYIIM0rQd1PHm
	sbjGPZ4zp/zZGr4g==
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836649f8f.33.1797598569052;
        Fri, 18 Dec 2026 04:56:09 -0800 (PST)
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836596f8f.33.1797598568715;
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm20946479f8f.14.2026.12.18.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Date: Fri, 18 Dec 2026 13:56:05 +0100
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
Subject: Re: [PATCH v8 3/6] Documentation/sched: Drop the section enumeration
 in sched-deadline
Message-ID: <ayUtZdrLf0W0UlPn@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> Each headline within the document has a manual numbering. If a new
> section is added in the middle of the document then one has to renumber
> the sections that follow plus update the maunal TOC at the top of the
> document.
> 
> Remove the manual created TOC and the numbers before the section. The
> rendered HTML has a TOC.
> 
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
