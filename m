Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617607;
	b=Knw+wpRiLs+2I9W51fNMH3h1tfDNFwVajMO6A5uy4rilsfICdvi97Kcjes0F/4QMsut1
	 taldaUtRyqZLmJu72cT+zjZ+hcKQfgbOiA98RSUR5xfVqW/KnmMspBImkbUhJL5iyr8Xf
	 uOJNQNVq5T/6pXHV0qwSFQXgbwpaLR6jXQGIH9lP1mhToBOW8zkqFoOazCmg+Na1LcF+r
	 i/NP66gtJtaQF7dwjuGuWgByTyYuOM9VrEpgjggNAp7Gs7HNlqeocKH82dLmT79GWChpl
	 ICjIFdaKACZVCDjP0qUFSO/FtNk2cW78jRItHDp/nXx7hcylQDXf9qERgHumTds7BGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617607;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zf39QIgL1prwboMuboe2iqh4IyDENJ6iEHVbrY78UkM=;
	b=vD+p6GD5QzA96LedtOapd2ZrZpcg1nhQ+al0thjrgUpaIeACzcTuXuOnnnM2rk8iiVpf
	 wk1w2gITHgKeTJHqqoIQnburIH3fMFsa4/JNecWSGUSasmKNZEM8uoC+5Y7+Qe16V/Xeh
	 cGlaopIOqEKcgJE4hgP8X2FBn1pVHrXwuv/w+vz263npOWt7ajHjcPkesWjWPxjLK8Dyc
	 mNvYJlM2LbtTLOyPgkee70QCkxqfYKlid0I2M/n+VoxvAYNuowttnYkU1xT9y6RMhNJkr
	 0CbYUn08C69tFPXQmO5b3DR4aYy7di7B2YegAkVr1ggrEIIXPwggh7zSU6dGrBuWmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f2szEiUR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ObxTGjRP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B9606A33C;
	Fri, 18 Dec 2026 18:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300B9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f2szEiUR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ObxTGjRP
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797617605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zf39QIgL1prwboMuboe2iqh4IyDENJ6iEHVbrY78UkM=;
	b=f2szEiURyyndZEJw3Z8rxpuvs5dtNE38auKnBE2zUniEGGv7nAV2wC/m65t7zrjQ7/vJsR
	wBfTmDP3RXMNhVEZeP310oln+kGb4O1IxoURu+cDx2Xw7ALl1snhZPf/Lxo6NCfZStETbz
	TLYE4mo7hCRkPXTc9AUKgOR2s79MXv08U9s6LWOCtJOMvMj5llPp48NHkX4EbSATeuliAA
	7poZ+WtCS0sWWQyKBP81HU+ZcJGVvPoZe+nfppWwq0+8umf1HySNs181Iewm+ZSkgGSHfQ
	oVtMr9ktqCyVG79jAtSdsMNvBrgMed7TBaZHwTf/D5bBS1sEvGPI3XioQ46tFw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797617605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zf39QIgL1prwboMuboe2iqh4IyDENJ6iEHVbrY78UkM=;
	b=ObxTGjRP4Kh8dUNr7rPWIMSqkNBe4nVaoUbqylqQZyt8dwn0X2Qyc7IseDt8rYyHnFjybK
	4Fyzvqs2GrjbTKDA==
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
Subject: [PATCH v9 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
Date: Fri, 18 Dec 2026 19:13:13 +0100
Message-ID: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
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

The sysctl interface used to control RT throttling which is no longer its
purpose. It still controlls RT throttling but only within a RT group
which requires RT_GROUP_SCHED to be enabled.
Without RT_GROUP_SCHED there is just admission control for SCHED_DL
which is currently at 1s/1s runtime/period.
Writing -1 to sched_rt_runtime_us used to disable global RT throttling
and disables also admission control for SCHED_DL.

Add a warning in the !RT_GROUP_SCHED case if it is attempted to disable
RT throttling to let people know that it does not disable RT throttling.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/sched/rt.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 6320d095e0c38..734e2863f6f5f 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2855,6 +2855,15 @@ int sched_rt_can_attach(struct task_group *tg, struc=
t task_struct *tsk)
 #endif /* !CONFIG_RT_GROUP_SCHED */
=20
 #ifdef CONFIG_SYSCTL
+static void sched_rt_proc_warning(void)
+{
+	const char *msg =3D
+		"sched_rt_runtime_us=3D-1 only disables SCHED_DEADLINE admission control=
.\n"
+		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/f=
air_server/cpuX/{runtime,period}\n"
+
+	pr_warn_once("%s", msg);
+}
+
 static int sched_rt_global_validate(void)
 {
 	if ((sysctl_sched_rt_runtime !=3D RUNTIME_INF) &&
@@ -2863,10 +2872,13 @@ static int sched_rt_global_validate(void)
 			NSEC_PER_USEC > max_rt_runtime)))
 		return -EINVAL;
=20
-#ifdef CONFIG_RT_GROUP_SCHED
-	if (!rt_group_sched_enabled())
+	if (!rt_group_sched_enabled()) {
+		if (sysctl_sched_rt_runtime < 0)
+			sched_rt_proc_warning();
 		return 0;
+	}
=20
+#ifdef CONFIG_RT_GROUP_SCHED
 	scoped_guard(mutex, &rt_constraints_mutex)
 		return __rt_schedulable(NULL, 0, 0);
 #endif

--=20
2.55.0

