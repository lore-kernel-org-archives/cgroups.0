Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953915;
	b=f9bN5RJAqmpxi4NOX6gtA5/KVvwsjWxgfmsReeMCnlUFSI6zrFD1lnKJO4ZqC7KBnZZU
	 RFLKlMbxXeD8d/H2RgCFYPPoWrQ/smcQrT59uzeKGYL4Gz0wLC2SBuFa2mhERFSCFdt7x
	 jqusUHcmeAFhSewy8pRVUMylJ5e6dql4jLF1oCzOEvvxBxCiRX9ulnMW9v+mH2Zcl9giw
	 KHheo6l5vD+GVumNfA9U1QLt2T4jtHmwK8CEFZmNZM9O3g9DgIjRq9EQBvqsD4mW1ScNn
	 uywpAqUDWkMQB3FlATt5eyTY6KAibiiBQlz7289ztfu5yuYfFcV+7ARVGnegUlVm/9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953915;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T5iuBi2/Z9iiQ5Sql1qI9DT57/+hUIA/HEufjrr+mFg=;
	b=sBUBQCvRWa8F3qb8FUC2qXX83h4AvfQhhMjs+hAjFr6LT/1KIGcLKbAxsT3WrlleQf0D
	 EMbfuluEN8Uqbs8KtEmM09Vqd9xazI/5344rM0xl6TIh67oTwqlTVxLYkJaeXtR+futuY
	 cWmjN2dspHzGzSYbmetVXo2QwtLUwFw5YkGnJOhL08L/hvAGSndhzgokN/w4vv55MY5PJ
	 7hda/X0zbBL+/DWbPrmZUK5QEl+uQ7pRM15ZmnVrSDKIUi6Poa1HP3Lybfg2yXvWrTLQV
	 SEKpPnj8afKOugbTBpuDi+f2loYoc5me3rt4kyINLXZJy0Geb3QdQqhK/gRWDXRmEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3OkVuqbC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2Qox8aiI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22E8606A682;
	Tue, 22 Dec 2026 15:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3OkVuqbC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2Qox8aiI
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797953913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T5iuBi2/Z9iiQ5Sql1qI9DT57/+hUIA/HEufjrr+mFg=;
	b=3OkVuqbCkiidX7UyuFB9+tfQTbgv5U2C2wmy3Lf1GFKy3IPRtWjmfHG7knkZ5Pu5vd4uUU
	9Jw0EtBpztQ8MIf65/Vtf53KvpYFE/LVdFioTYV66RR+P4TpINVrunzdQjxM+yvFjxS7YI
	6e03z1zPlhyOUpH9r493AUVE1BKgz0JbPTUG9WIhkp0Q+eLtGiUY0ufNFhihrmIirO19Bu
	DN2qPvi1P6+84iYwj7qQND5Qgi4balWdRLC2dF/RiknlhG/BstapNAaJHiHVCDYuJtDiof
	KMEm7Ol84Nlwq3csWTLLog/yMbR3OzV0W3LoATx0Yp8sHgSQd8cDqpDmHUajWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797953913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T5iuBi2/Z9iiQ5Sql1qI9DT57/+hUIA/HEufjrr+mFg=;
	b=2Qox8aiIrJ5SLoHZuSLf4PXf7dWvzCpzAgdoofjazBLgrnOwXGoe4esR4fCRqj/HGjZe39
	DVraj1+OrclLVXBQ==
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
Subject: [PATCH v10 3/6] Documentation/sched: Drop the section enumeration in sched-deadline
Date: Tue, 22 Dec 2026 16:38:25 +0100
Message-ID: <20261222-sched_dl-v10-3-c4cae4a69b8e@linutronix.de>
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

Each headline within the document has a manual numbering. If a new
section is added in the middle of the document then one has to renumber
the sections that follow plus update the maunal TOC at the top of the
document.

