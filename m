Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817589;
	b=phveRBvW9G4IT6nsxED3CIp1s1t74BGb5shD+vecYmDiWD+Ih9DJyx0bKLxLMRSbTDZN
	 hSeSNhSLm9DMACv2B0gRnDoUGZdN/xw4nNgO3dZWUAkihgbmRMorEA+dK3m3Uqrh72qI0
	 d/bjsKuUnG4og1/0NqXsnk58ePIs407khJfFFLB6eVDbJ6i6yDAioV14sTAaMeKRE/Kxs
	 TNeXPCyecn7+H+YdYbU4KfyF16rGAoDiPSrjJnOtk9MWLjUeIK6jceT407SPx8RpcOuPX
	 kdmfliHMfMMUctihXWkKtOmZeX5+j2wOoOotasI/Hp5kaE1Ufo2SD5VYczElJB09pGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817589;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rD5UL4abyBIyn+xtZgxEvZeWhfI/ujUKjH6qPFU3xg=;
	b=Dat2bNMCaAelawJe8qVNyY30FwBk5llPpYD156rfzfsvOxUOKK2n9ldJId4SZ2HlZzDF
	 pGMDfBpzR2jdt7kWxdeeHR0RtUnOOOzyNDVgUmPoU5K0Td5CgAVvYreZYCaTuV1KBtLuR
	 8u4g8nuevCwlGxv3Q8SX6+eP3JqurYdiNXL6VLnkyc1kQ5VlbQSoDPx4iJ9ShICQ/vhC5
	 s5kJ29WVNT2JxfH6qLN82aF2QBVf9eojEsXDHw5blJ45MmJgLy3YcRDHTKIYylwrP2eY5
	 fT9KzVwmKolli8WOxK7SEh+PmV2GCOLrMAo7oWjEc8qSiyeX2aAMBWVpmStGQ7+GVAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y3f2eiQF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3P3dOtzq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CCE606A696;
	Wed,  9 Dec 2026 11:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CCE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y3f2eiQF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3P3dOtzq
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796817586;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/rD5UL4abyBIyn+xtZgxEvZeWhfI/ujUKjH6qPFU3xg=;
	b=Y3f2eiQFJqmMlNypGtxnprBMcpznG4jViEgO1PpVj4wXrfrhhkPy6oeGi9xFdWBjaKafpT
	hFoFWR/Zf97cP6d4YLxxVARUkNRFsQF4POvxwj0NC964in+GZ2+e+TjDunEkKGjCYyEmmL
	14+s5U48uCkXPbAWq/US57lDcLqDPR2+ref/EkXu+VE1vqVldu2N9Dc01pZuA9hg72Dz8O
	9tHgIkY3RPUcUMARbC6+ydIEoT7iCYVX9bf3lMpl1CkI79KLpRNQqe2oIx/t4ujPVgvj7x
	LMKYnS3foWrrlbajemzWww/2gYwPlJTeMRKQ3ABKbAwXFfBu6OuWbkN3U3CXYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796817586;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/rD5UL4abyBIyn+xtZgxEvZeWhfI/ujUKjH6qPFU3xg=;
	b=3P3dOtzq9OKlChFYkXKa16bfaIp/2XzQcFOJ+kQJV5z0rZO7t9WLddTXVvFQ4F8fFimfWv
	dMmcggi5wke4cvCA==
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
Subject: [PATCH v5 4/7] sched: Issue a warning for sysctl sched_rt_{period|runtime}_us on !RT_GROUP_SCHED
Date: Wed,  9 Dec 2026 12:59:35 +0100
Message-ID: <20261209-sched_dl-v5-4-2a3fa8558f35@linutronix.de>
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

The admission control for SCHED_DL has been moved to sysfs and updates
via proc are mirrored to the sysfs interface. The sysctl knob controls
RT throttling within a RT group if RT_GROUP_SCHED is enabled. Without
RT_GROUP_SCHED it serves no further purpose.

Add a warning in the !RT_GROUP_SCHED case to encourage people to move to
the new interface.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/sched/rt.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index fa6d3de170b2c..af172ef82df7b 100644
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
ir_server_{period,runtime}\n";
+
+	if (IS_ENABLED(CONFIG_RT_GROUP_SCHED))
+		return;
+	pr_warn_once("%s", msg);
+}
+
 static int sched_rt_period_handler(const struct ctl_table *table, int writ=
e,
 				   void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -2883,6 +2895,8 @@ static int sched_rt_period_handler(const struct ctl_t=
able *table, int write,
 	if (val <=3D 0)
 		return -EINVAL;
=20
+	sched_rt_proc_warning();
+
 	old_val =3D val64;
 	ret =3D sched_dl_try_boundary(0, val);
 	if (ret)
@@ -2931,6 +2945,9 @@ static int sched_rt_runtime_handler(const struct ctl_=
table *table, int write,
=20
 	if (!(val =3D=3D -1 || val > 0))
 		return -EINVAL;
+
+	sched_rt_proc_warning();
+
 	old_val =3D val;
 	ret =3D sched_dl_try_boundary(val, 0);
 	if (ret)

--=20
2.55.0

