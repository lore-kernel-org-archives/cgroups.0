Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008639;
	b=y3x3/9CeUZEAO1OU3WxoMfhMHzgG7mvavTzArB+GW3WQ2IpUYgeNnmFj+0qLzoP0Duiq
	 NK1yjkIYvyFVhH/rd65hiFogY0kC0k+eWPdY8akNJorDNsNIPzvdvfD70oQn1TPAnw7LJ
	 iJBY5tVOLBRg0dDBqam21/jtpzHkqWke/xDs2l/Y4kiMSllyn6OUWfrS6cojH3bDLydkj
	 1hqDhmAebUA3nHK3Ki6igB+2mDulDHI/SCmwh1txkX5CIX8JRXBLM08kxrWdDkACk5Tzc
	 yLyPta5SMTH94u3dIVDudcARZXAmpS8bc4sO2wZxGD5iYHrs5nuO6lvGXMVhCXVsxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008639;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fHpnhk9DDl0+4PnqhJBWH5bmtlM5lZ2CKe2Trlc+OEE=;
	b=D3atid3iIScOJf9XQhdY2L+7rDCrSGLSM3P5f2saTdoZ4Tlp3z/h+MJSADyTD7fVsKii
	 F/aKEeHPWglH9WQ/CJr4FZzNVw3ftnFUAPrhng3mUZbqjyux5uz36aMBJ5UkS3y7sor+0
	 ZjLO0wx68xdw4EXzvHoSbSYHwVYvTaBoAltdkBxtZ1xWvTAGBrxhO43hkqo9BiUz/1dBc
	 /4usdTmOR0kqoWL3YDK2M3jhMCYDlexHD258fbaIZFEanVLbeaPEQeBDMe0fURDOsL7wA
	 XIXtJcs8KwwYjltiWfQtdjOcCcSJzduEaY9MKawhDnW6KtldKBQOeTKDx1HTl1lqYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=A+UfH3Ef;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D441960A383F;
	Fri, 11 Dec 2026 17:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D441960A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=A+UfH3Ef
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008626;
	bh=fHpnhk9DDl0+4PnqhJBWH5bmtlM5lZ2CKe2Trlc+OEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=A+UfH3EfV663v5MJ+Qw0hB896tcSJEt9GWrRNfKiNnXPnCS9uPymTqV9o1XOoxWkX
	 WzrgvtDH6GN4T24k0ldnAX+zwRrEUWRbHrFTAIfQ/CjC3WgU2jH4cHOiXy/yyjhNht
	 ArXiTp/IHCO9+vSYHwyBNZDdUk3rQ59i8DcgsokOFVcmzdZnWPtsAhK4cPcPBAae/d
	 nG0DkFlhrZx9tqhOnkOXUQbx3hzToLQ3JGzmOsJR6IJV1lwNrQN9qYNqC5znxvKB5Y
	 M49I+2L7lr7kIsNrFCGXUSaxPyLl5BQApamT1+/gbinNKQVCAbX1ycGXNDHwjQYDQ9
	 ZX6ptTlg8ut0w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGBB3wJBzfLX;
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
Subject: [PATCH v15 52/58] sched/deadline: Count again a departed task that a boost brings back
Date: Fri, 11 Dec 2026 12:03:27 -0500
Message-ID: <bca41527f3b44f2909e574ab6fbaf67ac9d38f65.1797008330.git.mathieu.desnoyers@efficios.com>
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
index 6934522f869d..75bdc36ed6d3 100644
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
@@ -4552,6 +4569,11 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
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
@@ -4831,16 +4853,16 @@ static void dl_clear_root_domains(void)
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
@@ -4851,6 +4873,14 @@ static void dl_clear_root_domains(void)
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
 
@@ -4955,7 +4985,9 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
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

