Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588823;
	b=0GElDN0EgreymhlZDkYd6/ToeFH/qsnSTP7bmp5jKKbR0jz3xJWPWfi519E/Y16DIItX
	 4Se5ksrPpQAq3rfNpxBFyYGP66+yH3C76vG9Utz3F2BwQJqkH0N9VrhcpkTozvO0qSX+4
	 ybOYD1JPgtJFsPXOqfmtw/Un7Rk09AWKtyTxPM8JG00F3uOJjhdfzJAfWTIJrPUXyGyvp
	 7wBL7xPV5+6A609smYM21w/Q2xXtQH0n3TBpG4LAP7Uex6JAgffEyt1XFALwVLTrdsccF
	 msaWCKvND9XC/hCYd6oNzjnBzB9KZM04++rJs3WjmC13iZzwsugWhgh1BTCudIgc+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588823;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HVpxJUmuQvFgUOIWbyQOlUxvM1V2f41+xi23OriRrA0=;
	b=2/nzJr8pKNYnsyrHEwY4NzmWWTJUtQzj7q/P62kM+tPCOW2qQ31KjqrDaf1KO7MEDcsp
	 4x6yXWMQuuhebVqwT5ymIuTDGRF8ZolmcoEUPeUtQIy6XpKJHtfGdopHDJDHsjhyBZH+e
	 Yd8owanVfF/K9YIxvxT7gmnuO6XpgFjVxVZXgNgQHGgw0VoI4+AtQCVx4xoad6a10UkjR
	 r5mV0drKAVsA2k6J2y/AfTcl8UrjhH1cwDD6AOEn8IZIfSwJRIyw07J/z/2fbYpS2Qzhj
	 9jlPcKI8+W9bEgy8ur3zntICwTjIaehedBPkGdeLzl47QdNeqcLdliWfDdszumEB7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=32Na1LiS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oFk7lmAd;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD72606A33E;
	Fri, 18 Dec 2026 10:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD72606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=32Na1LiS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oFk7lmAd
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797588821;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HVpxJUmuQvFgUOIWbyQOlUxvM1V2f41+xi23OriRrA0=;
	b=32Na1LiSaxz6E4UpKkBlen9L7OLOO+Z2pn9zKlLnGCf701liRP/QU0kbiJ+eEbpapPxaiQ
	RdVDsktXYTTKkeXhN9YCx6wtW4zFiyLpWPGqppZJ3oJ9q/duObX31YSHD2ty2bdi5fVQcC
	+dNCXFYOfZ2b5NV1xBBheaiHU6vZ0NXqs3kjBlQOuWQPFld9a2vc7Za2WKuDJjMslC6bJ4
	ifG+7L9KZs4KqqhZoDuH2ZGc0m1PEnzfi6TQ7VQRpC/FEHwY1J5wHIE0h9/IwhBlw7wYtP
	Q829ozGfhwKW+8qB3Brl3qFXtbnyGy5aFYgQmPrJF/NNgpiXZcI9vgfmF7YH/Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797588821;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HVpxJUmuQvFgUOIWbyQOlUxvM1V2f41+xi23OriRrA0=;
	b=oFk7lmAdEfJuWpyZV846cI/pzx8Cjy+M2X/NgL4xdFTv7ylMB7Zbhfywac6/KfCam4HHU7
	xfS50QwME8NO0+Dg==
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
Subject: [PATCH v8 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
Date: Fri, 18 Dec 2026 11:13:27 +0100
Message-ID: <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>
In-Reply-To: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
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
 kernel/sched/rt.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 6320d095e0c38..c040e7d0bac47 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2855,6 +2855,16 @@ int sched_rt_can_attach(struct task_group *tg, struc=
t task_struct *tsk)
 #endif /* !CONFIG_RT_GROUP_SCHED */
=20
 #ifdef CONFIG_SYSCTL
+static void sched_rt_proc_warning(void)
+{
+	const char *msg =3D
+		"sched_rt_{period,runtime}_us controls on SCHED_DEADLINE admission contr=
ol and\n"
+		"it has been disabled.\n"
+		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/f=
air_server/cpuX/{period,runtime}\n";
+
+	pr_warn_once("%s", msg);
+}
+
 static int sched_rt_global_validate(void)
 {
 	if ((sysctl_sched_rt_runtime !=3D RUNTIME_INF) &&
@@ -2863,10 +2873,13 @@ static int sched_rt_global_validate(void)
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

