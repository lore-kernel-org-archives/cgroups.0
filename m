Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835366;
	b=gTkBg8qNJd5Tn3gjDgqA0v9e5FwiR6adzbxlozV02KzjZx4RvlPQi6JR2Q1d/n6lWFg2
	 PEK/HAAM/KsqvXPp/4KTXz02anwRo+/7iNKkjRU2EJo7wUqnYPDDja8RPnNixainwp2wt
	 x43rHhYIAu37WBTL5mRPkM7pA6C5AA6pmocaeWvgMvylTJSFZNHWkzWQn2pgplRJQJjXn
	 4Q0DH164X7jzY0fNhPOpLKfKn5DRoXAPS13K/wU92YHf3ig+XJHnxwl3ZdG5b2J2igtOn
	 rraw0bmyEStyNqspWGBc42oJDyaZbFQeOYx4h2JlM+vuUKMuDqJApzleTVV2U0GxzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835366;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cTRrzWq5o6DevJdOQ6AYH/c0QrRVZ0Ebmo1inYGYv+c=;
	b=kDOwMsPM5k1kbOz8ZWz+4R6gA3YyaOauoIPEWQTlSqVMMnGc1UiTr+zG5iA5I7BBfsr4
	 pEUFve3Dxc5q6lxuGy02UZbLmSAAqu9zUsZ40Afh6rGVU3XBeX6mCRiRz/VRO6jmr4sug
	 lqVC+EfWUul96DhJp+AzluuqMdXl7M+GXCC3AzfOQN1jt7T6JtdZsvJ2XFh95qWdFGpMm
	 HulWdu+mkwpnrBhtEwEiYVeRga2YdEy2McL/pD+tbdOWtO+NLBTw73sdt1nwPHMHwi+Wr
	 kZ3idF8HTxszM7ePrZuAYmRqnJNxIgNJcouAgBH4y9LTmUK3HgQyohXq8u1lnEe+a/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pm+WEo+m;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BD8606A687
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BD8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pm+WEo+m
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xV5I59whIGZbb1HYW5ogHx9oNvtQJR762n0luxHBZJs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835363; v=1; x=1797440163;
 b=Pm+WEo+m/c4MngudBahLAoR7n8rbRMNeTjOx2UpyP4gx4wYstoHf4euVqbSuoJZlJHRhp9sn
 cmehvX/tNLXpEZ5CTaw0fgmKXD/SCiepr0vpi2w65FgPhBP+w21xceuvoDDYnhy/h/BnTxCw6qi
 XtqZDaqJBizlRh12D5PxsChw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2aa4f34c0b50ae78;
	Wed, 09 Dec 2026 16:56:02 +0000
X-Mizu-Trace-ID: 2aa4f34c0b50ae78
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
	Espen Tveit <espen.tveit@outlook.com>
Subject: [PATCH v4 7/8] cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
Date: Wed,  9 Dec 2026 08:55:24 -0800
Message-ID: <20261209165525.3433580-8-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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

cgroup.freeze holds cgroup_mutex while it walks the subtree and its tasks.
cgroup_mutex kept freeze writers apart, gave new cgroups a stable parent
state, and blocked migrations. Replace it:

 - Serialize cgroup.freeze writers with a new cgroup_freeze_mutex. Nothing
   else takes it.

 - Protect freeze and e_freeze with css_set_lock. cgroup_create() copies
   the parent's e_freeze and links the new cgroup in one css_set_lock
   section, so the walk either sees the new cgroup or the new cgroup sees
   the new state. cgroup_freeze_show() reads freeze without a lock, so
   mark its accesses.

 - Check that the cgroup is alive in the section that changes its state.
   rmdir clears CSS_ONLINE under css_set_lock, so a write either takes
   effect before the removal or fails with ENODEV, as before.

 - Set each task to the state of the cgroup it is in at that moment, under
   css_set_lock, instead of the walk's direction. A task can move after
   the walk picked it. A task that moves to a cgroup that the walk hasn't
   reached gets that cgroup's old state and keeps it until the walk gets
   there. That is a migration racing the freeze, and either order is fine.

 - Update the frozen state, and emit the trace event, in the css_set_lock
   section that changes CGRP_FREEZE. A migration or a fork that doesn't
   revisit the frozen state relies on a cgroup without CGRP_FREEZE not
   being frozen. Otherwise, a task that moves into a cgroup during its
   thaw runs while the cgroup still reports frozen. The task walk then
   only signals the tasks, and cgroups without tasks need none.

 - A task can also move before the walk reaches it, with
   JOBCTL_TRAP_FREEZE still set from an earlier freeze.
   cgroup_freezer_migrate_task() returned early for it, and the task froze
   in a cgroup that isn't freezing. Don't return early while the bit is
   set. All writers of the bit now hold css_set_lock.

 - Read the clock for each cgroup when its state changes, under
   css_set_lock. With one timestamp per walk, a cgroup created during an
   unfreeze walk had its frozen time wrap around to a huge value.

 - A walk can now notify a new cgroup before its files are populated.
   Publish cfile->kn after its timer and lock are set up.

 - Walk the subtree under RCU, pin each cgroup while its tasks are walked,
   and skip removed cgroups, before taking css_set_lock if CSS_ONLINE is
   already clear. Reschedule when needed in a big subtree without tasks.

