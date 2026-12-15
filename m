Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368028;
	b=PnHfxc7PUvLM5H/60cqOflGqcxFmIerqtqGmCM6JTkPJGSuCMmD8hTWxgnS88S35ZJU2
	 /2chuWlVPhGWRU9QAFRUEyrCAV5fAcUeL9c9PguIzOFNMyjcxpwJreNBQ8vPXRE70YAWf
	 4po6md8/1R/68lpE6SYJFEBk8KL0GSEIIWXS6doRIpiMrDElhOrNSZ5/85pqqkV/lR0oa
	 LDoavBLrzMYAPrU9RyRCC39YF+0JCUDd9QnYCO2y+OAfsxyYDJyUV5KgQJKonqdsd7Om6
	 Ww62jZ6qIwHlotvkNx31wymaSW4ZVjZwOs64hQnLCuhxuWSgU+ea6UYMsLw6ltSjLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uItDWiuJLJxKACm7SW4ZIAm67LV+4VppYo8Fr1Pc49o=;
	b=j0yZ0Lb1sYMish+5nCL45xUQmkNo1O7pywq8ODkFPxa46neG22pyAcrYWDUhuS54lsf/
	 aoHh+6bSHsB8SGl89tT7q+IwxMs2fy9R4DqUUOFaXWxbSd78UyFbabCWZf0ZljmrlvlgP
	 g/SpH4u4beHnX0r3QxJHiJ5DXShdqkVNLnJh0f6WHXbsXa5YTKngYVE76e3tcVJ9+Tv69
	 YCApl2/rx07ufF0VzljDdK9Arg4qGyEaP0NxdFZ4Cf8LU4V+Bqj2MBcIhqFYy9kXDAMed
	 nCnPOtfRx+b7/9+hh4nOUyFh4u5BaGyPMPrxxWCV4RPpx+F4+O/HrQbpdc+6dnBl8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oejVFZRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE48606A68D;
	Tue, 15 Dec 2026 20:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oejVFZRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB481F01564;
	Tue, 15 Dec 2026 20:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368028;
	bh=uItDWiuJLJxKACm7SW4ZIAm67LV+4VppYo8Fr1Pc49o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oejVFZROia5eRrdgiXRl/d/k40R1+Yekd3HtO6PasHdJn8q5EDzGpMCfE1k59kFLC
	 eSjfJ+IUGZgncTFdhb412vZ0d8xYcj+6Ly+5AC+9LVPVO6ilMQzP+jn3Bg9BHqD7Xe
	 mp1FRWzXvlNY32+Gnsfo8k0BUIRlj0f+llZARSTfjlzmayGFJs8XE/nvVM1sxC5I1D
	 S0/vz+HlaL1RTIchJQ4ziWRe8Ttjm0/ZgVVQPQGz2Pxpo49jlceuEdKDMwx3sPr1Ja
	 1y6AD122ZglPeXYI3mmHwsFB4Ln8w559Pa3ptKAgzdrPa3UtW6rtljyufoWykXG7yy
	 DN4xu/yZNJEQQ==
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
Subject: [PATCH 05/13] cgroup: Move the css_set iteration state of css_task_iter into its own struct
Date: Tue, 15 Dec 2026 10:53:34 -1000
Message-ID: <20261215205342.1042564-6-tj@kernel.org>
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

css_task_iter walks the css_sets of a css and the tasks on each. Most of its
state is about the former and about holding a position on a list of the
css_set being walked, neither of which is specific to tasks.

An iterator over the processes of a css is going to be added and needs the
same. To prepare for sharing it, move that state into struct css_set_iter
and embed it in css_task_iter as ->csi. ->task_pos becomes ->csi.pos. No
functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/cgroup.h |  24 ++++++---
 kernel/cgroup/cgroup.c | 119 +++++++++++++++++++++--------------------
 2 files changed, 77 insertions(+), 66 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 98b9e194a654..a01f47485bf9 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -57,10 +57,12 @@ enum css_task_iter_flags {
 	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
 };
 
