Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617611;
	b=m97MYHZ0QrCy/wpaOGY4ynm04UXZP80slP9f+BJ+5BEJoF1cF/Aofp857V2Gw2RyqLOr
	 sYVb/14ezXfskxMQ7079dJ0cFvPq0v7EoQcBVrhSF974JuS8EUCkHiD3cYM2XTUqPW88b
	 g0SZ8Avs6kuSd0wtC2XAy4pF8BgPii6LUWrKuDTx1jzEYnBW4tlQxKOp6sag4CUl1PC91
	 +QalaOoLbgkErragQ6Jbu8n7wgMYt8JpY7mIEnGnoV+kRMYo4yIpIjEIOSFASMESvg/ya
	 RLHf1Wqxc6qMZ/tEtlhOn1Oqoz2bUUGZbp2RvCFVh9ns82Wv4qp1+/vvYcQjSXoE3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617611;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=3OsZxp+Q9m2UoC13exxU3n4j522kpSjFx+d/juIGiAx/ei9umq1eAdw8lSN/popngDC7
	 iVF4LSd8yCARcGoO/pTL819OhvE/vPUkjt3JsZsOe98fdFrynx8skvD7oUJKRIfbzJrps
	 iqnUQo883oOjspcSWvxSW0/s9riq1RQqHK5QwmDppb1lF7i33HybmL9zZsWW+l3bDc1j2
	 Gc+j8eiBU3KfLMD2CbzNjKNupFBbYljjvsbpLymGHDgAyDk/bdHOXvUSM5UBfkxNLOvW1
	 N2Wqmz7s7NPNEAob5+qT5sKDVc0iPJ/RYKkAK0fh9t+0TFT+jyWgVB3/GmRp3N0NshA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="V/sVva7T";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=baBcJVjV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FF0606A68F;
	Fri, 18 Dec 2026 18:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FF0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V/sVva7T;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=baBcJVjV
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797617609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=V/sVva7TfS7T5PyYuXsuywiC9DzLMsM/MhHgjVUqnRsWQ7KZH/tvZWt5+EBokJR1+3TYku
	Qx290f0iwiDtCGy2iSeXZoNEurQ36GZY9IHzhbEGgjmfZCwv0E231kjZ5NuK4B9jB9ukFZ
	TAtyxcK27OrCSY7lSBBkSNslrB9sHL8WkyRcRUu5zGa0qWuzAARsWFJA/NsswLMeG+F7kD
	75VAW3C1iv+ooVUKYPmm1G3G1NN37ES3m9+YcnYP1O/szMXL2yCeNVAKlnvF9+DrU5+moz
	3vVSovevwrWl/6y2pqKcMeWfU675YycAoPQpuAdoghmiJqGEOpBHwY0aQmhn8A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797617609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=baBcJVjVSwQyc2WEKTgJSZb9bA2ELj7W2ZlDfEFPmo8TbBYuB1tuFf8GjooUrhcrMqSx3L
	8qUVZHM9sWq69oAA==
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
Subject: [PATCH v9 5/6] Documentation/sched: Update SCHED_DL admission control
Date: Fri, 18 Dec 2026 19:13:16 +0100
Message-ID: <20261218-sched_dl-v9-5-df55d88fc581@linutronix.de>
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

SCHED_DL uses the sysctl sched_rt_{period|runtime}_us to configure its
admission control. It is used to verify that it does not allocate more
time globally to SCHED_DL tasks than it can theoretically handle.

This sysctl used to control RT throttling. With the introduction of the
DL server this knob controls RT throttling within a RT-cgroup if
CONFIG_RT_GROUP_SCHED is enabled. In this case the knob is also stuck
and can not be changed. So it can not be used for SCHED_DL control at
all. Unless to disable it by writing -1.

Update the documented "Default behavior".

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index c0555453b179e..204daeb73021f 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -664,12 +664,15 @@ Default behavior
 ----------------
=20
  The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equa=
l to
- 950000. With rt_period equal to 1000000, by default, it means that -deadl=
ine
- tasks can use at most 95%, multiplied by the number of CPUs that compose =
the
+ 1000000. With rt_period equal to 1000000, by default, it means that -dead=
line
+ tasks can use at most 100%, multiplied by the number of CPUs that compose=
 the
  root_domain, for each root_domain.
- This means that non -deadline tasks will receive at least 5% of the CPU t=
ime,
- and that -deadline tasks will receive their runtime with a guaranteed
- worst-case delay respect to the "deadline" parameter. If "deadline" =3D "=
period"
+ This means that non -deadline tasks would never run (0% CPU time reservat=
ion) if
+ the whole CPU bandwidth is taken by -deadline tasks. However, note that f=
air
+ servers are enabled by default and they reserve 5% of the CPU time for
+ fair-class tasks (see :ref:`fair_server_settings`).
+ -deadline tasks will receive their runtime with a guaranteed worst-case
+ delay respect to the "deadline" parameter.  If "deadline" =3D "period"
  and the cpuset mechanism is used to implement partitioned scheduling (see
  :ref:`tasks_cpu_affinity`),
  then this simple setting of the bandwidth management is able to

--=20
2.55.0

