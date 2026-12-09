Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854782;
	b=k95Ftof5WwvisViZaC8YhEm6MBgcc7Y1c+tWc6b48ry2X7+S+lYSOWhqjtTRz2KUHS+q
	 7ojAYOp0PAxDAdiiKK+mCe0lbTndmVTg0ChSGSp6ZOH1MmYkMPzf26iEe+55S5WeqqLkr
	 2dFPXA8XPF3WIUdPjrVEuT6Yzr4l/V9DZAx42eMsY7+bvhJoB1F7WXsv3go8kgUDbOyCF
	 R0FdM215hmUocCaC1AlK9gbKQvSk944FpiiFztXLTxMFyh5WRWpVEmrX9S1vAvLbxQ65L
	 QDbXlOr5HeU10lSq/gq0Qx9lxnSrV/ZgS74GcCEmttm5sOnv0brqk2EUdFPJZ9JroKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C50oGmoZAKPZhUxZusX8y+/1JXGgPiBL/4Gnktf+qVI=;
	b=0iL+RLNB445pxkfEZOjBHaWtbTyjqej/LlKKrqPpw5lE+fNEoW0iydRlybctXxfnjGTq
	 ySIxMsgXKTYQS7RPlzXmCLmwmSWQ2/KWMEAateCCixNv7qghqcWeWIpVSEyh7tYISb3QM
	 E93eZVYy3ni72oR+1tnwjWauUr9XQWcnwxycSpRyju44jlLN0NyBSzaHO9S2E01qHyjxw
	 jhLf0kOi5eGS8rG7F1nbdsjscApb+B+pX2lzDJE413WKdObqocGSiq1OiBuz3QFDC7PUP
	 KpIlgvXrFeQ58jWO9rh3g8r5a8ksHBqz/4I/NTbVkcSZ4qgIkq8GHF60XvdeMPzDAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToVt3CKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACC7606A33A;
	Wed,  9 Dec 2026 22:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToVt3CKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18D6B1F00A12;
	Wed,  9 Dec 2026 22:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854782;
	bh=C50oGmoZAKPZhUxZusX8y+/1JXGgPiBL/4Gnktf+qVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ToVt3CKo0n+69vHidvdKYkCHvjDQl0mEAp1ooUghMb/E9xuoW6CLn/+oLV9hXUpvI
	 WknWR5QnGdfjXJuLyZwI88bzF0ajfUUw2AYIP0q12X2mZ8ZygRB3ZVQB4c9iZSclQy
	 vVLofVXcLSvJRtVJsShr0v506MoYClf+kkib4QaRICUTr7DaW7IGkgJjTv+hFabZZ2
	 GqxQOyZ2BHB8jBOen4EpuX6wcUvk2vJcAfeqaGxaKN79JQaSJqhnPtG2AlkDx+3c8H
	 6SQfgeiOLJWpmaxUITqedEdvr5pt1RhEJudH0H3Gobnplv1Vvw+/yS871qa+R+flIM
	 wf1oFRp+biMhg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 2/2] cgroup: Move tasks only to new css_sets
Date: Wed,  9 Dec 2026 12:19:39 -1000
Message-ID: <20261209221939.1602535-3-tj@kernel.org>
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

A walk of tasks goes through css_sets in list order: the css_sets of a
cgroup, of a css, or of a thread root, each followed by its threaded
css_sets. It relies on a migrated task moving to a css_set further down the
list. That holds for a new css_set, which is added at the tail of every list
it is on. It breaks when a migration finds an existing css_set, which can be
anywhere on the list:

  1. A write to the parent's cgroup.subtree_control moves the cgroup's tasks
     from css_set A to a new css_set B. A task which is exiting is skipped
     and keeps A alive in front of B.
  2. A walk finishes A and moves on to B.
  3. Another write changes the csses back. The lookup finds A, and the tasks
     move from B to A.
  4. The walk finishes B and ends without visiting them.

