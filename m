Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265777;
	b=EnK/Io5M8sPUjLdnsM1wdhFFgfw2pz7tVTWR8of/Izz0JIVmmYQ+lrF6TPipV5v74paH
	 i3oeFPU6XRBc8P7W65xZtzut9NM48b7YJL03GffeYf3FhUuaYsVJ0YvOw0e4HCCIVP8/j
	 XW4uPUtB6hO/jNI9KMPnyOV5Xa9XO+t30Qpjr67qiATuuF/QUrAba86yc2ZdAi2vxCbK/
	 L1lctZmWLMhFSELUmzeNb/qxRcnzp3S/P/c7wYy/issZfBSyY/9oHw2SpqjGHBnpfERBy
	 wWxkV7y6QdovLTb1abV32wBD31JNi11N4pU7wRKA+doeX/9Unt1hs9u9c1OIlphbFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265777;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+9gHEWD8Bdw6+il/aAKLA/nt+AOkDK6go9ua6UFjNH0=;
	b=pu/qEzad4C1h36xxhte/otz6j4p6ZHdEOkQATwX4I2yBvjEpPlkwFLkCIlrU2bpD/8yp
	 igOpdo3v0qVWcwNGDqmulwJG2eUg0C1DqCa06Cu4TU+56ZpXKp4RWWrXsYbpdADjx7Xiy
	 ns94Rw3AggDojHC6E//HuT36HuWwuE7DAhGFM07tUFi4+3+GGvEJrF0vwhp25Hd4B3IFR
	 UPw3CIKQ9+jSqhLoJkSL3Lii+k4Gou6Kow4YYTSuzqYptGdIIBKbsHOX/ug4gU1grfmSC
	 UDBXPZXeDTKQdCqtVjCbhetPKbYIn4h2WguyWCRfZXfhNbwH36MfT4iqaW96PbU14kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cfAN4ycI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=j12KoNXj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB77606A696;
	Mon, 14 Dec 2026 16:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB77606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cfAN4ycI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=j12KoNXj
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797265773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+9gHEWD8Bdw6+il/aAKLA/nt+AOkDK6go9ua6UFjNH0=;
	b=cfAN4ycI4WPCjVE4yCe07WaZ8BEhb+P2jB6IdqdS+VJM4Qqp0MBjdS8TEeg+maa7LDmLPD
	GcDhkHqr38pgn224bnkKJXCoNaE68h0M5aVgetT3QCXMKmP4ZF0gWHblcXUvu7LbQdq5e/
	Ech2TV1OWtlWYFfrqMguIR1cS1ffjxkyofH+pCRDd8Les4nFOEb3HMZm54dJucJXIw/WPd
	v4FbQmC1hJurbG+L4RhlF/EUKdi+VlxsT1GBQCPYUEr0V+a8HH21LmrY2oL3Y19ltOwz9f
	bVdDhaqUDXKSCNH/aqL2rhqMaNGmKr4K1dIfDXum/1lNW3qNc28ERS38xHr5sA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797265773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+9gHEWD8Bdw6+il/aAKLA/nt+AOkDK6go9ua6UFjNH0=;
	b=j12KoNXj/UoCuUcqHivt8S7gklrucoOGSTjRb66dHoSIrvYBQ46dG5N/jTiJxcPNucEC31
	gPSmb7rI/IOIvKDA==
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
Subject: [PATCH v7 6/7] Documentation/sched: Add fairserver to sched-deadline
Date: Mon, 14 Dec 2026 17:29:20 +0100
Message-ID: <20261214-sched_dl-v7-6-7f8335bb9521@linutronix.de>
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

The fair_server ensures the fair-class gets CPU run-time and throttles
even the rt-class if needed. Add this bit of wisdom and the recently
added sysfs knobs for configutiation.

This patch was created with LLM assistance.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 47 ++++++++++++++++++++++++++=
++--
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 1d09553bf7d9a..dc00eced4c914 100644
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
+ is that -deadline tasks have bandwidth on their own (while -rt tasks don'=
t:
+ they are throttled by RT group scheduling, if enabled, or by the fair ser=
ver,
+ see below),
  and thus we don't need a higher level throttling mechanism to enforce the
  desired bandwidth. In other words, this means that interface parameters a=
re
  only used at admission control time (i.e., when the user calls
@@ -586,6 +588,38 @@ System wide settings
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
@@ -640,6 +674,15 @@ Default behavior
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

