Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859842;
	b=fIUQD4BXDnmmQ3UtzgGbo4kAoiiR3p7NovKak9++KwtEdX40YUW9bHNWFk4n6p4LAWNk
	 TG8hW8644c8NMFdHkv1JHwQJY6cq7RntQbX9FU7kun+hMoKfwg+uYUFBN1dnkX3Fl8GbU
	 No6R9pey1EEz4t1UEeZdrWSt++bYKlSXPi6gGGCICFg/4cRdkBBH3MjczHXeiWVjhZTli
	 oG98Fzvu2Eu/NW609IlNSbuWPW4/0cyRYHJCwEvjZFxYOCCX1NObeJeqMWCb21KKX0Gsa
	 4G9J4r2bT/WSCAUtyTJZMFBdFbq4Qkr0c0x8ZGFtZBrAHXJKM+q8LhY5GGsP38o0ovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JiQB35fXh33w1VWBHQxcFy0LxLHK2bDZjycmgshLUN4=;
	b=ekjr0XW+0jujpdfGx9zGdI+iKwJMq/vJ+tKFwdJQISymE79VVJOpsN67z1WQ5Q1elk3j
	 5ghzJ1zUTDjvZMxevuKemOuMHtLg4lbW1ryc4q8jHMbPy0CSu6Hv4Tv0WyDwhWZ9P+9wW
	 Y+wzbd0gUE65Qg/h1eeF4d15cBNW6bUpxbztUXYWE5psQXHMysS8DeExNBhPeybU1FryV
	 3T/r13Tsr0zB4NUu7xhoYJYSkaS7JK04SELaHevlg27/x43LqYfI7SnVUbkaYMLzFhh/u
	 xsh8knRvI4hEuuJVi1M6V25iG1JH6A9WearkACubBg5evju/eQFRjm2KD0nkDKxCksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7VQlwOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164AA606A31D;
	Wed,  9 Dec 2026 23:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7VQlwOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB451F00A04;
	Wed,  9 Dec 2026 23:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859841;
	bh=JiQB35fXh33w1VWBHQxcFy0LxLHK2bDZjycmgshLUN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7VQlwOa90tfpcpyARJdsL2kxa37NMQ18p2pWFTU+WWf/qrc58b1BOlqF+pSkhV4I
	 sY4zBwUgcdvopbTp9qOdkj138h5JH5o3q0piqbtbxiVSqjenOLcRBYksgNBbz4Gcsl
	 zhyA2Gzhw3kVs01IOx6m/EkCdeZyFq4YMbPA9Zums/P9ITuhC5Cs4c0tAxVfcnkDDg
	 BNd81sNHo0ZJG7cTcjwl5lzR+zNLzni1Bj724aSU25PkvdY7u0zEXTPIrQ+u1tuIOQ
	 IG54arS3Q4JavAh9lNcM+Jd/a8Ad8963JEvceV1Ji2nLIRsk8gmWVyy4+sZb0v84Vv
	 QuuzWlXR8+Khg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 3/2] cgroup: Keep a task count in the cgroup for the freezer
Date: Wed,  9 Dec 2026 13:43:59 -1000
Message-ID: <20261209234400.2077422-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209221939.1602535-1-tj@kernel.org>
References: <20261209221939.1602535-1-tj@kernel.org>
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

Keep the number of tasks in the cgroup itself. ->nr_tasks of a cgroup on the
default hierarchy is updated together with ->nr_tasks of its css_sets on
fork, exit and migration, all of which hold css_set_lock, and the freezer
reads that. __cgroup_task_count() is left with cgroup_task_count() as its
only user, which sizes the cgroup1 pidlist and serves the debug controller,
and becomes static.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
---
 include/linux/cgroup-defs.h     |  7 +++++++
 kernel/cgroup/cgroup-internal.h |  1 -
 kernel/cgroup/cgroup.c          | 19 ++++++++++++++-----
 kernel/cgroup/freezer.c         |  3 +--
 4 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 2fa9360d5d01..5d473bc67c21 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -524,6 +524,13 @@ struct cgroup {
 	int nr_dying_descendants;
 	int max_descendants;
 
+	/*
+	 * Number of tasks in this cgroup, the sum of ->nr_tasks of its
+	 * css_sets. Only kept on the default hierarchy. Protected by
+	 * css_set_lock.
+	 */
+	int nr_tasks;
+
 	/*
 	 * Domain/threaded split of self.nr_populated_children: each counts
 	 * immediate-child cgroups whose subtree is populated and sums to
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
index a08080927d7a..6b8bbac081d2 100644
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
+	cset->dfl_cgrp->nr_tasks += delta;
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
index e2bba2842475..25102fa9083d 100644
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
+	       cgrp->freezer.nr_frozen_tasks == cgrp->nr_tasks;
 }
 
 /*
-- 
2.56.1

