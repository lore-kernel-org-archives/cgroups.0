Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265773;
	b=QDVzVQEWrLMyN7Ef1EDM9EFRkos7bojB8NBhqEDsr9vxc0qS8MrGartTILUoZMBDKWTb
	 l4LLAOB/sCgONdiLdk+QzXypNfdpLrcXIx3RmvY0X+hOR+7OfEH4ygMPl/6vPKS5Jhfyd
	 yEJ/Y+O2dRbMY5HKsP/H4jzRGX6pkGs93w1WQreC3QEIo8WTNUZv6Wz8206eqF2g2RBSv
	 tLqARy9tzK73wLN1k6WavYaW0shf14xb7o9PRyqzZ+MJsPda2kBRE9rDOX97blsn6ZMvX
	 d99FSgemIyWQ3TLqc8lhD3YQUTs4ERJmb2wwZa2/cEje+gJiT/+EOdo2Wsd8thDQ81Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265773;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OhiKoD1WYMguI0/750jjfrVQDrRp1Caz/1hp/3qLmlc=;
	b=WqplnfLi4dYFRiLCdg85CIqmhM+hBtlctV2byN1s5u2lzeirJo+N0bYwgmyAE1tF+q2W
	 AGp7DGvQF9ychrFxzFVwiEGk2znXckxXx7J+IllUP0fUQVP6JBJvK8ODwf6zgCh4KeeB6
	 7Jhp3ZlYzwoy2ZGsw303OqzjABojCpmfITVMhkticHME/X8MsXbkzZCzzR9xwz1WFkgun
	 C3HPmNUD6+U0vd580Ie+ss1gJmqYrh1+iswuzhcd42NrS7ERqK0wyezMZtP8CPIobhoMH
	 N7ARCVWWMi0WTmJHZegscQutuR895hz91N5pDxbmB9dOV6UsWAAbF1iOLIoxT6URejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KdMhyGYS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="0/JDGlIb";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55729606A697;
	Mon, 14 Dec 2026 16:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55729606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KdMhyGYS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0/JDGlIb
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797265770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OhiKoD1WYMguI0/750jjfrVQDrRp1Caz/1hp/3qLmlc=;
	b=KdMhyGYS5iCjOdMzJscBTKu3PrMmUXthSd13K0DYi6D44ooXt2EI/aoWfF9UXYN6oTesEV
	lcsUw75/KiW4CQpMmZWmny8u+Rx88JTXocQJraX4eOHBC/7D/wy42VzIbyW/4MAFpI8bwz
	OfLgvFzV8yOc9gqSv7t6xSa3LtSLPG70qHMft7LuzYE+8gD9Gc9oX3sieeIJXpDTyB633T
	EqxVltBhRIpOz8cBTH/QigW7VGXB9xvHI830BFT/s7nkmBrtm7HHqIw6cBux5pLcSSfJdE
	JZUtxbIi05XXCoho5Al63+4yVPr72I3PVJoilzBdT6SGNDxi2QHZKUJdUOT+Pg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797265770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OhiKoD1WYMguI0/750jjfrVQDrRp1Caz/1hp/3qLmlc=;
	b=0/JDGlIbbtNUj//abHt/TxWQcS6WFPbfTZDIVhhTYYWIKEsW8xXbOAv4pMrarBCcP6slxq
	avMGDjvjeOywj/Bw==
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
Subject: [PATCH v7 3/7] sched: Add sysfs files for the per-CPU fair_server knobs
Date: Mon, 14 Dec 2026 17:29:17 +0100
Message-ID: <20261214-sched_dl-v7-3-7f8335bb9521@linutronix.de>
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

The fair_server exposes the runtime and period knobs per-CPU in the
debugfs folder. The debugfs interface is not a stable ABI.
Make the /sys/kernel/debug/sched/fair_server/cpu*/{period|runtime} knobs
available as
/sys/kernel/sched/cpuX/{fair_server_period|fair_server_runtime}_ns.

It adds a struct kobject to the rq and exposes only those two. The
per-runqueue folder is named `cpu' rather than `rq' since it might be
more intuitive to the user than `rq' or `runqueue'.