A task which was there for the whole walk is missed. A read of cgroup.procs
or cgroup.threads lacks it, and the BPF task iterator and controller walks
such as cpuset's skip it. The same happens in other ways:

- A thread root's cgroup.procs covers its threaded cgroups too. A leader
  which cgroup.threads moves back to the root, or between two of the
  threaded cgroups, can land on a css_set the walk has passed.

- A controller's walk covers all the cgroups which share a css. A task which
  moves between two of them can land on a css_set the walk has passed.

- With cgroup1 hierarchies in use, a cgroup has a css_set for each
  combination of cgroups its tasks are in on the other hierarchies. A
  migration in one of those moves a task between them in either direction.

Make every migration move tasks only to css_sets created for it. A lookup
for a migration returns the source itself when nothing changes for it, or a
css_set which the same migration created.

A fork into a cgroup and the domain lookup for a new threaded css_set keep
using existing css_sets. With cgroup1 hierarchies in use, the latter leaves
a hole: a walk of a thread root can still miss a task which is moved on a
cgroup1 hierarchy.

A cgroup now has a css_set for each migration into it until its csses change
the next time, which is at most one per task. Tasks forked into a cgroup
with CLONE_INTO_CGROUP keep sharing one. See find_existing_css_set() for the
details.

Fixes: ed27b9f7a17d ("cgroup: don't hold css_set_rwsem across css task iteration")
Signed-off-by: Tejun Heo <tj@kernel.org>
---
 kernel/cgroup/cgroup.c | 70 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 64 insertions(+), 6 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index bc0e077d4539..a08080927d7a 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1199,10 +1199,50 @@ static bool compare_css_sets(struct css_set *cset,
  * @old_cset: the css_set that we're using before the cgroup transition
  * @cgrp: the cgroup that we're moving into
  * @template: out param for the new set of csses, should be clear on entry
+ * @fresh: return only @old_cset or a css_set created by the current migration
+ *
+ * A migration moves tasks only to css_sets created for it, which is what @fresh
+ * asks for.
+ *
+ * A walk visits css_sets in list order. It can go through the css_sets of a
+ * cgroup, of a css, or of a thread root with its threaded css_sets. A new
+ * css_set is added at the tail of every list it is on, so a walk can't miss a
+ * task which only moves to new css_sets. If a migration used an existing
+ * css_set, the task could move to one which a walk has already passed.
+ *
+ * Two lookups run without @fresh and use an existing css_set.
+ *
+ * - A fork into a cgroup. The child is a new task and can't go back in a walk.
+ *
+ * - The domain css_set for a new threaded css_set. A walk of a thread root
+ *   visits each of the root's css_sets and, after each one, the threaded
+ *   css_sets linked to it through ->dom_cset. The lookup returns the newest of
+ *   the root's css_sets with the current csses. Only css_sets from before a
+ *   csses change can come after it on the root's list, and tasks don't move to
+ *   those. The new threaded css_set is added at the tail of its threaded
+ *   css_sets, which makes it the last stop in the walk that a task can be at.
+ *   This depends on the lookup seeing the newest css_set first.
+ *
+ *   This doesn't hold with cgroup1 hierarchies in use. The lookup then returns
+ *   the newest of the root's css_sets with the same cgroups on those
+ *   hierarchies, which may not be the last one. A walk of a thread root can
+ *   miss a task which is moved on a cgroup1 hierarchy.
+ *
+ * The cost is in the number of css_sets.
+ *
+ * - Tasks forked into a cgroup with CLONE_INTO_CGROUP share its css_set.
+ *
+ * - Each migration into a cgroup adds a css_set. That is one per process with
+ *   cgroup.procs and one per thread with cgroup.threads or a cgroup1 tasks
+ *   file.
+ *
+ * - There is at most one css_set per task, and the css_sets of a cgroup are
+ *   merged the next time its csses change.
  */
 static struct css_set *find_existing_css_set(struct css_set *old_cset,
 					struct cgroup *cgrp,
-					struct cgroup_subsys_state **template)
+					struct cgroup_subsys_state **template,
+					bool fresh)
 {
 	struct cgroup_root *root = cgrp->root;
 	struct css_set_key key = { .subsys = template };
@@ -1239,10 +1279,26 @@ static struct css_set *find_existing_css_set(struct css_set *old_cset,
 		}
 	}
 
