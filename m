Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011505;
	b=f21zR8uy9+X71vq5v7Ce7gFFSOq7US/tPTf63+pE0yW1YW+ItUCTpdGzEZOcq0urmkUC
	 S9b4NocsWkv5jlUtu8CAZ2lx7TJCfsfzBXW6a3bJAEswShFUVl4Iv8YANfgui5E3v4h2P
	 XVtZZZAb+VQBZ/Awo4uHmdB8gKFen7gmHo9cs8LmkS25jRWv2LMVC+pHruU0Ol92v9ufS
	 WGR+TJVzPJlHUUy9T/Z78+0DSlAK5TI/vf71Dpzx7ecGD1DLYTuDo4foWOdlvfO2QE82T
	 DNenXswEFILKoc5j5itUlsR+3EH+HBSaUg89ccNokrLPgB8GJD5Py500J8e0mNJwFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011505;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8ntM334C7gGXO2EcA29Zd/61OIkpqpry2FUNYNkqeaY=;
	b=eOyJy3fYykjvWyVuZlIbNS3+jjVyJnefUgGaUUUPUYibuxoHGakZjzxXZzURn7qlynDJ
	 VEEGxwiSG5mG5Y7kXpOH3V/P+0WY3dibl80ctEDa4jzEjqo9la5o9TUzZCJFe1uAjCOt8
	 TYX51Ljr+v4sCOaf8LI+Tr2069f/w8F+o3JIXWYDqrD6dQcjFw6EIJldPriIM4yWNjdIo
	 zMCjK8BppShUGxMT+Z25EfDUELmZ8RT0N5LjQZIByC3zQ+aSb6tBVWI4luZGYGYk7KYfC
	 glRqyITVufEWofge7h43vsikzJBNV/hXKKzt2k36hU6bsZ6gcVUgjiLHKCrFAxemSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=waiP+kWB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GZDAhPaY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAFB606A686;
	Fri, 11 Dec 2026 17:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAFB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=waiP+kWB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GZDAhPaY
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797011503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8ntM334C7gGXO2EcA29Zd/61OIkpqpry2FUNYNkqeaY=;
	b=waiP+kWBUo6zKjJVr6UvNZw6RJ4FDFLDfAogikYr8QuCoQG+Qw81b1e/7Z9VQyh+d/owkd
	IKmJmdCTyo0Qd9EmZdBm+3FXOr/QlUTCQ0xJo8ngqcUCHqvhfYdb+WaQBwHtLANhbgOrYE
	tOQcxCwTdEhkv/PGKQS2P8aTEJwIO9UQ+Atxh1ZAIkfbMyg1/W61VzUquqwY8pFlQXO9Uo
	yBOed4ywYMS/1PaPNq/2H1Hv3MEkUbe1xudYvKmgPRAR+Vh+mYKFwuBIVz7anSKyQz4ezB
	col40Bs5TNiEAk4A1Davu88+WX/lzyjP3c/bl+NN1dsXj1i46cuJzUBy23b6wA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797011503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8ntM334C7gGXO2EcA29Zd/61OIkpqpry2FUNYNkqeaY=;
	b=GZDAhPaY6jRoDvygTgk/3d+E8DrTL0N23Umgj31LqrGmbi8f1tYyJKKnhO+isbKncv3uZ8
	V7ygIbDLfQnjW5Cg==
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
Subject: [PATCH v6 6/7] Documentation/sched: Add fairserver to sched-deadline
Date: Fri, 11 Dec 2026 18:51:35 +0100
Message-ID: <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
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

The fair_server ensures the fair-class gets CPU run-time and throttles
even the rt-class if needed. Add this bit of wisdom and the recently
added sysfs knobs for configutiation.

Assisted-by: LLM
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 40 ++++++++++++++++++++++++++=
++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index f863e6069c100..5ac22f810c5ca 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -552,14 +552,16 @@ Bandwidth management
  to -deadline tasks is similar to the one already used for -rt
  tasks with real-time group scheduling (a.k.a. RT-throttling - see
  Documentation/scheduler/sched-rt-group.rst), and is based on readable/
- writable control files located in procfs (for system wide settings).
+ writable control files located in sysfs (for system wide settings).
  Notice that per-group settings (controlled through cgroupfs) are still not
  defined for -deadline tasks, because more discussion is needed in order to
  figure out how we want to manage SCHED_DEADLINE bandwidth at the task gro=
up
  level.
=20
  A main difference between deadline bandwidth management and RT-throttling
- is that -deadline tasks have bandwidth on their own (while -rt ones don't=
!),
+ is that -deadline tasks have bandwidth on their own (while real-time group
+ scheduling has throttling and real-time task have throttling via the
+ fair_server see below),
  and thus we don't need a higher level throttling mechanism to enforce the
  desired bandwidth. In other words, this means that interface parameters a=
re
  only used at admission control time (i.e., when the user calls
@@ -586,6 +588,31 @@ System wide settings
  be thus free of oversubscribing the system up to any arbitrary level.
  This is done by writing -1 in /sys/kernel/sched/dl_runtime_us.
=20
+Fair server settings
+--------------------
+
+ The fair server ensures that fair-class tasks (SCHED_OTHER) are not starv=
ed
+ and can be scheduled even when tasks in the RT scheduling class
+ (SCHED_FIFO and SCHED_RR) are consuming all CPU time. It replaces the
+ legacy RT throttling mechanism, which was configured through the procfs
+ interface.
+
+ The fair server executes fair-class tasks through a deadline-scheduling
+ server with a runtime budget. It guarantees that the runtime configured by
+ fair_server_runtime_ns is provided within the interval defined by
+ fair_server_period_ns.
+
+ Both values are specified in nanoseconds and can be configured on a
+ per-CPU basis through /sys/kernel/sched/cpuX. Setting
+ fair_server_runtime_ns to 0 disables the fair server on the corresponding
+ CPU.
+
+ By default, the runtime is 50 ms and the period is 1000 ms. This reserves
+ 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
+ tasks can use up to the remaining 95%. The reserved runtime is shared by
+ fair-class tasks on that CPU; it is not a 50 ms guarantee for each
+ individual task.
+
 Task interface
 --------------
=20
@@ -639,7 +666,16 @@ Default behavior
=20
  Finally, notice that in order not to jeopardize the admission control a
  -deadline task cannot fork.
+=EF=BF=BC
+ In addition to SCHED_DEADLINE tasks, the system can run real-time tasks u=
sing
+ SCHED_FIFO or SCHED_RR, and normal tasks using SCHED_OTHER. SCHED_DEADLINE
+ tasks have higher scheduling priority than real-time tasks, SCHED_FIFO and
+ SCHED_RR tasks are scheduled according to their priorities, and SCHED_OTH=
ER
+ tasks have the lowest priority.
=20
+ The fair server helps ensure that SCHED_OTHER tasks receive CPU time when
+ real-time tasks are runnable. It enforces a per-CPU runtime for fair-class
+ tasks and throttles real-time tasks when necessary.
=20
 Behavior of sched_yield()
 -------------------------

--=20
2.55.0

