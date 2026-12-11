Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008640;
	b=zxSUtwf0UbdLY2ZChRwTvactOOnCdqIp+I90x2vJavZBWxUvPExdP1amHueiGv3AckSM
	 QhLbikC8Qm7r5qoyznEOjeOPIXRkzlyKPb9FFCOJ/y6oErEsZx241yz5CAi1HZCBIzDuV
	 omEzo2ZEtZ/uFqSZ7j3S9k2yVhcfiGu34MB5OlS3viph41Goe/WiKxBjehyy2XtYWcdUQ
	 p/r5m8gkmrp7hD6j8kL+7wK5aTuJqZQPLv6ChFzbWAMBwzoTW67/z7gFbIw78feaRHKHi
	 m4UtCfadr1mtL4QEWism5uTuI8LZZ8/d4rtiKoRpmsx66MJAGCGWmFKgQzYx8u8PRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YEI/qfqAPlCXTCPlNb+O53JtJvcYsWQ2PPo6u/BHrxE=;
	b=B5XYZldt0LMeoZ29gcPuwaCOxhTljXIqIG8yo40kVuquIliVOOY7qQspBuHG6sXEqQND
	 27iVo4rHkeLttkP91rWvRpGluhrb0CyhH2b315zLsYyVHZvJ+QfsN5rBbdpzq4Xv8XvMe
	 EE9quHEbyFJsJhpSpWOMujPqzwFljt/wfA3HNQk6Vf17ByMyTRfSoNnLcKP0rt3NQmtDh
	 bMBMc+Hd045fDL9eBdAhhWYtbEAiwsjfUZ6z4ETlINmXg00TRip2vdGCzA7A7IOm/pdpA
	 FcHko8LGtuFfq4465hFYRhjMUlvuEAhVKeu2uKDmSr+1fTudUZzg+pO904AoIDsogJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lVV8H5QM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DA6071F2F;
	Fri, 11 Dec 2026 17:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27DA6071F2F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lVV8H5QM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008627;
	bh=YEI/qfqAPlCXTCPlNb+O53JtJvcYsWQ2PPo6u/BHrxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lVV8H5QMKNt3mOLv6MvU542QCygkaNJ6nGav9S76ZAVwCDU9d7mVmuRDnqAivFhuC
	 d/dLnTefCykR+0Cu3ffldi2GLxQzidZAHXAhsZGzDhnZ+y78LHGijF3QDFq1GH44Zk
	 Ha9KBPax1+1+h0f1Pj74rq1AVv3KqdCSzcR5Kv5W/AEgQY4X0d63BMa4ncwVy9SHzm
	 Ip8WwYdBganfOEe3QuhcbqG4W7123BKtaILgqroUyijWrkWPzJr0MxYR7QRT3ArSZu
	 W3La7wVRskWr4Sa8RURTnN1o+DEkwnDfdv7FfJuQZRXmPukvJuYPdBUkqXc0JY8Ikd
	 tQfCeuJgaAt9w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGBB6tSgzdvG;
	Fri, 11 Dec 2026 12:03:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v15 54/58] sched/deadline: Count a task that departs as its CPU goes offline
Date: Fri, 11 Dec 2026 12:03:29 -0500
Message-ID: <1cad0b0a371d5ccbcd668a1d8134ab5e20137e4f.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A task that leaves the class, or dies, before its 0-lag time waits on
dl_departed_list. After a rebuild of the sched domains,
dl_clear_root_domains() puts its bandwidth back in the root domain of
its recorded CPU. The rebuild moves an inactive CPU to def_root_domain.
The clear could then not find the root domain from it, so it drops a
bandwidth recorded on an inactive CPU. So, before the sched domains
change, dl_bw_rebuild_begin() records another active CPU of the same
root domain for each task on the list. The bandwidth is then dropped
only when its root domain has no active CPU left.

But a task can leave the class after dl_bw_rebuild_begin(), before the
clear. A deadline thread that exits while CPU hotplug takes its
recorded CPU offline is enough. Its record stays on the inactive CPU.
The clear would drop its bandwidth, although its root domain still has
active CPUs. Until the 0-lag time of the task, sched_setattr() would
then admit deadline tasks into that root domain beyond its capacity.

Fix this by counting such a task as if it were still in the class. The
clear then counts it on the CPU that the walk of the task list would
pick. A task that departed earlier may run anywhere, under another
policy. The clear keeps such a task on its recorded CPU. This task ran
in the class on a CPU of its mask until it departed. dl_task_depart()
marks it through dl_bw_skip_gen. dl_task_undepart() clears the mark of a
task that a boost takes off the list before the clear. The walk then
counts it.

