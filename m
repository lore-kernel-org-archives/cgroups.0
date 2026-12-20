Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732211;
	b=LVeI0HsXuldoqRJ1QtwRPAcfnBCBvLr9IfqT5+MAhBa9hmknj8pujw5YGpe7q4aodnpg
	 PxxbMPtUU+df+70onHRute4uMJ5ph0uM/dqKNw1eHrnoBc1XSUDuU5a0xxSlB/x1dIoWZ
	 OH9YY1FA6rgdLN5VgjxNpP/t6+xtqVtiNvIGM+Rd0uoiA8LTqRJ3rF25w0ueqU1XhPm5N
	 2vY/BADgfo9dXMTOXb6COvkDt87QpHO/yWu86MsFHHhBbtS9xeWCGzzvhpL0TPeMRKvVw
	 pbcxyJxX5YqiZdrKZLSzQMvbRyjTo85KTYsV5LprNcQzYMJwhTLF0aaoNX7ctJ9GovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732211;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XkLI81A58+2iBhTjmrYJWZUwVXluiXJm47d2jPUoXd8=;
	b=bVnPigpWgK7u9FsG8/SujKl2wtkIvSONmD/YGZLUwPkb4ogp6daktIVKywq7fduylzP0
	 FJxZL9yDdxPQbdsPw2ogF/WcXjKExGE0cNt73Z8miDHhGtIrxFjJfxxB6D7DB3rBbYE91
	 5vxTW71EY7T2LbfYmdgEx8Ofs1bYMzWAZqvvcHU9P+WjegQqOSe7P4tuOdXnMxOS5mknG
	 Y/US6c3xrY+QHGHA7l+mD4C17FMyUy+W3ZuVpUlEpMaQnfr8bLBlS/FOriSQHp8UvpaIk
	 Pgx2PXVfi8y1E+ina07bocW+zn40iNeHto3sJlsRZGU4JOLtUk1BaoPbMejA2dK7wBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D7r2oK88;
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D06606A334
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D06606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D7r2oK88
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=756hYit+fcMvTXoQku32x/YI5Vv2Gb/RBbeZHt/QFMw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732209; v=1; x=1798337009;
 b=D7r2oK886LQ8AB3S/bsPRM/nW3j20+Vb4xeUyqExoSm8v9iAP3Eu1W7BnIlLlb51svu0jUDD
 RlAc4tyLlMeIp6fYeCva7gof73e1Jv2N6L5fzqvUhOU4ip7K7h8BuzxauOTiU64rO6rfCTyNLZ3
 q6WLW4wmUNYD3FDlOYQIhPJ0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1f38e01b07f9c63;
	Sun, 20 Dec 2026 02:03:28 +0000
X-Mizu-Trace-ID: f1f38e01b07f9c63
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
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 8/8] cgroup/freezer: keep the freezer state in cgroup->freezer.flags
Date: Sat, 19 Dec 2026 18:02:40 -0800
Message-ID: <20261220020240.1706607-9-shakeel.butt@linux.dev>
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

The freezer state was split between cgroup->freezer.freeze and e_freeze,
and the CGRP_FREEZE and CGRP_FROZEN bits of cgroup->flags. All of it is
protected by css_set_lock now, while the other bits of cgroup->flags
follow other rules. Keep it in one cgroup->freezer.flags field, with the
names of legacy_freezer.c:

 - CGRP_FREEZING_SELF: cgroup.freeze of the cgroup is 1 (was freeze).
 - CGRP_FREEZING_PARENT: the parent is freezing.
 - CGRP_FROZEN: all own tasks and all descendants are frozen.
 - CGRP_FREEZING: either of the first two (was e_freeze and CGRP_FREEZE).

CGRP_FREEZING changes together with the freeze time, in the freeze_seq
section. cgroup.freeze, cgroup.events and cgroup.stat.local read the flags
without a lock, as before.

No functional change.

