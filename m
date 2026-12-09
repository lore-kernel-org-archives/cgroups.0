Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817587;
	b=K7EBDfCIlntYsTdOdVMFpD3/QwjbMyO63p8/YfaQoCaa/b0NiSqsjG8UGP/DfhuL1Gkv
	 Nroi7VV5S0h/txWuVs3CfT7W7+WDjdvD/SUPq/vjcBdflC0tKheMVIoQ4a0OtnusxvYCK
	 iy5mHIblUJp2imPUy22mnh/5/W7QmzdPMy2I23otw012JFXjxX9qX2UxQdmQS2yTyDqvM
	 Z/U7FwA3dUtq5J8d6xcjUyWSqytfD1JgxrlywKkLb/X73qLVRo6mRqYpoUFHcxqYUJqBB
	 JMiZOk+tvlCLpm+j44iNSv0foXuW4yRXt72HFec2mn9XWCJBEdnB8LRyC6Pn669D+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817587;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rI2AbNpgF+Rx2yrD4hn0cvSgrTwtNIgUOgBxcEP0vYE=;
	b=psH5DuCJK1EztUPdXRwnjsWsiOiSINooi1FAPd6AxtmtMJWDSrQy6k0nHUeXexJO/aTF
	 mFp6/5jnK3FqWgmg5OJGKV+fZ0SGfA0iHZzDLBROC06zQ61vzsIk/GFX12yOTvVUvN77i
	 EQlAbVb+miXM6PbDpLwZc3HkvCMH3iOGMcmuTe8dTtU+HKygT0pjSFHpEhXIPVIs4b9Sg
	 LWUd/Fpaz3UMId7dwjSl/5jFg5eXC16lZKUMBGmQtrkZ4vCjW4ajYVqq2yXd2VcISwvdQ
	 izcL7SjkzDbOuab6/LZs7I4JrpwfwL3ZujhSg7L5O/G1n1SJNP8Wfks1oYDjv9aOz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o6ZxMLmx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8PyrNCVV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F66606A687;
	Wed,  9 Dec 2026 11:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F66606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o6ZxMLmx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8PyrNCVV
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796817584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rI2AbNpgF+Rx2yrD4hn0cvSgrTwtNIgUOgBxcEP0vYE=;
	b=o6ZxMLmxUROWkX5m4+LhAF/aicp8EAOW7nbnN9n7N8B74+jc2fWyVsPCTEWZVfPMZTZjvX
	wAfbvTtNpwZgUNOJRmeq9OmhPBlktvL2oqYy2/gCu855n5oHb1xv+w8Fpgd7fEMXHE/h5E
	dmzSlFblwnoatuC/Is9EO8oZ9UPD1YZUtjT5nCtgwFLHRrpVFjQYX2pPJi0qsfzCEnkaV+
	FInIQ2QFL0gUPqY0vgpG9dsnvTJ8dwox+o3zHjPYrWV02r8H+PDLmpSBFi9NagmU1h4Xl5
	gdcRjvuZPGJpsCah3UV6B7+MkF/0EmtG/PUPRvTgx8rTHOEnYzL1dXZpQAPZyQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796817584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rI2AbNpgF+Rx2yrD4hn0cvSgrTwtNIgUOgBxcEP0vYE=;
	b=8PyrNCVV762qJmkQhhws+XCVtJt0B7tEEDFRrBLLCBiKNi8JWyvzE/RzADTRNEXt/F8UQE
	8tBi9NRyAW89WvCA==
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
Subject: [PATCH v5 2/7] sched: Move DL's admission control to sysfs
Date: Wed,  9 Dec 2026 12:59:33 +0100
Message-ID: <20261209-sched_dl-v5-2-2a3fa8558f35@linutronix.de>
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

SCHED_DL uses the sysctl sched_rt_{period|runtime}_us to configure its
admission control. It is used to verify that it does not allocate more
time globally to SCHED_DL tasks than it can theoretically handle.

