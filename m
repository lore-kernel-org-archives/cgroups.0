Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343492;
	b=O9/x0jPfanfS6i+p7K8CczLQLFgKkZtm5f4Jz6csWHDHxPkus/y4n8oyn1a3LXn2aukP
	 hNq6GkmbHB86l8T0MnLCN7hi5/EfiMxn0hRljYhTimJDS/zdK5rE/xo6I15fBpwQS3HIN
	 6mOvOyKOJBzUae6+C5HM8CjiTDVMRgsTbJt6Gx354ms1E/z3OnFIlFr/LAlo3SSoPz2Lr
	 /U002G7vPqvA6YQXarm5k06AbPTY20OGdbq/FiwihWbeoMSkidUXsyCllgjtIBoeaiok9
	 bIVE+XJBsSDqllpcgG4EJZoEnGWm0LJ2rjJvDrAwSjTZs2QCqUGFjvm97xQrLYh//5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343492;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zaIbue4eyN6Rlozkg8pCF8E8Ej3wyB9ECq+E3Ryg3Eo=;
	b=Q10D/+TsyL4SDHzCGQaN9/ojpmiCfd/ynz6KjtkLfn+/f25LsG7xzKsZTkGcSg3dg797
	 s7624bRD9UuqBVBLSSKy77AZcIHwV03B7N9aHjU2llFX8yhxX6U2xRVfdtVOUWCyKwOIL
	 TPQO3KKgbh7OIG0UMaxcq77XBAhT6aFfpodTYqoNo0Nm7q7dJnRoiA5MxIqgksW8QQuw6
	 ItGzZY/Lb/v3TPaqbcjbuUBhGeUu6TvKIWC8EX2kyRSBgxQjwGA7clFF0xzz9zdq2Owrk
	 ud4sA0wKXGr9SlIKY89UPyL4rELFlDj+fVTyGXkhacfYv/0NFvFs9mYoJTEm7d1fk6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bzb0lc1e;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29FE606A31D;
	Tue, 15 Dec 2026 14:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bzb0lc1e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=zaIbue4eyN6Rlozkg8pCF8E8Ej3wyB9ECq+E3Ryg3Eo=; b=bzb0lc1eVS2KMZwJEKyrm/mQD5
	XpHmQq0tPWJ+J10fnGZzgKzu8lDUd9IrQOIzQuJl6D5xzWYuIQ5S/gYV8dbe7oWtn84UIXhc6L0ev
	3wyFpIxCFHvHI87pPyukNM8WEVRs6klUD4fQQY/7sqCvW78dat91lzXJxnrb8j6R5FYEJ9yo5V0Dl
	HMM2bLNUYiJGXwI0gr5dAhdWtXsY8LCEsjudUODRuwX6uexp3zGzbbCd8OD7RkycqCgruwK11ZIRr
	ItDHRWwWZXSa8yPMPYoig6jicCd/VYIsrNoXfBYyDRa+UIYYOc9hixs4DAEg7z5Ppj7Dmop1M/vRk
	7+iFZRjA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT8h-00000003CaC-0UM0;
	Tue, 15 Dec 2026 14:04:23 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id F0812300324; Tue, 15 Dec 2026 15:04:21 +0100 (CET)
Date: Tue, 15 Dec 2026 15:04:21 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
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
Message-ID: <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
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
In-Reply-To: <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>

On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:

> > 
> > I am all for it if the interface suits everyone. Not sure if we want to
> > move both interfaces at once or one after the other. But they look
> > reasonable enough to pick them for the v8.
> 
> Not sure either. Would be nice to hear what Peter and others think about
> it.

I wanted to sit on the debugfs interface until we get that whole
rt-on-deadline-server thing sorted. By then we'll hopefully have a
better idea of what our interface requirements actually are.

Moving the existing things into sysfs now, makes it impossible to change
this.
