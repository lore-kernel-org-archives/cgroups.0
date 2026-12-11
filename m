Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011506;
	b=pv/PB3wuWURanGzrWnY8d9m/YTC/I8dpOPmw4nYokA9NfGtMoKxOhqw4OujUabt7xkNO
	 cu80VjSh3kCXB/Z71xz3YtovQ+0Hsnea0ogkd5wzgZEfgKlC9ncXLk4eQagjQRM14O/da
	 0KUoyQssrfmW2xzxwn2Uqj0dbd/gqIN7RV9h+CLUK5aTJlHrjz6pSnXOvr6tT9WVXSf5W
	 SE5BtRZ1mlg4k4np6L+cj5NKvb15kdt6Te4i8fHtC9/1Z9w+TuujRanBHNPmKUpAP5D8F
	 j/SiS5fnr3PKrRvyuxzFGDDFHRMLqSo9stu6zdq5KrrFL0wXCecS1FKIxXBXat5PLCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011506;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=38KCEoGlB87i/QRh5Aaj7D+EsG5q9UTZQCfEJZ8A0ok=;
	b=mbHik85HKR6QwiTLLZJ6rMmrwLJxlOhYZHEHXF1cu01Qk0fQK5OdH94gLXB+yKpS2SqU
	 CeJPfX9h3sscMehxwk8SBictCXIhU6j/z5D/c1OxA9IE805VWep5rMl9f4jzhbRjQ7Pdz
	 FANrp/esZO6ox3J6Y9Q4sTuH8YAYK80wx4/zuRw/ewDVY13SaXdu3rBMZM8bSzmqBosvk
	 zZLFF19PfLRTwHU1uOGDDei1O9RbhJ0SYXI0uXGM33Tbb+/QIOby7mWTuPGVwVtXAPQsA
	 KXtw2FQX6hsh+EPzBOtMdwVbqNsdE7R5Sz7JnF7+APBEMK3ye8iAzBXqbarPnl7kIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PTWqv1Uo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bDDf7nlf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9AB60A2600;
	Fri, 11 Dec 2026 17:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9AB60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PTWqv1Uo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bDDf7nlf
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797011504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=38KCEoGlB87i/QRh5Aaj7D+EsG5q9UTZQCfEJZ8A0ok=;
	b=PTWqv1UoUoiHx5F+Y2FSUmSbu52+5eqMENITKZwqvUcv/Yq9F++iz8Lzlad7LF4wobZEwF
	jfzRj8SWHNGL6u8FqCR0sF5IEMf0g/oICIf2i2xkJSCb+rUlZDoW5CpIHifJxPurHepW/0
	5mRj4s/+eCpb9ap0zEeom/ig/PKxZZSSQ/6eqwyo4RAUUicFmYz9HaIFENesRaQvT6NyYO
	/r9H9b2XtKKkDPmafOl7CgqAbukG6J3wcwCmzdpVfq6uHpPF00ZBXJwnCXVfJyZQdtQpeS
	axM6vXz/1zQgcb1GwAvS016IyAZUh8+U8laaGMAid4rP/6qypvKtk1zB8SnofA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797011504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=38KCEoGlB87i/QRh5Aaj7D+EsG5q9UTZQCfEJZ8A0ok=;
	b=bDDf7nlfu4Aq4/wq7ssZIsTVIVafkOU7IYiiXtOSOEAe6qCn65pL7w+Sci79UXGf17fbZt
	k6JLipGhOdIsbhAw==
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
Subject: [PATCH v6 7/7] Documentation/ABI: Add sysfs-kernel-sched
Date: Fri, 11 Dec 2026 18:51:36 +0100
Message-ID: <20261211-sched_dl-v6-7-0ccc98cd8c98@linutronix.de>
In-Reply-To: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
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
index 0000000000000..192c286f4a231
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-sched
@@ -0,0 +1,43 @@
+What:		/sys/kernel/sched
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Linux kernel mailing list <linux-kernel@vger.kernel.org>
+Description:	Directory containing information about the scheduler.
+Users:
+
+What:		/sys/kernel/sched/dl_period_us
+		/sys/kernel/sched/dl_runtime_us
+Date:		December 2026
+KernelVersion:	7.5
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
+KernelVersion:	7.5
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

