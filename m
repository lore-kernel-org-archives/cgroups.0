Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835360;
	b=tdnOkvhiP/A52dB0JA7WFdOrj+sd75DTtmbZBef+MXtf6dIK9J6zRyU/1DbVw6t+ZZd1
	 VfaOEoG/FsFaLwY5vL7A5bsVMGIWiayXHzTB3kA0vkKC01bPXjy9hoMqeD5thEKRLSY6y
	 Rp2AnwyKXJ51qzK1ae1X6lGVOzipNMbjCGHMxjqsR+SdeemprxM1hCUC0ovvfLcaESUCQ
	 ULGisymgjrJkDcX51HHx/m86dgHIcJHxHXpGT98XInYYOa5kcr8aYqVq5Qy060S8ID+xn
	 hD1JdOVf+qHP3zJp+8hRUtxwDF2YlL/DvTjFPetsT+8iPfiewYYQaQtIXGg6qPqQPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835360;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7QGkYUWpAPdSgvTEOyl+ELnh1zZjGInkf2pRgGGKYjs=;
	b=o0FR2Z1VwpYz2dgw0Th1jcbxP/3z/3WowaoeoKzvcTpl9HDWbipHOLmQOu9nUDl40zC9
	 9+F4xKClaBGKyzFPCIwQ+F/cDuHNnezlvTdypPzdgRr7vEulxOi/FBN3BIkZzWMYhQV5f
	 x+pR/uOQB8PFSAz2YS+m4W9p04Fkwwc4l2+jQA15RlXZl94nYIBafJMppIVGxu8bk1N3k
	 /ZCqUjknui0m30IbTN9CKrucP4rBpRLXRXkE7bhlUzzxsvl79PSIwdAD9SbslRYI/s2dL
	 WBPIc+q/ujtfjGy79ATJS67PaF+K7mCGpnOE+d8Ch9KL/crPssqYFeiPU0IUnITwUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBVv4qqc;
	arc=none smtp.remote-ip=95.215.58.118
