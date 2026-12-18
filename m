Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597610;
	b=FbPwFEDme83YRTynoImUIffihbuR1lnbby6EMaq7lHG9gJDLoex1TuWpCR0dJi84RsMw
	 DyNnSDeiZicAUQ6imeTCFeT8IGNJnVATwF2R3KQnqG09bBc7hySHPZnHP5aJ/C9p8dGCQ
	 OUGmIgTFySSFpFCtQ7nesCXqkJyAjW/KpQzMwcemVhy1d5Ni17LRMWfizX2CGP/nOy3g8
	 24dBmJX7FIasnIu0yZiGH49uzB8vQYwKJf0C4dL+eyG9SQ/MX77osTEUfVSAKyIxs7GSH
	 q1Uj/wlJZhVbTR5SMLI5wE/2GX5SL43ZKj8z04AJAO6rYKO0ZqTjRvDVWOPO0fTAIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597610;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=ZHSIolMyCaB+CBMfEpf9CzABUFbjcB34bQjlilZVvfvZRTz+cQB07J+cgotTyKK+Z3TC
	 s9410q7p7RX3XVJKZ4m0N4RzcnUK/w7xwFX0wH4KHRZApQbZrebzzQvnKs6eJaNTDZDIK
	 FRnlqDzptKUv5AmiW4o+m2puCl3OXKHh380Jpa/my1Q5uoPVoiVtYPzsJqKrMPaO2MWaR
	 pbprwJPFpbz1W917yGvnHateADduyUCBqwLiAF6e3CA5rdpBE1XLOXrn9HWsifxqT1uMb
	 h3dvgxqlxo0xJst2AlNO/REQ3fj3X2BYHlIS4yZL8iFl1uhozkK6xUkEgcKGiXd+IiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGA05RMK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB09606A692
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 12:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB09606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGA05RMK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=GGA05RMK6zRC/XjPuXsA4ZMzxX3eHfoCH1kDpe0ETaT74RR+vzxhWRUQE9mZzKVmjQvoSS
	JHjzdV1Mfp5jxLxm9qbN6LQ97P4bLpKEsY3aSWqnwFoc+XoPdDhUdYY4A4V8ivFSuxuBKg
	4HrktpZ96qu44jpiJVq1kSxVjTOBaj4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-haOQL0MLMtSINiH4P0frpQ-1; Fri, 18 Dec 2026 12:40:08 +0000
X-MC-Unique: haOQL0MLMtSINiH4P0frpQ-1
X-Mimecast-MFC-AGG-ID: haOQL0MLMtSINiH4P0frpQ_1797597607
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so14203295e9.1
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 04:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597607; x=1798202407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=QX5Scq31eJLF/iaTKHpNEgdwfE3HrXALE0ljSLt02B0Cpk1T8T3sXqKKb0+9Bannoq
         fE/kPnpkI293FOZeo2WoNhWEd7pWWh4Qpu7qaoVzE41fGMLUWEFRCMykDUi7J5YxcjAK
         6++PmxgMx5H18LYFhT4mVAFhRJ4zPbMg2lTbikRc0fMGyDURrpw8VkhoBouX4UNOUZkz
         xXC5BJGAQ9ZDjzy1iY2RCgAL6OJjZqtnMiNQof0eboor07Q7D0/2geN3ujtVCnoBES5n
         4KI6W1Si+QuakwE68JkdLd0NDKyOSzlJeXVfAZ8hCz5z47mT7MytgI0AzM/8/V0sa51m
         M5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597607; x=1798202407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=p6x/z32zZNMopDuWE5t34zGSGi3Edet+59P/qxh0Y6HSFJ+J6AmP5zX/IDZ5NZYfxg
         GCpvgZxRUCrcopg7um1rkrCpuHaZT96FxDJC7ycx+QpIya5vz1pq+LE1iVLGN0m+ycnn
         ZfzL6F2924ueZEEw1C4CRYL6Ti8MRzvqUar2msRA2NwerTPfyTO6b5CHrF7MITDEiS46
         lJ77IhA2t8H/ubnqXcCO0pu4J1D0lhpz5xDfO3mcnA1uw7WJTIbFxIMGz4PuBq79T+WR
         RG/BnNZ+lYqKrdAqwTMFfMx3oNzYfWVA7681kp3reVb76EsP9hqZua8a+jbEwI/x8KCm
         8oBw==
X-Forwarded-Encrypted: i=1; AL+hErFw9Ims6tVC1NqdRlmMy2kjqaLqn5Od7L4jp5rQHCj+W6/PsNSbIh/RsCN3HWoB471er9dMqxQs@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKYIG47TrFZQpsJdu2eeUreBjF5rYp/jScCibXLmuqZL7TRDu
	UjCYqkYO/qlPzxeYTxtBoB/kUpWWuAG3AKOfUjBDcUvOIo1Mteo2O30u8OH/YTEP8kjQX+5ii4x
	UkOQy24ppYq74pXL9R9O3b799ynP5qSuEngG7BJolo74Tv3m3LeuJb1MHNzg=
X-Gm-Gg: AZFdTZf5Rv6gAVz2xhYstEHD/bp5aWeIqMLM/XhlVQ40CtCHu9BDgW7DyGzo2PGkYGn
	i+voLIpn4fPRuSBWp/DCz9ImvlAlWBwyB8WjD69jB0jMOREdjfDnCJVCebC7ZBxn4FlXl6IbT6A
	Mm8wwFWgnCEvFzir47lgD3nSeyBftgIFCA699dOVwa1CdR9CoDD7Bj43y4JB4kPBYqYR7npUswm
	Y89/5L+DpHLk+yg6op/PkPs0KG2xk9ODUfIZitka4jrYWpGJ2as9CNOD6WwtnhbtwB4qYTkWXsU
	F6bY+ZBoS/D2kwHrkq6yTPhi2Ata0ONCVOQyf3xEZe94MCMoeJjqYUe4/9lcWeDFZbcqq4JauaH
	QAhfliMk+m6GdUJrGRhjqLedb3sig5ZZtLjM+ALdjRMljJPvMYr4d/clRaLdVgDJhOlUW/KaXdC
	WD4qh6asWmYsN6XA==
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102445425e9.14.1797597606807;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102444645e9.14.1797597606412;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm346738445e9.15.2026.12.18.04.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:05 -0800 (PST)
Date: Fri, 18 Dec 2026 13:40:02 +0100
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
Subject: Re: [PATCH v8 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <ayUponCE1Kgc15ll@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> +static void sched_rt_proc_warning(void)
> +{
> +	const char *msg =
> +		"sched_rt_{period,runtime}_us controls on SCHED_DEADLINE admission control and\n"
> +		"it has been disabled.\n"
> +		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{period,runtime}\n";

Kind of minor, bear with me, but my v4 wording [1] was for a warning on
any write. Now that it is only printed when runtime is set to -1, maybe
just:

  "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  "RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"

Thanks,
Juri

1 - https://lore.kernel.org/all/awVi0VQJCBNYc8u9@jlelli-thinkpadt14gen4.remote.csb/
