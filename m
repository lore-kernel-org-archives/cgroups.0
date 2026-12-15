Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368036;
	b=2KxNwBZP8JL8JGGCQQ4usL9yOnX6mA/6DxYA8jIn6bA6S2oJcFAJKJEw3xKI+2TC1d4q
	 YAvKV4qcqKOrBLrzTqsHbEGs61RNdhtm+MFbhKAbeL4zaWh3s29KqS0SsR4SViPrCi7MF
	 uaSwE2acXC4lE31fD6/1HJ7DArB5nAaUZUFeYBigcmzgM0rGN9m+owvGsUbHc/Zk15aBU
	 BdQlIoS94AG8fvF+hld6JSNlapVRNgVD8r0RQQMY+/AIXuJ8TQ4dMVM2Wj+CWt+qc7Alx
	 HC9SegYDjQDkuvtxV5ciVvHaL+8OsZ8u2PbCENWdDJuKFLpRuguwjPP8qUVTcS1r8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7AF4KBdIV6CUI+dXnqYiSMQVvzcmoRkOswZ6se6Ob+M=;
	b=fJW4Gy3qufRwlSk4yRLJyzOOr9nTxUUb+Sq518W5xJK4H9Oz6LOG3nY3B2zF+xvpP/BD
	 TTJUPe6ArJBc4UfqwLvy59Xghy9ERBqMuYDrzXstBac7OJmBLDKiNNtAk+eM+pE2BDriP
	 JtOUbT7WF58f7ysLlWMtJIBjd968KpX7Azlp+8rQXjVbolauhETnCREU/85A87VguGpq2
	 r+T1h2dM1ctyMXGU8BTrnmsAhnKFL5HIcg+dhfgKfTxZsXi0iZ7Dofa4TLowJJud9qSxF
	 rSYA2D+BFc76FDElQG+VFRHcyF9RYs7MO6ayt0AzQQLvqWm+00Ws89wWpeBEbFWBxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKoX84tW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B7606A69A;
	Tue, 15 Dec 2026 20:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKoX84tW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFF91F0157C;
	Tue, 15 Dec 2026 20:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368036;
	bh=7AF4KBdIV6CUI+dXnqYiSMQVvzcmoRkOswZ6se6Ob+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKoX84tW6lpWWNTg7Pkml6rpfmKPChhtomAr/nBsyjhW7DWXlN/dc3gzf0e5mEiS1
	 12WHsIVgZvKbZkjn9bjzC4WxwJmQaS2yWjPOXEOC+QkzEkfGRGl5AqBnEEVVDMPjdy
	 3jlB0ZCmIt0SAan6Vni4k39ZXZR4yyJju0fcp/+GVxXvdzCTAtAY4tlOVCg804yYWP
	 h04Cafl/8v/tHkL2jPplX9OLWpNhf2RSPqcLkiaIHVg5Kcg6CTqMOpwb0WYzNjgC9/
	 yirc0anpzOAKOXDsumheDWdK7ztkeFs/JqthHAGaF/QUYSEVNCSC8G3KZpsdrXwAmN
	 r74ApPQNcQqfg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 13/13] cgroup: Remove CSS_TASK_ITER_PROCS and css_set->dying_tasks
Date: Tue, 15 Dec 2026 10:53:42 -1000
Message-ID: <20261215205342.1042564-14-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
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

Processes are walked with css_proc_iter and CSS_TASK_ITER_PROCS has no users
left. Remove it. css_set->dying_tasks only existed to keep a dead leader
with live threads visible to such walks, so remove it too. A dead leader now
leaves the css_set lists like any other task. The remaining walks see the
same tasks as before, as a walk without the flag always skipped
->dying_tasks.

