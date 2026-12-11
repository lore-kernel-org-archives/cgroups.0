Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011504;
	b=oXMigwUGxPnDM7RVWU+okvKqBK/tgbGzkLG0LEo5p3NxvAF/xMo8/reqhGLe/afx4uYh
	 6xWqN5QfGEI8UezXhhptQSUfnk3eJ0THJUsHCDiQ+lXUMeK9gUm/LZI7qlqCBo5S3B+8A
	 XaO6njcz1b/vudnnj4NYoW32YJve71YmFlo3niRM76xmvQo3/lHBDMUUHITeO13gAyLW/
	 B8jwY5BTzkVASs/GLjl9UT/xTkzn6mCrJJlOQw3/wEMWL/PBdkTEzF0C0vcyea92cFizD
	 uqTI5HOEFjz8uXBldUndHwxVGAU22A3yMU2jhsvCvydfcxanoc9VY+gmOsb4as36b5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011504;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SnFz/EfQd7VUzFT6yGNzHy6BkcdZUfyjCJ4SQDw83FY=;
	b=Xw8zjftTZ0DiBWOhyAwEPOxXPMl2V3uvPlFYI3aWbfVVkmyDhPZ6vIp04xbOQPDt6R5N
	 jLzBvcdGo2mY4Qx6QbVgdCVCO6YNP5h9uxayCZctGlVGTRY+k+NqBn4pbNMkzyGiPJK5f
	 afP8r/cemIQyLPOc5dFQvpcNizVBTUiDN+y+dF6+2Lw78hTYIBXz6QeJwW2BdkAHH2VxK
	 NZSooGeKKiXDvYO0IxFZsj/OpqYVjxjElEBErDGbPQ/eLM6Zfo/RxHwhrfVMqWkkM2r8s
	 A/ad+IJJy9MURB0rbCAd9wmeLuLgwWR3ytKK6V2uaOEShG8jgefN8MVVQ/OtHSbKDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CsXD3BTX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xAtd89T6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9130E606A32E;
	Fri, 11 Dec 2026 17:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9130E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CsXD3BTX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xAtd89T6
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797011502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SnFz/EfQd7VUzFT6yGNzHy6BkcdZUfyjCJ4SQDw83FY=;
	b=CsXD3BTXU87d2xwg0B0/8YfVD89fJdz/wy8600EMKuniHRmYEASxev9IHfDYyxkFHK88CH
	x2mx2eXNNj6Ccq/jssLw6KpNoN3Po7QHZNHd5OV3BRcXywVrYmiMJlrpYpSXnqcXH7ulVX
	g9MxMlDPlhyLNK5hc5ZRH4Oekm08gyZHNoSSMPrrcDNgVODVFBy7+lJuITdqh8NYyl5SbQ
	2RArWKm58/0mHgs4phcQdRSYcNbqAaaLisFI87efJifl9XB5x/s3Re9DHLaiLP5EFD+oo6
	l12hpz24r2ezsNpzwCFsv/lqG79KZeXQX5I/SGE54v5cmyYprv57CnrRPqgUQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797011502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SnFz/EfQd7VUzFT6yGNzHy6BkcdZUfyjCJ4SQDw83FY=;
	b=xAtd89T6GVgO+GN5QHgiijk7u8PG4x/5j+OaKPO0ObnPXMaBniD136tcQ2b1FyAVQbF1sG
	OfSDu65p7tISf5DA==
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
Subject: [PATCH v6 4/7] sched: Issue a warning for sysctl sched_rt_{period|runtime}_us on !RT_GROUP_SCHED
Date: Fri, 11 Dec 2026 18:51:33 +0100
Message-ID: <20261211-sched_dl-v6-4-0ccc98cd8c98@linutronix.de>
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
index 6f66391cd22ea..b7c10ba7f9485 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2855,6 +2855,18 @@ static int sched_rt_global_validate(void)
 	return 0;
 }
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
@@ -2876,6 +2888,8 @@ static int sched_rt_period_handler(const struct ctl_t=
able *table, int write,
 	if (sysctl_value <=3D 0)
 		return -EINVAL;
=20
+	sched_rt_proc_warning();
+
 	ret =3D sched_dl_try_boundary(NULL, &sysctl_value);
 	if (ret)
 		return ret;
@@ -2912,6 +2926,8 @@ static int sched_rt_runtime_handler(const struct ctl_=
table *table, int write,
 	if (!(sysctl_value =3D=3D -1 || sysctl_value > 0))
 		return -EINVAL;
=20
+	sched_rt_proc_warning();
+
 	ret =3D sched_dl_try_boundary(&sysctl_value, NULL);
 	if (ret)
 		return ret;

--=20
2.55.0

