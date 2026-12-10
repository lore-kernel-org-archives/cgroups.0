Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861028;
	b=gXINZmMpdcief7Lmy9dytVsUpyCq2rl9q13cylz7/wqWaiDu3sg660xvCrRIB/49JBjl
	 hiEsvaTUG0bBPmKtc+rAy25YmjZgOsAM46SmB8AKtgN77gOy/if/ejEfsHj+2phF2dxsM
	 A0vo2uZ7lp/9s2uZi+5HqRmRGZ4szeKPsuRieQ3mwjuj8bdsyuFQig5b76E3sXR7ToHKx
	 jfAlgQrxQlRdYUrRagTK/HyEcrr+YbpPH6Ci7CUyReoLIv85zcbbA/xch3Jf5xL/aE0OT
	 8z1EuKFRwYsYZUdvsXDDlnE0+/k1bKWFgjmGYrdhu3EDNMJXh4gYhrv9qbJDTKWYkMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rn9M+cbQ01eHnuy+xa3SSDgChQYeyEzNOS/nrMJB3fk=;
	b=Lud2PgrB9v/8936zLHsBIpJo5AUh0aAhTwliTliWDTUr3F17uYaSlumT6ZYl+tzFcLxv
	 GV3jMbtLtQYXLZQcrb0LQFxVRz3WSSrWvpSVJr3hdICSGkbcFGXb8sDRiTAUl8hsBtuR4
	 Cz8EsgVkGZWq3pMqTfb7tmNC/ej1narwYI1YPsBQnJCacBwDJIPZnnA3h8j575MWl40pY
	 ATwMYWQ3YCZOn9vIb4p+yx73q9ofFiXV7udfsha6PD5S5ePVYJJDjDoak4T4/mE+yFvtz
	 4Ye5zp6MBKArBCtKirJTjp3tCmacxtJL4j7Mm4TQCOuW9XQCLatKkuHemeFcpYZn/Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHZoPexB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F932606A31A;
	Thu, 10 Dec 2026 00:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHZoPexB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D821F0092B;
	Thu, 10 Dec 2026 00:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861028;
	bh=Rn9M+cbQ01eHnuy+xa3SSDgChQYeyEzNOS/nrMJB3fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HHZoPexBU8HSN5VEKb7mR0Hea5jvMRzEYvNFkq9DXOnvnA3s6neOsB8DJSeaumtGC
	 Xsjhe5McRhISYg8XU1rU6RCB/RZdMlnrSE1hN5XDb5BqtT7Y30Ygi8vPMFn+fmJeHA
	 kRgzCdr0g3p0EjPe7EE3PtF9H42mTFtn8KiEE4xfOvKtTjjHLTY7XNlabydo9d/hsY
	 4b7KFGZFaza1AVKsw+SWCRh+C6gc38HFns48ROdpGrI6CdsZu4KCK+7ByG3DHoet6w
	 QcjBtpEa+aQ9rCmlqfuZPfffEWWu1Z4KqSYgAlOeSSzCjAdqIXhW10anrx3tPg2iLY
	 PMh+ggcnRYQnQ==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2 3/2] cgroup: Keep a task count in the cgroup for the freezer
Date: Wed,  9 Dec 2026 14:03:47 -1000
Message-ID: <20261210000347.2121686-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209234400.2077422-1-tj@kernel.org>
References: <20261209234400.2077422-1-tj@kernel.org>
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

cgroup_frozen_state() compares the number of frozen tasks with
__cgroup_task_count(), which adds up ->nr_tasks over all css_sets of the
cgroup under css_set_lock. It runs for every task which enters the frozen
state and for every exiting task of a cgroup which is being frozen.

A cgroup used to have one css_set, or a few with cgroup1 hierarchies in use.
Now that a migration moves tasks only to css_sets created for it, a cgroup
has a css_set for each migration into it, so freezing a cgroup which N tasks
were migrated into, or killing it while it is frozen, walks N css_sets N
times.

Keep the number of tasks in the cgroup itself. ->freezer.nr_tasks of a
cgroup on the default hierarchy is updated together with ->nr_tasks of its
css_sets on fork, exit and migration, all of which hold css_set_lock, and
the freezer reads that. __cgroup_task_count() is left with
cgroup_task_count() as its only user, which sizes the cgroup1 pidlist and
serves the debug controller, and becomes static.

