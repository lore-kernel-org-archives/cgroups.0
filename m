Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732178;
	b=uguJN6p4eBIe1uAB7M5tJK5Ld3y1sd+g0+mlqU0360jHeYiOl4Dd+Hw8gQt/MrVp4BTl
	 VtEc2YnmRMzZf8o4zhHzF4ChgzGNZWLQzHgqgoNLBAsci/814XXtBrDZ2eAG2lWntkC3Z
	 WVdeHevPmfnHMnWv+UCimXsXuwXcbnlfMbtYwnyG/VTuMXJYo+9znGEYwhRJTYYP4S1TM
	 XN9YPYABT5LtMUn2w/Gz5dR3o5eXVGRBZv0qS1XxfRIsErvlb+17Rs4UqCMenkCzdHjh+
	 WESOgfT6hA6eDkPzWZUliJD1MjHkTmOFoOFjDMT0Co1awxEI/MND9wn5hs8cf6ChVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732178;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pred/+rLGaiOobnapWI5wBtmeZlhAYY4MZLD5Hpve+0=;
	b=IRqlEuDerJXpmRcUx2cyVGZ/nD7Vko1c6bqV4LW/9bC6uRxbBBTE6N830LAobuaQhk5H
	 Vn6SS3kmapSUH4G66pw+i22yAO9sSTiszE66poF6A7pozr5BVP6Q7a8iAsRZvyQKOe3ui
	 mGK34c6b3Khu+xmyZzFNFyXxkw7u5G7/NOG1PPFs2rAP5mu9l1TTBHLeVPHmVMyS7HKxJ
	 +UqtnjRR9nhnbXpqJUokL8CWpyTp9aAomhoiCrQjaSkOgqHZ9xfHTe5I4Sg4Fs2AX2x5G
	 dmms+hYcxmZIOY0QLcUngtwkxxJdbl3+VcKBqUfwOy/CwoszfxX/BWv+D8jth3L0o3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HOkORSMt;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED7606A336
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56ED7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HOkORSMt
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PxHgR2CfjppcXXexdagaofV3pJYIzIzYyYlWDfFgTvM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732175; v=1; x=1798336975;
 b=HOkORSMtjk4vqUjzh5ik9DkXn+o6UTnb5Hjw0R71jkY83tCHzB+hrfmIsDVsb7EJojlssHV/
 A6I7+SXue2K35c1UiRJ4NF0myW7sabq4EQ4IbCYCbtJKfxqSIqxuNAHJ3CZBhnRIKIuFjXeZ5sX
 nwttongkNaD/STyWj/dlMOTQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 047f3e3441a4c836;
	Sun, 20 Dec 2026 02:02:55 +0000
X-Mizu-Trace-ID: 047f3e3441a4c836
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
	stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 1/8] cgroup: kill a child forked while cgroup.kill runs
Date: Sat, 19 Dec 2026 18:02:33 -0800
Message-ID: <20261220020240.1706607-2-shakeel.butt@linux.dev>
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

A process forked while cgroup.kill is walking its parent's cgroup can
survive the kill:

  kill                               fork
  ----                               ----
  kill_seq++
                                     cgroup_can_fork() reads kill_seq
  iterator returns the parent
  and moves on
                                     copy_process() sees no SIGKILL yet
                                     and commits to the fork
  send SIGKILL to the parent
                                     cgroup_post_fork() links the child
                                     behind the iterator; kill_seq is
                                     unchanged, so the child lives

The fork read kill_seq after the kill started, so the check from commit
b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill") misses it.
The window is the gap between the iterator step and send_sig(), and
preemption can stretch it.

Make kill_seq a seqcount and hold it for writing while __cgroup_kill()
walks the tasks. cgroup_post_fork() kills the child if
read_seqcount_retry() fails, that is, if a walk was running when the fork
sampled kill_seq or one started since. A walk that ended before the
sample has already sent SIGKILL to the parent, so the fork fails. A walk
that starts after the child is linked finds the child. CLONE_INTO_CGROUP
forks hold cgroup_mutex across both reads, so the check never fires for
them.

The walk is preemptible and the readers never wait for the count to
become even, so use the raw write helpers.

Reproduced in a VM with a sleep between the iterator and send_sig(): the
child survived in 5 of 5 runs, and in 0 of 5 with this patch.

Fixes: b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill")
Cc: stable@vger.kernel.org # v5.14+
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  6 +++---
 kernel/cgroup/cgroup.c      | 37 +++++++++++++++++++++++--------------
 2 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..ae0ff2d7bd4b 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -543,10 +543,10 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill. Incremented with both cgroup_mutex
-	 * and css_set_lock held. Readers hold either one.
+	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
+	 * __cgroup_kill(). Writers hold cgroup_mutex.
 	 */
-	unsigned int kill_seq;
+	seqcount_t kill_seq;
 
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index aa745ca1853d..a5b2e418663b 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2314,6 +2314,7 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->cset_links);
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
+	seqcount_init(&cgrp->kill_seq);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -4511,9 +4512,16 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	lockdep_assert_held(&cgroup_mutex);
 
-	spin_lock_irq(&css_set_lock);
-	cgrp->kill_seq++;
-	spin_unlock_irq(&css_set_lock);
+	/*
+	 * The walk can signal a forking parent after copy_process() passed its
+	 * fatal_signal_pending() check, and can pass the parent before the
+	 * child is linked. So hold kill_seq for writing during the walk:
+	 * cgroup_post_fork() kills the child if a walk was running when
+	 * cgroup_css_set_fork() sampled kill_seq, or if one started since. The
+	 * raw helpers don't require preemption to be off, which this walk
+	 * needs, and the readers never wait for the count to become even.
+	 */
+	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
 	while ((task = css_task_iter_next(&it))) {
@@ -4528,6 +4536,8 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	raw_write_seqcount_end(&cgrp->kill_seq);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -7163,7 +7173,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 	spin_lock_irq(&css_set_lock);
 	cset = task_css_set(current);
 	get_css_set(cset);
-	kargs->kill_seq = cset->dfl_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&cset->dfl_cgrp->kill_seq);
 	spin_unlock_irq(&css_set_lock);
 
 	if (!(kargs->flags & CLONE_INTO_CGROUP)) {
@@ -7227,7 +7237,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = dst_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7347,7 +7357,7 @@ void cgroup_post_fork(struct task_struct *child,
 		      struct kernel_clone_args *kargs)
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
-	unsigned int cgrp_kill_seq = 0;
+	bool kill_raced = false;
 	unsigned long cgrp_flags = 0;
 	bool kill = false;
 	struct cgroup_subsys *ss;
@@ -7361,13 +7371,12 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* init tasks are special, only link regular threads */
 	if (likely(child->pid)) {
-		if (kargs->cgrp) {
-			cgrp_flags = kargs->cgrp->flags;
-			cgrp_kill_seq = kargs->cgrp->kill_seq;
-		} else {
-			cgrp_flags = cset->dfl_cgrp->flags;
-			cgrp_kill_seq = cset->dfl_cgrp->kill_seq;
-		}
+		struct cgroup *cgrp = kargs->cgrp ?: cset->dfl_cgrp;
+
+		cgrp_flags = cgrp->flags;
+		/* see __cgroup_kill() */
+		kill_raced = read_seqcount_retry(&cgrp->kill_seq,
+						 kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		css_set_add_nr_tasks(cset, 1);
@@ -7402,7 +7411,7 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq;
+		kill = kill_raced;
 	}
 
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta

