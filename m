Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835368;
	b=5d7HSpD3bZnkoPKnkTOqGB7SScwP49SXLgz4LXtRqKDuM8VYwV5kHousjzhF8M3uwjlZ
	 r5qsjO9t3nlhX4pL4YsEQIvN/nHmWyTK2wcdvapN4rxm8jIAqD3X3Dn5toBZa3QxZHIhH
	 hHfpUILlPZYonOot3QWk1hUW7CoNaDP9e/O/zeAiI4YBqo4KxHEd8rCy3Wi2Y6GI23Kro
	 GgclPUpPCn62ghZS3zlHDmrtA7Oo4j7BSTxdzh9LYTTMrHbEVpt54qmR3HTTcI/Kv3//E
	 mdiyLDSEvS0Q7x/7l50hqCNahAYWkA5hS5vGhn6UmSqzqIv9CYsrw9w8Jlifs7HtF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835368;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BpCd8XShPgXxKRE+lPjU/FO7OSy39bw7J9wtkQ6Ykn8=;
	b=DEmc8XBCSjkKQuGTnsCsbpEB4sukZ6OIqg87NcJFMoxlx08MqLHtlEqP0mqnspRP4U1u
	 Qi8CzMqKQ4BYA6VWYIG21mGKOVB7d7Qn0jd+1qwleicQwvGIS50LKFLfdklTfwthYV2mP
	 DjNw59xnb9XhcfImikvIqXKKWM2BoGJN9KLq80TPCjYUElUSFNt+eV3MI3gIyN0XfetEO
	 4UVgU9aG7h0hUi6y2dL08bYzMRL0L6QzdnSklXt5xvLePIkq17gvBGmF5/tUlQvwMjN4g
	 t3/41AA44+xjJEZ6ZK6ZEfRn8Z3DyTIb8boDlbOuTcQKnQ53TnhKEqcJorR6gpmbf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RboR/eQk";
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F3C606A338
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F3C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RboR/eQk
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YQ1jAzlzY0iyVRbaGKkIWG4Bc98PF6BIJe8P66Q8bsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835365; v=1; x=1797440165;
 b=RboR/eQkHDjfuz7DnERgY4oAt4WtigjEaHR5iGVLrCU+4/KEgTX4Hx7NEWTu0Fi0ZLVEsXU+
 Q/6jpZ+u1Un3v0peZrlErbnBd43G4k4K+RB1CMXxSzDfHj5u+Tc0KpQ5rGJWHKh0OUp3zKAOqjy
 NJxTHu3p+R1o++uOVdVSTTa8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id afe259b89c8155e7;
	Wed, 09 Dec 2026 16:56:04 +0000
X-Mizu-Trace-ID: afe259b89c8155e7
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 8/8] cgroup/freezer: keep the freezer state in cgroup->freezer.flags
Date: Wed,  9 Dec 2026 08:55:25 -0800
Message-ID: <20261209165525.3433580-9-shakeel.butt@linux.dev>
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
section. cgroup.freeze and cgroup.events read the flags without a lock,
as before.

No functional change.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  34 ++++++-----
 kernel/cgroup/cgroup.c      |  46 ++++++++-------
 kernel/cgroup/freezer.c     | 114 ++++++++++++++++++++----------------
 3 files changed, 109 insertions(+), 85 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index f9e6a005a1b6..ba74a8d87f55 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -70,12 +70,6 @@ enum {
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
@@ -451,19 +445,27 @@ struct cgroup_rstat_base_cpu {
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
-	 * freeze and e_freeze are protected by css_set_lock.  cgroup_freeze()
-	 * also holds cgroup_freeze_mutex when it changes them.  cgroup_create()
-	 * sets e_freeze of a new cgroup in the css_set_lock section that links
-	 * it to its parent.
+	 * See enum cgroup_freezer_flags.  cgroup_freeze() also holds
+	 * cgroup_freeze_mutex when it changes the CGRP_FREEZING bits, and
+	 * cgroup_create() sets them for a new cgroup in the css_set_lock
+	 * section that links it to its parent.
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
index ef85b9cbcae9..14a5d7e83e03 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -3981,9 +3981,13 @@ static ssize_t cgroup_max_depth_write(struct kernfs_open_file *of,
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
@@ -4038,7 +4042,7 @@ static int cgroup_core_local_stat_show(struct seq_file *seq, void *v)
 		sequence = read_seqcount_begin(&cgrp->freezer.freeze_seq);
 		freeze_time = cgrp->freezer.frozen_nsec;
 		/* Add in current freezer interval if the cgroup is freezing. */
-		if (test_bit(CGRP_FREEZE, &cgrp->flags))
+		if (cgrp->freezer.flags & CGRP_FREEZING)
 			freeze_time += (ktime_get_ns() -
 					cgrp->freezer.freeze_start_nsec);
 	} while (read_seqcount_retry(&cgrp->freezer.freeze_seq, sequence));
@@ -4339,8 +4343,12 @@ bool cgroup_psi_enabled(void)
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
@@ -6232,23 +6240,21 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 	spin_lock_irq(&css_set_lock);
 
 	/*
-	 * New cgroup inherits effective freeze counter, and if the parent has
-	 * to be frozen, the child has too.  cgroup_freeze() doesn't hold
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
@@ -6260,7 +6266,7 @@ static struct cgroup *cgroup_create(struct cgroup *parent, const char *name,
 		 * frozen descendant, but their state can't change because of
 		 * this.
 		 */
-		if (cgrp->freezer.e_freeze)
+		if (cgrp->freezer.flags & CGRP_FROZEN)
 			tcgrp->freezer.nr_frozen_descendants++;
 	}
 
@@ -6569,7 +6575,7 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 		 * If the dying cgroup is frozen, decrease frozen descendants
 		 * counters of ancestor cgroups.
 		 */
-		if (test_bit(CGRP_FROZEN, &cgrp->flags))
+		if (cgrp->freezer.flags & CGRP_FROZEN)
 			tcgrp->freezer.nr_frozen_descendants--;
 	}
 
@@ -7295,7 +7301,7 @@ void cgroup_post_fork(struct task_struct *child,
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
 	bool kill_seq_changed = false;
-	unsigned long cgrp_flags = 0;
+	bool freezing = false;
 	bool kill = false;
 	struct cgroup_subsys *ss;
 	struct css_set *cset;
@@ -7311,11 +7317,11 @@ void cgroup_post_fork(struct task_struct *child,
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
@@ -7336,7 +7342,7 @@ void cgroup_post_fork(struct task_struct *child,
 	}
 
 	if (!(child->flags & PF_KTHREAD)) {
-		if (unlikely(test_bit(CGRP_FREEZE, &cgrp_flags))) {
+		if (unlikely(freezing)) {
 			/*
 			 * If the cgroup has to be frozen, the new task has
 			 * too. Let's set the JOBCTL_TRAP_FREEZE jobctl bit to
@@ -7429,7 +7435,7 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 
 	WARN_ON_ONCE(cgroup_task_frozen(tsk));
 	if (unlikely(!(tsk->flags & PF_KTHREAD) &&
-		     test_bit(CGRP_FREEZE, &task_dfl_cgroup(tsk)->flags)))
+		     (task_dfl_cgroup(tsk)->freezer.flags & CGRP_FREEZING)))
 		cgroup_update_frozen(task_dfl_cgroup(tsk));
 
 	spin_unlock_irqrestore(&css_set_lock, flags);
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 9ba22dd91163..320c02cda552 100644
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
@@ -37,7 +40,7 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
 static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
 	/* __cgroup_task_count() walks the css_sets, test it last */
-	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
+	return (cgrp->freezer.flags & CGRP_FREEZING) &&
 	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
 	       cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
 }
@@ -122,7 +125,7 @@ void cgroup_leave_frozen(bool always_leave)
 
 	spin_lock_irq(&css_set_lock);
 	cgrp = task_dfl_cgroup(current);
-	if (always_leave || !test_bit(CGRP_FREEZE, &cgrp->flags)) {
+	if (always_leave || !(cgrp->freezer.flags & CGRP_FREEZING)) {
 		cgroup_dec_frozen_cnt(cgrp);
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
@@ -167,54 +170,60 @@ static void cgroup_freeze_task(struct task_struct *task, bool freeze)
 }
 
 /*
- * Set or clear CGRP_FREEZE on a cgroup whose effective freeze state changed.
- * Read the clock here: a cgroup created during an unfreeze walk takes its
- * freeze_start_nsec from the time it was created.
+ * Set @flag, CGRP_FREEZING_SELF or CGRP_FREEZING_PARENT, of @cgrp to @set.
+ * Return true if CGRP_FREEZING changed.  Read the clock here: a cgroup created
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
- * e_freeze.  Return true if e_freeze changed.
+ * Update the state of @cgrp after a change of its CGRP_FREEZING_SELF or of its
+ * parent's CGRP_FREEZING, by setting @flag to @set.  Return true if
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
-	 * Update the frozen state in the section that changes CGRP_FREEZE.  A
+	 * Update the frozen state in the section that changes CGRP_FREEZING.  A
 	 * fork or a migration that doesn't revisit the frozen state relies on a
-	 * cgroup without CGRP_FREEZE not being frozen.  Tasks that freeze or
+	 * cgroup that isn't freezing not being frozen.  Tasks that freeze or
 	 * thaw later update it again.
 	 */
 	cgroup_update_frozen(cgrp);
@@ -222,7 +231,7 @@ static bool cgroup_apply_freeze(struct cgroup *cgrp)
 }
 
 /*
- * Freeze or unfreeze all tasks in the given cgroup after its CGRP_FREEZE
+ * Freeze or unfreeze all tasks in the given cgroup after its CGRP_FREEZING
  * changed.
  */
 static void cgroup_do_freeze(struct cgroup *cgrp)
@@ -248,7 +257,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp)
 		 */
 		spin_lock_irq(&css_set_lock);
 		tcgrp = task_dfl_cgroup(task);
-		cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &tcgrp->flags));
+		cgroup_freeze_task(task, tcgrp->freezer.flags & CGRP_FREEZING);
 		spin_unlock_irq(&css_set_lock);
 	}
 	css_task_iter_end(&it);
