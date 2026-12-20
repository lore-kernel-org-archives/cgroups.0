Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732187;
	b=FH18/jymWbQzbuYi+tlu+7ucUk0sXdtya8H0EU3MV1arcHFyr/MBn+jyh4vSC5iavolo
	 FDVo/V9xiC0vwEuKSfiWllnsglnpygqRqQzzG9mxCwlQ6r4WjDiqw+qVxbEQApT/TnnG8
	 tu6ZhbavITOjEpuMs5UYagBwPFQvuVCA+OfuqGVj/f7mgnhwccTsE+3Dab6jaXM6JyWI4
	 PDO9QLZCTYWfRAu3br/kBSohiD1YYrEfmCSNRg5cFxG390MofXkNFsPxGInv3CTCxtpYF
	 NmiTtTahrJfRyqEv0Q58JAL6rn6HPcETSUPI+WEDVshvQB0Uy44MDt23kZ9ZNFdHRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732187;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hHHSr6l3ErlxazuL/kS+VlNarpe+ACyH6Ay1M4J59qY=;
	b=ayD4Pg7BP244zspv0WHXFcgNXJLcuFXuzQs244KGpFzJKQ3yznxev4yrD94kYuAguh8F
	 Lu2TMaECDPypsD+SXbnCosof3jz3yljfztNyMaAb1kmEsvQpwxBCGhLcflaZV+kR8YdW2
	 SqOKvjRMlq60u4EAWtWXDMq8lzw1j/JlCseoybb8nKDVF9fizJWiUCTB0FyDf7iTjItmE
	 ZJDxlMd1k3YIfieE+dvfktScIl7Xou8MVDpSrCu6aGkffud6DmcnAoJRRiXhYzpcSq9/6
	 wUbqf4HSaznNNut2+JN+xq8rSw/zyGmDDi2vhNYoK7GZ8wAoYjnc3h2WKdujnu4I8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RXRfxKoi;
	arc=none smtp.remote-ip=95.215.58.196
Received: from mta1.migadu.com (out-196.mta1.migadu.com [95.215.58.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF37606A33C
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF37606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RXRfxKoi
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FvfwIN3e9vpcaeZkGuhYNL4lADI2Fvj/bTbmwoKpKuY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732184; v=1; x=1798336984;
 b=RXRfxKoiMkmhjpYIArZabd5XggH6IGDxsEzrL2RlwRQJdf6OOUfNQFvmLPbjXc+6oLT1+G+b
 DvWKnnosVDSsiFq+Wd8zcDDq+MfI8fho5H/VACr5yj/y8HgxHH688z2srSuAlJsAjSyJkZegAf4
 bp6xRaISSRXlZqtMmdHmdbD8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d6acd23275246c5;
	Sun, 20 Dec 2026 02:03:04 +0000
X-Mizu-Trace-ID: 6d6acd23275246c5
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
Subject: [PATCH v5 3/8] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Sat, 19 Dec 2026 18:02:35 -0800
Message-ID: <20261220020240.1706607-4-shakeel.butt@linux.dev>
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h    |  6 +++++-
 include/linux/cgroup.h         | 11 +++++++++-
 kernel/cgroup/cgroup.c         | 38 ++++++++++++++++++++--------------
 kernel/cgroup/freezer.c        |  8 +++++++
 kernel/cgroup/legacy_freezer.c | 22 +++++++++++++-------
 5 files changed, 61 insertions(+), 24 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index ae0ff2d7bd4b..ba4f34545974 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -51,7 +51,11 @@ enum cgroup_subsys_id {
 /* bits in struct cgroup_subsys_state flags field */
 enum {
 	CSS_NO_REF	= (1 << 0), /* no reference counting for this css */
-	CSS_ONLINE	= (1 << 1), /* between ->css_online() and ->css_offline() */
+	/*
+	 * Between ->css_online() and ->css_offline(). A cgroup's self css has
+	 * its own rule, see cgroup_is_dead().
+	 */
+	CSS_ONLINE	= (1 << 1),
 	CSS_RELEASED	= (1 << 2), /* refcnt reached zero, released */
 	CSS_VISIBLE	= (1 << 3), /* css is visible to userland */
 	CSS_DYING	= (1 << 4), /* css is dying */
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..31b0e8ec523f 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -460,9 +460,18 @@ static inline bool css_is_self(struct cgroup_subsys_state *css)
 	return false;
 }
 
+/*
+ * A cgroup's CSS_ONLINE is set before anyone can see the cgroup, and cleared in
+ * cgroup_destroy_locked() with both cgroup_mutex and css_set_lock held, so it is
+ * stable under either lock. The other bits of the flags word can change under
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
index 3a5a7b8c4631..7c473507576f 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2536,7 +2536,8 @@ static int cgroup_get_tree(struct fs_context *fc)
 	int ret;
 
 	WRITE_ONCE(cgrp_dfl_visible, true);
-	cgroup_get_live(&cgrp_dfl_root.cgrp);
+	/* the default root never dies, and cgroup_is_dead() needs a lock */
+	cgroup_get(&cgrp_dfl_root.cgrp);
 	ctx->root = &cgrp_dfl_root;
 
 	ret = cgroup_do_get_tree(fc);
@@ -6623,25 +6624,19 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 	 * further task migration and child creation by disabling
 	 * cgroup_kn_lock_live().  The latter makes the csets ignored by
 	 * the migration path.
+	 *
+	 * Exiting tasks can stay linked to @cgrp until cgroup_task_dead().
+	 * Take @cgrp out of its ancestors' descendant counts in the same
+	 * css_set_lock section, so that cgroup_update_frozen() for those
+	 * tasks sees @cgrp dead and leaves the counts alone. Clearing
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
@@ -6652,8 +6647,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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
index 5d6c47271497..47eda6c7f4f5 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -52,6 +52,14 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 
 	lockdep_assert_held(&css_set_lock);
 
+	/*
+	 * An exiting task can stay linked to a cgroup after rmdir.
+	 * cgroup_destroy_locked() took the cgroup out of its ancestors' counts
+	 * when it cleared CSS_ONLINE. Leave its state alone from then on.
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