-/* a css_task_iter should be treated as an opaque object */
-struct css_task_iter {
+/*
+ * Walks the css_sets of a css and, in each, the entries on one of its lists.
+ * Embedded in the iterators below.
+ */
+struct css_set_iter {
 	struct cgroup_subsys		*ss;
-	unsigned int			flags;
 
 	struct list_head		*cset_pos;
 	struct list_head		*cset_head;
@@ -68,15 +70,23 @@ struct css_task_iter {
 	struct list_head		*tcset_pos;
 	struct list_head		*tcset_head;
 
-	struct list_head		*task_pos;
+	struct css_set			*cur_dcset;
 
-	struct list_head		*cur_tasks_head;
+	/* the css_set being walked and the next entry to look at in it */
 	struct css_set			*cur_cset;
-	struct css_set			*cur_dcset;
-	struct task_struct		*cur_task;
+	struct list_head		*pos;
 	struct list_head		iters_node;	/* css_set->task_iters */
 };
 
+/* a css_task_iter should be treated as an opaque object */
+struct css_task_iter {
+	struct css_set_iter		csi;
+	unsigned int			flags;
+
+	struct list_head		*cur_tasks_head;
+	struct task_struct		*cur_task;
+};
+
 enum cgroup_lifetime_events {
 	CGROUP_LIFETIME_ONLINE,
 	CGROUP_LIFETIME_OFFLINE,
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 5268f430bf37..f23782536702 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -871,7 +871,7 @@ static void css_set_skip_task_iters(struct css_set *cset,
 {
 	struct css_task_iter *it;
 
-	list_for_each_entry(it, &cset->task_iters, iters_node)
+	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
 		css_task_iter_skip(it, task);
 }
 
@@ -895,9 +895,9 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
 		return;
 
 	/* an iterator which is done with ->tasks is at its head */
-	list_for_each_entry(it, &cset->task_iters, iters_node)
-		if (it->task_pos == &cset->tasks)
-			it->task_pos = cset->mg_tasks.next;
+	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
+		if (it->csi.pos == &cset->tasks)
+			it->csi.pos = cset->mg_tasks.next;
 
 	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
 }
@@ -2159,12 +2159,12 @@ int rebind_subsystems(struct cgroup_root *dst_root, u32 ss_mask)
 			 * all css_sets of scgrp together in same order to dcgrp,
 			 * patch in-flight iterators to preserve correct iteration.
 			 * since the iterator is always advanced right away and
-			 * finished when it->cset_pos meets it->cset_head, so only
-			 * update it->cset_head is enough here.
+			 * finished when cset_pos meets cset_head, so only
+			 * update cset_head is enough here.
 			 */
-			list_for_each_entry(it, &cset->task_iters, iters_node)
-				if (it->cset_head == &scgrp->e_csets[ss->id])
-					it->cset_head = &dcgrp->e_csets[ss->id];
+			list_for_each_entry(it, &cset->task_iters, csi.iters_node)
+				if (it->csi.cset_head == &scgrp->e_csets[ss->id])
+					it->csi.cset_head = &dcgrp->e_csets[ss->id];
 		}
 		spin_unlock_irq(&css_set_lock);
 
@@ -5336,16 +5336,17 @@ static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->cur_cset) {
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
-		it->cur_cset = NULL;
+	if (it->csi.cur_cset) {
+		list_del(&it->csi.iters_node);
+		put_css_set_locked(it->csi.cur_cset);
+		it->csi.cur_cset = NULL;
 	}
-	it->task_pos = NULL;
+	it->csi.pos = NULL;
 }
 
 static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 {
+	struct css_set_iter *csi = &it->csi;
 	struct list_head *l;
 	struct cgrp_cset_link *link;
 	struct css_set *cset;
@@ -5353,44 +5354,44 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 	lockdep_assert_held(&css_set_lock);
 
 	/* find the next threaded cset */
-	if (it->tcset_pos) {
-		l = it->tcset_pos->next;
+	if (csi->tcset_pos) {
+		l = csi->tcset_pos->next;
 
-		if (l != it->tcset_head) {
-			it->tcset_pos = l;
+		if (l != csi->tcset_head) {
+			csi->tcset_pos = l;
 			return container_of(l, struct css_set,
 					    threaded_csets_node);
 		}
 
-		it->tcset_pos = NULL;
+		csi->tcset_pos = NULL;
 	}
 
 	/* find the next cset */
-	l = it->cset_pos;
+	l = csi->cset_pos;
 	l = l->next;
-	if (l == it->cset_head) {
-		it->cset_pos = NULL;
+	if (l == csi->cset_head) {
+		csi->cset_pos = NULL;
 		return NULL;
 	}
 
-	if (it->ss) {
-		cset = container_of(l, struct css_set, e_cset_node[it->ss->id]);
+	if (csi->ss) {
+		cset = container_of(l, struct css_set, e_cset_node[csi->ss->id]);
 	} else {
 		link = list_entry(l, struct cgrp_cset_link, cset_link);
 		cset = link->cset;
 	}
 
-	it->cset_pos = l;
+	csi->cset_pos = l;
 
 	/* initialize threaded css_set walking */
 	if (it->flags & CSS_TASK_ITER_THREADED) {
-		if (it->cur_dcset)
-			put_css_set_locked(it->cur_dcset);
-		it->cur_dcset = cset;
+		if (csi->cur_dcset)
+			put_css_set_locked(csi->cur_dcset);
+		csi->cur_dcset = cset;
 		get_css_set(cset);
 
-		it->tcset_head = &cset->threaded_csets;
-		it->tcset_pos = &cset->threaded_csets;
+		csi->tcset_head = &cset->threaded_csets;
+		csi->tcset_pos = &cset->threaded_csets;
 	}
 
 	return cset;
@@ -5417,9 +5418,9 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 		 * freed.
 		 */
 		css_task_iter_clear_cur_cset(it);
-		if (it->cur_dcset) {
-			put_css_set_locked(it->cur_dcset);
-			it->cur_dcset = NULL;
+		if (it->csi.cur_dcset) {
+			put_css_set_locked(it->csi.cur_dcset);
+			it->csi.cur_dcset = NULL;
 		}
 		return;
 	}
@@ -5441,15 +5442,15 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	 */
 	css_task_iter_clear_cur_cset(it);
 	get_css_set(cset);
-	it->cur_cset = cset;
-	list_add(&it->iters_node, &cset->task_iters);
+	it->csi.cur_cset = cset;
+	list_add(&it->csi.iters_node, &cset->task_iters);
 
 	/*
 	 * Start on ->tasks whether it has tasks or not. css_task_iter_advance()
 	 * moves on from an empty list like it does from one it is done with.
 	 */
 	it->cur_tasks_head = &cset->tasks;
-	it->task_pos = it->cur_tasks_head->next;
+	it->csi.pos = it->cur_tasks_head->next;
 }
 
 static void css_task_iter_skip(struct css_task_iter *it,
@@ -5457,8 +5458,8 @@ static void css_task_iter_skip(struct css_task_iter *it,
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->task_pos == &task->cg_list)
-		it->task_pos = it->task_pos->next;
+	if (it->csi.pos == &task->cg_list)
+		it->csi.pos = it->csi.pos->next;
 }
 
 /**
@@ -5468,7 +5469,7 @@ static void css_task_iter_skip(struct css_task_iter *it,
  * Return the next task which @it should visit and move @it past it, or %NULL if
  * the walk is over.
  *
- * ->task_pos is the next entry to look at. It isn't looked at until this
+ * ->csi.pos is the next entry to look at. It isn't looked at until this
  * function gets to it, so it may be a task which is going to be filtered out or
  * the head of a list which @it is done with. This is what allows
  * css_task_iter_skip() to just move it to the next entry.
@@ -5479,28 +5480,28 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 
 	lockdep_assert_held(&css_set_lock);
 repeat:
-	if (!it->task_pos)
+	if (!it->csi.pos)
 		return NULL;
 
 	/*
 	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
 	 * move onto the next cset.
 	 */
-	if (it->task_pos == &it->cur_cset->tasks) {
-		it->cur_tasks_head = &it->cur_cset->mg_tasks;
-		it->task_pos = it->cur_tasks_head->next;
+	if (it->csi.pos == &it->csi.cur_cset->tasks) {
+		it->cur_tasks_head = &it->csi.cur_cset->mg_tasks;
+		it->csi.pos = it->cur_tasks_head->next;
 	}
-	if (it->task_pos == &it->cur_cset->mg_tasks) {
-		it->cur_tasks_head = &it->cur_cset->dying_tasks;
-		it->task_pos = it->cur_tasks_head->next;
+	if (it->csi.pos == &it->csi.cur_cset->mg_tasks) {
+		it->cur_tasks_head = &it->csi.cur_cset->dying_tasks;
+		it->csi.pos = it->cur_tasks_head->next;
 	}
-	if (it->task_pos == &it->cur_cset->dying_tasks) {
+	if (it->csi.pos == &it->csi.cur_cset->dying_tasks) {
 		css_task_iter_advance_css_set(it);
 		goto repeat;
 	}
 
-	task = list_entry(it->task_pos, struct task_struct, cg_list);
-	it->task_pos = it->task_pos->next;
+	task = list_entry(it->csi.pos, struct task_struct, cg_list);
+	it->csi.pos = it->csi.pos->next;
 
 	/*
 	 * Hide tasks that are exiting but not yet removed by default. Keep
@@ -5517,12 +5518,12 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 			goto repeat;
 
 		/* and dying leaders w/o live member threads */
-		if (it->cur_tasks_head == &it->cur_cset->dying_tasks &&
+		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks &&
 		    !atomic_read(&task->signal->live))
 			goto repeat;
 	} else {
 		/* skip all dying ones */
-		if (it->cur_tasks_head == &it->cur_cset->dying_tasks)
+		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks)
 			goto repeat;
 	}
 
@@ -5549,15 +5550,15 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	it->ss = css->ss;
+	it->csi.ss = css->ss;
 	it->flags = flags;
 
-	if (CGROUP_HAS_SUBSYS_CONFIG && it->ss)
-		it->cset_pos = &css->cgroup->e_csets[css->ss->id];
+	if (CGROUP_HAS_SUBSYS_CONFIG && it->csi.ss)
+		it->csi.cset_pos = &css->cgroup->e_csets[css->ss->id];
 	else
-		it->cset_pos = &css->cgroup->cset_links;
+		it->csi.cset_pos = &css->cgroup->cset_links;
 
-	it->cset_head = it->cset_pos;
+	it->csi.cset_head = it->csi.cset_pos;
 
 	css_task_iter_advance_css_set(it);
 
@@ -5608,14 +5609,14 @@ void css_task_iter_end(struct css_task_iter *it)
 {
 	unsigned long irqflags;
 
-	if (it->cur_cset) {
+	if (it->csi.cur_cset) {
 		spin_lock_irqsave(&css_set_lock, irqflags);
 		css_task_iter_clear_cur_cset(it);
 		spin_unlock_irqrestore(&css_set_lock, irqflags);
 	}
 
-	if (it->cur_dcset)
-		put_css_set(it->cur_dcset);
+	if (it->csi.cur_dcset)
+		put_css_set(it->csi.cur_dcset);
 
 	if (it->cur_task)
 		put_task_struct(it->cur_task);
-- 
2.56.1