This sysctl used to control RT throttling. With the introduction of the
DL server this knob controls RT throttling within a RT-cgroup if
CONFIG_RT_GROUP_SCHED is enabled. In this case the knob is also stuck
and can not be changed. So it can not be used for SCHED_DL control at
all. Unless to disable it by writing -1.

Split the DL bits into its knob at sysfs' location. Once the DL logic
is out, sched_domains_mutex.*() and rebuild_sched_domains() can be
removed from sched_rt_handler().

Move SCHED_DL usage of this sysctl to /sys/kernel/sched/ as
dl_runtime_us + dl_period_us. Replace global_rt_period()/
global_rt_runtime() with sysfs_dl_period/ sysfs_dl_runtime. Store the
new attributes in ns.
Preserve compatibility for the proc interface. Add two custom handler
which read/ write the sysfs_dl.* variables. Also the cgroup code now
uses the sysfs_dl.* variables.
sysctl_sched_rt_runtime needs to remain until RCU-torture stops using
it.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/arch/arm64/asymmetric-32bit.rst |   2 +-
 Documentation/scheduler/sched-deadline.rst    |  23 ++--
 kernel/sched/deadline.c                       | 164 ++++++++++++++++++++++=
++--
 kernel/sched/rt.c                             | 142 +++++++++++++---------
 kernel/sched/sched.h                          |  38 +++---
 5 files changed, 267 insertions(+), 102 deletions(-)

diff --git a/Documentation/arch/arm64/asymmetric-32bit.rst b/Documentation/=
arch/arm64/asymmetric-32bit.rst
index fc0c350c5e001..375958f8971e5 100644
--- a/Documentation/arch/arm64/asymmetric-32bit.rst
+++ b/Documentation/arch/arm64/asymmetric-32bit.rst
@@ -105,7 +105,7 @@ affinity for the task is updated and any saved mask fro=
m a prior
 Explicit admission of a 32-bit deadline task to the default root domain
 (e.g. by calling ``sched_setattr(2)``) is rejected on an asymmetric
 32-bit system unless admission control is disabled by writing -1 to
-``/proc/sys/kernel/sched_rt_runtime_us``.
+``/sys/kernel/sched/dl_runtime_us``.
=20
 ``execve(2)`` of a 32-bit program from a 64-bit deadline task will
 return ``-ENOEXEC`` if the root domain for the task contains any
diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 9019b66f6a5ba..4441bb689cca1 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -590,24 +590,19 @@ Deadline Task Scheduling
 4.1 System wide settings
 ------------------------
=20
- The system wide settings are configured under the /proc virtual file syst=
em.
+ The system wide settings are configured under /sys/kernel/sched.
=20
- For now the -rt knobs are used for -deadline admission control and with
- CONFIG_RT_GROUP_SCHED the -deadline runtime is accounted against the (roo=
t)
- -rt runtime. With !CONFIG_RT_GROUP_SCHED the knob only serves for the -dl
- admission control. We realize that this isn't entirely desirable; however=
, it
- is better to have a small interface for now, and be able to change it eas=
ily
- later. The ideal situation (see 5.) is to run -rt tasks from a -deadline
- server; in which case the -rt bandwidth is a direct subset of dl_bw.
+ The ideal situation (see 5.) is to run -rt tasks from a -deadline server;=
 in
+ which case the -rt bandwidth is a direct subset of dl_bw.
=20
  This means that, for a root_domain comprising M CPUs, -deadline tasks
  can be created while the sum of their bandwidths stays below:
=20
-   M * (sched_rt_runtime_us / sched_rt_period_us)
+   M * (dl_runtime_us / dl_period_us)
=20
  It is also possible to disable this bandwidth management logic, and
  be thus free of oversubscribing the system up to any arbitrary level.
- This is done by writing -1 in /proc/sys/kernel/sched_rt_runtime_us.
+ This is done by writing -1 in /sys/kernel/sched/dl_runtime_us.
=20
=20
 4.2 Task interface
@@ -648,11 +643,11 @@ Deadline Task Scheduling
 4.3 Default behavior
 ---------------------
