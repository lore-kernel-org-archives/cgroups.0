Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953915;
	b=JDXAio4yEyHZ3pNcEpyIVBTLySPznU3Dj+QPGQ+83t8zzin2G6GUx+01JSApKo6LIBbz
	 hqq1i1cBoQfRHtxVXMz8BZt2i2EhHjKi5aSu2hVWMRBy3QdaUo4YHvvRlMAYzgk3jKsA2
	 w9mV08h27clfyzQ9Hkrmw+P3hH1fI4Zvyz9jzSYaAoKOXQXMohRb2zr84jOZ14V1xxplg
	 Eeqf5VkdihVsxbrf9QxNn1m78dK2e5+jbtoxkDZm4notvwvwDaXuGPlWiA+X2Jim7ffJs
	 TWnT7xOXkv5HFJJqy/Uk+jxEOv0cWjRa0c1Mtk3hAT1GzmutbbIIglN8eEF40MTIkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953915;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cMT4wtlIWQHN4A6Q5wT9Ke4cOPrbZbyPTcwXa1UZDu0=;
	b=ygG9w7kj3o+nozvbv7DmF474TF0rhwOomaM9XDchSTg1WpWs6N0RjJsfBeqIXdoWsyT3
	 LmAtmWEjT3cheMODiZ2HIxW6/BqEvDywjeAP+JV610q+EUWMSUI0GiRVjmJPP0fpzP915
	 5T9f6j7S0bAyPTs9CoeGL4GD75JPECu4uKbRsNpIcgmxocUcUfH47oIFMVNq7RnUq87gE
	 P5q3s0wsG9nuRo0sZibVvTovNnA68IgBEoTWBu0rK2n0NWVu56WYl3Y7aUxPgZhllcBRg
	 DBk468WNUqzEEOBVMnfqhXJdT0l45fMH7d746EQX7NqFDuHOINF+Ls42xAKGEeBZ99A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gwB2Zd+F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=d11W5daV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F96C606A339;
	Tue, 22 Dec 2026 15:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F96C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gwB2Zd+F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=d11W5daV
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797953912;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cMT4wtlIWQHN4A6Q5wT9Ke4cOPrbZbyPTcwXa1UZDu0=;
	b=gwB2Zd+FKbhCllbcaZElzgbPE+VwpunL3pKzzl3C1cEVzPUfzlMJ9Yeunb8KnUvrqqK2vs
	DrJ5Lrc4lriUk4BEXv9Jygz9yXBdFIEPrLeeaklwQn0vNWeLwOuKAJDhm3jqtn2RKNlrCN
	Wm9E7Ymi8vBRV/0szEJFdR28hPDQ7pA1NwZXgLuPgV0hK7N9T4bNf3JXALGWgGn31zq8wW
	DORZZNweNL2ek3h3AaIykU0tiRgIsHRg2cNpo7zyUB+8V6CIhVpuBUQGYtGEqm0J8yh+uq
	s+27H8fVU0l80X8QeLHK9ra8aZYRvcLIvSJ68lHz27FjbE9bYLn0CvpjvpGv+w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797953912;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cMT4wtlIWQHN4A6Q5wT9Ke4cOPrbZbyPTcwXa1UZDu0=;
	b=d11W5daVgcC8wMj8lAcBMGbkRKN5hmZpsee5uJkXec6ja+BQaxYuMG33bR2lRrFhiWCVIv
	1gviZpoco0QPAwDQ==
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
Subject: [PATCH v10 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
Date: Tue, 22 Dec 2026 16:38:24 +0100
Message-ID: <20261222-sched_dl-v10-2-c4cae4a69b8e@linutronix.de>
In-Reply-To: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
References: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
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

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/sched/rt.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 6320d095e0c38..24969a5507846 100644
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
air_server/cpuX/{runtime,period}\n";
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

