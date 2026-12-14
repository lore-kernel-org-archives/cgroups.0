Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259534;
	b=Dnc9mTGLsro01CyvGE2X1FpoIwROGi95t0h6coVks8Sy2/93tr6lE/G4mXQHPpuEst6k
	 CgnvPgZn8cGiRLDYxv1wiXBMmdrXfCl9VjtNGx8JaKmes7HJUlsGccnc0QtkK54ZBG5az
	 MCVioIq+F/roU49BDsxWLspCt/mjsjRXbfSyO8m+5UYFLYJ/hpKTM4uYJWGjw5cMLvdVe
	 HGbZ4Pk/jx3+0ZS1qoaiufRicGW2RxaEPKf/scC2/suTsxD7cZqo6UfqC+rPiCN2HZbuu
	 H/Gzk56tvaMZaYD3dGtQN2dphc7PY96HcTAzTMwwV4Az29ILKmRZeFOrto00noNxbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vkpZEyOyxTwFIywDGmZBsNUjqA8b2HR3mqOgtEFmey0=;
	b=kCYZxwCEeCzZgRZemrXsGwdzVTAcWYVUVNFJ3aBr1BONlle2QxpFA1raa18NrToh6ypO
	 XwF9KmgIlyH/YCl3I6h/2w2yyNA29GgLWSKWYLDJcagDCk/e++XYcX2QvDfWfnWhdNVbG
	 CpP8MmOUMOoYIcbRTWfjqUnH8ZajH9n3yHWRhgQCEJxkN+wdsxeU8bAULMz0vIOTYcmw3
	 16BRdaD1hU9tFsMVX9HWIJ/LbinnnbogVCUxkLISjjujJ/beSvNH19oHILOyUJY1VLBJ9
	 AkOEfRuasIaE8iPiawDv0T1kBZANWripiPPLooZRlLs19HN1WrlyCR1d1L3a4p0hT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=iPz6xSCc;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9AB606E7E7;
	Mon, 14 Dec 2026 14:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9AB606E7E7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=iPz6xSCc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259520;
	bh=vkpZEyOyxTwFIywDGmZBsNUjqA8b2HR3mqOgtEFmey0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iPz6xSCcS/OWtw8l6tsQcwMEvsDvFEWPfr7UaNx+yXjoC0YwfienQQZ6OuZO7gj15
	 B0SRxRQFhhHwIyfNt9UgMDvymGnHahGqbG54CPkiMNFE+yOgCfvL6xb26S4YEfkJPL
	 jt7Ixsp39hVcSrFKxFev/UPAnWZK1DX8rDst4k5Y8Q67ayCgfFaOqbFG8scvP0KKki
	 k8BW4+faNGJPpKXrA85nJwma9U9FOa46BQus3PFH3wHsPcEdLN9IZ1p4xtxXM/P5l1
	 AyV+2oW2/HE3KtfG8mGDnoCCX5w8v7cBMTGiIf9Q+oJxgJrWmdm+pZU165/ZIplCuq
	 FwlgAat75ME/w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z43QChzgTl;
	Mon, 14 Dec 2026 09:45:20 -0500 (EST)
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
Subject: [PATCH v16 52/58] sched/deadline: Count again a departed task that a boost brings back
Date: Mon, 14 Dec 2026 09:45:03 -0500
Message-ID: <532fa6fdab36b3b7db896ac00e2080fdb815c6fe.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE before its 0-lag time is a departed
task. It waits on dl_departed_list, and its root domain keeps its
bandwidth until that time. A rebuild of the root domains' accounting
clears total_bw and puts back the bandwidth of the departed tasks. Then
it walks the task list, and counts the tasks in the class. The departed
list comes from "sched/deadline: Keep departing bandwidth across a root
domain rebuild", earlier in this series. Before that patch, every
rebuild dropped the bandwidth of such a task. A boost back into the
class then left the task uncounted too.

