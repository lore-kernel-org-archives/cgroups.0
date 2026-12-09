Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817593;
	b=aKdFkEBgKWDuoaUzG5OdYrYW+854jdjA4eQiHR339aQmYCsBxC8QQ0zPhgW2Nz9D8Jgb
	 WzLpqgbVapIuxgyQNEA5gLaU1ThZiRLsJKIOQ0Evb2JS8NHIHbc5mHWAX/BWhmt80pXzV
	 beYxRdJ2f7wc9Awm2wPxNwy4FRPcT9QSF6h63T+DYIYqfr0/r66c4kpvRm7COdpIzkIff
	 la8FvjvgCpEtadoN0T93UgyGySBfu/toFzNYJURv5X+kJd3ie6vfKg1genkdXa62V4Tok
	 o3BEGta03q419JC+HshN23QEaRtYwygVr73a+RRweQjF5IXC4FszfX+Nx+Bu4bgms+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817593;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ah9UvSNHxfEqaR5ZnA1rai9eXld/AiHhAE/MLqu7H1A=;
	b=szaeR/Mcrz/w/fVJKxPeSSg0MzwXNHBuLUSFaljBWt8AZn8a4FZ4kV9Le0p3KwV2h5Cl
	 q8Dor9n1zl0Fu8q8iz0BaSvQ2HJ/jFjpkHc0X+l1kVN1A93kJzhgDaDf9/fREHKEgbxmu
	 sUt/z03gxZLaBw8vqisUNphmz/EdMaz6Sd/jpY9Xq3+WoHiLHGxWlvnGPPobrrSGBIuxF
	 /yqoWrgE34t//QXo1VUy2CC5DSJ3qd51b51Z3NS5R6XMgecpQcnN6T1uJOyfCzfqvsx/9
	 5RVrQHO5gAK01WDar0Osja2qdGX5i1dMPuQ958bUNxYT5GQ2SOFuAwE1ZPanYUq4zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g4YsSFbO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/Pwz67qz";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E863060A2609;
	Wed,  9 Dec 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E863060A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g4YsSFbO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/Pwz67qz
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796817590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ah9UvSNHxfEqaR5ZnA1rai9eXld/AiHhAE/MLqu7H1A=;
	b=g4YsSFbOLaL6Eruqtb6Ealln38zKZSgHCqYHue/RZpQTExs9IPwtyOJZZGlEfqb561Y0IG
	tmJM79x9kkghzt4iN0mR8bICvom0vzXWsFkPpzR9b5Y/DKdaa42M/o8gT5wgqj+ZmbDsov
	zVSXLmODvXhNtt0fzRd2jQ/BpOeWGCzScNfdLF87HhtMS7LETvUdqPzPFcAwEZHJpYMDkr
	V1/uOhEfGeaQnoRr7CHQtXt0PYGG8vsJhKrPl/2ckrZgElIbIaH36wuRAf4jHigyRRtPu9
	slHdteKNlei8QTZaukv6g9xmq2aK6cA4HnPxiMT+bi5Z3DKoNxBRPYqSS/SesA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796817590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ah9UvSNHxfEqaR5ZnA1rai9eXld/AiHhAE/MLqu7H1A=;
	b=/Pwz67qz31tDnZCilSJYkaMf8aCqRddZ6kyG35R+ed7J5xGYhaok0S49BB/6xtM+et11DO
	tnf/FRYAUH0BEfCg==
To: linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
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
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>
Subject: [PATCH v5 7/7] Documentation/ABI: Add sysfs-kernel-sched
Date: Wed,  9 Dec 2026 12:59:38 +0100
Message-ID: <20261209-sched_dl-v5-7-2a3fa8558f35@linutronix.de>
In-Reply-To: <20261209-sched_dl-v5-0-2a3fa8558f35@linutronix.de>
References: <20261209-sched_dl-v5-0-2a3fa8558f35@linutronix.de>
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
Content-Transfer-Encoding: quoted-printable

This documents the ABI of the recently added sysfs knobs:

- /sys/kernel/sched/dl_period_us
- /sys/kernel/sched/dl_runtime_us
- /sys/kernel/sched/cpuX/fair_server_period_ns
- /sys/kernel/sched/cpuX/fair_server_runtime_ns

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/ABI/testing/sysfs-kernel-sched | 43 ++++++++++++++++++++++++=
++++
 1 file changed, 43 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-sched b/Documentation/A=
BI/testing/sysfs-kernel-sched
new file mode 100644
index 0000000000000..dea64766de6f5
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-sched
@@ -0,0 +1,43 @@
+What:		/sys/kernel/sched
+Date:		December 2026
+KernelVersion:	7.4
+Contact:	Linux kernel mailing list <linux-kernel@vger.kernel.org>
+Description:	Directory containing information about the scheduler.
+Users:
+
+What:		/sys/kernel/sched/dl_period_us
+		/sys/kernel/sched/dl_runtime_us
+Date:		December 2026
+KernelVersion:	7.4
+Contact:	Linux kernel mailing list <linux-kernel@vger.kernel.org>
+Description:	The global SCHED_DL parameters. Briefly:
+		For a root_domain comprising M CPUs, -deadline tasks can be
+		created while the sum of their bandwidths stays below:
+
+		M * (dl_runtime_us / dl_period_us)
+
+		The unit is microseconds.
+		It is also possible to disable this bandwidth management logic,
+		and be thus free of oversubscribing the system up to any
+		arbitrary level. This is done by writing -1 in dl_runtime_us.
+
+		See Documentation/scheduler/sched-deadline.rst
+Users:
+
+What:		/sys/kernel/sched/cpuX/fair_server_period_ns
+		/sys/kernel/sched/cpuX/fair_server_runtime_ns
+
+Date:		December 2026
+KernelVersion:	7.4
+Contact:	Linux kernel mailing list <linux-kernel@vger.kernel.org>
+Description:	The per-CPU parameter for the fair server. Briefly:
+		The fair server executes fair-class tasks through a
+		deadline-scheduling server with a runtime budget. It guarantees
+		that the runtime configured by fair_server_runtime_ns is
+		provided within the interval defined by fair_server_period_ns.
+		Setting fair_server_runtime_ns to 0 disables the fair server on
+		the corresponding CPU.
+
+		See Documentation/scheduler/sched-deadline.rst
+Users:
+

--=20
2.55.0

