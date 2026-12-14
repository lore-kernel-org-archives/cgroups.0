Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259535;
	b=Ba9VH/frip+yINJZrtzr3VStDCFx4Ckt6bA3rVPtCRVugDtZ6KeD/7eD0ygkifY/TMf3
	 eUETct+t+pcZsyhcweqH0TJsoZdqzcyY12LRWwuAgJGKKDmf+ZgGXNaehjIP3ZVyru25j
	 pjKZZH43jdlvTX6xA60reWbk38fAWUlFMwmfK3PPizMzPZCEtE6hx42erXfJIcmMm281e
	 k9ZJWrmlC/nRWDkYyhIY9cWPiwtCrub2nTLsYjw/UBpH0xgnwkQRv28PiaSu8HHatWUx5
	 dSs5/EydWVsfY0stnbtDYRIeBZrYhGRJBxdLN6frDM10bCvaOCYD/CXmtDAoeBEjLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259535;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ie73/8OwjAEQBBoG3nfAki7SN8IB7cK2kyOFjWmaui8=;
	b=B9nvaGMPOXCU3WMKOftCKWYM3B7a4GcCIVd1W9bgtRzrVKFb2SQ/t203HOktcT1q6sEq
	 zxSd7S6Ez3w3gHHc0iHJI9RMRov2FmPFLigaHXOB6P3Sa5dtHne9mL8D6k/1MNxzQfe+w
	 ADiTd5r+geweva742XHFyh0JSJ5QAhwZRWZOIfKtqtY8zW3lVJHi0VS5NUP18iomdGt0E
	 DVPY108mV4a48mmw8D9Wbh7/YUKLT/yDFPTmOHvf9vU60iuRvNfhJANvAXX/0oQeyqGuQ
	 I4M5CBbhHFijrOH8C9jXy35lHmfmmJBkf3X/xtAYgY29Q8SeWBq9ITt9s8Okr6GusYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FjJEVcvN;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457FD606E7EA;
	Mon, 14 Dec 2026 14:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457FD606E7EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FjJEVcvN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259520;
	bh=Ie73/8OwjAEQBBoG3nfAki7SN8IB7cK2kyOFjWmaui8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FjJEVcvNNltLg5j8DBmL5BbzEA7oT+oodILtFodsfGavclSeON11/nDmTm0HFOoz5
	 +kpLIzIh3MTDGNNnOt8NZWy25F6v4+4ezDaOmWzNyTN8YB76VLAyyGuHZequXgYbN5
	 PUkqjjAEgD13l+0p2W1BfKrG+03fAI97dT7UYYjLPPSMUmZwQmelXxJTaGM+SEKzWd
	 qDKX7qholX7SElExv54jTrjE3GnATsKio0WrbcG0HWPN8s5Gxk+Ws+9tx1pGfXKFru
	 dergRYbN1v/O/o2JvfGPeXHKBPzqppEKOhgRQ1M0k4+qYBUHl73kyYz1CAE4+7OOxL
	 CjXRd4oQU2wqA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z45wTjzgTm;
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
Subject: [PATCH v16 54/58] sched/deadline: Count a task that departs as its CPU goes offline
Date: Mon, 14 Dec 2026 09:45:05 -0500
Message-ID: <c16a2707cd7d1ca048663264b1896fd46eed2b28.1797258820.git.mathieu.desnoyers@efficios.com>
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

The mark covers two more cases of a task that departs during the
rebuild:
- Its recorded CPU stays active, but the rebuild moves that CPU to
  another root domain, such as a new partition. The clear would count
  the task there, in a root domain that did not admit it.
- A boost brought it back into the class during the rebuild, after an
  earlier rebuild dropped its bandwidth. The clear would skip that
  bandwidth as dropped, and no root domain would count it.

Earlier patches of this series keep departed bandwidth across a
rebuild, but leave this window open. Before them, every rebuild dropped
it. The bug was found by reading, and was not reproduced.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  6 +--
 kernel/sched/deadline.c | 83 +++++++++++++++++++++++++++++++----------
 2 files changed, 67 insertions(+), 22 deletions(-)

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
index 9890d2bb8abd..a9b8e9f3bcc3 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -243,22 +243,26 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *  - One less: the clear wiped the bandwidth. The clear puts back a
  *    departed task, and the walk counts a task in the class.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
