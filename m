Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732209;
	b=KcyeTUtfMEj4x56JTUPt0RzLTwMJpbJ5LRx67S6+5cVRmsfTqb/+kobEqRT9Jjt8G079
	 fjGBAyASfOkeR32iYmXN4du70zmwmb6XOaaDuvy4D0t2U5kva/JSBdQhW+9iY0hp8svGK
	 U6W1hLK9fwGQU8TwkzhkGHUIbLEsRFJpJlujBM5z7ZGJDz2Tr68672WFEMBHYbuOeMrS7
	 FZC8zz0kKAD2PvIoX/i/VjWW4S9VZFRv7yWoDh/UFNEycMM5A4cz+c9AsKmbeZDSJ8/uv
	 ctWwi1b+VXLE66yb9P6EUUwJbCSU1YeyJvEaNeTHzTb+IxAJhY4y/h5hpzSWdQ74Lbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732209;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hKDmfFYUuyKmCvNb4WlL6KBmLaQtfjZfaAq3mWoN/YQ=;
	b=4PcELG0J+Piq+rk+3peL8aPCzOe5E36Dxhu+s3usv9ASux0Iny5ZhWKuttcHyyBDggR0
	 iU4LOmkiUu93AiljhcgRXTJ4Aj0/rPx3JZ+mwIZ8WII5uilBeANMtctxi1W+4UwK1QEFZ
	 QryQJkBHLb4BB2X11drGoyUz9DJZc3FUhbdslLWPR1OHgzm6rUC5EoDfJQtM0x+Y3P01y
	 FVkTHoyVJHBeoADgjlJ39rNZP16Dp2Vgyvtnn616dIpxVFf/FQZIrwF1jgki71lLlE5MM
	 t0xsgjoBhnBmaCNtu1m+sr06wm2fDbUSpaml8Bg/33UFhTYkU4XtjENmB1Kp4x52rFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WoByDJKz;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B4E606A337
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B4E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WoByDJKz
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=44BIMLvnProgiKS0xiFKD/04n7VrAAOJXUI/oRywD1A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732206; v=1; x=1798337006;
 b=WoByDJKzjN0TwryjfmbuSIvghc6bBbbkgc2SjKIcGVivm6kdwDwInlsi5zoYH10r2bXsPNQd
 G6nTjMjyT3DdFZ5OQiVQQLypv7QmXT3HLRkwNTYbaWhTyYc2G1uMjTA+e5A2xbdX/Z1qb3jrcFV
 mGJKwd/CJYjFAJV7MJ7X9J/c=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9cf27353941c8fd3;
	Sun, 20 Dec 2026 02:03:26 +0000
X-Mizu-Trace-ID: 9cf27353941c8fd3
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Espen Tveit <espen.tveit@outlook.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 7/8] cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
Date: Sat, 19 Dec 2026 18:02:39 -0800
Message-ID: <20261220020240.1706607-8-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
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

cgroup.freeze holds cgroup_mutex while it walks the subtree and its
tasks. cgroup_mutex kept freeze writers apart, gave new cgroups a stable
parent state, and blocked migrations. Replace it:

 - Protect freeze and e_freeze with css_set_lock. cgroup_create()
   inherits e_freeze and links the new cgroup in one css_set_lock
   section, so the walk either sees the new cgroup or the new cgroup
   sees the new state. A write checks that the cgroup is alive in the
   section that changes its state, so it takes effect before rmdir or
   fails with ENODEV, as before.

 - Don't serialize writers. Each step of the walk sets a cgroup or a
   task from the current state under css_set_lock, and a walk that
   changes a cgroup goes on to its tasks and children, so interleaved
   walks end in the state that the final cgroup.freeze values call for.

 - Set each task to the state of the cgroup it is in at that moment,
   instead of the walk's direction, as it can move after the walk picked
   it. Set its trap bit under css_set_lock and wake it up after dropping
   css_set_lock. Waking the tasks under css_set_lock made forks in
   another cgroup ten times slower at the 99th percentile while a cgroup
   of 10,000 processes was frozen and thawed in a loop.

 - Update the frozen state, and emit the trace event, in the section
   that changes CGRP_FREEZE. Otherwise a task that moves into a cgroup
   during its thaw runs while the cgroup still reports frozen. The task
   walk then only signals tasks, and skips cgroups without tasks of
   their own.

 - cgroup_freezer_migrate_task() returned early for a task that still
   had JOBCTL_TRAP_FREEZE from an earlier freeze, and the task froze in a
   cgroup that isn't freezing. Don't return early while the bit is set.
   All writers of the bit now hold css_set_lock.

 - Read the clock for each cgroup when its state changes. With one
   timestamp per walk, a cgroup created during an unfreeze walk had its
   frozen time wrap around.

 - A walk can now notify a new cgroup before its files are populated,
   so publish cfile->kn after its timer and lock are set up.

 - Walk the subtree under RCU, pin each cgroup while its tasks are
   walked, skip removed cgroups without taking css_set_lock, and
   reschedule in a big subtree without tasks.