A task is taken off the lists by cgroup_task_dead() while it is still
referenced, so a task that css_task_iter_next() finds always has a
reference. The tryget and the retry loop which 057dac23d329 ("cgroup: Avoid
iteration of dying tasks with zero refcount") added go back to a plain get.

->cur_tasks_head of css_task_iter only told ->dying_tasks apart and goes
away too, and with it css_task_iter_advance_css_set(), which is down to
setting it.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/cgroup-defs.h |  1 -
 include/linux/cgroup.h      |  2 -
 kernel/cgroup/cgroup.c      | 88 ++++++-------------------------------
 3 files changed, 13 insertions(+), 78 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index db5bb39a6fed..1eeab85784e2 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -318,7 +318,6 @@ struct css_set {
 	 */
 	struct list_head tasks;
 	struct list_head mg_tasks;
-	struct list_head dying_tasks;
 
 	/*
 	 * The signal_structs of the processes which belong to this css_set,
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 83780a3fe78a..0e016b7bdd74 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -52,7 +52,6 @@ struct kernel_clone_args;
 #define CGROUP_HAS_SUBSYS_CONFIG	(CGROUP_SUBSYS_COUNT > 0)
 
 enum css_task_iter_flags {
-	CSS_TASK_ITER_PROCS    = (1U << 0),  /* walk only threadgroup leaders */
 	CSS_TASK_ITER_THREADED = (1U << 1),  /* walk all threaded css_sets in the domain */
 	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
 };
@@ -91,7 +90,6 @@ struct css_task_iter {
 	struct css_set_iter		csi;
 	unsigned int			flags;
 
-	struct list_head		*cur_tasks_head;
 	struct task_struct		*cur_task;
 };
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 2ff432cf4e4a..311a0494d56c 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -718,7 +718,6 @@ struct css_set init_css_set = {
 	.dom_cset		= &init_css_set,
 	.tasks			= LIST_HEAD_INIT(init_css_set.tasks),
 	.mg_tasks		= LIST_HEAD_INIT(init_css_set.mg_tasks),
-	.dying_tasks		= LIST_HEAD_INIT(init_css_set.dying_tasks),
 	.procs			= LIST_HEAD_INIT(init_css_set.procs),
 	.cset_iters		= LIST_HEAD_INIT(init_css_set.cset_iters),
 	.threaded_csets		= LIST_HEAD_INIT(init_css_set.threaded_csets),
@@ -1460,7 +1459,6 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	cset->dom_cset = cset;
 	INIT_LIST_HEAD(&cset->tasks);
 	INIT_LIST_HEAD(&cset->mg_tasks);
-	INIT_LIST_HEAD(&cset->dying_tasks);
 	INIT_LIST_HEAD(&cset->procs);
 	INIT_LIST_HEAD(&cset->cset_iters);
 	INIT_LIST_HEAD(&cset->threaded_csets);
@@ -5470,28 +5468,6 @@ static void css_set_iter_end(struct css_set_iter *csi)
 		put_css_set(csi->cur_dcset);
 }
 
-/**
- * css_task_iter_advance_css_set - advance a task iterator to the next css_set
- * @it: the iterator to advance
- *
- * Advance @it to the next css_set to walk.
- */
-static void css_task_iter_advance_css_set(struct css_task_iter *it)
-{
-	struct css_set *cset;
-
-	lockdep_assert_held(&css_set_lock);
-
-	/*
-	 * This starts @it on ->tasks whether it has tasks or not.
-	 * css_task_iter_advance() moves on from an empty list like it does from
-	 * one it is done with.
-	 */
-	cset = css_set_iter_next(&it->csi);
-	if (cset)
-		it->cur_tasks_head = &cset->tasks;
-}
-
 /**
  * css_task_iter_advance - Advance a task iterator by one task
  * @it: the iterator to advance
@@ -5514,19 +5490,13 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 		return NULL;
 
 	/*
-	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
-	 * move onto the next cset.
+	 * Walk ->tasks and then ->mg_tasks of the css_set, then move on to the
+	 * next css_set.
 	 */
-	if (it->csi.pos == &it->csi.cur_cset->tasks) {
-		it->cur_tasks_head = &it->csi.cur_cset->mg_tasks;
-		it->csi.pos = it->cur_tasks_head->next;
-	}
+	if (it->csi.pos == &it->csi.cur_cset->tasks)
+		it->csi.pos = it->csi.cur_cset->mg_tasks.next;
 	if (it->csi.pos == &it->csi.cur_cset->mg_tasks) {
-		it->cur_tasks_head = &it->csi.cur_cset->dying_tasks;
-		it->csi.pos = it->cur_tasks_head->next;
-	}
-	if (it->csi.pos == &it->csi.cur_cset->dying_tasks) {
-		css_task_iter_advance_css_set(it);
+		css_set_iter_next(&it->csi);
 		goto repeat;
 	}
 
@@ -5534,29 +5504,14 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 	it->csi.pos = it->csi.pos->next;
 
 	/*
-	 * Hide tasks that are exiting but not yet removed by default. Keep
-	 * zombie leaders with live threads visible. Usages that need to walk
-	 * every existing task can opt out via CSS_TASK_ITER_WITH_DEAD.
+	 * Hide tasks that are exiting but not yet removed by default. Usages
+	 * that need to walk every existing task can opt out via
+	 * CSS_TASK_ITER_WITH_DEAD.
 	 */
 	if (!(it->flags & CSS_TASK_ITER_WITH_DEAD) &&
 	    (task->flags & PF_EXITING) && !atomic_read(&task->signal->live))
 		goto repeat;
 
-	if (it->flags & CSS_TASK_ITER_PROCS) {
-		/* if PROCS, skip over tasks which aren't group leaders */
-		if (!thread_group_leader(task))
-			goto repeat;
-
-		/* and dying leaders w/o live member threads */
-		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks &&
-		    !atomic_read(&task->signal->live))
-			goto repeat;
-	} else {
-		/* skip all dying ones */
-		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks)
-			goto repeat;
-	}
-
 	return task;
 }
 
