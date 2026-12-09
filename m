Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817592;
	b=RhKg5WU3W3/TaRTy+nqjF1AF4u3x+i8nMnSHXNIjW5cGg5PNRKqL5TRC+/guk3Dbsqy0
	 sYZxW7KFRJ6NLLZ/IBy/jyoaK71/ThsmEosY8puXo0YbCd/DozfDNSsV7FF3DflxwNs9/
	 q20tRdhpA/DHWtqY1KWJW9jt5X1KM4Sw9oRz6FVPIdoiyubTTmcz41SUqDwdHnGt/nJ+2
	 CUjklnzBzJGuulWPLmM9yyuh9e7L15VsbjFqhWvB6HwRkg5DIsKJbfgPr2rFUERrYQHj0
	 74QjGECVW1Rrnn6P3uW9HwYGl326qsLS1gBoGlRY77Dr5MVZyE33W9Bvp/NQUPJQr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817592;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7mdcz1hz0vOHoP9dJWnugrz7GdAKZKTbUX4hMgEggUk=;
	b=XfIqJhrzBAkFSet4YSSMRuxdbXzV09bKoAKBGk4AvLIu8iVN0Jjzr8ZnIVWvileLux+i
	 OIhAtXTEC8zrvkM/1rjBXnEU4Pd/2khtHHZXyScMyaW7BySo1HpAmVql/rknvUfo1vDhc
	 1WKzFVZKx5Pc/c3VbwDZ3M7Sl5qDGMrEpHwCXEP2cXBf6PJAo+5wo8ghSaoSIkMSyacBj
	 j4kTAwWx3Kt8FtlskXll0uNail46r/exsZkdXP5mYkdq3jlLe7H0fcZvpJigsxDXWV46v
	 HHdKmhpSGRi75/dLe3AIuWTn6rXVL/Fka2saiY2rm+uP6NRM0l266uu41bpnDUQNofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B2SwsLJb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GC8lUfWT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D52E606A33B;
	Wed,  9 Dec 2026 11:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D52E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B2SwsLJb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GC8lUfWT
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796817589;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7mdcz1hz0vOHoP9dJWnugrz7GdAKZKTbUX4hMgEggUk=;
	b=B2SwsLJb8cR0l3xbllXrInsmE2Gdj4BjE+c4DNNeVEo1smX5YJzAa45H5xlFGxCSeJ+l9l
	PCTuNrbrL4QhNfR/XytMVXf8Jq4hCB4i0RhzY8xuSOyU7FBy8RMrDInlZofiN3aIBhoUSQ
	Q9Rmsol37mzivX0BMMuyfe5MziqsSLRCqTI7y42/oC8Ulbpg3kA/djD4fOGCtZtixsuBhY
	sAz68GUCwfaUSA/xfk4+waEEberISFAzMVuhSI23tEHAJ6IMyto7ItfAw2JVTHS1Y2EKNy
	18ISJgPgZbGcNnahuXHrMETOWELXPkZzoV32zjUbCsNI/PbH5A8qAHKPir5XAg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796817589;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7mdcz1hz0vOHoP9dJWnugrz7GdAKZKTbUX4hMgEggUk=;
	b=GC8lUfWTdXpgSD9oNzurYwItpQMsXCKDgI0B178LkY/RDoVgEpJtPIWkH+8VxTyMysAIU7
	KafPcHmPrdn6i6Dg==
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
Subject: [PATCH v5 6/7] Documentation/sched: Add fairserver to sched-deadline
Date: Wed,  9 Dec 2026 12:59:37 +0100
Message-ID: <20261209-sched_dl-v5-6-2a3fa8558f35@linutronix.de>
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

The fair_server ensures the fair-class gets CPU run-time and throttles
even the rt-class if needed. Add this bit of wisdom and the recently
added sysfs knobs for configutiation.

Assisted-by: LLM
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 832e68d743273..c3d8cef7ca768 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -559,7 +559,8 @@ Bandwidth management
  level.
=20
  A main difference between deadline bandwidth management and RT-throttling
- is that -deadline tasks have bandwidth on their own (while -rt ones don't=
!),
+ is that -deadline tasks have bandwidth on their own (while -rt have only
+ throttling via the fair_server),
  and thus we don't need a higher level throttling mechanism to enforce the
  desired bandwidth. In other words, this means that interface parameters a=
re
  only used at admission control time (i.e., when the user calls
@@ -586,6 +587,25 @@ System wide settings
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
 Task interface
 --------------
=20

--=20
2.55.0

