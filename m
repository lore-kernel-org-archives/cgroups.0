Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835351;
	b=Z+auHvyJwtGJ0RnC7cIvb1guei7Mh3sl2TPIowRqeHJcMEUBFZV5vwnj92NEZCCO9adr
	 4oGcnQPcEzNQ60xueyQygKXMQVVksxxpFwk/veUY453koLnyZs7CgzY6Pwo8w/Ci/PPez
	 K8Fp0RnySd+lIPwH25TY77SSPdyRdLBZhJ/26niY196ihocDkKdIwckBLwjyaGi8/j2wL
	 XNKBNVlO7FdYhC7M1VNQVUvEN8D/5Z/bJRSAzyCeX3I6n7X7kiafo+Yse3da9HgQEox4D
	 Sra+P8DbCLK7EaJJxW8ugcHJGFC8HR8R7igkNPR/A8kTXu0Fly4sY3SD0vWxohSak3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YY/RD3liFgDiFhtARvtUDlFtl8tpAzDwFfyweaupLKo=;
	b=YIpLqZ+d/6IQcg7j5MxW4xc+VqkwJeMPwsKSgWOahDdqleK6x5uN/4OIHupZkub9D2hA
	 GV97KwDVwDNXWi0sx6KfdM1idKrS0okVO6BYHs9Jh/S8OBDnXiKSMmMF9hId3Sca4fppr
	 6g8QFVJSA5BRL7FSyJoqM0ONobn83b1b8udDbv1h5n56PjdSsutxF8ieN8KB1F0vBlOOe
	 ILIbCHE1gKEBooaMKVYbN9ZYR7pOtf3cvx1FjMy3tmSeNnizqU+2nFiGZIc9ml0+XuvdK
	 5j7mizQ+veaWNKOpyojxWtF6PvMj/VKYYj7vmlHDqvznf9dvm7miaoZvRAiYYJ6p2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="C/Dv3afx";
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A9C606A684
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A9C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C/Dv3afx
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Gdi3wLcUYhx4yP4BkeYmd/2MHZrVZGj44jj1QDau/iA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835348; v=1; x=1797440148;
 b=C/Dv3afxN4RByA7gjVRw+wo9u4Hjm8KK0JvbctONe5b4X62BizFB6N249WhGfp2ELxMJGZA7
 wz6BAhsEqwyZWjhk7SNRzE5rP5ErLk14rX6KkGgdL/ZZdf835oQg5i8LwmNQaOPaBzP9ezUPduv
 BIgEhdDa/qHW8usTmlwjiaJY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7a0b175ecffe4680;
	Wed, 09 Dec 2026 16:55:48 +0000
X-Mizu-Trace-ID: 7a0b175ecffe4680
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
	stable@vger.kernel.org
Subject: [PATCH v4 3/8] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Wed,  9 Dec 2026 08:55:20 -0800
Message-ID: <20261209165525.3433580-4-shakeel.butt@linux.dev>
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

Since commit 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir
until cgroup is depopulated"), rmdir can remove a cgroup while an exiting
task is still linked to it. The task is unlinked later, in
cgroup_task_dead(). This breaks the freezer counts:

 - rmdir takes the cgroup out of the ancestors' nr_frozen_descendants only
   if it is frozen, and a cgroup with an exiting task is not. When the task
   is unlinked, cgroup_update_frozen() marks the dead cgroup frozen and
   counts it again in every ancestor. The count stays one too high, so a
   freezing ancestor reports frozen=1 too early or never.

 - If the removed cgroup was the parent's last unfrozen descendant, the
   parent is not checked again and stays at frozen=0.

Clear CSS_ONLINE, fix the ancestors' counts and check the parent again in
one css_set_lock section, and make cgroup_update_frozen() skip dead
cgroups.

cgroup_is_dead() now runs with only css_set_lock held. A cgroup's
CSS_ONLINE is cleared with both cgroup_mutex and css_set_lock held, so it
is stable under either, but the other bits of the flags word change under
cgroup_mutex alone. Assert that one of the two locks is held, and read
the word with data_race(). Two callers held neither:
freezer_change_state() now tests it under css_set_lock, and
cgroup_get_tree() takes its reference on the default root, which never
dies, with cgroup_get().