The set logic is pulled from the debugfs folder but it is still shared.
That debugfs logic could be removed (after providing the same for
ext-server) or symlinked for a while.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/sched/deadline.c | 172 ++++++++++++++++++++++++++++++++++++++++++++=
+++-
 kernel/sched/debug.c    |  65 ++----------------
 kernel/sched/sched.h    |  10 ++-
 3 files changed, 181 insertions(+), 66 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b403d4e0a3543..be967a9045ec4 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1979,6 +1979,9 @@ void dl_server_init(struct sched_dl_entity *dl_se, st=
ruct rq *rq,
 	dl_se->server_pick_task =3D pick_task;
 }
=20
+static int dl_server_apply_params(struct sched_dl_entity *dl_se, u64 runti=
me,
+				  u64 period, bool init);
+
 void sched_init_dl_servers(void)
 {
 	int cpu;
@@ -2043,7 +2046,8 @@ void __dl_server_attach_root(struct sched_dl_entity *=
dl_se, struct rq *rq)
 	__dl_add(dl_b, new_bw, dl_bw_cpus(cpu));
 }
=20
-int dl_server_apply_params(struct sched_dl_entity *dl_se, u64 runtime, u64=
 period, bool init)
+static int dl_server_apply_params(struct sched_dl_entity *dl_se, u64 runti=
me,
+				  u64 period, bool init)
 {
 	u64 old_bw =3D (init || !dl_se->dl_bw_attached) ? 0 :
 		     to_ratio(dl_se->dl_period, dl_se->dl_runtime);
@@ -4268,6 +4272,68 @@ void print_dl_stats(struct seq_file *m, int cpu)
 	print_dl_rq(m, cpu, &cpu_rq(cpu)->dl);
 }
=20
+static unsigned long dl_server_period_max =3D (1UL << 22) * NSEC_PER_USEC;=
 /* ~4 seconds */
+static unsigned long dl_server_period_min =3D (100) * NSEC_PER_USEC;     /=
* 100 us */
+
+int __sched_server_write_common(enum dl_param param, u64 value, struct rq =
*rq,
+				struct sched_dl_entity *dl_se, const char *sname)
+{
+	u64 old_runtime, runtime, period;
+	int retval =3D 0;
+
+	scoped_guard (rq_lock_irqsave, rq) {
+		old_runtime =3D runtime =3D dl_se->dl_runtime;
+		period =3D dl_se->dl_period;
+
+		switch (param) {
+		case DL_RUNTIME:
+			if (runtime =3D=3D value)
+				break;
+			runtime =3D value;
+			break;
+		case DL_PERIOD:
+			if (value =3D=3D period)
+				break;
+			period =3D value;
+			break;
+		}
+
+		if (runtime > period ||
+		    period > dl_server_period_max ||
+		    period < dl_server_period_min) {
+			return  -EINVAL;
+		}
+
+		/*
+		 * Refuse the write while the runqueue is offline. This
+		 * includes the windows where the CPU goes offline or comes
+		 * online. The root domain then does not count the server's
+		 * bandwidth, and may have no active CPU. rq->online is set
+		 * under this lock when the CPU joins a root domain that
+		 * counts it. cpu_active() is set before that. On the way
+		 * down, cpu_active() is cleared first.
+		 */
+		if (!rq->online || !cpu_active(cpu_of(rq)))
+			return -EBUSY;
+
+		update_rq_clock(rq);
+		dl_server_stop(dl_se);
+		retval =3D dl_server_apply_params(dl_se, runtime, period, 0);
+		dl_server_start(dl_se);
+
+		if (retval < 0)
+			return retval;
+	}
+	if (!!old_runtime ^ !!runtime) {
+		pr_info("%s server %sabled on CPU %d%s.\n",
+			sname,
+			runtime ? "en" : "dis",
+			cpu_of(rq),
+			runtime ? "" : ", system may malfunction due to starvation");
+	}
+	return 0;
+}
+
 #define SCHED_ATTR(_name)					\
 	static struct kobj_attribute sched_attr_## _name =3D	\
 	__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
@@ -4390,17 +4456,117 @@ static const struct attribute_group sched_global_a=
ttrs_group =3D {
 	.attrs =3D sched_global_attrs,
 };