Received: from mta1.migadu.com (out-118.mta1.migadu.com [95.215.58.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABA3606A33B
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABA3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBVv4qqc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WG0DY671iljJW+1XO4aTfE83wNeHjR1P2rNkEAuIdaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835357; v=1; x=1797440157;
 b=gBVv4qqcXfAmTHaCCKOS1S8JSkqdp+GGizFN4JA/LfY9jfBTIZJFyTX2+aTGqCHPjS1b0c9n
 DAHbwQhtOxLUm9dgPQ3O33RWaRkx6NLCziadVAsRXLQR+ugN+SILUPYYEwLlnxUYEfvm4gA+yd9
 lJWRf49XK7wRngZODhpYWQu4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bc9b448a4101b819;
	Wed, 09 Dec 2026 16:55:57 +0000
X-Mizu-Trace-ID: bc9b448a4101b819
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
Subject: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Date: Wed,  9 Dec 2026 08:55:23 -0800
Message-ID: <20261209165525.3433580-7-shakeel.butt@linux.dev>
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

cgroup.kill holds cgroup_mutex while it signals every task in the subtree.
It is often used when the system is already in trouble, so it should not
wait for other cgroup operations, and they should not wait for it.

The guarantee cgroup.kill needs is that every task that is in the subtree
when the kill starts gets killed. A task that moves into or out of the
subtree while the kill runs, by a migration or by CLONE_INTO_CGROUP, races
the kill, and either outcome is fine. So is a switch to threaded during a
kill: a thread that joins afterwards moves into the subtree. That leaves
forks and moves inside the subtree. Without cgroup_mutex:

 - Pin the cgroup with cgroup_kn_break_active(), which also drops the
   kernfs active reference so that rmdir doesn't wait for the kill. The
   reference keeps the cgroup in memory, the walk skips removed cgroups,
   and kernfs lets the write outlive the removal of its file. Commit
   071d8e4c2a3b ("kernfs: Relax constraint in draining guard") removed a
   warning that this overlap could trigger. Walk the subtree under RCU,
   pin each cgroup while its tasks are killed, and skip empty subtrees.

 - Forks: several kills can now walk the same cgroup. A per-cgroup mutex,
   held while a walk signals the cgroup's tasks, keeps a single writer for
   kill_seq. cgroup_post_fork() tests the kill_seq of the parent's cgroup,
   also for CLONE_INTO_CGROUP. If that cgroup was walked before the fork
   sampled kill_seq, the fork fails on the pending SIGKILL. If it was
   walked between the sample and the link of the child, kill_seq changed.
   If it is walked later, the walk finds the child, or the move below
   makes the kill walk again.

 - Moves inside the subtree: a task can move from a cgroup that the walk
   hasn't reached to one it has passed. Each cgroup gets a
   subtree_migrate_seq, which a migration bumps for every cgroup whose
   subtree holds both its source and its destination, and so does a
   CLONE_INTO_CGROUP fork. cgroup.kill walks again until the count of its
   cgroup stays the same during a walk. A migration bumps the count before
   it moves its tasks, so the walk checks under css_set_lock that a subtree
   is empty before it skips it. A killed task can't be moved once it starts
   exiting.

 - cgroup_is_valid_domain() runs without cgroup_mutex now, so it can race
   a switch to threaded, with either outcome.

The walk relies on the task iterator to return every task that stays in a
cgroup during the walk, which commit 32c7f8ae3bba ("cgroup: don't lose a
task in css_task_iter when a migration fails") made true.

Document that a process that moves into or out of the tree during a kill
may or may not be killed.

Tested in a VM, with sleeps added by a debug patch that is not part of
this series. Each of these died: a task moved inside the subtree during
the walk, a child forked while its parent's cgroup was being walked, a
CLONE_INTO_CGROUP child created while its parent's cgroup was being
walked, and a task whose migration failed during the walk. A pid
namespace init that moved inside the subtree died when the kill was
written from outside its namespace, and survived when it was written
inside. An init whose thread created a thread in a cgroup the walk had
passed, and then exited, died when the kill was written from outside.
With the matching protection turned off, each of these tests failed. The
test_kill and test_core selftests pass with lockdep on.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst |   5 +-
 include/linux/cgroup-defs.h             |  12 +-
 kernel/cgroup/cgroup.c                  | 144 ++++++++++++++++++++----
 3 files changed, 133 insertions(+), 28 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 0a2b6459c184..6b4f77a45ac2 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1056,8 +1056,9 @@ All cgroup core files are prefixed with "cgroup."
 	be killed. This means that all processes located in the affected cgroup
 	tree will be killed via SIGKILL.
 
-	Killing a cgroup tree will deal with concurrent forks appropriately and
-	is protected against migrations.
+	Killing a cgroup tree will deal with concurrent forks and with
+	migrations inside the tree appropriately. A process that moves into
+	or out of the tree while it is being killed may or may not be killed.
 
 	Writing this file fails with EOPNOTSUPP unless cgroup.type is
 	"domain" or "domain threaded", as killing cgroups is a process
diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index d4cc4600cc5a..e9a4a98221c0 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -533,10 +533,20 @@ struct cgroup {
 
 	/*
 	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
-	 * __cgroup_kill().  Writers hold cgroup_mutex.
+	 * __cgroup_kill().  Writers hold kill_mutex.
 	 */
 	seqcount_t kill_seq;
 
+	/* serializes the cgroup.kill walks of this cgroup's tasks */
+	struct mutex kill_mutex;
+
+	/*
+	 * Changes whenever a task moves between two css_sets that are both in
+	 * this cgroup's subtree, see cgroup_kill().  Written with
+	 * css_set_lock held.
+	 */
+	seqcount_spinlock_t subtree_migrate_seq;
+
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
 	struct cgroup_file events_file;	/* handle for "cgroup.events" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index a8a8bd41924d..d754baab0ec2 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2157,6 +2157,8 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
 	seqcount_init(&cgrp->kill_seq);
+	mutex_init(&cgrp->kill_mutex);
+	seqcount_spinlock_init(&cgrp->subtree_migrate_seq, &css_set_lock);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -2762,6 +2764,24 @@ static void cgroup_migrate_notify_canceled(struct css_set *src_cset,
  * notifications fails and guarantees that either all or none of the tasks in
  * @mgctx are migrated. @mgctx is consumed regardless of success.
  */
+/*
+ * A task moves from a css_set of @src to one of @dst.  Bump subtree_migrate_seq
+ * of every cgroup whose subtree holds both, so that a cgroup.kill of one of
+ * them walks again, see cgroup_kill().  The root can't be killed.
+ */
+static void cgroup_subtree_migrated(struct cgroup *src, struct cgroup *dst)
+{
+	int i;
+
+	lockdep_assert_held(&css_set_lock);
+
+	for (i = 1; i <= min(src->level, dst->level); i++) {
+		if (src->ancestors[i] != dst->ancestors[i])
+			break;
+		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
+	}
+}
+
 static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 {
 	struct cgroup_taskset *tset = &mgctx->tset;
@@ -2819,6 +2839,9 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 	 */
 	spin_lock_irq(&css_set_lock);
 	list_for_each_entry(cset, &tset->src_csets, mg_node) {
+		cgroup_subtree_migrated(cset->dfl_cgrp,
+					cset->mg_dst_cset->dfl_cgrp);
+
 		list_for_each_entry_safe(task, tmp_task, &cset->mg_tasks, cg_list) {
 			struct css_set *from_cset = task_css_set(task);
 			struct css_set *to_cset = cset->mg_dst_cset;
@@ -4352,8 +4375,6 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	struct css_task_iter it;
 	struct task_struct *task;
 
-	lockdep_assert_held(&cgroup_mutex);
-
 	/*
 	 * The walk can signal a forking parent after copy_process() passed its
 	 * fatal_signal_pending() check, and can pass the parent before the
@@ -4362,7 +4383,10 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	 * cgroup_css_set_fork() sampled kill_seq, or if one started since.  The
 	 * raw helpers don't require preemption to be off, which this walk
 	 * needs, and the readers never wait for the count to become even.
+	 * Several kills can walk this cgroup at once, and kill_mutex keeps one
+	 * writer at a time.
 	 */
+	mutex_lock(&cgrp->kill_mutex);
 	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
@@ -4380,17 +4404,82 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	css_task_iter_end(&it);
 
 	raw_write_seqcount_end(&cgrp->kill_seq);
+	mutex_unlock(&cgrp->kill_mutex);
 }
 
-static void cgroup_kill(struct cgroup *cgrp)
+/*
+ * cgroup.kill doesn't hold cgroup_mutex.  It kills every task that is in the
+ * subtree when it starts.  A task that forks while it runs is handled with
+ * kill_seq, see __cgroup_kill().  A task that moves inside the subtree can go
+ * from a cgroup that the walk hasn't reached to one it has passed, so walk again
+ * until no task moved inside the subtree during a walk, see
+ * cgroup_subtree_migrated().  A killed task can't be moved once it starts
+ * exiting.  A task that moves into or out of the subtree races the kill, and
+ * may or may not be killed.
+ */
+static int cgroup_kill(struct cgroup *cgrp)
 {
 	struct cgroup_subsys_state *css;
-	struct cgroup *dsct;
+	unsigned int seq;
+	bool dead;
 
-	lockdep_assert_held(&cgroup_mutex);
+	spin_lock_irq(&css_set_lock);
+	dead = cgroup_is_dead(cgrp);
+	spin_unlock_irq(&css_set_lock);
+	if (dead)
+		return -ENODEV;
+
+	/*
+	 * Killing is a process directed operation, i.e. the whole thread-group
+	 * is taken down.  Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes.  The subtree of a threaded
+	 * cgroup or of an invalid domain can hold threads of processes outside
+	 * of it, so refuse those.  A switch to threaded can race this test, and
+	 * either outcome is fine: threads that join later move into the
+	 * subtree.
+	 */
+	if (!data_race(cgroup_is_valid_domain(cgrp)))
+		return -EOPNOTSUPP;
+
+	do {
+		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
 
-	cgroup_for_each_live_descendant_pre(dsct, css, cgrp)
-		__cgroup_kill(dsct);
+		rcu_read_lock();
+		css_for_each_descendant_pre(css, &cgrp->self) {
+			bool populated = cgroup_is_populated(css->cgroup);
+
+			/*
+			 * A task that enters an empty subtree moved, and the
+			 * walk goes again.  But a migration bumps
+			 * subtree_migrate_seq before it moves its tasks, so a
+			 * test without the lock can see a move half done, or
+			 * see the move but not the bump.  Confirm "empty" under
+			 * css_set_lock, which waits for a migration in progress
+			 * and makes its bump visible to read_seqcount_retry().
+			 */
+			if (!populated) {
+				spin_lock_irq(&css_set_lock);
+				populated = cgroup_is_populated(css->cgroup);
+				spin_unlock_irq(&css_set_lock);
+			}
+			if (!populated) {
+				css = css_rightmost_descendant(css);
+				continue;
+			}
+			if (!css_tryget_online(css))
+				continue;
+			rcu_read_unlock();
+
+			__cgroup_kill(css->cgroup);
+			cond_resched();
+
+			rcu_read_lock();
+			css_put(css);
+		}
+		rcu_read_unlock();
+	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));
+
+	return 0;
 }
 
 static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
@@ -4407,23 +4496,17 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 	if (kill != 1)
 		return -ERANGE;
 
-	cgrp = cgroup_kn_lock_live(of->kn, false);
+	/*
+	 * No cgroup_mutex, see cgroup_kill().  Still drop the active
+	 * reference, so that removing the cgroup doesn't wait for a long walk.
+	 */
+	cgrp = cgroup_kn_break_active(of->kn);
 	if (IS_ERR(cgrp))
 		return PTR_ERR(cgrp);
 
-	/*
-	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down.  Only a valid domain (cgroup.type "domain" or "domain
-	 * threaded") contains whole processes.  The subtree of a threaded
-	 * cgroup or of an invalid domain can hold threads of processes outside
-	 * of it, so refuse those.
-	 */
-	if (!cgroup_is_valid_domain(cgrp))
-		ret = -EOPNOTSUPP;
-	else
-		cgroup_kill(cgrp);
+	ret = cgroup_kill(cgrp);
 
-	cgroup_kn_unlock(of->kn);
+	cgroup_kn_unbreak_active(of->kn, cgrp);
 
 	return ret ?: nbytes;
 }
@@ -7076,7 +7159,6 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7210,11 +7292,23 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* init tasks are special, only link regular threads */
 	if (likely(child->pid)) {
-		struct cgroup *cgrp = kargs->cgrp ?: cset->dfl_cgrp;
+		struct cgroup *parent_cgrp = task_dfl_cgroup(current);
 
-		cgrp_flags = cgrp->flags;
-		/* see __cgroup_kill() */
-		kill_seq_changed = read_seqcount_retry(&cgrp->kill_seq,
+		if (kargs->cgrp) {
+			cgrp_flags = kargs->cgrp->flags;
+			/* a move from the parent's cgroup, see cgroup_kill() */
+			cgroup_subtree_migrated(parent_cgrp, kargs->cgrp);
+		} else {
+			cgrp_flags = cset->dfl_cgrp->flags;
+		}
+
+		/*
+		 * Test the parent's cgroup, see __cgroup_kill(), also for
+		 * CLONE_INTO_CGROUP.  If it is walked after the child is linked,
+		 * the kill is still running and walks again if the child landed
+		 * in its subtree.
+		 */
+		kill_seq_changed = read_seqcount_retry(&parent_cgrp->kill_seq,
 						       kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
-- 
2.53.1-Meta