The walk relies on the task iterator to return every task that doesn't
move during the walk, which commit 32c7f8ae3bba ("cgroup: don't lose a
task in css_task_iter when a migration fails") made true. A task that
moves gets the state of its new cgroup from cgroup_freezer_migrate_task().

Tested in a VM, with sleeps added by a debug patch that is not part of
this series: cgroups created during a freeze come out frozen, tasks that
move during a freeze or thaw end up in their new cgroup's state, a task
whose migration fails during the walk ends up in its cgroup's state,
frozen_usec stays sane, and a task that moves or is cloned into a cgroup
during its thaw never runs while the cgroup reports frozen. The
test_freezer selftest passes with lockdep on. In an 8-CPU VM without lock
debugging, a freeze or thaw write to a cgroup with 1,024 empty children
took a median of 190 us, against 250 us before the series.

Reported-by: Espen Tveit <espen.tveit@outlook.com>
Closes: https://lore.kernel.org/r/AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |   7 ++
 include/linux/cgroup.h      |   2 +-
 kernel/cgroup/cgroup.c      |  64 +++++++-----
 kernel/cgroup/freezer.c     | 191 +++++++++++++++++++++++++++---------
 4 files changed, 192 insertions(+), 72 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index e9a4a98221c0..f9e6a005a1b6 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -452,6 +452,13 @@ struct cgroup_rstat_base_cpu {
 };
 
 struct cgroup_freezer_state {
+	/*
+	 * freeze and e_freeze are protected by css_set_lock.  cgroup_freeze()
+	 * also holds cgroup_freeze_mutex when it changes them.  cgroup_create()
+	 * sets e_freeze of a new cgroup in the css_set_lock section that links
+	 * it to its parent.
+	 */
+
 	/* Should the cgroup and its descendants be frozen. */
 	bool freeze;
 
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index c9ff0e093ce9..ad2c3ed0fd75 100644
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
index d754baab0ec2..ef85b9cbcae9 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4340,7 +4340,7 @@ static int cgroup_freeze_show(struct seq_file *seq, void *v)
 {
 	struct cgroup *cgrp = seq_css(seq)->cgroup;
 
-	seq_printf(seq, "%d\n", cgrp->freezer.freeze);
+	seq_printf(seq, "%d\n", READ_ONCE(cgrp->freezer.freeze));
 
 	return 0;
 }
@@ -4359,15 +4359,20 @@ static ssize_t cgroup_freeze_write(struct kernfs_open_file *of,
 	if (freeze < 0 || freeze > 1)
 		return -ERANGE;
 
-	cgrp = cgroup_kn_lock_live(of->kn, false);
+	/*
+	 * No cgroup_mutex: cgroup_freeze() has its own writer mutex.  Still
+	 * drop the active reference, so that removing the cgroup doesn't wait
+	 * for a long walk or for another writer.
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
@@ -4694,7 +4699,12 @@ static int cgroup_add_file(struct cgroup_subsys_state *css, struct cgroup *cgrp,
 
 		timer_setup(&cfile->notify_timer, cgroup_file_notify_timer, 0);
 		spin_lock_init(&cfile->lock);
-		cfile->kn = kn;
+		/*
+		 * A cgroup.freeze walk can notify a new cgroup before its
+		 * files are populated, see cgroup_create().  Publish the
+		 * initialized timer and lock with the node.
+		 */
+		smp_store_release(&cfile->kn, kn);
 	}
 
 	return 0;
@@ -4952,7 +4962,8 @@ void cgroup_file_notify(struct cgroup_file *cfile)
 	unsigned long flags, last, next;
 	struct kernfs_node *kn = NULL;
 
-	if (!READ_ONCE(cfile->kn))
+	/* pairs with smp_store_release() in cgroup_add_file() */
+	if (!smp_load_acquire(&cfile->kn))
 		return;
 
 	if (timer_pending(&cfile->notify_timer))
@@ -6200,23 +6211,7 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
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
@@ -6235,6 +6230,27 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 
 	/* allocation complete, commit to creation */
 	spin_lock_irq(&css_set_lock);
+
+	/*
+	 * New cgroup inherits effective freeze counter, and if the parent has
+	 * to be frozen, the child has too.  cgroup_freeze() doesn't hold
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
@@ -6247,9 +6263,9 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 		if (cgrp->freezer.e_freeze)
 			tcgrp->freezer.nr_frozen_descendants++;
 	}
-	spin_unlock_irq(&css_set_lock);
 
 	list_add_tail_rcu(&cgrp->self.sibling, &cgroup_parent(cgrp)->self.children);
+	spin_unlock_irq(&css_set_lock);
 	atomic_inc(&root->nr_cgrps);
 	cgroup_get_live(parent);
 
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index b905df5e416b..9ba22dd91163 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -167,33 +167,70 @@ static void cgroup_freeze_task(struct task_struct *task, bool freeze)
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
+ * e_freeze.  Return true if e_freeze changed.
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
+	 * Update the frozen state in the section that changes CGRP_FREEZE.  A
+	 * fork or a migration that doesn't revisit the frozen state relies on a
+	 * cgroup without CGRP_FREEZE not being frozen.  Tasks that freeze or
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
+	struct cgroup *tcgrp;
+
 	css_task_iter_start(&cgrp->self, 0, &it);
 	while ((task = css_task_iter_next(&it))) {
 		/*
@@ -202,17 +239,19 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze, u64 ts_nsec)
 		 */
 		if (task->flags & PF_KTHREAD)
 			continue;
-		cgroup_freeze_task(task, freeze);
+
+		/*
+		 * Without cgroup_mutex, @task can have migrated since the
+		 * iterator returned it, and cgroup_freezer_migrate_task() has
+		 * already set it to its new cgroup's state.  Set it to the
+		 * state of the cgroup it is in now.
+		 */
+		spin_lock_irq(&css_set_lock);
+		tcgrp = task_dfl_cgroup(task);
+		cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &tcgrp->flags));
+		spin_unlock_irq(&css_set_lock);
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
@@ -232,11 +271,18 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 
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
@@ -257,55 +303,102 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
 }
 
