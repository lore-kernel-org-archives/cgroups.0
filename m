Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617613;
	b=02atd+2o2R1KqhzU5cXMudjViRmdCL0BrHjOU7d42Pw8Js6k0r5z+ByqaVgycUMYbcB9
	 xZKkW23PXWqos9AjCvqqEHWrThzwTjVlU+EXo02PZjzyVKlPFEuxFxjmeqU6zbXh/cWXn
	 K1G26XhiXkdVbI+sghwngwlXmOYaecfZsqJe3C877mFo6/cVjCmbmQIx8oB/U3pwzhKdL
	 qW2f5c1qj1bQOTgK57KWjX4LLbG/kqjhzmBkywaOlzDXuuuFkluJhZa58n1S2/cQ3w5ml
	 3Fguoo1iYVU0LqYk2KMMM0KEqFNHWFg7IxWy4PJFEQdXb82moXyMRCdfNaxePAZHT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617613;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=khxbPirM5jWlByb1zI5acOFRXJQ0rjnedAV/jfqNdL6cm0M1OBw8EE6Zr9shSHTvc0AT
	 HpgsjpllRBPo1S/l/Bnmb7m/PdH1awRihbVc6tH+DfbBikCVnygEOmVMVHAJTr3VHQJ1J
	 wiDCSDaJChgApmrYUovNbChcEVOKBaTnGKvn1XCxL/oeh1WnQ5tpMPIpU0X2YvXl9dbcr
	 iUIcdMv+CDhdTo5YllAHFd8YzqaqUqucNeJJlyTcjlLGqGXLexDdYHfzoyjQJK7wnP0cw
	 7bQ5AbVjNOvsknbJGi7ymvOR59P7pnLGUkWq98DFGu8Ode4zFY8+/7RlEpoOC8lv34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y8+FpV0w;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rvbI8Z3H;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD4B606A339;
	Fri, 18 Dec 2026 18:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD4B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y8+FpV0w;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rvbI8Z3H
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797617610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=Y8+FpV0wsBFZBhwtz6f2liL8BX2jCxCoXqPf03fzVumveAAnmbsdOuOShiSkDIY6/n9ZXu
	1574hUl94+69/RV10HqponXfiAOFwa0l1WBKjoAMWFLOw52Wc2iMPywDU3om9l5gWbADWB
	OFgjOrHIEbtLyVUiTwh6vf8Rgyk3/TPr0i/N2VQAbmgTJCVUrn9smcSXEKL9U0SYqvzZRN
	FOT2pbnO6P/9oPrrv6UgGXsmThQ/60Yao+vBcdMLQ3LBXOHlcx9jHVvFCcGOfz1XlAefQ0
	SxJPgOz/Hl0P8DuDvZ7xC7ILsm7cVxWdn7/5ZPpEOuH318KZNP9tVovhyQhPCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797617610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=rvbI8Z3H13uXvx6RhoRVMWOYfvwoKHx4zwpVh+7tS+Ry9p7CBSorxZjOiS1rolFdGKupud
	RXehHteqqtrTqTBA==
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
Subject: [PATCH v9 6/6] Documentation/sched: Replace wrong reference to CPU affinity
Date: Fri, 18 Dec 2026 19:13:17 +0100
Message-ID: <20261218-sched_dl-v9-6-df55d88fc581@linutronix.de>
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

Sashiko complains that the reference to tasks_cpu_affinity in "System
wide settings" is wrong and was stale before.
The sentence says that it would be ideal to run -rt tasks from a
deadline server. That are future plans as of Hierarchical Constant
Bandwidth Server (HCBS).

Drop the reference to tasks_cpu_affinity.

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 204daeb73021f..491f469186006 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -580,8 +580,8 @@ System wide settings
  -rt runtime. With !CONFIG_RT_GROUP_SCHED the knob only serves for the -dl
  admission control. We realize that this isn't entirely desirable; however=
, it
  is better to have a small interface for now, and be able to change it eas=
ily
- later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt =
tasks from a -deadline
- server; in which case the -rt bandwidth is a direct subset of dl_bw.
+ later. The ideal situation is to run -rt tasks from a -deadline server; in
+ which case the -rt bandwidth is a direct subset of dl_bw.
=20
  This means that, for a root_domain comprising M CPUs, -deadline tasks
  can be created while the sum of their bandwidths stays below:

--=20
2.55.0