Remove the manual created TOC and the numbers before the section. The
rendered HTML has a TOC.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 137 +++++++++++++------------=
----
 1 file changed, 60 insertions(+), 77 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 9019b66f6a5ba..68de838db6a7f 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -2,53 +2,29 @@
 Deadline Task Scheduling
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
-.. CONTENTS
-
-    0. WARNING
-    1. Overview
-    2. Scheduling algorithm
-      2.1 Main algorithm
-      2.2 Bandwidth reclaiming
-    3. Scheduling Real-Time Tasks
-      3.1 Definitions
-      3.2 Schedulability Analysis for Uniprocessor Systems
-      3.3 Schedulability Analysis for Multiprocessor Systems
-      3.4 Relationship with SCHED_DEADLINE Parameters
-    4. Bandwidth management
-      4.1 System-wide settings
-      4.2 Task interface
-      4.3 Default behavior
-      4.4 Behavior of sched_yield()
-    5. Tasks CPU affinity
-      5.1 Using cgroup v1 cpuset controller
-      5.2 Using cgroup v2 cpuset controller
-    6. Future plans
-    A. Test suite
-    B. Minimal main()
-
-
-0. WARNING
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+WARNING
+=3D=3D=3D=3D=3D=3D=3D
=20
  Fiddling with these settings can result in an unpredictable or even unsta=
ble
  system behavior. As for -rt (group) scheduling, it is assumed that root u=
sers
  know what they're doing.
=20
=20
-1. Overview
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Overview
+=3D=3D=3D=3D=3D=3D=3D=3D
=20
  The SCHED_DEADLINE policy contained inside the sched_dl scheduling class =
is
  basically an implementation of the Earliest Deadline First (EDF) scheduli=
ng
  algorithm, augmented with a mechanism (called Constant Bandwidth Server, =
CBS)
  that makes it possible to isolate the behavior of tasks between each othe=
r.
=20
+.. _scheduling_algorithm:
=20
-2. Scheduling algorithm
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Scheduling algorithm
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
-2.1 Main algorithm
-------------------
+Main algorithm
+--------------
=20
  SCHED_DEADLINE [18] uses three parameters, named "runtime", "period", and
  "deadline", to schedule tasks. A SCHED_DEADLINE task should receive
@@ -60,7 +36,7 @@ Deadline Task Scheduling
  scheduled using EDF[1] on these scheduling deadlines (the task with the
  earliest scheduling deadline is selected for execution). Notice that the
  task actually receives "runtime" time units within "deadline" if a proper
- "admission control" strategy (see Section "4. Bandwidth management") is u=
sed
+ "admission control" strategy (see :ref:`bandwidth_management`) is used
  (clearly, if the system is overloaded this guarantee cannot be respected).
=20
  Summing up, the CBS[2,3] algorithm assigns scheduling deadlines to tasks =
so
@@ -68,8 +44,8 @@ Deadline Task Scheduling
  interference between different tasks (bandwidth isolation), while the EDF=
[1]
  algorithm selects the task with the earliest scheduling deadline as the o=
ne
  to be executed next. Thanks to this feature, tasks that do not strictly c=
omply
- with the "traditional" real-time task model (see Section 3) can effective=
ly
- use the new policy.
+ with the "traditional" real-time task model (see :ref:`scheduling_real_ti=
me_tasks`)
+ can effectively use the new policy.
=20
  In more details, the CBS algorithm assigns scheduling deadlines to
  tasks in the following way:
@@ -123,8 +99,8 @@ Deadline Task Scheduling
  signals.
=20
=20
-2.2 Bandwidth reclaiming
-------------------------
+Bandwidth reclaiming
+--------------------
=20
  Bandwidth reclaiming for deadline tasks is based on the GRUB (Greedy
  Reclamation of Unused Bandwidth) algorithm [15, 16, 17] and it is enabled
@@ -287,8 +263,8 @@ Deadline Task Scheduling
     running_bw is incremented.
=20
=20
-2.3 Energy-aware scheduling
----------------------------
+Energy-aware scheduling
+-----------------------
=20
  When cpufreq's schedutil governor is selected, SCHED_DEADLINE implements =
the
  GRUB-PA [19] algorithm, reducing the CPU operating frequency to the minim=
um
@@ -299,9 +275,10 @@ Deadline Task Scheduling
  is of the same order of magnitude of the reservation period. In such case=
s,
  setting a fixed CPU frequency results in a lower amount of deadline misse=
s.
=20
+.. _scheduling_real_time_tasks:
=20
-3. Scheduling Real-Time Tasks
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
+Scheduling Real-Time Tasks
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
=20
=20
=20
@@ -311,7 +288,7 @@ Deadline Task Scheduling
=20
    This section contains a (not-thorough) summary on classical deadline
    scheduling theory, and how it applies to SCHED_DEADLINE.