- *    that is out of the class stays out, unless dl_task_undepart()
- *    marked it one rebuild ahead in dl_bw_skip_gen. A task in the class
- *    is counted again. So is a departed task that a boost brings back
- *    into the class.
+ *    that is out of the class stays out, unless dl_task_depart() or
+ *    dl_task_undepart() marked it one rebuild ahead in dl_bw_skip_gen.
+ *    A task in the class is counted again. So is a departed task that a
+ *    boost brings back into the class.
  *
  * Outside a rebuild, a release removes the bandwidth only if the value is
  * equal.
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
+ * list already, leave it there. While the sched domains are rebuilt, mark
+ * @p, so that dl_clear_root_domains() counts it. Outside that rebuild,
+ * count @p now if the last rebuild of the accounting left it out, or has
+ * not reached it yet. The caller holds the rq lock of @p.
  */
 static void dl_task_depart(struct task_struct *p)
 {
@@ -461,6 +466,28 @@ static void dl_task_depart(struct task_struct *p)
 	guard(raw_spinlock)(&dl_departed_lock);
 	if (dl_se->dl_bw_cpu < 0)
 		return;
+	/*
+	 * While the sched domains are rebuilt, the CPU recorded can be going
+	 * offline. dl_bw_rebuild_begin() recorded an active CPU only for the
+	 * tasks on the list at that time. So dl_clear_root_domains() would
+	 * drop the bandwidth of @p. An active CPU recorded can also move to
+	 * another root domain, such as a new partition. The clear would then
+	 * count @p there, in a root domain that did not admit it, and that
+	 * the mask of @p may not reach. And a boost during the rebuild can
+	 * have brought back @p with a bandwidth that no root domain counts. But
+	 * every caller has @p in the class, or just leaving it, so @p ran on
+	 * a CPU of its mask. Mark @p, so that the clear counts it on the
+	 * CPU the walk would pick.
+	 *
+	 * Until the clear, only a release can change the record or dl_bw_gen
+	 * of @p. Every count and every move waits for the end of the rebuild.
+	 * A release takes @p off the list and leaves the mark. Outside an
+	 * admission, dl_bw is cleared right after the release, so that stale
+	 * mark is harmless. An admission waits for the end of the walk, so
+	 * its release cannot run before the clear.
+	 */
+	if (dl_bw_rebuilding())
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);
 	if (!list_empty(&dl_se->dl_departed_node)) {
 		/*
 		 * dl_clear_root_domains() reads a task on the list without its
@@ -560,6 +587,13 @@ static void dl_task_undepart(struct task_struct *p)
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
@@ -4906,8 +4940,9 @@ void dl_rebuild_rd_accounting(void)
  * back the bandwidth of the tasks on dl_departed_list, which the walk of
  * the task list can miss. Count a task that still runs in the class on
  * the CPU the walk would pick. Put a task out of the class in the root
- * domain of the CPU recorded for it. If that CPU is not active, drop its
- * bandwidth. dl_add_task_root_domain() then adds the deadline tasks.
+ * domain of the CPU recorded for it, or drop its bandwidth if that CPU is
+ * not active. Count a task that dl_bw_skip_gen marks on the CPU the walk
+ * would pick. dl_add_task_root_domain() then adds the deadline tasks.
  */
 static void dl_clear_root_domains(void)
 {
@@ -4976,15 +5011,25 @@ static void dl_clear_root_domains(void)
 				goto left_out;
 			goto count;
 		}
+		/*
+		 * Count a task marked through dl_bw_skip_gen on the CPU the
+		 * walk would pick. dl_task_depart() or dl_task_undepart()
+		 * marked it while the sched domains were rebuilt. It was in
+		 * the class then, so it ran on a CPU of its mask. The mask is
+		 * read without the locks of the task, as above.
+		 */
+		if (dl_se->dl_bw_skip_gen == dl_bw_gen) {
+			cpu = data_race(dl_task_count_cpu(p));
+			if (cpu >= nr_cpu_ids)
+				goto left_out;
+			goto count;
+		}
 		/*
 		 * Skip bandwidth that an earlier rebuild dropped. It is not
 		 * counted now, and its release removes nothing
-		 * (dl_task_release_bw()). Count it anyway if
-		 * dl_task_undepart() asked for it through dl_bw_skip_gen: a
-		 * boost brought an exited task back into the class.
+		 * (dl_task_release_bw()).
 		 */
-		if (dl_se->dl_bw_gen != dl_bw_gen - 1 &&
-		    dl_se->dl_bw_skip_gen != dl_bw_gen)
+		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
 			goto left_out;
 		/*
 		 * Drop the bandwidth of a departed task whose CPU is inactive.
-- 
2.47.3