@@ -5583,7 +5538,7 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 	it->flags = flags;
 	css_set_iter_start(&it->csi, css, flags & CSS_TASK_ITER_THREADED,
 			   offsetof(struct css_set, tasks));
-	css_task_iter_advance_css_set(it);
+	css_set_iter_next(&it->csi);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
 }
@@ -5608,14 +5563,9 @@ struct task_struct *css_task_iter_next(struct css_task_iter *it)
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	while ((task = css_task_iter_advance(it))) {
-		/* a task on dying_tasks with zero refcount is only valid for
-		 * RCU readers, not even interesting for
-		 * CSS_TASK_ITER_WITH_DEAD, find another one */
-		it->cur_task = tryget_task_struct(task);
-		if (it->cur_task)
-			break;
-	}
+	task = css_task_iter_advance(it);
+	if (task)
+		it->cur_task = get_task_struct(task);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
 
@@ -7713,9 +7663,6 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 	css_set_move_task(tsk, cset, NULL, false);
 	css_set_add_nr_tasks(cset, -1);
 	tsk->signal->cset_nr_tasks--;
-	/* matches the signal->live check in css_task_iter_advance() */
-	if (thread_group_leader(tsk) && atomic_read(&tsk->signal->live))
-		list_add_tail(&tsk->cg_list, &cset->dying_tasks);
 
 	if (dl_task(tsk))
 		dec_dl_tasks_cs(tsk);
@@ -7798,16 +7745,7 @@ void cgroup_task_release(struct task_struct *task)
 
 void cgroup_task_free(struct task_struct *task)
 {
-	struct css_set *cset = task_css_set(task);
-
-	if (!list_empty(&task->cg_list)) {
-		spin_lock_irq(&css_set_lock);
-		css_set_skip_iters(task_css_set(task), &task->cg_list);
-		list_del_init(&task->cg_list);
-		spin_unlock_irq(&css_set_lock);
-	}
-
-	put_css_set(cset);
+	put_css_set(task_css_set(task));
 }
 
 static int __init cgroup_disable(char *str)
-- 
2.56.1