-   The reader can "safely" skip to Section 4 if only interested in seeing
+   The reader can "safely" skip to :ref:`bandwidth_management` if only int=
erested in seeing
    how the scheduling policy can be used. Anyway, we strongly recommend
    to come back here and continue reading (once the urge for testing is
    satisfied :P) to be sure of fully understanding all technical details.
@@ -323,8 +300,8 @@ Deadline Task Scheduling
  suited for periodic or sporadic real-time tasks that need guarantees on t=
heir
  timing behavior, e.g., multimedia, streaming, control applications, etc.
=20
-3.1 Definitions
-------------------------
+Definitions
+-----------
=20
  A typical real-time task is composed of a repetition of computation phases
  (task instances, or jobs) which are activated on a periodic or sporadic
@@ -369,8 +346,8 @@ Deadline Task Scheduling
  is the minimum WCET, and U_max =3D max{WCET_i/P_i} is the maximum
  utilization[12].
=20
-3.2 Schedulability Analysis for Uniprocessor Systems
-----------------------------------------------------
+Schedulability Analysis for Uniprocessor Systems
+------------------------------------------------
=20
  If M=3D1 (uniprocessor system), or in case of partitioned scheduling (each
  real-time task is statically assigned to one and only one CPU), it is
@@ -411,11 +388,12 @@ Deadline Task Scheduling
  between 0 and a maximum value L. The cited papers contain all of the
  mathematical details and explain how to compute h(t) and L.
  In any case, this kind of analysis is too complex as well as too
- time-consuming to be performed on-line. Hence, as explained in Section
- 4 Linux uses an admission test based on the tasks' utilizations.
+ time-consuming to be performed on-line. Hence, as explained in
+ :ref:`bandwidth_management`
+ Linux uses an admission test based on the tasks' utilizations.
=20
-3.3 Schedulability Analysis for Multiprocessor Systems
-------------------------------------------------------
+Schedulability Analysis for Multiprocessor Systems
+--------------------------------------------------
=20
  On multiprocessor systems with global EDF scheduling (non partitioned
  systems), a sufficient test for schedulability can not be based on the
@@ -464,16 +442,17 @@ Deadline Task Scheduling
  the total utilization is smaller or equal than M then the response times =
of
  the tasks are limited.
=20
-3.4 Relationship with SCHED_DEADLINE Parameters
------------------------------------------------
+Relationship with SCHED_DEADLINE Parameters
+-------------------------------------------
=20
  Finally, it is important to understand the relationship between the
- SCHED_DEADLINE scheduling parameters described in Section 2 (runtime,
+ SCHED_DEADLINE scheduling parameters described in
+ :ref:`scheduling_algorithm` (runtime,
  deadline and period) and the real-time task parameters (WCET, D, P)
  described in this section. Note that the tasks' temporal constraints are
  represented by its absolute deadlines d_j =3D r_j + D described above, wh=
ile
  SCHED_DEADLINE schedules the tasks according to scheduling deadlines (see
- Section 2).
+ :ref:`scheduling_algorithm`).
  If an admission test is used to guarantee that the scheduling deadlines
  are respected, then SCHED_DEADLINE can be used to schedule real-time tasks
  guaranteeing that all the jobs' deadlines of a task are respected.
@@ -549,8 +528,10 @@ Deadline Task Scheduling
        2018), Pau, France, April 2018.