The rebuild puts a departed task back in the root domain of the CPU
recorded with it. If that CPU is not active, dl_bw_rebuild_begin()
records another active CPU of the same root domain. If none is left,
the rebuild drops the bandwidth. The task then keeps an old dl_bw_gen,
the value of the rebuild counter when its bandwidth was last counted.
So its release removes nothing. total_bw misses the bandwidth until
the 0-lag time, and the task does not run in the class meanwhile.

But priority inheritance can boost such a task back into the class
before its 0-lag time. switched_to_dl() cancels the inactive timer, and
takes the task off the departed list. No root domain counts it in
total_bw. sched_setattr()
would then admit tasks beyond the capacity of the root domain. This
lasts until the deboost, or until a wakeup, a move or a rebuild counts
the task.

A rebuild drops the bandwidth of a departed task in two cases. The
whole series closes both, but one window may be left in the first:
- No CPU of the root domain is active. dl_bw_manage() refuses to take
  offline the last CPU of a root domain that holds deadline bandwidth.
  But after dl_bw_manage() accepted the offline, sched_setattr() can
  make a task on that CPU a deadline task. "sched/deadline: Refuse an
  offline that moves a task to another root domain" names this window.
  If the task departs before the rebuild, the rebuild drops its
  bandwidth. This window was found by reading and not run.
- The task departs while the sched domains are rebuilt, and its
  recorded CPU goes offline. "sched/deadline: Count a task that departs
  as its CPU goes offline", later in this series, counts that task.

Fix this in dl_task_undepart(). If a rebuild dropped the bandwidth,
count it again on the CPU that the walk would pick
(dl_task_count_cpu()). The CPU of the task, task_cpu(), can be wrong.
It can be offline, or out of the mask of the task. If neither the mask
nor the cpuset of the task has an active CPU, count nothing.
dl_task_move_bw() counts the task when it moves to an active CPU.

While the walk runs, dl_bw_move_blocked() returns true for a task with
an old dl_bw_gen: it expects the walk to count the task. But the walk
counts only the tasks in the class. So no one would count a departed
task that the walk passed before the boost. The walk marks the tasks it
leaves out in dl_bw_skip_gen, and dl_bw_move_blocked() returns false
for them. Mark in the same way the departed tasks that
dl_clear_root_domains() and dl_task_depart() leave out.