=20
+/* RQ */
+#define RQ_ATTR(_name)						\
+	static struct kobj_attribute rq_## _name =3D	\
+	__ATTR(_name, 0644, rq_##_name##_show, rq_##_name##_store)
+
+#define kobj_to_rq(__kobj) container_of(__kobj, struct rq, rq_kobj)
+
+static ssize_t rq_fair_server_runtime_ns_show(struct kobject *kobj, struct=
 kobj_attribute *attr,
+					      char *buf)
+{
+	struct rq *rq =3D kobj_to_rq(kobj);
+	u64 val;
+
+	/* Avoid warnings for sysfs output 32bit archs */
+	val =3D data_race(rq->fair_server.dl_runtime);
+	return sysfs_emit(buf, "%llu\n", val);
+}
+
+static ssize_t rq_fair_server_runtime_ns_store(struct kobject *kobj, struc=
t kobj_attribute *attr,
+					       const char *buf, size_t count)
+{
+	struct rq *rq =3D kobj_to_rq(kobj);
+	u64 val;
+	int ret;
+
+	ret =3D kstrtoull(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	ret =3D  __sched_server_write_common(DL_RUNTIME, val, rq, &rq->fair_serve=
r, "Fair");
+	if (ret)
+		return ret;
+	return count;
+}
+RQ_ATTR(fair_server_runtime_ns);
+
+static ssize_t rq_fair_server_period_ns_show(struct kobject *kobj, struct =
kobj_attribute *attr,
+					     char *buf)
+{
+	struct rq *rq =3D kobj_to_rq(kobj);
+	u64 val;
+
+	/* Avoid warnings for sysfs output 32bit archs */
+	val =3D data_race(rq->fair_server.dl_period);
+	return sysfs_emit(buf, "%llu\n", val);
+}
+
+static ssize_t rq_fair_server_period_ns_store(struct kobject *kobj, struct=
 kobj_attribute *attr,
+					      const char *buf, size_t count)
+{
+	struct rq *rq =3D kobj_to_rq(kobj);
+	u64 val;
+	int ret;
+
+	ret =3D kstrtoull(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	ret =3D  __sched_server_write_common(DL_PERIOD, val, rq, &rq->fair_server=
, "Fair");
+	if (ret)
+		return ret;
+	return count;
+}
+RQ_ATTR(fair_server_period_ns);
+
+static struct attribute *rq_attrs[] =3D {
+	&rq_fair_server_runtime_ns.attr,
+	&rq_fair_server_period_ns.attr,
+	NULL
+};
+ATTRIBUTE_GROUPS(rq);
+
+static const struct kobj_type rq_ktype =3D {
+	.sysfs_ops      =3D &kobj_sysfs_ops,
+	.default_groups =3D rq_groups,
+};
+
+static int sched_create_rq_sysfs(struct kobject *sched_kobj)
+{
+	unsigned int cpu;
+	int ret;
+
+	for_each_possible_cpu(cpu) {
+		struct rq *rq =3D cpu_rq(cpu);
+
+		ret =3D kobject_init_and_add(&rq->rq_kobj, &rq_ktype, sched_kobj,
+					   "cpu%d", cpu);
+		if (ret) {
+			pr_err("Failed to sched sysfs group for cpu%d\n", cpu);
+			return ret;
+		}
+	}
+	return 0;
+}
+
 static int __init sched_dl_init(void)
 {
 	struct kobject *sched_kobj;
 	int ret;
=20
+	if (!IS_ENABLED(CONFIG_SYSFS))
+		return 0;
 	sched_kobj =3D kobject_create_and_add("sched", kernel_kobj);
 	if (!sched_kobj)
 		return -ENOMEM;
 	ret =3D sysfs_create_group(sched_kobj, &sched_global_attrs_group);
-	if (ret)
+	if (ret) {
 		kobject_put(sched_kobj);
-	return ret;
+		pr_err("Failed to sched sysfs group\n");
+		return ret;
+	}
+	return sched_create_rq_sysfs(sched_kobj);
 }
 late_initcall(sched_dl_init);
diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index ae221bf214e3f..29ddf0a726c4c 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -353,23 +353,13 @@ static const struct file_operations sched_debug_fops =
=3D {
 	.release	=3D seq_release,
 };
=20
-enum dl_param {
-	DL_RUNTIME =3D 0,
-	DL_PERIOD,
-};
-
-static unsigned long dl_server_period_max =3D (1UL << 22) * NSEC_PER_USEC;=
 /* ~4 seconds */
-static unsigned long dl_server_period_min =3D (100) * NSEC_PER_USEC;     /=
* 100 us */
-
 static ssize_t sched_server_write_common(struct file *filp, const char __u=
ser *ubuf,
 					 size_t cnt, loff_t *ppos, enum dl_param param,
 					 void *server)
 {
 	long cpu =3D (long) ((struct seq_file *) filp->private_data)->private;
 	struct sched_dl_entity *dl_se =3D (struct sched_dl_entity *)server;
-	u64 old_runtime, runtime, period;
 	struct rq *rq =3D cpu_rq(cpu);
-	int retval =3D 0;
 	size_t err;
 	u64 value;
=20
@@ -377,57 +367,10 @@ static ssize_t sched_server_write_common(struct file =
*filp, const char __user *u
 	if (err)
 		return err;
=20
-	scoped_guard (rq_lock_irqsave, rq) {
-		old_runtime =3D runtime =3D dl_se->dl_runtime;
-		period =3D dl_se->dl_period;
-
-		switch (param) {
-		case DL_RUNTIME:
-			if (runtime =3D=3D value)
-				break;
-			runtime =3D value;
-			break;
-		case DL_PERIOD:
-			if (value =3D=3D period)
-				break;
-			period =3D value;
-			break;
-		}
-
-		if (runtime > period ||
-		    period > dl_server_period_max ||
-		    period < dl_server_period_min) {
-			return  -EINVAL;
-		}
-
-		/*
-		 * Refuse the write while the runqueue is offline. This
-		 * includes the windows where the CPU goes offline or comes
-		 * online. The root domain then does not count the server's
-		 * bandwidth, and may have no active CPU. rq->online is set
-		 * under this lock when the CPU joins a root domain that
-		 * counts it. cpu_active() is set before that. On the way
-		 * down, cpu_active() is cleared first.
-		 */
-		if (!rq->online || !cpu_active(cpu_of(rq)))
-			return -EBUSY;
-
-		update_rq_clock(rq);
-		dl_server_stop(dl_se);
-		retval =3D dl_server_apply_params(dl_se, runtime, period, 0);
-		dl_server_start(dl_se);
-
-		if (retval < 0)
-			return retval;
-	}
-
-	if (!!old_runtime ^ !!runtime) {
-		pr_info("%s server %sabled on CPU %d%s.\n",
-			server =3D=3D &rq->fair_server ? "Fair" : "Ext",
-			runtime ? "en" : "dis",
-			cpu_of(rq),
-			runtime ? "" : ", system may malfunction due to starvation");
-	}
+	err =3D __sched_server_write_common(param, value, rq, dl_se,
+					  server =3D=3D &rq->fair_server ? "Fair" : "Ext");
+	if (err)
+		return err;
=20
 	*ppos +=3D cnt;
 	return cnt;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 963a97ec04552..cb5d0f94fcd1b 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -436,8 +436,6 @@ extern void sched_init_dl_servers(void);
 extern void fair_server_init(struct rq *rq);
 extern void ext_server_init(struct rq *rq);
 extern void __dl_server_attach_root(struct sched_dl_entity *dl_se, struct =
rq *rq);
-extern int dl_server_apply_params(struct sched_dl_entity *dl_se,
-		    u64 runtime, u64 period, bool init);
 extern int dl_server_attach_bw(struct sched_dl_entity *dl_se);
 extern void dl_server_detach_bw(struct sched_dl_entity *dl_se);
 extern int dl_server_swap_bw(struct sched_dl_entity *detach_se,
@@ -1475,6 +1473,7 @@ struct rq {
 #endif
=20
 	atomic_t		nr_iowait;
+	struct kobject		rq_kobj;
 } __no_randomize_layout;
=20
 #ifdef CONFIG_FAIR_GROUP_SCHED
@@ -3627,6 +3626,13 @@ extern void print_cfs_rq(struct seq_file *m, int cpu=
, struct cfs_rq *cfs_rq);
 extern void print_rt_rq(struct seq_file *m, int cpu, struct rt_rq *rt_rq);
 extern void print_dl_rq(struct seq_file *m, int cpu, struct dl_rq *dl_rq);
=20
+enum dl_param {
+	DL_RUNTIME =3D 0,
+	DL_PERIOD,
+};
+extern int __sched_server_write_common(enum dl_param param, u64 value, str=
uct rq *rq,
+				       struct sched_dl_entity *dl_se, const char *sname);
+
 extern void resched_latency_warn(int cpu, u64 latency);
=20
 #ifdef CONFIG_NUMA_BALANCING

--=20
2.55.0