A task that moves gets the state of its new cgroup from
cgroup_freezer_migrate_task(), and the task iterator returns every task
that doesn't move, see commit 32c7f8ae3bba ("cgroup: don't lose a task
in css_task_iter when a migration fails").

Reported-by: Espen Tveit <espen.tveit@outlook.com>
Closes: https://lore.kernel.org/r/AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |   6 +
 include/linux/cgroup.h      |   2 +-
 kernel/cgroup/cgroup.c      |  63 ++++++----
 kernel/cgroup/freezer.c     | 233 +++++++++++++++++++++++++++---------
 4 files changed, 224 insertions(+), 80 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 0d604aba5a80..5c2f9d22ef3d 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -461,6 +461,12 @@ struct cgroup_rstat_base_cpu {
 };
 
 struct cgroup_freezer_state {
+	/*
+	 * freeze and e_freeze are protected by css_set_lock. cgroup_create()
+	 * sets e_freeze of a new cgroup in the css_set_lock section that links
+	 * it to its parent.
+	 */
+
 	/* Should the cgroup and its descendants be frozen. */
 	bool freeze;
 
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 31b0e8ec523f..be8f86b2837d 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -940,7 +940,7 @@ static inline void cgroup_sk_free(struct sock_cgroup_data *skcd) {}
 void cgroup_enter_frozen(void);
 void cgroup_leave_frozen(bool always_leave);
 void cgroup_update_frozen(struct cgroup *cgrp);
-void cgroup_freeze(struct cgroup *cgrp, bool freeze);
+int cgroup_freeze(struct cgroup *cgrp, bool freeze);
 void cgroup_freezer_migrate_task(struct task_struct *task, struct cgroup *src,
 				 struct cgroup *dst);
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 9a2249a8a4e9..1b7a1f1133e1 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4521,7 +4521,7 @@ static int cgroup_freeze_show(struct seq_file *seq, void *v)
 {
 	struct cgroup *cgrp = seq_css(seq)->cgroup;
 
-	seq_printf(seq, "%d\n", cgrp->freezer.freeze);
+	seq_printf(seq, "%d\n", READ_ONCE(cgrp->freezer.freeze));
 
 	return 0;
 }
@@ -4540,15 +4540,19 @@ static ssize_t cgroup_freeze_write(struct kernfs_open_file *of,
 	if (freeze < 0 || freeze > 1)
 		return -ERANGE;
 
-	cgrp = cgroup_kn_lock_live(of->kn, false);
+	/*
+	 * No cgroup_mutex, see cgroup_freeze(). Still drop the active
+	 * reference, so that removing the cgroup doesn't wait for a long walk.
+	 */
+	cgrp = cgroup_kn_break_active(of->kn);
 	if (IS_ERR(cgrp))
 		return PTR_ERR(cgrp);
 
-	cgroup_freeze(cgrp, freeze);
+	ret = cgroup_freeze(cgrp, freeze);
 
-	cgroup_kn_unlock(of->kn);
+	cgroup_kn_unbreak_active(of->kn, cgrp);
 
-	return nbytes;
+	return ret ?: nbytes;
 }
 
 static void __cgroup_kill(struct cgroup *cgrp)
@@ -4896,7 +4900,12 @@ static int cgroup_add_file(struct cgroup_subsys_state *css, struct cgroup *cgrp,
 
 		timer_setup(&cfile->notify_timer, cgroup_file_notify_timer, 0);
 		spin_lock_init(&cfile->lock);
-		cfile->kn = kn;
+		/*
+		 * A cgroup.freeze walk can notify a new cgroup before its
+		 * files are populated, see cgroup_create(). Publish the
+		 * initialized timer and lock with the node.
+		 */
+		smp_store_release(&cfile->kn, kn);
 	}
 
 	return 0;
@@ -5154,7 +5163,8 @@ void cgroup_file_notify(struct cgroup_file *cfile)
 	unsigned long flags, last, next;
 	struct kernfs_node *kn = NULL;
 
-	if (!READ_ONCE(cfile->kn))
+	/* pairs with smp_store_release() in cgroup_add_file() */
+	if (!smp_load_acquire(&cfile->kn))
 		return;
 
 	if (timer_pending(&cfile->notify_timer))
@@ -6417,23 +6427,7 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 	for_each_subsys(ss, i)
 		RCU_INIT_POINTER(cgrp->e_css[i], cgroup_e_css(parent, ss));
 
-	/*
-	 * New cgroup inherits effective freeze counter, and
-	 * if the parent has to be frozen, the child has too.
-	 */
-	cgrp->freezer.e_freeze = parent->freezer.e_freeze;
 	seqcount_spinlock_init(&cgrp->freezer.freeze_seq, &css_set_lock);
-	if (cgrp->freezer.e_freeze) {
-		/*
-		 * Set the CGRP_FREEZE flag, so when a process will be
-		 * attached to the child cgroup, it will become frozen.
-		 * At this point the new cgroup is unpopulated, so we can
-		 * consider it frozen immediately.
-		 */
-		set_bit(CGRP_FREEZE, &cgrp->flags);
-		cgrp->freezer.freeze_start_nsec = ktime_get_ns();
-		set_bit(CGRP_FROZEN, &cgrp->flags);
-	}
 
 	if (notify_on_release(parent))
 		set_bit(CGRP_NOTIFY_ON_RELEASE, &cgrp->flags);
@@ -6452,6 +6446,27 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 
 	/* allocation complete, commit to creation */
 	spin_lock_irq(&css_set_lock);
+
+	/*
+	 * New cgroup inherits effective freeze counter, and if the parent has
+	 * to be frozen, the child has too. cgroup_freeze() doesn't hold
+	 * cgroup_mutex: inherit and become visible to its descendant walk in
+	 * the same css_set_lock section, so that the walk either sees the new
+	 * cgroup or the new cgroup sees the parent's new state.
+	 */
+	cgrp->freezer.e_freeze = parent->freezer.e_freeze;
+	if (cgrp->freezer.e_freeze) {
+		/*
+		 * Set the CGRP_FREEZE flag, so when a process will be
+		 * attached to the child cgroup, it will become frozen.
+		 * At this point the new cgroup is unpopulated, so we can
+		 * consider it frozen immediately.
+		 */
+		set_bit(CGRP_FREEZE, &cgrp->flags);
+		cgrp->freezer.freeze_start_nsec = ktime_get_ns();
+		set_bit(CGRP_FROZEN, &cgrp->flags);
+	}
+
 	for (i = 0; i < level; i++) {
 		tcgrp = cgrp->ancestors[i];
 		tcgrp->nr_descendants++;
@@ -6464,9 +6479,9 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 		if (cgrp->freezer.e_freeze)
 			tcgrp->freezer.nr_frozen_descendants++;
 	}
-	spin_unlock_irq(&css_set_lock);
 
 	list_add_tail_rcu(&cgrp->self.sibling, &cgroup_parent(cgrp)->self.children);
+	spin_unlock_irq(&css_set_lock);
 	atomic_inc(&root->nr_cgrps);
 	cgroup_get_live(parent);
 
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 47eda6c7f4f5..18d16aa496aa 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -146,6 +146,27 @@ void cgroup_leave_frozen(bool always_leave)
  * Freeze or unfreeze the task by setting or clearing the JOBCTL_TRAP_FREEZE
  * jobctl bit.
  */
+/*
+ * Set or clear the freeze trap of @task. Called with siglock and css_set_lock
+ * held: cgroup_freezer_migrate_task() tests the bit under css_set_lock.
+ */
+static void cgroup_set_freeze_trap(struct task_struct *task, bool freeze)
+{
+	if (freeze)
+		task->jobctl |= JOBCTL_TRAP_FREEZE;
+	else
+		task->jobctl &= ~JOBCTL_TRAP_FREEZE;
+}
+
+/* Wake @task up to act on its freeze trap, with siglock held. */
+static void cgroup_wake_freeze_trap(struct task_struct *task, bool freeze)
+{
+	if (freeze)
+		signal_wake_up(task, false);
+	else
+		wake_up_process(task);
+}
+
 static void cgroup_freeze_task(struct task_struct *task, bool freeze)
 {
 	unsigned long flags;
@@ -154,64 +175,111 @@ static void cgroup_freeze_task(struct task_struct *task, bool freeze)
 	if (!lock_task_sighand(task, &flags))
 		return;
 
-	if (freeze) {
-		task->jobctl |= JOBCTL_TRAP_FREEZE;
-		signal_wake_up(task, false);
-	} else {
-		task->jobctl &= ~JOBCTL_TRAP_FREEZE;
-		wake_up_process(task);
-	}
+	cgroup_set_freeze_trap(task, freeze);
+	cgroup_wake_freeze_trap(task, freeze);
 
 	unlock_task_sighand(task, &flags);
 }
 
 /*
- * Freeze or unfreeze all tasks in the given cgroup.
+ * Set or clear CGRP_FREEZE on a cgroup whose effective freeze state changed.
+ * Read the clock here: a cgroup created during an unfreeze walk takes its
+ * freeze_start_nsec from the time it was created.
  */
-static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze, u64 ts_nsec)
+static void cgroup_set_freeze(struct cgroup *cgrp, bool freeze)
 {
-	struct css_task_iter it;
-	struct task_struct *task;
+	u64 now = ktime_get_ns();
 
-	lockdep_assert_held(&cgroup_mutex);
+	lockdep_assert_held(&css_set_lock);
 
-	spin_lock_irq(&css_set_lock);
 	write_seqcount_begin(&cgrp->freezer.freeze_seq);
 	if (freeze) {
 		set_bit(CGRP_FREEZE, &cgrp->flags);
-		cgrp->freezer.freeze_start_nsec = ts_nsec;
+		cgrp->freezer.freeze_start_nsec = now;
 	} else {
 		clear_bit(CGRP_FREEZE, &cgrp->flags);
-		cgrp->freezer.frozen_nsec += (ts_nsec -
-			cgrp->freezer.freeze_start_nsec);
+		cgrp->freezer.frozen_nsec +=
+			now - cgrp->freezer.freeze_start_nsec;
 	}
 	write_seqcount_end(&cgrp->freezer.freeze_seq);
-	spin_unlock_irq(&css_set_lock);
+}
 