This was found and checked by reading. The fix covers the window above.
The later patches of this series also build on it. They extend the
count in dl_task_undepart(), and use the marks that this patch puts on
departed tasks. So a stable tree needs this patch to take them.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  8 +++----
 kernel/sched/deadline.c | 50 +++++++++++++++++++++++++++++++++--------
 2 files changed, 45 insertions(+), 13 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 70e42cbf3e65..c681b7636109 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -765,10 +765,10 @@ struct sched_dl_entity {
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
 	 *
-	 * @dl_bw_skip_gen is the value of dl_bw_gen when the walk of the
-	 * task list after a rebuild left the task out: it had no active CPU
-	 * to run on (see dl_task_rebuild_cpu()). A move of the task then
-	 * counts the bandwidth, even before the walk ends.
+	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
+	 * accounting left the task out. Before the walk of the task list
+	 * ends, a move of the task can then count the bandwidth. So can a
+	 * boost of a departed task back into the class.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ee59ec923897..747d98972cbe 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -243,7 +243,8 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *  - One less: the clear wiped the bandwidth. The clear puts back a
  *    departed task, and the walk counts a task in the class.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
- *    stays out. A task in the class is counted again.
+ *    stays out. A task in the class is counted again. So is a departed
+ *    task that a boost brings back into the class.
  *
  * Outside a rebuild, a release removes the bandwidth only if the value is
  * equal.
@@ -309,9 +310,10 @@ static inline bool dl_bw_rebuilding(void)
  * has not reached @p yet. During the rebuild, the root domain @p moves to
  * is not final: it can be freed, or dl_clear_root_domains() can reset the
  * count added there. During the walk, only the walk counts the tasks it
- * has not reached yet, so each task has one writer. A task that the walk
- * left out, because it had no active CPU then, can move: nothing else
- * counts it.
+ * has not reached yet, so each task has one writer. While the walk runs,
+ * return false for a task that the rebuild left out, marked in
+ * dl_bw_skip_gen. The walk does not count it, so its move or a boost back
+ * into the class counts it at once.
  *
  * The answer is exact under dl_departed_lock. Without it, the answer is a
  * hint: dl_task_move_bw() tests again under the lock.
@@ -465,6 +467,8 @@ static void dl_task_depart(struct task_struct *p)
 		cpu = dl_task_count_cpu(p);
 		if (cpu < nr_cpu_ids)
 			dl_task_count_bw(p, cpu);
+		else
+			WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
@@ -474,6 +478,13 @@ static void dl_task_depart(struct task_struct *p)
  * deadline class. It keeps the CPU recorded with its bandwidth, and
  * releases that bandwidth when it leaves the class again. The caller holds
  * the rq lock of @p.
+ *
+ * A rebuild may have dropped the bandwidth while @p was departed. No root
+ * domain counts it then, while @p runs in the class again. Count it on
+ * the CPU that the walk of the task list would pick. While the sched
+ * domains are rebuilt, leave it to the rebuild of the accounting that
+ * follows. Leave it to the move of @p to an active CPU if neither the
+ * mask nor the cpuset of @p has an active CPU.
  */
 static void dl_task_undepart(struct task_struct *p)
 {
@@ -484,6 +495,12 @@ static void dl_task_undepart(struct task_struct *p)
 		return;
 	guard(raw_spinlock)(&dl_departed_lock);
 	list_del_init(&dl_se->dl_departed_node);
+	if (dl_se->dl_bw_gen != dl_bw_gen && !dl_bw_move_blocked(p)) {
+		unsigned int cpu = dl_task_count_cpu(p);
+
+		if (cpu < nr_cpu_ids)
+			dl_task_count_bw(p, cpu);
+	}
 }
 
 /*
@@ -4576,6 +4593,11 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
  * alone. While the walk runs, the rebuild holds cpuset_mutex, so the
  * answer is that of the walk. A new child before cgroup_post_fork() is
  * the exception: it is still in the top cpuset.
+ *
+ * Outside the walk, a cpuset change in progress can make this return a
+ * CPU of the old cpuset. The bandwidth of @p then stays in the root
+ * domain of that CPU until its release. If @p stays in the class, a
+ * wakeup, a move or a rebuild can move the bandwidth sooner.
  */
 static unsigned int dl_task_count_cpu(struct task_struct *p)
 {
@@ -4855,16 +4877,16 @@ static void dl_clear_root_domains(void)
 		 * (dl_task_release_bw()).
 		 */
 		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
-			continue;
+			goto left_out;
 		/*
 		 * Drop the bandwidth of a task whose CPU is inactive.
 		 * dl_bw_rebuild_begin() recorded another CPU if the root
 		 * domain that counted the task had an active one left. The
-		 * release then removes nothing. A later rebuild counts the
-		 * bandwidth again only if it finds the task in the class.
+		 * release then removes nothing. A boost of the task back into
+		 * the class counts it again (dl_task_undepart()).
 		 */
 		if (cpu < 0 || !cpu_active(cpu))
-			continue;
+			goto left_out;
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
@@ -4875,6 +4897,14 @@ static void dl_clear_root_domains(void)
 		 */
 		dl_record_bw_cpu(dl_se, cpu);
 		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
+		continue;
+left_out:
+		/*
+		 * The walk counts only the tasks in the class. It can pass
+		 * this task before a boost brings it back. Mark the task, so
+		 * that dl_bw_move_blocked() lets the boost count it at once.
+		 */
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 }
 
@@ -4979,7 +5009,9 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	 * moved to another root domain meanwhile, its next wakeup or migration
 	 * there moves the bandwidth and the record, as for any deadline task. A
 	 * rebuild while it is boosted counts it like any deadline task, and
-	 * records the CPU it picks.
+	 * records the CPU it picks. If a rebuild dropped the bandwidth while
+	 * the task was departed, dl_task_undepart() counts it again, or
+	 * leaves it to the walk or to the next move.
 	 */
 	dl_task_undepart(p);
 
-- 
2.47.3