@@ -272,11 +281,11 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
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
@@ -300,7 +309,7 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	/*
 	 * Force the task to the desired state.
 	 */
-	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
+	cgroup_freeze_task(task, dst->freezer.flags & CGRP_FREEZING);
 }
 
 /*
@@ -326,12 +335,11 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 	spin_lock_irq(&css_set_lock);
 	if (cgroup_is_dead(cgrp))
 		ret = -ENODEV;
-	if (ret || cgrp->freezer.freeze == freeze) {
+	if (ret || !!(cgrp->freezer.flags & CGRP_FREEZING_SELF) == freeze) {
 		spin_unlock_irq(&css_set_lock);
 		goto out_unlock;
 	}
-	WRITE_ONCE(cgrp->freezer.freeze, freeze);
-	applied = cgroup_apply_freeze(cgrp);
+	applied = cgroup_apply_freeze(cgrp, CGRP_FREEZING_SELF, freeze);
 	spin_unlock_irq(&css_set_lock);
 
 	/*
@@ -339,8 +347,8 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 	 * cgroup, then of its tasks.  A task that moves to a cgroup that the
 	 * walk hasn't reached gets that cgroup's old state and keeps it until
 	 * the walk gets there.  That is a migration racing the freeze, and
-	 * either order is fine.  New cgroups inherit e_freeze from their parent
-	 * under css_set_lock and become visible to this walk in the same
+	 * either order is fine.  New cgroups inherit CGRP_FREEZING from their
+	 * parent under css_set_lock and become visible to this walk in the same
 	 * critical section, see cgroup_create().  Removed cgroups are skipped.
 	 * A cgroup removed during the walk only has exiting tasks, and
 	 * cgroup_update_frozen() leaves it alone.
@@ -369,18 +377,24 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
 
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
+		 * parent's CGRP_FREEZING.  If it doesn't change, the children
+		 * are not affected either, so skip the subtree.
 		 */
 		if (!changed) {
 			css = css_rightmost_descendant(css);
@@ -409,8 +423,10 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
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