=20
- The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equa=
l to
- 950000. With rt_period equal to 1000000, by default, it means that -deadl=
ine
- tasks can use at most 95%, multiplied by the number of CPUs that compose =
the
+ The default value for SCHED_DEADLINE bandwidth is to have dl_runtime_us e=
qual to
+ 1000000. With rt_period equal to 1000000, by default, it means that -dead=
line
+ tasks can use at most 100%, multiplied by the number of CPUs that compose=
 the
  root_domain, for each root_domain.
- This means that non -deadline tasks will receive at least 5% of the CPU t=
ime,
+ This means that non -deadline tasks will receive at least 0% of the CPU t=
ime,
  and that -deadline tasks will receive their runtime with a guaranteed
  worst-case delay respect to the "deadline" parameter. If "deadline" =3D "=
period"
  and the cpuset mechanism is used to implement partitioned scheduling (see
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc2..d1385a0fc6603 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -23,6 +23,14 @@
 #include "sched.h"
 #include "pelt.h"
=20
+/*
+ * Admission control for DL tasks. For a root_domain comprising M CPUs,
+ * -deadline tasks can be created while the sum of their bandwidths stays
+ *  below:  M * (dl_runtime / dl_period)
+ */
+u64 sysfs_dl_period  =3D 1000000 * NSEC_PER_USEC;
+u64 sysfs_dl_runtime =3D 1000000 * NSEC_PER_USEC;
+
 /*
  * Default limits for DL period; on the top end we guard against small util
  * tasks still getting ridiculously long effective runtimes, on the bottom=
 end we
@@ -595,10 +603,10 @@ static void init_dl_rq_bw_ratio(struct dl_rq *dl_rq);
 void init_dl_bw(struct dl_bw *dl_b)
 {
 	raw_spin_lock_init(&dl_b->lock);
-	if (global_rt_runtime() =3D=3D RUNTIME_INF)
+	if (sysfs_dl_runtime =3D=3D RUNTIME_INF)
 		dl_b->bw =3D -1;
 	else
-		dl_b->bw =3D to_ratio(global_rt_period(), global_rt_runtime());
+		dl_b->bw =3D to_ratio(sysfs_dl_period, sysfs_dl_runtime);
 	dl_b->total_bw =3D 0;
 }
=20
@@ -3845,10 +3853,8 @@ DEFINE_SCHED_CLASS(dl) =3D {
  */
 u64 dl_cookie;
=20
-int sched_dl_global_validate(void)
+static int sched_dl_global_validate(u64 runtime, u64 period)
 {
-	u64 runtime =3D global_rt_runtime();
-	u64 period =3D global_rt_period();
 	u64 new_bw =3D to_ratio(period, runtime);
 	u64 cookie =3D ++dl_cookie;
 	struct dl_bw *dl_b;
@@ -3886,18 +3892,18 @@ int sched_dl_global_validate(void)
=20
 static void init_dl_rq_bw_ratio(struct dl_rq *dl_rq)
 {
-	if (global_rt_runtime() =3D=3D RUNTIME_INF) {
+	if (sysfs_dl_runtime =3D=3D RUNTIME_INF) {
 		dl_rq->bw_ratio =3D 1 << RATIO_SHIFT;
 		dl_rq->max_bw =3D dl_rq->extra_bw =3D 1 << BW_SHIFT;
 	} else {
-		dl_rq->bw_ratio =3D to_ratio(global_rt_runtime(),
-			  global_rt_period()) >> (BW_SHIFT - RATIO_SHIFT);
+		dl_rq->bw_ratio =3D to_ratio(sysfs_dl_runtime,
+			  sysfs_dl_period) >> (BW_SHIFT - RATIO_SHIFT);
 		dl_rq->max_bw =3D dl_rq->extra_bw =3D
-			to_ratio(global_rt_period(), global_rt_runtime());
+			to_ratio(sysfs_dl_period, sysfs_dl_runtime);
 	}
 }
=20
-void sched_dl_do_global(void)
+static void sched_dl_do_global(void)
 {
 	u64 new_bw =3D -1;
 	u64 cookie =3D ++dl_cookie;
@@ -3905,8 +3911,8 @@ void sched_dl_do_global(void)
 	int cpu;
 	unsigned long flags;
=20
-	if (global_rt_runtime() !=3D RUNTIME_INF)
-		new_bw =3D to_ratio(global_rt_period(), global_rt_runtime());
+	if (sysfs_dl_runtime !=3D RUNTIME_INF)
+		new_bw =3D to_ratio(sysfs_dl_period, sysfs_dl_runtime);
=20
 	for_each_possible_cpu(cpu)
 		init_dl_rq_bw_ratio(&cpu_rq(cpu)->dl);
@@ -4262,3 +4268,137 @@ void print_dl_stats(struct seq_file *m, int cpu)
 {
 	print_dl_rq(m, cpu, &cpu_rq(cpu)->dl);
 }
+
+#define SCHED_ATTR(_name)					\
+	static struct kobj_attribute sched_attr_## _name =3D	\
+	__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
+
+DEFINE_MUTEX(sched_dl_update_lock);
+int sched_dl_try_boundary(int runtime, int period)
+{
+	u64 runtime_ns, period_ns;
+	int ret;
+
+	lockdep_assert_held(sched_dl_update_lock);
+	if (runtime) {
+		if (runtime < 0)
+			runtime_ns =3D RUNTIME_INF;
+		else
+			runtime_ns =3D (u64)runtime * NSEC_PER_USEC;
+	} else {
+		runtime_ns =3D sysfs_dl_runtime;
+	}
+
+	if (period)
+		period_ns =3D (u64)period * NSEC_PER_USEC;
+	else
+		period_ns =3D sysfs_dl_period;
+
+	if (runtime_ns !=3D RUNTIME_INF) {
+		if (runtime_ns > period_ns || runtime_ns > MAX_BW)
+			return -EINVAL;
+	}
+
+	sched_domains_mutex_lock();
+	ret =3D sched_dl_global_validate(runtime_ns, period_ns);
+	if (ret) {
+		sched_domains_mutex_unlock();
+		return ret;
+	}
+
+	sysfs_dl_period =3D period_ns;
+	sysfs_dl_runtime =3D runtime_ns;
+
+	sched_dl_do_global();
+	sched_domains_mutex_unlock();
+	/*
+	 * After changing maximum available bandwidth for DEADLINE, we need to
+	 * recompute per root domain and per cpus variables accordingly.
+	 */
+	rebuild_sched_domains();
+	return 0;
+}
+
+static ssize_t sched_attr_dl_runtime_us_show(struct kobject *kobj,
+					     struct kobj_attribute *attr, char *buf)
+{
+	u64 val =3D sysfs_dl_runtime;
+
+	if (val =3D=3D RUNTIME_INF)
+		val =3D -1;
+	else
+		do_div(val, NSEC_PER_USEC);
+
+	return sysfs_emit(buf, "%lld\n", val);
+}
+
+static ssize_t sched_attr_dl_runtime_us_store(struct kobject *kobj,
+					      struct kobj_attribute *attr,
+					      const char *buf, size_t count)
+{
+	int val, ret;
+
+	ret =3D kstrtoint(buf, 0, &val);
+	if (ret)
+		return ret;
+
+	if (!(val =3D=3D -1 || val > 0))
+		return -EINVAL;
+
+	guard(mutex)(&sched_dl_update_lock);
+	ret =3D sched_dl_try_boundary(val, 0);
+	if (ret)
+		return ret;
+	return count;
+}
+SCHED_ATTR(dl_runtime_us);
+
+static ssize_t sched_attr_dl_period_us_show(struct kobject *kobj,
+					    struct kobj_attribute *attr, char *buf)
+{
+	u64 val =3D sysfs_dl_period;
+
+	do_div(val, NSEC_PER_USEC);
+	return sysfs_emit(buf, "%lld\n", val);
+}
+
+static ssize_t sched_attr_dl_period_us_store(struct kobject *kobj,
+					     struct kobj_attribute *attr,
+					     const char *buf, size_t count)
+{
+	int val, ret;
+
+	ret =3D kstrtoint(buf, 0, &val);
+	if (ret)
+		return ret;
+	if (val <=3D 0)
+		return -EINVAL;
+
+	guard(mutex)(&sched_dl_update_lock);
+	ret =3D sched_dl_try_boundary(0, val);
+	if (ret)
+		return ret;
+	return count;
+}
+SCHED_ATTR(dl_period_us);
+
+static struct attribute *sched_global_attrs[] =3D {
+	&sched_attr_dl_runtime_us.attr,
+	&sched_attr_dl_period_us.attr,
+	NULL,
+};
+
+static const struct attribute_group sched_global_attrs_group =3D {
+	.attrs =3D sched_global_attrs,
+};
+
+static int __init sched_dl_init(void)
+{
+	struct kobject *sched_kobj;
+
+	sched_kobj =3D kobject_create_and_add("sched", kernel_kobj);
+	if (!sched_kobj)
+		return -ENOMEM;
+	return sysfs_create_group(sched_kobj, &sched_global_attrs_group);
+}
+late_initcall(sched_dl_init);
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 6320d095e0c38..fa6d3de170b2c 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -11,12 +11,6 @@ int sched_rr_timeslice =3D RR_TIMESLICE;
 /* More than 4 hours if BW_SHIFT equals 20. */
 static const u64 max_rt_runtime =3D MAX_BW;
=20
-/*
- * period over which we measure -rt task CPU usage in us.
- * default: 1s
- */
-int sysctl_sched_rt_period =3D 1000000;
-
 /*
  * part of the period that we allow rt tasks to run in us.
  * default: 1s
@@ -25,28 +19,22 @@ int sysctl_sched_rt_runtime =3D 1000000;
=20
 #ifdef CONFIG_SYSCTL
 static int sysctl_sched_rr_timeslice =3D (MSEC_PER_SEC * RR_TIMESLICE) / H=
Z;
-static int sched_rt_handler(const struct ctl_table *table, int write, void=
 *buffer,
-		size_t *lenp, loff_t *ppos);
+static int sched_rt_period_handler(const struct ctl_table *table, int writ=
e,
+				   void *buffer, size_t *lenp, loff_t *ppos);
+static int sched_rt_runtime_handler(const struct ctl_table *table, int wri=
te,
+				    void *buffer, size_t *lenp, loff_t *ppos);
 static int sched_rr_handler(const struct ctl_table *table, int write, void=
 *buffer,
 		size_t *lenp, loff_t *ppos);
 static const struct ctl_table sched_rt_sysctls[] =3D {
 	{
 		.procname       =3D "sched_rt_period_us",
-		.data           =3D &sysctl_sched_rt_period,
-		.maxlen         =3D sizeof(int),
 		.mode           =3D 0644,
-		.proc_handler   =3D sched_rt_handler,
-		.extra1         =3D SYSCTL_ONE,
-		.extra2         =3D SYSCTL_INT_MAX,
+		.proc_handler   =3D sched_rt_period_handler,
 	},
 	{
 		.procname       =3D "sched_rt_runtime_us",
-		.data           =3D &sysctl_sched_rt_runtime,
-		.maxlen         =3D sizeof(int),
 		.mode           =3D 0644,
-		.proc_handler   =3D sched_rt_handler,
-		.extra1         =3D SYSCTL_NEG_ONE,
-		.extra2         =3D (void *)&sysctl_sched_rt_period,
+		.proc_handler   =3D sched_rt_runtime_handler,
 	},
 	{
 		.procname       =3D "sched_rr_timeslice_ms",
@@ -2857,12 +2845,6 @@ int sched_rt_can_attach(struct task_group *tg, struc=
t task_struct *tsk)
 #ifdef CONFIG_SYSCTL
 static int sched_rt_global_validate(void)
 {
-	if ((sysctl_sched_rt_runtime !=3D RUNTIME_INF) &&
-		((sysctl_sched_rt_runtime > sysctl_sched_rt_period) ||
-		 ((u64)sysctl_sched_rt_runtime *
-			NSEC_PER_USEC > max_rt_runtime)))
-		return -EINVAL;
-
 #ifdef CONFIG_RT_GROUP_SCHED
 	if (!rt_group_sched_enabled())
 		return 0;
@@ -2873,48 +2855,94 @@ static int sched_rt_global_validate(void)
 	return 0;
 }
=20
-static int sched_rt_handler(const struct ctl_table *table, int write, void=
 *buffer,
-		size_t *lenp, loff_t *ppos)
+static int sched_rt_period_handler(const struct ctl_table *table, int writ=
e,
+				   void *buffer, size_t *lenp, loff_t *ppos)
 {
-	int old_period, old_runtime;
-	static DEFINE_MUTEX(mutex);
-	int ret;
+	int val, ret, old_val;
+	u64 val64;
=20
-	mutex_lock(&mutex);
-	sched_domains_mutex_lock();
-	old_period =3D sysctl_sched_rt_period;
-	old_runtime =3D sysctl_sched_rt_runtime;
+	guard(mutex)(&sched_dl_update_lock);
=20
-	ret =3D proc_dointvec_minmax(table, write, buffer, lenp, ppos);
+	val64 =3D div_u64(sysfs_dl_period, NSEC_PER_USEC);
+	if (!write) {
=20
-	if (!ret && write) {
-		ret =3D sched_rt_global_validate();
-		if (ret)
-			goto undo;
-
-		ret =3D sched_dl_global_validate();
-		if (ret)
-			goto undo;
-
-		sched_dl_do_global();
+		ret =3D snprintf(buffer, *lenp, "%lld\n", val64);
+		if (ret >=3D *lenp)
+			return -EINVAL;
+		if (*ppos) {
+			*lenp =3D 0;
+			return 0;
+		}
+		*lenp =3D ret;
+		*ppos =3D ret;
+		return 0;
 	}
-	if (0) {
-undo:
-		sysctl_sched_rt_period =3D old_period;
-		sysctl_sched_rt_runtime =3D old_runtime;
+	ret =3D kstrtoint(buffer, 0, &val);
+	if (ret)
+		return ret;
+	if (val <=3D 0)
+		return -EINVAL;
+
+	old_val =3D val64;
+	ret =3D sched_dl_try_boundary(0, val);
+	if (ret)
+		return ret;
+
+	ret =3D sched_rt_global_validate();
+	if (ret) {
+		ret =3D sched_dl_try_boundary(0, old_val);
+		WARN_ON(ret);
 	}
-	sched_domains_mutex_unlock();
-	mutex_unlock(&mutex);
-
-	/*
-	 * After changing maximum available bandwidth for DEADLINE, we need to
-	 * recompute per root domain and per cpus variables accordingly.
-	 */
-	rebuild_sched_domains();
-
 	return ret;
 }
=20
+static int sched_rt_runtime_handler(const struct ctl_table *table, int wri=
te,
+				    void *buffer, size_t *lenp, loff_t *ppos)
+
+{
+	int val, old_val, ret;
+	u64 val64;
+
+	guard(mutex)(&sched_dl_update_lock);
+	val64 =3D sysfs_dl_runtime;
+
+	if (val64 =3D=3D RUNTIME_INF)
+		val64 =3D -1;
+	else
+		do_div(val64, NSEC_PER_USEC);
+
+	if (!write) {
+
+		ret =3D snprintf(buffer, *lenp, "%lld\n", val64);
+		if (ret >=3D *lenp)
+			return -EINVAL;
+		if (*ppos) {
+			*lenp =3D 0;
+			return 0;
+		}
+		*lenp =3D ret;
+		*ppos =3D ret;
+		return 0;
+	}
+
+	ret =3D kstrtoint(buffer, 0, &val);
+	if (ret)
+		return ret;
+
+	if (!(val =3D=3D -1 || val > 0))
+		return -EINVAL;
+	old_val =3D val;
+	ret =3D sched_dl_try_boundary(val, 0);
+	if (ret)
+		return ret;
+	ret =3D sched_rt_global_validate();
+	if (ret) {
+		ret =3D sched_dl_try_boundary(old_val, 0);
+		WARN_ON_ONCE(ret);
+	}
+	return 0;
+}
+
 static int sched_rr_handler(const struct ctl_table *table, int write, void=
 *buffer,
 		size_t *lenp, loff_t *ppos)
 {
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 8503dcf25cb99..98cef203f972e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -109,9 +109,11 @@ extern long calc_load_fold_active(struct rq *this_rq, =
long adjust);
=20
 extern void call_trace_sched_update_nr_running(struct rq *rq, int count);
=20
-extern int sysctl_sched_rt_period;
+extern u64 sysfs_dl_period;
+extern u64 sysfs_dl_runtime;
 extern int sysctl_sched_rt_runtime;
 extern int sched_rr_timeslice;
+extern struct mutex sched_dl_update_lock;
=20
 /*
  * Asymmetric CPU capacity bits
@@ -326,7 +328,7 @@ struct rt_bandwidth {
=20
 static inline int dl_bandwidth_enabled(void)
 {
-	return sysctl_sched_rt_runtime >=3D 0;
+	return sysfs_dl_runtime >=3D 0 && sysfs_dl_runtime !=3D RUNTIME_INF;
 }
=20
 /*
@@ -354,8 +356,6 @@ struct dl_bw {
 };
=20
 extern void init_dl_bw(struct dl_bw *dl_b);
-extern int  sched_dl_global_validate(void);
-extern void sched_dl_do_global(void);
 extern int  sched_dl_overflow(struct task_struct *p, int policy, const str=
uct sched_attr *attr);
 extern void __setparam_dl(struct task_struct *p, const struct sched_attr *=
attr);
 extern void __getparam_dl(struct task_struct *p, struct sched_attr *attr, =
unsigned int flags);
@@ -364,6 +364,8 @@ extern bool dl_param_changed(struct task_struct *p, con=
st struct sched_attr *att
 extern int  dl_cpuset_cpumask_can_shrink(const struct cpumask *cur, const =
struct cpumask *trial);
 extern int  dl_bw_deactivate(int cpu);
 extern s64 dl_scaled_delta_exec(struct rq *rq, struct sched_dl_entity *dl_=
se, s64 delta_exec);
+extern int sched_dl_try_boundary(int runtime, int period);
+
 /*
  * SCHED_DEADLINE supports servers (nested scheduling) with the following
  * interface:
@@ -597,7 +599,20 @@ extern bool sched_rt_bandwidth_account(struct rt_rq *r=
t_rq);
=20
 static inline int rt_bandwidth_enabled(void)
 {
-	return sysctl_sched_rt_runtime >=3D 0;
+	return sysfs_dl_runtime >=3D 0;
+}
+
+static inline u64 global_rt_period(void)
+{
+	return sysfs_dl_period;
+}
+
+static inline u64 global_rt_runtime(void)
+{
+	if (sysfs_dl_runtime < 0)
+		return RUNTIME_INF;
+
+	return sysfs_dl_runtime;
 }
 #endif
=20
@@ -2562,19 +2577,6 @@ extern union sched_feat_key sched_feat_keys[__SCHED_=
FEAT_NR];
 extern struct static_key_false sched_numa_balancing;
 extern struct static_key_false sched_schedstats;
=20
-static inline u64 global_rt_period(void)
-{
-	return (u64)sysctl_sched_rt_period * NSEC_PER_USEC;
-}
-
-static inline u64 global_rt_runtime(void)
-{
-	if (sysctl_sched_rt_runtime < 0)
-		return RUNTIME_INF;
-
-	return (u64)sysctl_sched_rt_runtime * NSEC_PER_USEC;
-}
-
 /*
  * Is p the current execution context?
  */

--=20
2.55.0

