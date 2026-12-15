Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368026;
	b=T6coIcNqvAVbSTXI3my8BPSFVUWCU0XiRwVcSYEbq+fp1oQazuxhZKkF+SB7/OTfvJrC
	 0aAc2Gj8t3NjxMN6eX6eGRwfuYQabg+8IqciMD4HtgdNm0MfIxBIC2/RFSkgxkcDxhaRS
	 jZwtHdFEz2iYJrBUJs1N94xUoCS8eYU8qTRGIWS5aSS7fubyaX+diOPXTYvL+5DsLVv6b
	 z3Y+ybzSQMBiyhx1GiNy3Yfib2zzP6Mr2lCTuiMqw6vVvyZfFrcfWTp7RPx9YGBm3t+1q
	 ZA9HRwYBBNTJC3SY4EWAXEmrmU/Raf7ZTJz8n3RvjZiHYeW4MvOIkuraxX453JUTj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zuzvnCaWsc+cPtLneSpFLdzed3Kzwh1fLSvHkR7Z5Mo=;
	b=aEq9pS+TpLl3/qNhUbK6ZIIxsIp/MbB8jjiO0esbQy614CM6msnKFKcWngRNJSl46BJs
	 ByZ3xOq2N+ai0EES73fW8438+SJPL3MFgUNpPeoYHDgoCN/y1CiUheeYVKn0BxZmG3BU2
	 QiNhghDKcaxUWJhXANWb51G08unkMJo7slIDIHs3Pju4zbvm6U7sL0jpSLbRdVr/AfPWn
	 bUfy+5jgFPeHUJk0NgZlBoLUNnWT6/t8HHpVrE6VXJDFJoSJSyP+8sQo1mSBsvwTOGgu2
	 bg7RnJMQWIzk5CUj6bJRwn6XEyE9U7rrzV600AFTvyblJVbmmEbdhx++p7RcGBZc2RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo4Af12J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31FB606A32C;
	Tue, 15 Dec 2026 20:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo4Af12J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E78E1F01564;
	Tue, 15 Dec 2026 20:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368026;
	bh=zuzvnCaWsc+cPtLneSpFLdzed3Kzwh1fLSvHkR7Z5Mo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo4Af12J7ADv2F11pEJE7+iQ7gmYIep9ylS7uZAyWcgSkIE8FQTFLnr0M03MDQ5i8
	 JiH1O6VS3HanZPhoOjfn1HV263AZ37P/BwyeG6auBFMY9YFb+RyDYSEswCGSKiARwj
	 vi1CXCgEZ/+AT5DK39QneoM7Yvw1KfOUz33tOapZ+V9xWAzyxDXbfHBAGuV5tNM88K
	 UOORn2aDHgpyh2S3/4+fl3HEGObtqHLeLpyd7hpFgjnLQNs+TpuQw8nNCOI+62pu/H
	 pddRrbM1ftaOdEIS38rM7TGYMzfNXTkdTPvK5MzZvO6Xk09oPuT7Hac9Jf2UOaGyp1
	 nNXs0KqKdYVng==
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
Subject: [PATCH 03/13] cgroup: Resolve the position of css_task_iter when it is consumed
Date: Tue, 15 Dec 2026 10:53:32 -1000
Message-ID: <20261215205342.1042564-4-tj@kernel.org>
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

css_task_iter keeps ->task_pos on the task it is going to return next. After
taking a task, css_task_iter_advance() moves ->task_pos to the next task
which passes the filters, crossing task lists and css_sets on the way.

When the task at ->task_pos leaves, css_task_iter_skip() moves ->task_pos to
the next entry, which hasn't been checked against the filters and may be a
list head. CSS_TASK_ITER_SKIPPED marks such an iterator so that
css_task_iter_next() finishes advancing it first.

Resolve ->task_pos when it is consumed instead. ->task_pos is the next entry
to look at, and css_task_iter_advance() crosses lists and css_sets, applies
the filters and returns the task while moving ->task_pos past it. A skipped
iterator is then no different from any other, so CSS_TASK_ITER_SKIPPED and
the extra css_task_iter_advance() call in css_task_iter_next() go away.

css_task_iter_advance_css_set() then doesn't have to find a css_set with
tasks and the first list of it which has one. It starts on ->tasks of the
next css_set and css_task_iter_advance() moves on from an empty list like it
does from one it is done with.

Three things change as a result.

- An iterator which is done with ->tasks of a css_set stays at its head
  until the next step, where only a skipped one did before.
  css_set_splice_mg_tasks() already handles an iterator there. If tasks
  which it returned are moved to ->mg_tasks in the meantime, it returns them
  again, as it could a migrating task before.

