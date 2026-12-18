Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.203.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606033;
	b=yXDkNjQp5SzNE09tcGoF67AKihJXuCNGk5cI9HJu2kYsEF8RMH13Wa/N5oSGfTEsNF0z
	 41b+/+cFuyZfUDiSOaOe3qvckA+0N4CG+FBvwgUnX8qFmwVpuetadygwMYG4/c1AZlcnc
	 cNa9qqxlKUAQJO3IUWGy9CPFbGClr4L7FVAWEY4NOtBDVGoy5iqDbDpGCziDmBmTJCoiD
	 q1Ey9W+/2cS1YzxWB/MZ1Wjlo46XlWRKO+80SjlX37EEG2Xc427I9JA0u1iPpMFPHOnHM
	 07A0P1eQblvRMwhV4cxnpru+cki7RGKPvcn8iW5Y7ygCU2J2PcReSjWKIrTCJDE8pcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606033;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=+azH0Kve7q3yJ0Ne77T/SnPs6FCbpV83YONo8gys6Qg=;
	b=3Hl/upIWqaZk5ZbLEdIh/3Gz4TbCp9tsYFJLHNa54I67zmQC1aZ4HqVRnkjje7UsFEoV
	 p4QXlpB0BOzTN05giSoDksCeWYSXN1WmP5pxDvLErph+aAw8nnkbR8U4ZpRNqLhpszmcZ
	 keMAjOetMOY0i5vceIQsB3qKrlMfrwfyEnaLfbvbmmSB0z7BVZ5FwnpRGJlS6tlFL6T5Y
	 7Z2R1bQdznvGhUdsZOlP9XdcsJdFTSDMp4OQf19o1PzAxy6rehm66zhPaJqfbagPv5bo5
	 PVBLWVB6KWURLZRx9Jgsj8epViBkvo+Ey6MlSsV7ne4YjyUuwP2UEM7p3+B08++QAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=g7wCAI7M;
	arc=none smtp.remote-ip=188.40.203.114
Received: from imap4.hz.codethink.co.uk (imap4.hz.codethink.co.uk [188.40.203.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0705E606A32D;
	Fri, 18 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0705E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=g7wCAI7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap4-20230908; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=+azH0Kve7q3yJ0Ne77T/SnPs6FCbpV83YONo8gys6Qg=; b=g7wCAI7MxoIIXNuq
	r0sKECbTSGkua8WeVASiAYQkZXkJch7bYHExTsX4/sMj+N+XfPGwgjuGMphPDGGnSdY7e0rXR6jJg
	HHBmNlaTiE+raa4W5O4w29Q+vfZYyy9+X6ELDZ0XumI3wbLV6jpPqHRgFoUvodBQaXv4bXvc9uxRM
	lhzXTiMoQRv6g9F0r+GUPg3s4NZCRIcmXpnG0eH8NXOzcKF6dDnFebTfG4Jk8qrN+YbhjHqsZsZQd
	RHjBQzXzDsi/INr/fsS8CP26JsZcoUMtMbNJbNsKpJkMQ21VD3kCMTH2Et+l0nlfVFDtCGXmnU5wL
	Q4EFrzHXjb7yWcE0kg==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap4.hz.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeZRI-001mv7-GS; Fri, 18 Dec 2026 15:00:09 +0000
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
Subject: Re: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to
 CPU affinity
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
In-Reply-To: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
Date: Fri, 18 Dec 2026 15:59:51 +0100
Message-Id: <179760599192.301634.10606704162483090902.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=589;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=28y3XY+tpOFzO6Gao14+rS/6b5Fn11D/dH+7KL/hiZw=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmxVr7Lm1q/vX8RXOFd3bF6YkR169Kq6iskej2Qe/fu77
 shfdwjuKGVhEONikBVTZNGtXdlYZ+806b6/gy/MHFYmkCEMXJwCMJGVZxgZHjYklFT9CJg7axXb
 lTsrZYqdE49kn2wxevbb4XNf6cs2EUaGJ8sS78bnh5qo2LNvq/3/O/hcz/WZ787KhPR+kDeeedu
 TAQA=
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Fri, 18 Dec 2026 11:13:31 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> Sashiko complains that the reference to tasks_cpu_affinity in "System
> wide settings" is wrong and was stale before.
> The sentence says that it would be ideal to run -rt tasks from a
> deadline server. This is the case since the introduction of the fair
> server.
> 
> Replace the reference to tasks_cpu_affinity by mentioning the fair
> server.
> 
> [...]

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
