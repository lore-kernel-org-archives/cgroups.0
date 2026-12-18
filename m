Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617610;
	b=U9UqqrosbeS1JFAt6DQBoUYrOqh0Q5NCAN3vtNrtcG7qmLDmkvLCZGld4YbrMbZVjDkB
	 xN9ekVbt9V6V4clZ4rTJxCvhY9C6FDq+p87AyVMNtB3yc37aYpGFI94N9I0r0SCe1ZOAp
	 Ev08xlmGujwKCrFquODahsKmTimIZPj4GmBcEnjsPSyVRhRJJA6ijLJjIRGVlozA9pAhL
	 Pzvy+UXmPCeD/+xZ3C2lFZcN2QD4/eOWff91MyrjyCRTktBT4gloq7NtwMcUwhZobVMOm
	 9FenuiwervFagkJCFTpUjwYyBfkiyfXK+XPbASFD59R2b0QLf82eGsT18tNMGlZiZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617610;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d2QHyaHwgIX6MesWmU3N14ABHfr+1yvvejF6sVNH9zw=;
	b=WqYSKR+tO1Sa0ru3NIZ6rEFw9aoBoB9IKWP6EycKZT44S6Mv9vng43M3yv64TJuNQ7qZ
	 WmivhRIMlnsbCByqw9ecfdnUvHoavx3X08yXEpR2vh0pPvJov1j2dNRWCGQmYH2eVxt+g
	 r0+7rxzXLZ2JhS8utuDZXojR8zTNzPnKo6BV0EEmvd7lkUDlMKxmFdHFLVhCTm9oqRHKZ
	 NwpQvSyBfFaVRdMBtrzdXxKAdEG03lIBN4HS2MhMH0hYOSdawNM7phjjJC2iCyOlDH8+B
	 PfElDvPm7hb3c2Wkf1CbfYsRr9bZDfisV7W6f8MhTw84VorbZGx6rVPCGlBOjPZEAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZFBYvyMV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+pi7Nymb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4302E606A692;
	Fri, 18 Dec 2026 18:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4302E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZFBYvyMV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+pi7Nymb
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797617608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d2QHyaHwgIX6MesWmU3N14ABHfr+1yvvejF6sVNH9zw=;
	b=ZFBYvyMVHOE1HBGtww3kQO+cfO6aYHHcPwtYiUcSFO8GKzf/7XNA9KH3sgMhQWlbhcA2s0
	Pr/FDo9MbLoAX8AjW+gD87c0etdWgpWxxH/7Z5a2DA9uDgbWynux+mms+Vp3E464oiYf7p
	MPxdRjllYOiGsTSyxrPFFKRZKXXJWaZbFeKwsB3M5jWty4MKzkIuNoYrRWXvi9gAIMQxqf
	nIO08qCzOMN6M+muGYke6HoOuBzHtJGQH2LVUcJVLOJf1fRG9MaiNUbX10E6sUPekyh9Cj
	zFwuzw4VKhAgROlFtw/UJAr+vfeGTts9onBtFSWMe8TI040GXx4hAZ2Q+O99AQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797617608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d2QHyaHwgIX6MesWmU3N14ABHfr+1yvvejF6sVNH9zw=;
	b=+pi7NymbTScDYStBoSYLLdfXvwjMiIJW+nBYph55gt2XiosNJE8gGOf9jSj6/bKzxji6u2
	SkkkC0aL27c4l1BA==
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
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: [PATCH v9 4/6] Documentation/sched: Add fairserver to sched-deadline
Date: Fri, 18 Dec 2026 19:13:15 +0100
Message-ID: <20261218-sched_dl-v9-4-df55d88fc581@linutronix.de>
In-Reply-To: <20261218-sched_dl-v9-0-df55d88fc581@linutronix.de>
References: <20261218-sched_dl-v9-0-df55d88fc581@linutronix.de>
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
even the rt-class if needed. Add this bit of wisdom for the current
debugfs knobs for configutiation.

This patch was created with LLM assistance. Juri Lelli extended parts of
the document.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 51 ++++++++++++++++++++++++++=
+---
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 68de838db6a7f..c0555453b179e 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -559,10 +559,11 @@ Bandwidth management
  level.
=20
  A main difference between deadline bandwidth management and RT-throttling
- is that -deadline tasks have bandwidth on their own (while -rt ones don't=
!),
- and thus we don't need a higher level throttling mechanism to enforce the
- desired bandwidth. In other words, this means that interface parameters a=
re
- only used at admission control time (i.e., when the user calls
+ is that -deadline tasks have bandwidth on their own (while -rt tasks don'=
t:
+ they are throttled by RT group scheduling, if enabled, or by the fair ser=
ver,
+ see below), and thus we don't need a higher level throttling mechanism to
+ enforce the desired bandwidth. In other words, this means that interface
+ parameters are only used at admission control time (i.e., when the user c=
alls
  sched_setattr()). Scheduling is then performed considering actual tasks'
  parameters, so that CPU bandwidth is allocated to SCHED_DEADLINE tasks
  respecting their needs in terms of granularity. Therefore, using this sim=
ple
@@ -591,6 +592,39 @@ System wide settings
  be thus free of oversubscribing the system up to any arbitrary level.
  This is done by writing -1 in /proc/sys/kernel/sched_rt_runtime_us.
=20
+.. _fair_server_settings:
+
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
+ server with a runtime budget. It guarantees that the configured runtime
+ is provided within the interval defined by period.
+
+ Both values are specified in nanoseconds and can be configured on a
+ per-CPU basis through /sys/kernel/debug/sched/fair_server/cpuX/. Setting
+ runtime to 0 disables the fair server on the corresponding CPU.
+
+ By default, the runtime is 50 ms and the period is 1000 ms. This reserves
+ 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
+ tasks can use up to the remaining 95%. The reserved runtime is shared by
+ fair-class tasks on that CPU; it is not a 50 ms guarantee for each
+ individual task. The fair server reservation is charged against the global
+ SCHED_DEADLINE admission-control bandwidth pool.
+
+ The fair server runs in deferred mode: time that fair-class tasks get on =
their
+ own (and idle time) is counted against its runtime, and the server only r=
uns
+ when fair-class tasks have been starved long enough that the remaining ru=
ntime
+ barely fits before the end of the period. Until then, and whenever no
+ fair-class task is runnable, real-time tasks run unthrottled; they can us=
e the
+ whole CPU if nothing else needs it.
+
 Task interface
 --------------
=20
@@ -645,6 +679,15 @@ Default behavior
  Finally, notice that in order not to jeopardize the admission control a
  -deadline task cannot fork.
=20
+ In addition to SCHED_DEADLINE tasks, the system can run real-time tasks u=
sing
+ SCHED_FIFO or SCHED_RR, and normal tasks using SCHED_OTHER. SCHED_DEADLINE
+ tasks have higher scheduling priority than real-time tasks, SCHED_FIFO and
+ SCHED_RR tasks are scheduled according to their priorities, and SCHED_OTH=
ER
+ tasks have the lowest priority.
+
+ The fair server helps ensure that SCHED_OTHER tasks receive CPU time when
+ real-time tasks are runnable. It enforces a per-CPU runtime for fair-class
+ tasks and throttles real-time tasks when necessary.
=20
 Behavior of sched_yield()
 -------------------------

--=20
2.55.0

