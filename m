Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.203.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845491;
	b=FR04BL/pG9qOcHg2skGj6ZvhYPMihaHfEY4gng3CFhlFd2FtIQa1gGbzFdtQ5c9+YjFK
	 YrmIccVmO9cwB5uS2M5VAe7DWmc7f6ynKqI1D8FSi5J4ks/VFRdhedMpjsgPOjzHrsF3S
	 gXPqiwN49Ezb388pzvLecwO3UWXIWWp/ecCljOkhwD+HcuClk93bMYCnyOf5W7rCl7W7B
	 0D3w2Cz73RSniugPegCLDapdKu9RASolt4GVPVEdAH0yLWozGf61HBZdF8krMnUgjxCw8
	 Wfkky5H6t9HoqQPbIei7Bd3/y/4ZfB7kTIhJMooATQmq2MYQmUUW9IAoJfbfMBlKMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845491;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=oZhPgnPjCA3ACNCJ8TJGO+11i0jlYJl/h4MYgyWLY2s=;
	b=zzKbcyNXRzrTMfiHY0eiLXJoE6YgX0xrQCWbLvwqO3/iKOnAPPvXpwIFiUpC1I4F8jXm
	 /r6jBeVOnWh8HaaXjxp7Ze1WBGVqJiifR1kTKXIekpNXVUAZn3Yu8dWwR/+MW4bJTDpUY
	 RxYoyeuMVeZ/et2o/vdb+zxQ11IhDkW0D2gXu2RyGJhHX/SDZjEu90+UeFyyGHw3ProKR
	 6yRuoSpH5cX6uA4WQYpMT06N5ySkBDINA3+38n2t7L3g/byYTAw9QrPYNZEDC2sQeDNC+
	 9TaYkV8C5nj+z5TBZ7A3xady9KYO/81bmzNXb9j0Yh5nJMtwgc6dqnX8JZQyILPrhzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=viAZZsVg;
	arc=none smtp.remote-ip=188.40.203.114
Received: from imap4.hz.codethink.co.uk (imap4.hz.codethink.co.uk [188.40.203.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0C2606A33B;
	Mon, 21 Dec 2026 09:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0C2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=viAZZsVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap4-20230908; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=oZhPgnPjCA3ACNCJ8TJGO+11i0jlYJl/h4MYgyWLY2s=; b=viAZZsVgrne5fAUG
	QlHt9IkAX1h7mwZMWx9tDdpaFrPt6MCbCNFQmsMWNXGIYvykSyjDla6SqJ0Pu6GPNEAkv+fgXtBFp
	Bi1lfv0adtKOPebBP57lWF+Qhg7Xke4r1jJjieawdpb65fq81Ft08vnAqZLcBO1Rv9oUTNzKXjde8
	VY0GG9JdW312EOhXIvmK14rsJELTzvCNUr4n2+rGEvMrErP3pb7A7iq3B+HSYJ4JX6F9kfCl9zEcy
	AlIM7wy8MuCHMvfHvY0bcNqXYAWZURpqM5vD4yyVN1i7sd4aVuseiUhpr/A7Crl7+SvFcG9vyNUew
	Hcr7GJOwotxSZIzxmA==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap4.hz.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xfZjZ-005rAX-Sa; Mon, 21 Dec 2026 09:31:10 +0000
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 rcu@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 luca abeni <luca.abeni@santannapisa.it>, 
 Yuri Andriaccio <yurand2000@gmail.com>, 
 Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, 
 "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>, 
 Matteo Martelli <matteo.martelli@codethink.co.uk>
In-Reply-To: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
References: <20261218-sched_dl-v9-0-df55d88fc581@linutronix.de>
 <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
Date: Mon, 21 Dec 2026 10:31:01 +0100
Message-Id: <179784546171.32436.14305427480291955736.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=673;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=oLDHZj+NT4+5oYGUmUiII0P6ERTCNjUoQJSLN3d0N6k=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmyNj3dWd8/aX89gN+G3celGZkWWlIzuDSueFM77lWgkc
 9i47mVHRykLgxgXg6yYIotu7crGOnunSff9HXxh5rAygQxh4OIUgIlUKTL8Tz1yyO0+s/f62IDV
 KyqPOO2zuJW8ZcHN+Qa/jiixhjw21WD4KxQfYOY2JW11/iHnFYpCX259aZx3ZPmfM9OutF17k5S
 dxgoA
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Fri, 18 Dec 2026 19:13:13 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> The sysctl interface used to control RT throttling which is no longer its
> purpose. It still controlls RT throttling but only within a RT group
> which requires RT_GROUP_SCHED to be enabled.
> Without RT_GROUP_SCHED there is just admission control for SCHED_DL
> which is currently at 1s/1s runtime/period.
> Writing -1 to sched_rt_runtime_us used to disable global RT throttling
> and disables also admission control for SCHED_DL.
> 
> [...]

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