-void cgroup_freeze(struct cgroup *cgrp, bool freeze)
+/*
+ * Serializes cgroup.freeze writers.  The freeze state is protected by
+ * css_set_lock, which cgroup_create() uses to inherit it, so cgroup_mutex is
+ * not needed.
+ */
+static DEFINE_MUTEX(cgroup_freeze_mutex);
+
+int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 {
 	struct cgroup_subsys_state *css;
-	struct cgroup *parent;
-	struct cgroup *dsct;
 	bool applied = false;
-	u64 ts_nsec;
-	bool old_e;
+	int ret = 0;
 
-	lockdep_assert_held(&cgroup_mutex);
+	mutex_lock(&cgroup_freeze_mutex);
 
 	/*
-	 * Nothing changed? Just exit.
+	 * rmdir clears CSS_ONLINE under css_set_lock, so change the state of
+	 * @cgrp in the section that tests it: the write takes effect before the
+	 * cgroup is removed or fails.  Nothing changed? Just exit.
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
+		goto out_unlock;
+	}
+	WRITE_ONCE(cgrp->freezer.freeze, freeze);
+	applied = cgroup_apply_freeze(cgrp);
+	spin_unlock_irq(&css_set_lock);
 
 	/*
-	 * Propagate changes downwards the cgroup tree.
+	 * Propagate changes downwards the cgroup tree: set the state of each
+	 * cgroup, then of its tasks.  A task that moves to a cgroup that the
+	 * walk hasn't reached gets that cgroup's old state and keeps it until
+	 * the walk gets there.  That is a migration racing the freeze, and
+	 * either order is fine.  New cgroups inherit e_freeze from their parent
+	 * under css_set_lock and become visible to this walk in the same
+	 * critical section, see cgroup_create().  Removed cgroups are skipped.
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
+		if (!cgroup_is_populated(dsct) || !css_tryget_online(css))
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
@@ -320,4 +413,8 @@ void cgroup_freeze(struct cgroup *cgrp, bool freeze)
 				  test_bit(CGRP_FROZEN, &cgrp->flags));
 		cgroup_file_notify(&cgrp->events_file);
 	}
+
+out_unlock:
+	mutex_unlock(&cgroup_freeze_mutex);
+	return ret;
 }
-- 
2.53.1-Meta

