Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265774;
	b=dhGKncx5GU4XDZ4jlJ4Nh2XuB0fmo8LxgLK4qmkaD+9Guw1Mom+JmIRO59qB8RSGu+Tq
	 0xR/MYZ1QIjLDb0jaMF9mBGRCLsMW0oZaRLa9qFYNNF8ZTvqMRd90uhxoQcFMyqcoPKrn
	 mTJ6+O6pt/SKL+0wfrv3Bd0SLGU3+HcbB+/1wAhCKWOGMAesJhFURDBXTs3D19Dq7/Fpp
	 Ohqajvq8HurbQQcN+IE3XURhju49yUT5BHxLdIU1gincWnnovzSm8MgkHG3+c7OWxezzx
	 /9t5vM+RXwdNzZbZs+ElXi1nqb0y8MULeep3bn9l76fPBQJiwEMVqTyMsov3Z4LKyhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265774;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vA3/843snAFqQ5P65ygA3NqQ1C4yoOs1yts6/A3nChQ=;
	b=bC+pV1r/BidyfTlwsRVhYh7S//plRzsbNekzC1vS/EXintTxwDOAXy4J85s8iFN6CQ04
	 9JXZE27aJ6NtDmo9fosxvvxAOeN9jO0CDoYy4wmF0cnZoZrHevtnInVMac9wa9GCRuIZr
	 QyPdk2Cr6zmiKeVsw/Uznoj0HgQ6/o5QIcBQC4eY+3J6htgYGIC0zbTT/mpGgCdSi3k2m
	 FPd5lWygRurBSS2Az94/K1y1F9jJpOTgYp/I1LavByW0VFDQlmdUKZuztCoEM7A/tAFpD
	 d0+mz+QKDFvZ6e447q5UdO87wCKL5hBgttVdmwY9ZcwnC4qd2lbE2MydEpTzLJvsgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4t3S9Neb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=B6+8DVLr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AA1606A688;
	Mon, 14 Dec 2026 16:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AA1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4t3S9Neb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=B6+8DVLr
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797265771;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vA3/843snAFqQ5P65ygA3NqQ1C4yoOs1yts6/A3nChQ=;
	b=4t3S9NebosmjGIGx+UJNMZT7SJ+HVHjaTQVPc3//0iu4ITGct58WYxWsLf0HytH+paz8ki
	vDHpo7X1lc49Szbh1Xx8Mo79tRlvTXztOzVO5bljqEeV+6E+6x35qz6yJ7q0uvFcdq44nM
	Xd9MLgO63HmktVpLXnWej8lqF50mkrNsBUpt+buOpvD5woTk6l+HqElOp32tG77A8jkGkF
	9w3oA92YRQvk37Nyg7ArvHWihsgIBCUEfx7giWA0Pu9y8Ilm7eAqkau+IFyy2ZH6pdED35
	gJHNo/SFh4g2ZfEvyasxfhumdkGOtikJ/s4lxpfjotqQg0o1q0aBGelyzZkEuA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797265771;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vA3/843snAFqQ5P65ygA3NqQ1C4yoOs1yts6/A3nChQ=;
	b=B6+8DVLr4gi1ayQNImE+L3kWHp4nzQH8h+4QNvVHl8iIZDvZRffaJqbHyHNYDqIYYzrosw
	/eQdKE2ZbtkYXPCg==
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
Subject: [PATCH v7 4/7] sched: Issue a warning for sysctl sched_rt_{period|runtime}_us on !RT_GROUP_SCHED
Date: Mon, 14 Dec 2026 17:29:18 +0100
Message-ID: <20261214-sched_dl-v7-4-7f8335bb9521@linutronix.de>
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

The admission control for SCHED_DL has been moved to sysfs and updates
via proc are mirrored to the sysfs interface. The sysctl knob controls
RT throttling within a RT group if RT_GROUP_SCHED is enabled. Without
RT_GROUP_SCHED it serves no further purpose.

Add a warning in the !RT_GROUP_SCHED case to encourage people to move to
the new interface.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/sched/rt.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 9194f445270ab..4f8ce8b9d54f5 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2866,6 +2866,18 @@ int sched_rt_global_validate(u64 rt_period, u64 rt_r=
untime)
 }
 #endif /* !CONFIG_RT_GROUP_SCHED */
=20
+static void sched_rt_proc_warning(void)
+{
+	const char *msg =3D
+		"sched_rt_{period,runtime}_us only control SCHED_DEADLINE admission cont=
rol,\n"
+		"now also available in /sys/kernel/sched/dl_{period,runtime}_us.\n"
+		"RT throttling is done by the fair server, see /sys/kernel/sched/cpuX/fa=
ir_server_{period,runtime}_ns\n";
+
+	if (!rt_group_sched_enabled())
+		return;
+	pr_warn_once("%s", msg);
+}
+
 static int sched_rt_period_handler(const struct ctl_table *table, int writ=
e,
 				   void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -2887,6 +2899,8 @@ static int sched_rt_period_handler(const struct ctl_t=
able *table, int write,
 	if (sysctl_value <=3D 0)
 		return -EINVAL;
=20
+	sched_rt_proc_warning();
+
 	return sched_dl_try_boundary(&sysctl_value, NULL);
 }
=20
@@ -2912,6 +2926,8 @@ static int sched_rt_runtime_handler(const struct ctl_=
table *table, int write,
 	if (!(sysctl_value =3D=3D -1 || sysctl_value >=3D 0))
 		return -EINVAL;
=20
+	sched_rt_proc_warning();
+
 	return sched_dl_try_boundary(NULL, &sysctl_value);
 }
=20

--=20
2.55.0