+	/*
+	 * Nothing changes for @old_cset. With @fresh, the loop below skips
+	 * @old_cset and a task would be migrated for nothing. Without it, the
+	 * loop may return another css_set which looks the same.
+	 */
+	if (compare_css_sets(old_cset, old_cset, cgrp, template))
+		return old_cset;
+
 	key.dfl_cgrp = cgroup_on_dfl(cgrp) ? cgrp : old_cset->dfl_cgrp;
 
 	first = css_set_table_first(&key);
 	for (cset = first; cset; cset = css_set_table_next(cset, first)) {
+		/*
+		 * The destinations which the current migration created are on
+		 * its preload list and are the newest, so stop at the first
+		 * css_set which isn't one. A domain css_set created meanwhile
+		 * can end this early, which only costs a css_set.
+		 */
+		if (fresh && list_empty(&cset->mg_dst_preload_node))
+			break;
 		if (!compare_css_sets(cset, old_cset, cgrp, template))
 			continue;
 
@@ -1322,12 +1378,13 @@ static void link_css_set(struct list_head *tmp_links, struct css_set *cset,
  * find_css_set - return a new css_set with one cgroup updated
  * @old_cset: the baseline css_set
  * @cgrp: the cgroup to be updated
+ * @fresh: see find_existing_css_set()
  *
  * Return a new css_set that's equivalent to @old_cset, but with @cgrp
  * substituted into the appropriate hierarchy.
  */
 static struct css_set *find_css_set(struct css_set *old_cset,
-				    struct cgroup *cgrp)
+				    struct cgroup *cgrp, bool fresh)
 {
 	struct cgroup_subsys_state *template[CGROUP_SUBSYS_COUNT] = { };
 	struct css_set *cset;
@@ -1341,7 +1398,7 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	/* First see if we already have a cgroup group that matches
 	 * the desired set */
 	spin_lock_irq(&css_set_lock);
-	cset = find_existing_css_set(old_cset, cgrp, template);
+	cset = find_existing_css_set(old_cset, cgrp, template, fresh);
 	if (cset)
 		get_css_set(cset);
 	spin_unlock_irq(&css_set_lock);
@@ -1421,7 +1478,7 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	if (cgroup_is_threaded(cset->dfl_cgrp)) {
 		struct css_set *dcset;
 
-		dcset = find_css_set(cset, cset->dfl_cgrp->dom_cgrp);
+		dcset = find_css_set(cset, cset->dfl_cgrp->dom_cgrp, false);
 		if (!dcset) {
 			put_css_set(cset);
 			return NULL;
@@ -3155,7 +3212,8 @@ int cgroup_migrate_prepare_dst(struct cgroup_mgctx *mgctx)
 		struct cgroup_subsys *ss;
 		int ssid;
 
-		dst_cset = find_css_set(src_cset, src_cset->mg_dst_cgrp);
+		/* only to new css_sets, see find_existing_css_set() */
+		dst_cset = find_css_set(src_cset, src_cset->mg_dst_cgrp, true);
 		if (!dst_cset)
 			return -ENOMEM;
 
@@ -7137,7 +7195,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 	if (ret)
 		goto err;
 
-	kargs->cset = find_css_set(cset, dst_cgrp);
+	kargs->cset = find_css_set(cset, dst_cgrp, false);
 	if (!kargs->cset) {
 		ret = -ENOMEM;
 		goto err;
-- 
2.56.1