v2: Move the count into cgroup_freezer_state, away from the read-mostly
    fields at the head of struct cgroup. (Sashiko)

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
---
 include/linux/cgroup-defs.h     |  6 ++++++
 kernel/cgroup/cgroup-internal.h |  1 -
 kernel/cgroup/cgroup.c          | 19 ++++++++++++++-----
 kernel/cgroup/freezer.c         |  3 +--
 4 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 2fa9360d5d01..01b7b6ae1a07 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -474,6 +474,12 @@ struct cgroup_freezer_state {
 	 */
 	int nr_frozen_tasks;
 
+	/*
+	 * Number of tasks in the cgroup, the sum of ->nr_tasks of its
+	 * css_sets. Only kept on the default hierarchy.
+	 */
+	int nr_tasks;
+
 	/* Freeze time data consistency protection */
 	seqcount_spinlock_t freeze_seq;
 
diff --git a/kernel/cgroup/cgroup-internal.h b/kernel/cgroup/cgroup-internal.h
index 233fb8b45d2c..8c6da05ee9bb 100644
--- a/kernel/cgroup/cgroup-internal.h
+++ b/kernel/cgroup/cgroup-internal.h
@@ -261,7 +261,6 @@ int cgroup_rmdir(struct kernfs_node *kn);
 int cgroup_show_path(struct seq_file *sf, struct kernfs_node *kf_node,
 		     struct kernfs_root *kf_root);
 
-int __cgroup_task_count(const struct cgroup *cgrp);
 int cgroup_task_count(const struct cgroup *cgrp);
 
 /*
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index a08080927d7a..cbe7112f49a1 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -594,12 +594,21 @@ static void cgroup_get_live(struct cgroup *cgrp)
 	cgroup_get(cgrp);
 }
 
+/* @cset gained or lost tasks, its cgroup on the default hierarchy did too */
+static void css_set_add_nr_tasks(struct css_set *cset, int delta)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	cset->nr_tasks += delta;
+	cset->dfl_cgrp->freezer.nr_tasks += delta;
+}
+
 /**
  * __cgroup_task_count - count the number of tasks in a cgroup. The caller
  * is responsible for taking the css_set_lock.
  * @cgrp: the cgroup in question
  */
-int __cgroup_task_count(const struct cgroup *cgrp)
+static int __cgroup_task_count(const struct cgroup *cgrp)
 {
 	int count = 0;
 	struct cgrp_cset_link *link;
@@ -2971,9 +2980,9 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 			struct css_set *to_cset = cset->mg_dst_cset;
 
 			get_css_set(to_cset);
-			to_cset->nr_tasks++;
+			css_set_add_nr_tasks(to_cset, 1);
 			css_set_move_task(task, from_cset, to_cset, true);
-			from_cset->nr_tasks--;
+			css_set_add_nr_tasks(from_cset, -1);
 			/*
 			 * If the source or destination cgroup is frozen,
 			 * the task might require to change its state.
@@ -7346,7 +7355,7 @@ void cgroup_post_fork(struct task_struct *child,
 		}
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
-		cset->nr_tasks++;
+		css_set_add_nr_tasks(cset, 1);
 		css_set_move_task(child, NULL, cset, false);
 	} else {
 		put_css_set(cset);
@@ -7437,7 +7446,7 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 	WARN_ON_ONCE(list_empty(&tsk->cg_list));
 	cset = task_css_set(tsk);
 	css_set_move_task(tsk, cset, NULL, false);
-	cset->nr_tasks--;
+	css_set_add_nr_tasks(cset, -1);
 	/* matches the signal->live check in css_task_iter_advance() */
 	if (thread_group_leader(tsk) && atomic_read(&tsk->signal->live))
 		list_add_tail(&tsk->cg_list, &cset->dying_tasks);
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index e2bba2842475..5d6c47271497 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -36,10 +36,9 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
  */
 static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
-	/* __cgroup_task_count() walks the css_sets, test it last */
 	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
 	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
-	       cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
+	       cgrp->freezer.nr_frozen_tasks == cgrp->freezer.nr_tasks;
 }
 
 /*
-- 
2.56.1