=20
=20
-4. Bandwidth management
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+.. _bandwidth_management:
+
+Bandwidth management
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
  As previously mentioned, in order for -deadline scheduling to be
  effective and useful (that is, to be able to provide "runtime" time units
@@ -559,7 +540,8 @@ Deadline Task Scheduling
  This is usually called "admission control" and if it is not performed, th=
en
  no guarantee can be given on the actual scheduling of the -deadline tasks.
=20
- As already stated in Section 3, a necessary condition to be respected to
+ As already stated in :ref:`scheduling_real_time_tasks`,
+ a necessary condition to be respected to
  correctly schedule a set of real-time tasks is that the total utilization
  is smaller than M. When talking about -deadline tasks, this requires that
  the sum of the ratio between runtime and period for all tasks is smaller
@@ -587,8 +569,8 @@ Deadline Task Scheduling
  interface we can put a cap on total utilization of -deadline tasks (i.e.,
  \Sum (runtime_i / period_i) < global_dl_utilization_cap).
=20
-4.1 System wide settings
-------------------------
+System wide settings
+--------------------
=20
  The system wide settings are configured under the /proc virtual file syst=
em.
=20
@@ -597,7 +579,7 @@ Deadline Task Scheduling
  -rt runtime. With !CONFIG_RT_GROUP_SCHED the knob only serves for the -dl
  admission control. We realize that this isn't entirely desirable; however=
, it
  is better to have a small interface for now, and be able to change it eas=
ily
- later. The ideal situation (see 5.) is to run -rt tasks from a -deadline
+ later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt =
tasks from a -deadline
  server; in which case the -rt bandwidth is a direct subset of dl_bw.
=20
  This means that, for a root_domain comprising M CPUs, -deadline tasks
@@ -609,9 +591,8 @@ Deadline Task Scheduling
  be thus free of oversubscribing the system up to any arbitrary level.
  This is done by writing -1 in /proc/sys/kernel/sched_rt_runtime_us.
=20
-
-4.2 Task interface
-------------------
+Task interface
+--------------
=20
  Specifying a periodic/sporadic task that executes for a given amount of
  runtime at each instance, and that is scheduled according to the urgency =
of
@@ -645,8 +626,8 @@ Deadline Task Scheduling
  reference, that is not directly usable from user-space.
=20
=20
-4.3 Default behavior
----------------------
+Default behavior
+----------------
=20
  The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equa=
l to
  950000. With rt_period equal to 1000000, by default, it means that -deadl=
ine
@@ -656,7 +637,8 @@ Deadline Task Scheduling
  and that -deadline tasks will receive their runtime with a guaranteed
  worst-case delay respect to the "deadline" parameter. If "deadline" =3D "=
period"
  and the cpuset mechanism is used to implement partitioned scheduling (see
- Section 5), then this simple setting of the bandwidth management is able =
to
+ :ref:`tasks_cpu_affinity`),
+ then this simple setting of the bandwidth management is able to
  deterministically guarantee that -deadline tasks will receive their runti=
me
  in a period.
=20
@@ -664,8 +646,8 @@ Deadline Task Scheduling
  -deadline task cannot fork.
=20
=20
-4.4 Behavior of sched_yield()
------------------------------
+Behavior of sched_yield()
+-------------------------
=20
  When a SCHED_DEADLINE task calls sched_yield(), it gives up its
  remaining runtime and is immediately throttled, until the next
@@ -679,9 +661,10 @@ Deadline Task Scheduling
  make the leftoever runtime available for reclamation by other
  SCHED_DEADLINE tasks.
=20
+.. _tasks_cpu_affinity:
=20
-5. Tasks CPU affinity
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Tasks CPU affinity
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
  Deadline tasks cannot have a cpu affinity mask smaller than the root doma=
in they
  are created on. So, using ``sched_setaffinity(2)`` won't work. Instead, t=
he
@@ -690,8 +673,8 @@ Deadline Task Scheduling
  See :ref:`Documentation/admin-guide/cgroup-v1/cpusets.rst <cpusets>` and
  :ref:`Documentation/admin-guide/cgroup-v2.rst <cgroup-v2>` for more infor=
mation.
=20
-5.1 Using cgroup v1 cpuset controller
--------------------------------------
+Using cgroup v1 cpuset controller
+---------------------------------
=20
  An example of a simple configuration (pin a -deadline task to CPU0) follo=
ws::
=20
@@ -708,8 +691,8 @@ Deadline Task Scheduling
    echo $$ > cpu0/tasks
    chrt --sched-runtime 100000 --sched-period 200000 --deadline 0 yes > /d=
ev/null
=20
-5.2 Using cgroup v2 cpuset controller
--------------------------------------
+Using cgroup v2 cpuset controller
+---------------------------------
=20
  Assuming the cgroup v2 root is mounted at ``/sys/fs/cgroup``, an example =
of a
  simple configuration (pin a -deadline task to CPU0) follows::
@@ -722,8 +705,8 @@ Deadline Task Scheduling
    echo $$ > deadline_group/cgroup.procs
    chrt --sched-runtime 100000 --sched-period 200000 --deadline 0 yes > /d=
ev/null
=20
-6. Future plans
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Future plans
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
  Still missing:
=20

--=20
2.55.0