-	if (freeze)
+/*
+ * Update the state of @cgrp after a change of its freeze or of its parent's
+ * e_freeze. Return true if e_freeze changed.
+ */
+static bool cgroup_apply_freeze(struct cgroup *cgrp)
+{
+	bool e_freeze;
+
+	lockdep_assert_held(&css_set_lock);
+
+	e_freeze = cgrp->freezer.freeze ||
+		   cgroup_parent(cgrp)->freezer.e_freeze;
+	if (cgrp->freezer.e_freeze == e_freeze)
+		return false;
+
+	cgrp->freezer.e_freeze = e_freeze;
+	cgroup_set_freeze(cgrp, e_freeze);
+	if (e_freeze)
 		TRACE_CGROUP_PATH(freeze, cgrp);
 	else
 		TRACE_CGROUP_PATH(unfreeze, cgrp);
 
+	/*
+	 * Update the frozen state in the section that changes CGRP_FREEZE. A
+	 * fork or a migration that doesn't revisit the frozen state relies on a
+	 * cgroup without CGRP_FREEZE not being frozen. Tasks that freeze or
+	 * thaw later update it again.
+	 */
+	cgroup_update_frozen(cgrp);
+	return true;
+}
+
+/*
+ * Freeze or unfreeze all tasks in the given cgroup after its CGRP_FREEZE
+ * changed.
+ */
+static void cgroup_do_freeze(struct cgroup *cgrp)
+{
+	struct css_task_iter it;
+	struct task_struct *task;
+
 	css_task_iter_start(&cgrp->self, 0, &it);
 	while ((task = css_task_iter_next(&it))) {
+		unsigned long flags;
+		bool freeze;
+
 		/*
 		 * Ignore kernel threads here. Freezing cgroups containing
 		 * kthreads isn't supported.
 		 */
 		if (task->flags & PF_KTHREAD)
 			continue;
-		cgroup_freeze_task(task, freeze);
+
+		/*
+		 * Without cgroup_mutex, @task can have migrated since the
+		 * iterator returned it, and cgroup_freezer_migrate_task() has
+		 * already set it to its new cgroup's state. Set its trap for the
+		 * state of the cgroup it is in now, under css_set_lock. Wake it
+		 * up after dropping css_set_lock, still under siglock, so that
+		 * the wakeups of a big cgroup don't hold up forks, exits and
+		 * migrations elsewhere.
+		 */
+		spin_lock_irq(&css_set_lock);
+		if (!lock_task_sighand(task, &flags)) {
+			spin_unlock_irq(&css_set_lock);
+			continue;
+		}
+		freeze = test_bit(CGRP_FREEZE, &task_dfl_cgroup(task)->flags);
+		cgroup_set_freeze_trap(task, freeze);
+		spin_unlock(&css_set_lock);
+
+		cgroup_wake_freeze_trap(task, freeze);
+		unlock_task_sighand(task, &flags);
+		local_irq_enable();
 	}
 	css_task_iter_end(&it);
-
-	/*
-	 * Cgroup state should be revisited here to cover empty leaf cgroups
-	 * and cgroups which descendants are already in the desired state.
-	 */
-	spin_lock_irq(&css_set_lock);
-	cgroup_update_frozen(cgrp);
-	spin_unlock_irq(&css_set_lock);
 }
 
 /*
@@ -231,11 +299,18 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 
 	/*
 	 * It's not necessary to do changes if both of the src and dst cgroups
-	 * are not freezing and task is not frozen.
+	 * are not freezing and task is not frozen, unless the task still has
+	 * the freeze trap set: an unfreeze clears CGRP_FREEZE before it gets
+	 * to the tasks.
 	 */
 	if (!test_bit(CGRP_FREEZE, &src->flags) &&
 	    !test_bit(CGRP_FREEZE, &dst->flags) &&
-	    !task->frozen)
+	    !task->frozen &&
+	    /*
+	     * The trap bit is set and cleared under css_set_lock, but other
+	     * jobctl bits change under siglock alone.
+	     */
+	    !data_race(task->jobctl & JOBCTL_TRAP_FREEZE))
 		return;
 
 	/*
@@ -256,55 +331,101 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
 }
 
-void cgroup_freeze(struct cgroup *cgrp, bool freeze)
+/*
+ * Writers of cgroup.freeze hold neither cgroup_mutex nor a lock of their own.
+ * The walk sets each cgroup from its own setting and its parent's current
+ * state, and each task from the state of the cgroup it is in at that moment,
+ * all under css_set_lock. A walk that changes a cgroup goes on to its tasks and
+ * children, so interleaved walks end in the state that the final cgroup.freeze
+ * values call for.
+ */
+int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 {
 	struct cgroup_subsys_state *css;
-	struct cgroup *parent;
-	struct cgroup *dsct;
 	bool applied = false;
-	u64 ts_nsec;
-	bool old_e;
-
-	lockdep_assert_held(&cgroup_mutex);
+	int ret = 0;
 
 	/*
-	 * Nothing changed? Just exit.
+	 * rmdir clears CSS_ONLINE under css_set_lock, so change the state of
+	 * @cgrp in the section that tests it: the write takes effect before the
+	 * cgroup is removed or fails. Nothing changed? Just exit.
 	 */
-	if (cgrp->freezer.freeze == freeze)
-		return;
-
-	cgrp->freezer.freeze = freeze;
-	ts_nsec = ktime_get_ns();
+	spin_lock_irq(&css_set_lock);
+	if (cgroup_is_dead(cgrp))
+		ret = -ENODEV;
+	if (ret || cgrp->freezer.freeze == freeze) {
+		spin_unlock_irq(&css_set_lock);
+		return ret;
+	}
+	WRITE_ONCE(cgrp->freezer.freeze, freeze);
+	applied = cgroup_apply_freeze(cgrp);
+	spin_unlock_irq(&css_set_lock);
 
 	/*
-	 * Propagate changes downwards the cgroup tree.
+	 * Propagate changes downwards the cgroup tree: set the state of each
+	 * cgroup, then of its tasks. A task that moves to a cgroup that the
+	 * walk hasn't reached gets that cgroup's old state and keeps it until
+	 * the walk gets there. That is a migration racing the freeze, and
+	 * either order is fine. New cgroups inherit e_freeze from their parent
+	 * under css_set_lock and become visible to this walk in the same
+	 * critical section, see cgroup_create(). Removed cgroups are skipped.
+	 * A cgroup removed during the walk only has exiting tasks, and
+	 * cgroup_update_frozen() leaves it alone.
 	 */
+	rcu_read_lock();
 	css_for_each_descendant_pre(css, &cgrp->self) {
-		dsct = css->cgroup;
+		struct cgroup *dsct = css->cgroup;
+		bool changed;
+
+		/* a big subtree without tasks can take a while */
+		if (need_resched() && css_tryget(css)) {
+			rcu_read_unlock();
+			cond_resched();
+			rcu_read_lock();
+			css_put(css);
+		}
 
-		if (cgroup_is_dead(dsct))
+		/*
+		 * Removed cgroups can stay on the children list for long.
+		 * CSS_ONLINE doesn't come back, so skip them without the lock.
+		 */
+		if (!data_race(css_is_online(css))) {
+			css = css_rightmost_descendant(css);
 			continue;
+		}
+
+		/* @cgrp changed above, in the section that tested it */
+		spin_lock_irq(&css_set_lock);
+		if (cgroup_is_dead(dsct))
+			changed = false;
+		else if (dsct == cgrp)
+			changed = applied;
+		else
+			changed = cgroup_apply_freeze(dsct);
+		spin_unlock_irq(&css_set_lock);
 
 		/*
 		 * e_freeze is affected by parent's e_freeze and dst's freeze.
 		 * If old e_freeze eq new e_freeze, no change, its children
 		 * will not be affected. So do nothing and skip the subtree
 		 */
-		old_e = dsct->freezer.e_freeze;
-		parent = cgroup_parent(dsct);
-		dsct->freezer.e_freeze = (dsct->freezer.freeze ||
-					  parent->freezer.e_freeze);
-		if (dsct->freezer.e_freeze == old_e) {
+		if (!changed) {
 			css = css_rightmost_descendant(css);
 			continue;
 		}
 
-		/*
-		 * Do change actual state: freeze or unfreeze.
-		 */
-		cgroup_do_freeze(dsct, freeze, ts_nsec);
-		applied = true;
+		/* do change actual state: freeze or unfreeze the tasks */
+		if (!cgroup_has_tasks(dsct) || !css_tryget_online(css))
+			continue;
+		rcu_read_unlock();
+
+		cgroup_do_freeze(dsct);
+		cond_resched();
+
+		rcu_read_lock();
+		css_put(css);
 	}
+	rcu_read_unlock();
 
 	/*
 	 * Even if the actual state hasn't changed, let's notify a user.
@@ -319,4 +440,6 @@ void cgroup_freeze(struct cgroup *cgrp, bool freeze)
 				  test_bit(CGRP_FROZEN, &cgrp->flags));
 		cgroup_file_notify(&cgrp->events_file);
 	}
+
+	return 0;
 }
-- 
2.53.1-Meta