Suggested-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  31 +++++-----
 kernel/cgroup/cgroup.c      |  52 +++++++++-------
 kernel/cgroup/freezer.c     | 114 ++++++++++++++++++++----------------
 3 files changed, 112 insertions(+), 85 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 5c2f9d22ef3d..42273cd219ca 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -71,12 +71,6 @@ enum {
 	 * specified at mount time and thus is implemented here.
 	 */
 	CGRP_CPUSET_CLONE_CHILDREN,
-
-	/* Control group has to be frozen. */
-	CGRP_FREEZE,
-
-	/* Cgroup is frozen. */
-	CGRP_FROZEN,
 };
 
 /* cgroup_root->flags */
@@ -460,18 +454,25 @@ struct cgroup_rstat_base_cpu {
 	struct cgroup_base_stat last_subtree_bstat;
 };
 
+/* cgroup->freezer.flags, protected by css_set_lock */
+enum cgroup_freezer_flags {
+	/* cgroup.freeze of this cgroup is 1 */
+	CGRP_FREEZING_SELF	= (1 << 0),
+	/* the parent is freezing */
+	CGRP_FREEZING_PARENT	= (1 << 1),
+	/* all own tasks and all descendants are frozen */
+	CGRP_FROZEN		= (1 << 2),
+
+	/* the cgroup's tasks have to freeze */
+	CGRP_FREEZING		= CGRP_FREEZING_SELF | CGRP_FREEZING_PARENT,
+};
+
 struct cgroup_freezer_state {
 	/*
-	 * freeze and e_freeze are protected by css_set_lock. cgroup_create()
-	 * sets e_freeze of a new cgroup in the css_set_lock section that links
-	 * it to its parent.
+	 * See enum cgroup_freezer_flags. cgroup_create() sets them for a new
+	 * cgroup in the css_set_lock section that links it to its parent.
 	 */
-
-	/* Should the cgroup and its descendants be frozen. */
-	bool freeze;
-
-	/* Should the cgroup actually be frozen? */
-	bool e_freeze;
+	unsigned int flags;
 
 	/* Fields below are protected by css_set_lock */
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 1b7a1f1133e1..3474c57fe9da 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4162,9 +4162,13 @@ static ssize_t cgroup_max_depth_write(struct kernfs_open_file *of,
 static int cgroup_events_show(struct seq_file *seq, void *v)
 {
 	struct cgroup *cgrp = seq_css(seq)->cgroup;
+	unsigned int flags;
+
+	/* a snapshot, the freezer flags change under css_set_lock */
+	flags = data_race(cgrp->freezer.flags);
 
 	seq_printf(seq, "populated %d\n", cgroup_is_populated(cgrp));
-	seq_printf(seq, "frozen %d\n", test_bit(CGRP_FROZEN, &cgrp->flags));
+	seq_printf(seq, "frozen %d\n", !!(flags & CGRP_FROZEN));
 
 	return 0;
 }
@@ -4218,8 +4222,12 @@ static int cgroup_core_local_stat_show(struct seq_file *seq, void *v)
 	do {
 		sequence = read_seqcount_begin(&cgrp->freezer.freeze_seq);
 		freeze_time = cgrp->freezer.frozen_nsec;
-		/* Add in current freezer interval if the cgroup is freezing. */
-		if (test_bit(CGRP_FREEZE, &cgrp->flags))
+		/*
+		 * Add in current freezer interval if the cgroup is freezing.
+		 * CGRP_FREEZING changes inside freeze_seq, the other freezer
+		 * flags don't.
+		 */
+		if (data_race(cgrp->freezer.flags) & CGRP_FREEZING)
 			freeze_time += (ktime_get_ns() -
 					cgrp->freezer.freeze_start_nsec);
 	} while (read_seqcount_retry(&cgrp->freezer.freeze_seq, sequence));
@@ -4520,8 +4528,12 @@ bool cgroup_psi_enabled(void)
 static int cgroup_freeze_show(struct seq_file *seq, void *v)
 {
 	struct cgroup *cgrp = seq_css(seq)->cgroup;
+	unsigned int flags;
+
+	/* a snapshot, the freezer flags change under css_set_lock */
+	flags = data_race(cgrp->freezer.flags);
 
-	seq_printf(seq, "%d\n", READ_ONCE(cgrp->freezer.freeze));
+	seq_printf(seq, "%d\n", !!(flags & CGRP_FREEZING_SELF));
 
 	return 0;
 }
@@ -6448,23 +6460,21 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 	spin_lock_irq(&css_set_lock);
 
 	/*
-	 * New cgroup inherits effective freeze counter, and if the parent has
-	 * to be frozen, the child has too. cgroup_freeze() doesn't hold
-	 * cgroup_mutex: inherit and become visible to its descendant walk in
-	 * the same css_set_lock section, so that the walk either sees the new
-	 * cgroup or the new cgroup sees the parent's new state.
+	 * If the parent has to be frozen, the new cgroup has too.
+	 * cgroup_freeze() doesn't hold cgroup_mutex: inherit and become
+	 * visible to its descendant walk in the same css_set_lock section, so
+	 * that the walk either sees the new cgroup or the new cgroup sees the
+	 * parent's new state.
 	 */
-	cgrp->freezer.e_freeze = parent->freezer.e_freeze;
-	if (cgrp->freezer.e_freeze) {
+	if (parent->freezer.flags & CGRP_FREEZING) {
 		/*
-		 * Set the CGRP_FREEZE flag, so when a process will be
+		 * Set CGRP_FREEZING_PARENT, so when a process will be
 		 * attached to the child cgroup, it will become frozen.
 		 * At this point the new cgroup is unpopulated, so we can
 		 * consider it frozen immediately.
 		 */
-		set_bit(CGRP_FREEZE, &cgrp->flags);
+		cgrp->freezer.flags = CGRP_FREEZING_PARENT | CGRP_FROZEN;
 		cgrp->freezer.freeze_start_nsec = ktime_get_ns();
-		set_bit(CGRP_FROZEN, &cgrp->flags);
 	}
 
 	for (i = 0; i < level; i++) {
@@ -6476,7 +6486,7 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 		 * frozen descendant, but their state can't change because of
 		 * this.
 		 */
-		if (cgrp->freezer.e_freeze)
+		if (cgrp->freezer.flags & CGRP_FROZEN)
 			tcgrp->freezer.nr_frozen_descendants++;
 	}
 
@@ -6785,7 +6795,7 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 		 * If the dying cgroup is frozen, decrease frozen descendants
 		 * counters of ancestor cgroups.
 		 */
-		if (test_bit(CGRP_FROZEN, &cgrp->flags))
+		if (cgrp->freezer.flags & CGRP_FROZEN)
 			tcgrp->freezer.nr_frozen_descendants--;
 	}
 
@@ -7508,7 +7518,7 @@ void cgroup_post_fork(struct task_struct *child,
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
 	bool kill_raced = false;
-	unsigned long cgrp_flags = 0;
+	bool freezing = false;
 	bool kill = false;
 	struct cgroup_subsys *ss;
 	struct css_set *cset;
@@ -7524,11 +7534,11 @@ void cgroup_post_fork(struct task_struct *child,
 		struct cgroup *parent_cgrp = task_dfl_cgroup(current);
 
 		if (kargs->cgrp) {
-			cgrp_flags = kargs->cgrp->flags;
+			freezing = kargs->cgrp->freezer.flags & CGRP_FREEZING;
 			/* a move from the parent's cgroup, see cgroup_kill() */
 			cgroup_subtree_migrated(parent_cgrp, kargs->cgrp);
 		} else {
-			cgrp_flags = cset->dfl_cgrp->flags;
+			freezing = cset->dfl_cgrp->freezer.flags & CGRP_FREEZING;
 		}
 
 		/*
@@ -7549,7 +7559,7 @@ void cgroup_post_fork(struct task_struct *child,
 	}
 
 	if (!(child->flags & PF_KTHREAD)) {
-		if (unlikely(test_bit(CGRP_FREEZE, &cgrp_flags))) {
+		if (unlikely(freezing)) {
 			/*
 			 * If the cgroup has to be frozen, the new task has
 			 * too. Let's set the JOBCTL_TRAP_FREEZE jobctl bit to
@@ -7642,7 +7652,7 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 
 	WARN_ON_ONCE(cgroup_task_frozen(tsk));
 	if (unlikely(!(tsk->flags & PF_KTHREAD) &&
-		     test_bit(CGRP_FREEZE, &task_dfl_cgroup(tsk)->flags)))
+		     (task_dfl_cgroup(tsk)->freezer.flags & CGRP_FREEZING)))
 		cgroup_update_frozen(task_dfl_cgroup(tsk));
 
 	spin_unlock_irqrestore(&css_set_lock, flags);
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 18d16aa496aa..2addeff293c6 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -9,7 +9,7 @@
 #include <trace/events/cgroup.h>
 
 /*
- * Update CGRP_FROZEN of cgroup.flag
+ * Update CGRP_FROZEN of cgroup->freezer.flags
  * Return true if flags is updated; false if flags has no change
  */
 static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
@@ -17,10 +17,13 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
 	lockdep_assert_held(&css_set_lock);
 
 	/* Already there? */
-	if (test_bit(CGRP_FROZEN, &cgrp->flags) == frozen)
+	if (!!(cgrp->freezer.flags & CGRP_FROZEN) == frozen)
 		return false;
 
-	assign_bit(CGRP_FROZEN, &cgrp->flags, frozen);
+	if (frozen)
+		cgrp->freezer.flags |= CGRP_FROZEN;
+	else
+		cgrp->freezer.flags &= ~CGRP_FROZEN;
 
 	cgroup_file_notify(&cgrp->events_file);
 	TRACE_CGROUP_PATH(notify_frozen, cgrp, frozen);
@@ -28,7 +31,7 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
 }
 
 /*
- * A cgroup is frozen when it has to be frozen (CGRP_FREEZE bit set), all of
+ * A cgroup is frozen when it has to be frozen (CGRP_FREEZING), all of
  * its own tasks are frozen and/or stopped, and all of its descendants are
  * frozen.  A non-leaf cgroup can have tasks of its own: threaded cgroups always
  * can, and domain cgroups can while no domain controller is enabled in their
@@ -36,7 +39,7 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
  */
 static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
-	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
+	return (cgrp->freezer.flags & CGRP_FREEZING) &&
 	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
 	       cgrp->freezer.nr_frozen_tasks == cgrp->freezer.nr_tasks;
 }
@@ -121,7 +124,7 @@ void cgroup_leave_frozen(bool always_leave)
 
 	spin_lock_irq(&css_set_lock);
 	cgrp = task_dfl_cgroup(current);
-	if (always_leave || !test_bit(CGRP_FREEZE, &cgrp->flags)) {
+	if (always_leave || !(cgrp->freezer.flags & CGRP_FREEZING)) {
 		cgroup_dec_frozen_cnt(cgrp);
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
@@ -182,54 +185,60 @@ static void cgroup_freeze_task(struct task_struct *task, bool freeze)
 }
 
 /*
- * Set or clear CGRP_FREEZE on a cgroup whose effective freeze state changed.
- * Read the clock here: a cgroup created during an unfreeze walk takes its
- * freeze_start_nsec from the time it was created.
+ * Set @flag, CGRP_FREEZING_SELF or CGRP_FREEZING_PARENT, of @cgrp to @set.
+ * Return true if CGRP_FREEZING changed. Read the clock here: a cgroup created
+ * during an unfreeze walk takes its freeze_start_nsec from the time it was
+ * created.
  */
-static void cgroup_set_freeze(struct cgroup *cgrp, bool freeze)
+static bool cgroup_set_freezing(struct cgroup *cgrp, unsigned int flag,
+				bool set)
 {
-	u64 now = ktime_get_ns();
+	unsigned int old = cgrp->freezer.flags;
+	unsigned int new = set ? old | flag : old & ~flag;
+	bool freezing = new & CGRP_FREEZING;
+	u64 now;
 
 	lockdep_assert_held(&css_set_lock);
 
+	if (freezing == !!(old & CGRP_FREEZING)) {
+		cgrp->freezer.flags = new;
+		return false;
+	}
+
+	now = ktime_get_ns();
 	write_seqcount_begin(&cgrp->freezer.freeze_seq);
-	if (freeze) {
-		set_bit(CGRP_FREEZE, &cgrp->flags);
+	cgrp->freezer.flags = new;
+	if (freezing)
 		cgrp->freezer.freeze_start_nsec = now;
-	} else {
-		clear_bit(CGRP_FREEZE, &cgrp->flags);
+	else
 		cgrp->freezer.frozen_nsec +=
 			now - cgrp->freezer.freeze_start_nsec;
-	}
 	write_seqcount_end(&cgrp->freezer.freeze_seq);
+	return true;
 }
 
 /*
- * Update the state of @cgrp after a change of its freeze or of its parent's
- * e_freeze. Return true if e_freeze changed.
+ * Update the state of @cgrp after a change of its CGRP_FREEZING_SELF or of its
+ * parent's CGRP_FREEZING, by setting @flag to @set. Return true if
+ * CGRP_FREEZING changed.
  */
-static bool cgroup_apply_freeze(struct cgroup *cgrp)
+static bool cgroup_apply_freeze(struct cgroup *cgrp, unsigned int flag,
+				bool set)
 {
-	bool e_freeze;
-
 	lockdep_assert_held(&css_set_lock);
 
-	e_freeze = cgrp->freezer.freeze ||
-		   cgroup_parent(cgrp)->freezer.e_freeze;
-	if (cgrp->freezer.e_freeze == e_freeze)
+	if (!cgroup_set_freezing(cgrp, flag, set))
 		return false;
 
-	cgrp->freezer.e_freeze = e_freeze;
-	cgroup_set_freeze(cgrp, e_freeze);
-	if (e_freeze)
+	if (cgrp->freezer.flags & CGRP_FREEZING)
 		TRACE_CGROUP_PATH(freeze, cgrp);
 	else
 		TRACE_CGROUP_PATH(unfreeze, cgrp);
 
 	/*
-	 * Update the frozen state in the section that changes CGRP_FREEZE. A
+	 * Update the frozen state in the section that changes CGRP_FREEZING. A
 	 * fork or a migration that doesn't revisit the frozen state relies on a
-	 * cgroup without CGRP_FREEZE not being frozen. Tasks that freeze or
+	 * cgroup that isn't freezing not being frozen. Tasks that freeze or
 	 * thaw later update it again.
 	 */
 	cgroup_update_frozen(cgrp);
@@ -237,7 +246,7 @@ static bool cgroup_apply_freeze(struct cgroup *cgrp)
 }
 
 /*
- * Freeze or unfreeze all tasks in the given cgroup after its CGRP_FREEZE
+ * Freeze or unfreeze all tasks in the given cgroup after its CGRP_FREEZING
  * changed.
  */
 static void cgroup_do_freeze(struct cgroup *cgrp)
@@ -271,7 +280,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp)
 			spin_unlock_irq(&css_set_lock);
 			continue;
 		}
-		freeze = test_bit(CGRP_FREEZE, &task_dfl_cgroup(task)->flags);
+		freeze = task_dfl_cgroup(task)->freezer.flags & CGRP_FREEZING;
 		cgroup_set_freeze_trap(task, freeze);
 		spin_unlock(&css_set_lock);
 
@@ -300,11 +309,11 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	/*
 	 * It's not necessary to do changes if both of the src and dst cgroups
 	 * are not freezing and task is not frozen, unless the task still has
-	 * the freeze trap set: an unfreeze clears CGRP_FREEZE before it gets
+	 * the freeze trap set: an unfreeze clears CGRP_FREEZING before it gets
 	 * to the tasks.
 	 */
-	if (!test_bit(CGRP_FREEZE, &src->flags) &&
-	    !test_bit(CGRP_FREEZE, &dst->flags) &&
+	if (!(src->freezer.flags & CGRP_FREEZING) &&
+	    !(dst->freezer.flags & CGRP_FREEZING) &&
 	    !task->frozen &&
 	    /*
 	     * The trap bit is set and cleared under css_set_lock, but other
@@ -328,7 +337,7 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	/*
 	 * Force the task to the desired state.
 	 */
-	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
+	cgroup_freeze_task(task, dst->freezer.flags & CGRP_FREEZING);
 }
 
 /*
@@ -353,12 +362,11 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 	spin_lock_irq(&css_set_lock);
 	if (cgroup_is_dead(cgrp))
 		ret = -ENODEV;
-	if (ret || cgrp->freezer.freeze == freeze) {
+	if (ret || !!(cgrp->freezer.flags & CGRP_FREEZING_SELF) == freeze) {
 		spin_unlock_irq(&css_set_lock);
 		return ret;
 	}
-	WRITE_ONCE(cgrp->freezer.freeze, freeze);
-	applied = cgroup_apply_freeze(cgrp);
+	applied = cgroup_apply_freeze(cgrp, CGRP_FREEZING_SELF, freeze);
 	spin_unlock_irq(&css_set_lock);
 
 	/*
@@ -366,8 +374,8 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 	 * cgroup, then of its tasks. A task that moves to a cgroup that the
 	 * walk hasn't reached gets that cgroup's old state and keeps it until
 	 * the walk gets there. That is a migration racing the freeze, and
-	 * either order is fine. New cgroups inherit e_freeze from their parent
-	 * under css_set_lock and become visible to this walk in the same
+	 * either order is fine. New cgroups inherit CGRP_FREEZING from their
+	 * parent under css_set_lock and become visible to this walk in the same
 	 * critical section, see cgroup_create(). Removed cgroups are skipped.
 	 * A cgroup removed during the walk only has exiting tasks, and
 	 * cgroup_update_frozen() leaves it alone.
@@ -396,18 +404,24 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 
 		/* @cgrp changed above, in the section that tested it */
 		spin_lock_irq(&css_set_lock);
-		if (cgroup_is_dead(dsct))
+		if (cgroup_is_dead(dsct)) {
 			changed = false;
-		else if (dsct == cgrp)
+		} else if (dsct == cgrp) {
 			changed = applied;
-		else
-			changed = cgroup_apply_freeze(dsct);
+		} else {
+			bool parent_freezing;
+
+			parent_freezing = cgroup_parent(dsct)->freezer.flags &
+					  CGRP_FREEZING;
+			changed = cgroup_apply_freeze(dsct, CGRP_FREEZING_PARENT,
+						      parent_freezing);
+		}
 		spin_unlock_irq(&css_set_lock);
 
 		/*
-		 * e_freeze is affected by parent's e_freeze and dst's freeze.
-		 * If old e_freeze eq new e_freeze, no change, its children
-		 * will not be affected. So do nothing and skip the subtree
+		 * CGRP_FREEZING is affected by cgroup.freeze of @dsct and by its
+		 * parent's CGRP_FREEZING. If it doesn't change, the children
+		 * are not affected either, so skip the subtree.
 		 */
 		if (!changed) {
 			css = css_rightmost_descendant(css);
@@ -436,8 +450,10 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 	 * nothing to wait for.
 	 */
 	if (!applied) {
-		TRACE_CGROUP_PATH(notify_frozen, cgrp,
-				  test_bit(CGRP_FROZEN, &cgrp->flags));
+		/* a snapshot, CGRP_FROZEN changes under css_set_lock */
+		bool frozen = data_race(cgrp->freezer.flags) & CGRP_FROZEN;
+
+		TRACE_CGROUP_PATH(notify_frozen, cgrp, frozen);
 		cgroup_file_notify(&cgrp->events_file);
 	}
 
-- 
2.53.1-Meta