The parent's check needs the frozen state to cover descendants, so a
backport needs commit 4e381a1ef59e ("cgroup/freezer: check own tasks and
descendants for the frozen state") first. The check in
freezer_change_state() came with commit e1aed52b68a3 ("cgroup/freezer:
Fix exiting tasks left frozen forever after rmdir") in v7.1, so a v7.0
backport can drop that part.

Reproduced in a VM: freeze G/P, kill the only task in G/P/C while its exit
is held on an fsfreeze'd filesystem, remove G/P/C, and let the task finish.
G/P, empty and freezing, reports frozen=0, and a later freeze of G never
completes. This patch fixes both.

Fixes: 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir until cgroup is depopulated")
Cc: stable@vger.kernel.org # v7.0+: 4e381a1ef59e: cgroup/freezer: check own tasks and descendants for the frozen state
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h    |  6 +++++-
 include/linux/cgroup.h         | 11 +++++++++-
 kernel/cgroup/cgroup.c         | 38 ++++++++++++++++++++--------------
 kernel/cgroup/freezer.c        |  8 +++++++
 kernel/cgroup/legacy_freezer.c | 22 +++++++++++++-------
 5 files changed, 61 insertions(+), 24 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index a3e2b570f8cf..d4cc4600cc5a 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -50,7 +50,11 @@ enum cgroup_subsys_id {
 /* bits in struct cgroup_subsys_state flags field */
 enum {
 	CSS_NO_REF	= (1 << 0), /* no reference counting for this css */
-	CSS_ONLINE	= (1 << 1), /* between ->css_online() and ->css_offline() */
+	/*
+	 * Between ->css_online() and ->css_offline().  A cgroup's self css has
+	 * its own rule, see cgroup_is_dead().
+	 */
+	CSS_ONLINE	= (1 << 1),
 	CSS_RELEASED	= (1 << 2), /* refcnt reached zero, released */
 	CSS_VISIBLE	= (1 << 3), /* css is visible to userland */
 	CSS_DYING	= (1 << 4), /* css is dying */
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..c9ff0e093ce9 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -460,9 +460,18 @@ static inline bool css_is_self(struct cgroup_subsys_state *css)
 	return false;
 }
 
+/*
+ * A cgroup's CSS_ONLINE is set before anyone can see the cgroup, and cleared in
+ * cgroup_destroy_locked() with both cgroup_mutex and css_set_lock held, so it is
+ * stable under either lock.  The other bits of the flags word can change under
+ * cgroup_mutex alone, hence data_race().
+ */
 static inline bool cgroup_is_dead(const struct cgroup *cgrp)
 {
-	return !(cgrp->self.flags & CSS_ONLINE);
+	lockdep_assert(lockdep_is_held(&cgroup_mutex) ||
+		       lockdep_is_held(&css_set_lock));
+	/* only CSS_ONLINE is stable under the lock, see above */
+	return !(data_race(cgrp->self.flags) & CSS_ONLINE);
 }
 
 static inline void cgroup_get(struct cgroup *cgrp)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 7dc1a51fc45c..83a4f694ee7d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2356,7 +2356,8 @@ static int cgroup_get_tree(struct fs_context *fc)
 	int ret;
 
 	WRITE_ONCE(cgrp_dfl_visible, true);
-	cgroup_get_live(&cgrp_dfl_root.cgrp);
+	/* the default root never dies, and cgroup_is_dead() needs a lock */
+	cgroup_get(&cgrp_dfl_root.cgrp);
 	ctx->root = &cgrp_dfl_root;
 
 	ret = cgroup_do_get_tree(fc);
@@ -6427,25 +6428,19 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 	 * further task migration and child creation by disabling
 	 * cgroup_kn_lock_live().  The latter makes the csets ignored by
 	 * the migration path.
+	 *
+	 * Exiting tasks can stay linked to @cgrp until cgroup_task_dead().
+	 * Take @cgrp out of its ancestors' descendant counts in the same
+	 * css_set_lock section, so that cgroup_update_frozen() for those
+	 * tasks sees @cgrp dead and leaves the counts alone.  Clearing
+	 * CSS_ONLINE under css_set_lock too makes cgroup_is_dead() stable
+	 * under either lock.
 	 */
-	cgrp->self.flags &= ~CSS_ONLINE;
-
 	spin_lock_irq(&css_set_lock);
+	cgrp->self.flags &= ~CSS_ONLINE;
 	list_for_each_entry(link, &cgrp->cset_links, cset_link)
 		link->cset->dead = true;
-	spin_unlock_irq(&css_set_lock);
-
-	for_each_css(css, ssid, cgrp)
-		kill_css_sync(css);
 
-	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
-	css_clear_dir(&cgrp->self);
-	kernfs_remove(cgrp->kn);
-
-	if (cgroup_is_threaded(cgrp))
-		parent->nr_threaded_children--;
-
-	spin_lock_irq(&css_set_lock);
 	for (tcgrp = parent; tcgrp; tcgrp = cgroup_parent(tcgrp)) {
 		tcgrp->nr_descendants--;
 		tcgrp->nr_dying_descendants++;
@@ -6456,8 +6451,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 		if (test_bit(CGRP_FROZEN, &cgrp->flags))
 			tcgrp->freezer.nr_frozen_descendants--;
 	}
+
+	/* @cgrp may have been the last unfrozen descendant of a freezing parent */
+	cgroup_update_frozen(parent);
 	spin_unlock_irq(&css_set_lock);
 
+	for_each_css(css, ssid, cgrp)
+		kill_css_sync(css);
+
+	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
+	css_clear_dir(&cgrp->self);
+	kernfs_remove(cgrp->kn);
+
+	if (cgroup_is_threaded(cgrp))
+		parent->nr_threaded_children--;
+
 	cgroup1_check_for_release(parent);
 
 	ret = blocking_notifier_call_chain(&cgroup_lifetime_notifier,
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index e2bba2842475..b905df5e416b 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -53,6 +53,14 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 
 	lockdep_assert_held(&css_set_lock);
 
+	/*
+	 * An exiting task can stay linked to a cgroup after rmdir.
+	 * cgroup_destroy_locked() took the cgroup out of its ancestors' counts
+	 * when it cleared CSS_ONLINE.  Leave its state alone from then on.
+	 */
+	if (cgroup_is_dead(cgrp))
+		return;
+
 	do {
 		bool frozen;
 
diff --git a/kernel/cgroup/legacy_freezer.c b/kernel/cgroup/legacy_freezer.c
index 1792523d119a..b744dabe391f 100644
--- a/kernel/cgroup/legacy_freezer.c
+++ b/kernel/cgroup/legacy_freezer.c
@@ -391,14 +391,22 @@ static void freezer_change_state(struct freezer *freezer, bool freeze)
 	 * in that gap would freeze the cgroup again, and nothing could thaw it
 	 * after that.
 	 *
-	 * A freezer.state write doesn't take cgroup_mutex, but testing
-	 * cgroup_is_dead() without it is safe. rmdir marks the cgroup dead
-	 * before the thaw, so a write that takes freezer_mutex after the thaw
-	 * sees it dead. One that takes it before the thaw may still see the
-	 * cgroup alive, but the thaw then undoes its freeze.
+	 * A freezer.state write doesn't take cgroup_mutex, so test
+	 * cgroup_is_dead() under css_set_lock, which rmdir also holds when it
+	 * marks the cgroup dead. rmdir does that before the thaw, so a write
+	 * that takes freezer_mutex after the thaw sees it dead. One that takes
+	 * it before the thaw may still see the cgroup alive, but the thaw then
+	 * undoes its freeze.
 	 */
-	if (freeze && data_race(cgroup_is_dead(freezer->css.cgroup)))
-		goto out_unlock;
+	if (freeze) {
+		bool dead;
+
+		spin_lock_irq(&css_set_lock);
+		dead = cgroup_is_dead(freezer->css.cgroup);
+		spin_unlock_irq(&css_set_lock);
+		if (dead)
+			goto out_unlock;
+	}
 
 	rcu_read_lock();
 	css_for_each_descendant_pre(pos, &freezer->css) {
-- 
2.53.1-Meta

