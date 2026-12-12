Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039033;
	b=HXgPNbB/aMd9KlCzSekaLqRfcom3ETUHrdmXjL2+qZKhYOtwk+Rp194iMaKQzHyi7LQY
	 Gkj5tPlA3H+e6MCsFGNjdK3Juexda2VsokaQI9lHGtg4GuDrkhu7GRFcf6Cz3Zj2v1Fh5
	 sTOspG+e8usAJDurGIRxND12IMrLN6AOK/DJPXgBhuwl+zGozPIn+z+Kjbi/G1d8Mr5ho
	 BIltYz7ID5cwf7G7IJW5rqCh+I4eEdwNNFtFyjfS3r7Wx+qeip53veSqkT29PelDPlv3n
	 Z8iQBuKV+cyruxyBWWP5t5iqyXn+MNoRwygGX4NvflhN/hhpKwfBiPZKsI/K2pFKNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/t6fWib+1ayrX0uT54Q5HzlsVKkZVP9PFDJgJmDegXc=;
	b=nQfPzzIklt/Py128e4gpM8hC/qQ+ablZwm8CTZLXu/DIKcO2d6otBN+gwb1saTdc6Yul
	 H1R3T0sOZMGNMzBP+03F4YQo9UAAFrlQ14C+zjBXDaRUvKonW/tWaLLTfyRfYY9yO9ig+
	 NcM9x9CjYKm7qOO9f3Y+TZKsqkaqVQAYdusuHNWlJMGxQ3l7YlcGxP2OoeHU71yk0lGah
	 B7BDYfPL1AxtT86INzZ82oUex4l4qccLIYt9rcQtJUSoVQNoPQcHvKz1x6E6TTAZgur1X
	 GsTMdmH9mcNLBD7VWso0JdFIz4YKcalPa7Bkrfw5yCCF4meeYMz87SivzbOHfIpLNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU48DF76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24559606A687;
	Sat, 12 Dec 2026 01:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU48DF76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC751F01571;
	Sat, 12 Dec 2026 01:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039032;
	bh=/t6fWib+1ayrX0uT54Q5HzlsVKkZVP9PFDJgJmDegXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hU48DF76EzSP/kSMU8eZ7p6Ub+fgOH/dQKa7Txf53vhiLPc5XgoeUnjt8+w3gQcuT
	 hp50o3rs/5p7g+Yq7TmvNmFopMv5yY8nFeS2nOfBPnHJcwBPejbohauTKhLm8wEt9Z
	 kjUymHVavAglR9/kNtY5QqfxXvSHGOJ6waulZR2drMauEIAxPgHaVKnzJ96E56wBLy
	 ECnzI094r0hoosOprhK6D82Z4uK9SrGhQHKJqGiVff4EuQb1/YJBtyqheJ+37l/pzf
	 ohzCzq2VBPanJku2YxC6CjPcyrrO/Af4Od+ZKYoBimcYvw/FQMVU+udAYHEtRb7Jwp
	 wDJJv+tpOyLgA==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 03/13] cgroup: Resolve the position of css_task_iter when it is consumed
Date: Fri, 11 Dec 2026 15:30:18 -1000
Message-ID: <20261212013028.2105011-4-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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
---
 include/linux/cgroup.h |   1 -
 kernel/cgroup/cgroup.c | 119 +++++++++++++++++++----------------------
 2 files changed, 55 insertions(+), 65 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index da54d86d9070..25445a308e63 100644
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

