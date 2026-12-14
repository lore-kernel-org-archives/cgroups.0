Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265777;
	b=Y2XvHVqyqUAsB3Ir5+JxFivqwq+dN9mjFQW3nh8kfl7mPeU+aK9Dbc38J4UsOoVm9p00
	 MmZVvK5yONWmw4rkFxjN9KmkNLFLnjeDF/ojpGweUD56JmG02PLodWb9ZcGo6u5swM+Xo
	 MGeoZnhaxgmGJTkPNJiSd2EpJZxuC+afQtWf94NiwExoNAEDGHdHIY9T+7WWPhnZheXHO
	 BLje/OS8RDAW/n4RC5cI7ePLABE6+woten/Z8Zl2qpzD3PR0lCWy9wrLr8Zte61lwBgQE
	 f0u/vyZd1B9Q8TLe5h7FcTORFPHKNr44pz7tTM9ukvOs2PoXmnHU9PetT3x1LtjZorQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265777;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oIwci7odvga7Rs8aWur2HhvqlwWiBhA98KXAD4bCXAI=;
	b=i4KxnaTIiUbrnKkgrUYX6ClAOqFuEJxL33bbkz8sHU44qI2kELfShyozhSmjii5PRJJz
	 26CXwcz9wPTtsRyBwYiU6d7efEfXeM2UFvM/FJFfjXTJMqmZkLcWydIpVmS9ElYA6i3qZ
	 J7xfruQvArYvdg83GHWRjEYjhhjRbw8Weau5eL+LmI9OPiYzZPO7370JhhyulQE7007sh
	 9Ym8cPJbnxAJkp+ChcXOSn4wc5knHpGkXL5KxWfuVw/AAeyjrQPPQ1NNqys3+tQIw7wYi
	 tDmr/8zJJdFwD7UUnnfwuqrFoG33kkKLM8nNUEJ+UO/7XzPwSBl7U4fisnPUpmObgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pJFf6iwv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iHrzL28a;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7039D60A2608;
	Mon, 14 Dec 2026 16:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7039D60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pJFf6iwv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iHrzL28a
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797265774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oIwci7odvga7Rs8aWur2HhvqlwWiBhA98KXAD4bCXAI=;
	b=pJFf6iwvxEfsEaA9EkFe/N19nXFu7yI1jaJ9qUL3NStARECw8/DM4RwawRk1sMMcT2crUI
	gu6OHek5nDbcVQsxScvpIPynRK10/UjiFkb7oq7TL/sVbJ1+/O2YswuRsKp45H3TdvTyjN
	5L/CeU3pIJY0sg3TYFZ+DEw2nTdXmRx+1HxoPVZGxOCpi2WFez9qwHgbMEy0HqfJhCK2og
	50hkVNXfM6VkcBmkseWFhav8KmJRa6LvO3c9sWxkZQ3yg0FpqzMxQp2vnstZJR+UGX+FR1
	mIYtT/uhx1uWlUB2yZEjaQqiRWH3+0Mwt5rn3YcjHbIOB8wcFhPgjMl+94na6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797265774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oIwci7odvga7Rs8aWur2HhvqlwWiBhA98KXAD4bCXAI=;
	b=iHrzL28an59NZt0p3kE83GzTHIGtJ1ucxljBTsq4+gF49KMhl/K8mkl07CBIrYE+SkjfRE
	HDcsYJnDRO+D7dDg==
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
Subject: [PATCH v7 7/7] Documentation/ABI: Add sysfs-kernel-sched
Date: Mon, 14 Dec 2026 17:29:21 +0100
Message-ID: <20261214-sched_dl-v7-7-7f8335bb9521@linutronix.de>
In-Reply-To: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de>
References: <20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de>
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
 Documentation/ABI/testing/sysfs-kernel-sched | 42 ++++++++++++++++++++++++=
++++
 1 file changed, 42 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-sched b/Documentation/A=
BI/testing/sysfs-kernel-sched
new file mode 100644
index 0000000000000..f4b2e081a5746
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-sched
@@ -0,0 +1,42 @@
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

--=20
2.55.0