- The css_sets are dropped when css_task_iter_next() returns NULL and not
  when it returns the last task. A read of cgroup.procs which reaches the
  end gets there in the same read() as seq_file calls ->next after every
  record.

- A css_set with no task is pinned and has the iterator registered on it for
  the step which passes over it, where it was skipped before.

While at it, walk ->task_iters in css_set_skip_task_iters() with the plain
list_for_each_entry(). A skip never took an iterator off the list.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/cgroup.h |   1 -
 kernel/cgroup/cgroup.c | 119 +++++++++++++++++++----------------------
 2 files changed, 55 insertions(+), 65 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index d965b894393a..98b9e194a654 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -55,7 +55,6 @@ enum css_task_iter_flags {
 	CSS_TASK_ITER_PROCS    = (1U << 0),  /* walk only threadgroup leaders */
 	CSS_TASK_ITER_THREADED = (1U << 1),  /* walk all threaded css_sets in the domain */
 	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
-	CSS_TASK_ITER_SKIPPED  = (1U << 16), /* internal flags */
 };
 
 /* a css_task_iter should be treated as an opaque object */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 93a8e6164381..7d2f08887118 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -864,16 +864,14 @@ static void css_set_update_populated(struct css_set *cset, bool populated)
 
 /*
  * @task is leaving, advance task iterators which are pointing to it so
- * that they can resume at the next position.  Advancing an iterator might
- * remove it from the list, use safe walk.  See css_task_iter_skip() for
- * details.
+ * that they can resume at the next position.
  */
 static void css_set_skip_task_iters(struct css_set *cset,
 				    struct task_struct *task)
 {
-	struct css_task_iter *it, *pos;
+	struct css_task_iter *it;
 
-	list_for_each_entry_safe(it, pos, &cset->task_iters, iters_node)
+	list_for_each_entry(it, &cset->task_iters, iters_node)
 		css_task_iter_skip(it, task);
 }
 