Earlier patches of this series keep departed bandwidth across a
rebuild, but leave this window open. Before them, every rebuild dropped
it. The bug was found by reading, and was not reproduced.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  6 ++--
 kernel/sched/deadline.c | 66 ++++++++++++++++++++++++++++++++++-------
 2 files changed, 58 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index c0c276de879c..bf9d287884f7 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -768,9 +768,9 @@ struct sched_dl_entity {
 	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
 	 * accounting left the task out. Before the walk of the task list
 	 * ends, a move of the task can then count the bandwidth. So can a
-	 * boost of a departed task back into the class. dl_task_undepart()
-	 * can also set it one ahead, to ask the next dl_clear_root_domains()
-	 * to count the task.
+	 * boost of a departed task back into the class. dl_task_depart()
+	 * and dl_task_undepart() can also set it one ahead, to ask the next
+	 * dl_clear_root_domains() to count the task.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b3b8d9323022..f0c169ff7e09 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -253,12 +253,16 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *
  * The CPU recorded can go offline. Before the rebuild,
  * dl_bw_rebuild_begin() then records another active CPU of the same root
- * domain. A rebuild still drops the bandwidth in two cases. No root
- * domain then counts it until the 0-lag time.
+ * domain. A rebuild still drops the bandwidth when that root domain has
+ * no active CPU left. No root domain then counts it until the 0-lag
+ * time.
  *
- *  - The root domain has no active CPU left.
- *  - The task leaves the class while the sched domains are rebuilt,
- *    after dl_bw_rebuild_begin(), and its recorded CPU goes offline.
+ * A task can also leave the class after dl_bw_rebuild_begin(), while its
+ * recorded CPU goes offline. dl_task_depart() then marks it, and
+ * dl_clear_root_domains() counts it on the CPU the walk would pick, even
+ * if its old root domain has no active CPU left. Unlike a task that
+ * departed before the rebuild, it ran in the class on a CPU of its mask
+ * until it left.
  *
  * release_task() can take a task off the task list before its last
  * schedule. The walk would then miss it. So dl_task_unhash() puts a
@@ -448,9 +452,10 @@ static void dl_task_count_bw(struct task_struct *p, int cpu)
  * keeps the bandwidth of @p. @p leaves SCHED_DEADLINE or dies before its
  * 0-lag time, or release_task() reaps it. Do nothing if no CPU is
  * recorded: no root domain counts the bandwidth then. If @p is on the
- * list already, leave it there. If the last dl_clear_root_domains() left
- * it out, count it now, unless the sched domains are being rebuilt. The
- * caller holds the rq lock of @p.
+ * list already, leave it there. While the sched domains are rebuilt,
+ * mark @p if its recorded CPU is inactive. Outside that rebuild, count
+ * @p if the last dl_clear_root_domains() left it out. The caller holds
+ * the rq lock of @p.
  */
 static void dl_task_depart(struct task_struct *p)
 {
@@ -461,6 +466,25 @@ static void dl_task_depart(struct task_struct *p)
 	guard(raw_spinlock)(&dl_departed_lock);
 	if (dl_se->dl_bw_cpu < 0)
 		return;
+	/*
+	 * While the sched domains are rebuilt, the CPU recorded can be going
+	 * offline. dl_bw_rebuild_begin() recorded an active CPU only for the
+	 * tasks on the list at that time. So dl_clear_root_domains() would
+	 * drop the bandwidth of @p. But every caller has @p in the class, or
+	 * just leaving it, so @p ran on a CPU of its mask. If the bandwidth
+	 * of @p is counted now, mark @p, so that the clear counts it on the
+	 * CPU the walk would pick.
+	 *
+	 * Until the clear, only a release can change the record or dl_bw_gen
+	 * of @p. Every count and every move waits for the end of the rebuild.
+	 * A release takes @p off the list and leaves the mark. Outside an
+	 * admission, dl_bw is cleared right after the release, so that stale
+	 * mark is harmless. An admission waits for the end of the walk, so
+	 * its release cannot run before the clear.
+	 */
+	if (dl_bw_rebuilding() && dl_se->dl_bw_gen == dl_bw_gen &&
+	    !cpu_active(dl_se->dl_bw_cpu))
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);
 	if (!list_empty(&dl_se->dl_departed_node)) {
 		/*
 		 * dl_clear_root_domains() reads a task on the list without its
@@ -552,6 +576,13 @@ static void dl_task_undepart(struct task_struct *p)
 	 */
 	if (!p->exit_state) {
 		list_del_init(&dl_se->dl_departed_node);
+		/*
+		 * Off the list, @p needs no count from the clear. Clear the
+		 * mark: after the clear, it would make dl_task_depart() count
+		 * nothing if @p departs again before the walk reaches it.
+		 */
+		if (dl_se->dl_bw_skip_gen == dl_bw_gen + 1)
+			WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	} else if (dl_se->dl_bw_gen != dl_bw_gen && dl_bw_rebuilding()) {
 		/*
 		 * A boost brought back an exited task whose bandwidth an
@@ -4875,7 +4906,8 @@ void dl_rebuild_rd_accounting(void)
  * the task list can miss. Count a task that still runs in the class on
  * the CPU the walk would pick. Put a task out of the class in the root
  * domain of the CPU recorded for it. If that CPU is not active, drop its
- * bandwidth. dl_add_task_root_domain() then adds the deadline tasks.
+ * bandwidth, or count it on the CPU the walk would pick if dl_bw_skip_gen
+ * marks the task. dl_add_task_root_domain() then adds the deadline tasks.
  */
 static void dl_clear_root_domains(void)
 {
@@ -4960,9 +4992,21 @@ static void dl_clear_root_domains(void)
 		 * domain that counted the task had an active one left. The
 		 * release then removes nothing. A boost of the task back into
 		 * the class counts it again (dl_task_undepart()).
+		 *
+		 * Count a task marked through dl_bw_skip_gen instead, on the
+		 * CPU the walk would pick. dl_task_depart() or
+		 * dl_task_undepart() marked it while the sched domains were
+		 * rebuilt. It was in the class then, so it ran on a CPU of its
+		 * mask. The mask is read without the locks of the task, as
+		 * above.
 		 */
-		if (!cpu_active(cpu))
-			goto left_out;
+		if (!cpu_active(cpu)) {
+			if (dl_se->dl_bw_skip_gen != dl_bw_gen)
+				goto left_out;
+			cpu = data_race(dl_task_count_cpu(p));
+			if (cpu >= nr_cpu_ids)
+				goto left_out;
+		}
 count:
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
-- 
2.47.3