@@ -883,11 +881,9 @@ static void css_set_skip_task_iters(struct css_set *cset,
  *
  * The tasks go to the tail of @cset->tasks.  An iterator that is done with
  * @cset->tasks and is about to move on to @cset->mg_tasks would miss them.
- * This happens when cgroup_migrate_add_task() skipped the iterator past the
- * last task on @cset->tasks and the migration then failed.  Point such an
- * iterator at the first task that is moved.  It may return tasks that it
- * returned before, as it may when a task migrates to a css_set it hasn't
- * walked yet.
+ * Point such an iterator at the first task that is moved. It may return tasks
+ * that it returned before, as it may when a task migrates to a css_set it
+ * hasn't walked yet.
  */
 static void css_set_splice_mg_tasks(struct css_set *cset)
 {
@@ -898,7 +894,7 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
 	if (list_empty(&cset->mg_tasks))
 		return;
 
-	/* only a skipped iterator stops at the head, see css_task_iter_skip() */
+	/* an iterator which is done with ->tasks is at its head */
 	list_for_each_entry(it, &cset->task_iters, iters_node)
 		if (it->task_pos == &cset->tasks)
 			it->task_pos = cset->mg_tasks.next;
@@ -5394,19 +5390,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 
 	lockdep_assert_held(&css_set_lock);
 
-	/* Advance to the next non-empty css_set and find first non-empty tasks list*/
-	while ((cset = css_task_iter_next_css_set(it))) {
-		if (!list_empty(&cset->tasks)) {
-			it->cur_tasks_head = &cset->tasks;
-			break;
-		} else if (!list_empty(&cset->mg_tasks)) {
-			it->cur_tasks_head = &cset->mg_tasks;
-			break;
-		} else if (!list_empty(&cset->dying_tasks)) {
-			it->cur_tasks_head = &cset->dying_tasks;
-			break;
-		}
-	}
+	cset = css_task_iter_next_css_set(it);
 	if (!cset) {
 		it->task_pos = NULL;
 		/*
@@ -5426,7 +5410,6 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 		}
 		return;
 	}
-	it->task_pos = it->cur_tasks_head->next;
 
 	/*
 	 * We don't keep css_sets locked across iteration steps and thus
@@ -5450,6 +5433,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	get_css_set(cset);
 	it->cur_cset = cset;
 	list_add(&it->iters_node, &cset->task_iters);
+
+	/*
+	 * Start on ->tasks whether it has tasks or not. css_task_iter_advance()
+	 * moves on from an empty list like it does from one it is done with.
+	 */
+	it->cur_tasks_head = &cset->tasks;
+	it->task_pos = it->cur_tasks_head->next;
 }
 
 static void css_task_iter_skip(struct css_task_iter *it,
@@ -5457,48 +5447,51 @@ static void css_task_iter_skip(struct css_task_iter *it,
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->task_pos == &task->cg_list) {
+	if (it->task_pos == &task->cg_list)
 		it->task_pos = it->task_pos->next;
-		it->flags |= CSS_TASK_ITER_SKIPPED;
-	}
 }
 
-static void css_task_iter_advance(struct css_task_iter *it)
+/**
+ * css_task_iter_advance - Advance a task iterator by one task
+ * @it: the iterator to advance
+ *
+ * Return the next task which @it should visit and move @it past it, or %NULL if
+ * the walk is over.
+ *
+ * ->task_pos is the next entry to look at. It isn't looked at until this
+ * function gets to it, so it may be a task which is going to be filtered out or
+ * the head of a list which @it is done with. This is what allows
+ * css_task_iter_skip() to just move it to the next entry.
+ */
+static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 {
 	struct task_struct *task;
 
 	lockdep_assert_held(&css_set_lock);
 repeat:
-	if (it->task_pos) {
-		/*
-		 * Advance iterator to find next entry. We go through cset
-		 * tasks, mg_tasks and dying_tasks, when consumed we move onto
-		 * the next cset.
-		 */
-		if (it->flags & CSS_TASK_ITER_SKIPPED)
-			it->flags &= ~CSS_TASK_ITER_SKIPPED;
-		else
-			it->task_pos = it->task_pos->next;
+	if (!it->task_pos)
+		return NULL;
 
-		if (it->task_pos == &it->cur_cset->tasks) {
-			it->cur_tasks_head = &it->cur_cset->mg_tasks;
-			it->task_pos = it->cur_tasks_head->next;
-		}
-		if (it->task_pos == &it->cur_cset->mg_tasks) {
-			it->cur_tasks_head = &it->cur_cset->dying_tasks;
-			it->task_pos = it->cur_tasks_head->next;
-		}
-		if (it->task_pos == &it->cur_cset->dying_tasks)
-			css_task_iter_advance_css_set(it);
-	} else {
-		/* called from start, proceed to the first cset */
+	/*
+	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
+	 * move onto the next cset.
+	 */
+	if (it->task_pos == &it->cur_cset->tasks) {
+		it->cur_tasks_head = &it->cur_cset->mg_tasks;
+		it->task_pos = it->cur_tasks_head->next;
+	}
+	if (it->task_pos == &it->cur_cset->mg_tasks) {
+		it->cur_tasks_head = &it->cur_cset->dying_tasks;
+		it->task_pos = it->cur_tasks_head->next;
+	}
+	if (it->task_pos == &it->cur_cset->dying_tasks) {
 		css_task_iter_advance_css_set(it);
+		goto repeat;
 	}
 
-	if (!it->task_pos)
-		return;
-
 	task = list_entry(it->task_pos, struct task_struct, cg_list);
+	it->task_pos = it->task_pos->next;
+
 	/*
 	 * Hide tasks that are exiting but not yet removed by default. Keep
 	 * zombie leaders with live threads visible. Usages that need to walk
@@ -5522,6 +5515,8 @@ static void css_task_iter_advance(struct css_task_iter *it)
 		if (it->cur_tasks_head == &it->cur_cset->dying_tasks)
 			goto repeat;
 	}
+
+	return task;
 }
 
 /**
@@ -5554,7 +5549,7 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 
 	it->cset_head = it->cset_pos;
 
-	css_task_iter_advance(it);
+	css_task_iter_advance_css_set(it);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
 }
@@ -5569,6 +5564,7 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
  */
 struct task_struct *css_task_iter_next(struct css_task_iter *it)
 {
+	struct task_struct *task;
 	unsigned long irqflags;
 
 	if (it->cur_task) {
@@ -5578,18 +5574,13 @@ struct task_struct *css_task_iter_next(struct css_task_iter *it)
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	/* @it may be half-advanced by skips, finish advancing */
-	if (it->flags & CSS_TASK_ITER_SKIPPED)
-		css_task_iter_advance(it);
-
-	while (it->task_pos && !it->cur_task) {
-		it->cur_task = list_entry(it->task_pos, struct task_struct,
-					  cg_list);
+	while ((task = css_task_iter_advance(it))) {
 		/* a task on dying_tasks with zero refcount is only valid for
 		 * RCU readers, not even interesting for
 		 * CSS_TASK_ITER_WITH_DEAD, find another one */
-		it->cur_task = tryget_task_struct(it->cur_task);
-		css_task_iter_advance(it);
+		it->cur_task = tryget_task_struct(task);
+		if (it->cur_task)
+			break;
 	}
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
-- 
2.56.1

