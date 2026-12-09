Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854781;
	b=TZ8z3u0GPG7bvzpblezlINp7K73Q9yLDQbvXQ+EobXj6ax/FKIxd/mtKaJKJh6T0IVrS
	 1JFyVFTXwbxZnFHACxql4/8nQwsyLZTgxMLi4vJR3ENbHwnubbdbwhCuzKn8eqC1i3oQE
	 rn7Wzk9QW8WbOLzKAMQDCoFLatzExLK17gMAwsiaSg+gJ0B8PQCAeiYAkrI6YY+EEeL9x
	 bC+3N/lk3b+zhZSflwDdW+IfDEc5RUVulz6CczTXUUjVusl0TTJlNwcNQ9bowQhjVoJwL
	 z/kEVsxHGS6I+QFW2cyukZ/Pb80w5ZhZiqhT64KzfuIMR15DkZGTgxwQ4sgiBJTLhgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WD2edZIBkcNMdzDTttKTzGTzHwcOzTbEyuVqFAOHuZw=;
	b=CWlnDy5b1meDYPGo80LhBvOpddtxHQDK5vuxd//O1lDxX0FDPBw3vc9iI547iYnsvuUD
	 GIFCWrJstz/CA8BbNbVRytfo4V3+N6fCWdWAt+cB3ZKNT/aJ8oyzGquTbs/cqWh713Zi5
	 9nL9DVxESOzHd1XAovZ8Azixbfs07cGP0gBbaDJSSS6Yj+gJU8eQloruCT0BNRZ/KbAug
	 u46xT9wXXPgbhTNFnrJn0oLHCI0Uis6GBbqd96A6kLSQtlugyjS2tKr3z4FUv2Y0BRjB7
	 lKzqnaBk1T5d4GJHDWIkKf16AlO+RAkze16Rtq5wowMTdrcz6O6VY+1NtJkfXgvS7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmlYdOIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83486606A31D;
	Wed,  9 Dec 2026 22:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmlYdOIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E02D1F00A06;
	Wed,  9 Dec 2026 22:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854781;
	bh=WD2edZIBkcNMdzDTttKTzGTzHwcOzTbEyuVqFAOHuZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DmlYdOIrogedsmt59FSm2Q524BUC6B6d2R0cjzB3D+4e3IU+gRg6cwhXw9aio2gvH
	 YhzGQxcp8V2il25n+pZVc2SAMTxofoi8JOxZR642xny2euVKuYDHrS5jwE7jmJlRUC
	 bqOsveNCFIIhVL99O2TsOHmCtNQy2sbLr30eUlX4PyIIwWT8QRy1fhTCNxaCBgf68K
	 ueUanSCZSyloeOAATtp0LzbS5WjhJXpM/XGLeExSxkhC5HnoIy43e320wSw2fGYE85
	 q9MSb6x8sx9DqSfK8yDrLr/aXTjyymKPN31waBV2fiSzMvp8OonRG58aF53O7tWl6n
	 LnVnYm66OgBSg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 1/2] cgroup: Convert css_set_table to rhashtable
Date: Wed,  9 Dec 2026 12:19:38 -1000
Message-ID: <20261209221939.1602535-2-tj@kernel.org>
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

css_set_table is a fixed hash table with 128 buckets, keyed by the sum of
the css pointers. All css_sets which have the same csses share a bucket
whatever cgroups they belong to, and a lookup walks them one by one. Cgroups
without csses of their own share their parent's, which makes such chains
long.

Convert it to an rhashtable keyed by the csses and the cgroup on the default
hierarchy. The table grows with the number of css_sets, and a lookup only
sees the css_sets of the cgroup it's looking for. There can still be several
when cgroup1 hierarchies are in use, as css_sets which only differ in their
cgroups on other hierarchies share a key. Those are linked through
->key_node and only the newest is on the table, so that taking one off stays
constant time however many share its key. They are kept newest first, which
a later patch relies on. compare_css_sets() tells them apart as before.

Things which change with it:

- Insertion can fail. A new css_set is inserted before it's linked to its
  cgroups, so that there's nothing to undo when it does. The table normally
  grows from a work item. If css_sets are added faster than that, the
  insertion grows it with an atomic allocation, and find_css_set() fails if
  that fails. It could retry after the work item has run. That's left for
  later.

- The key has to be final before a css_set is inserted, because a table
  resize hashes it without css_set_lock. ->dfl_cgrp is set before the
  insertion and no longer in link_css_set(), and init_css_set is inserted
  once its csses are in place, instead of being inserted early and re-
  hashed.

- cgroup_setup_root() walked the table to link all css_sets to a new root.
  The table no longer has all of them, so add css_set_list which has all
  css_sets in the order they were created and walk that.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 include/linux/cgroup-defs.h |  15 ++-
 kernel/cgroup/cgroup.c      | 199 ++++++++++++++++++++++++++++--------
 2 files changed, 167 insertions(+), 47 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..2fa9360d5d01 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -15,6 +15,7 @@
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
 #include <linux/refcount.h>
+#include <linux/rhashtable-types.h>
 #include <linux/percpu-refcount.h>
 #include <linux/percpu-rwsem.h>
 #include <linux/sched.h>
@@ -336,10 +337,15 @@ struct css_set {
 	struct list_head threaded_csets_node;
 
 	/*
-	 * List running through all cgroup groups in the same hash
-	 * slot. Protected by css_set_lock
+	 * css_set_table is keyed by ->subsys[] and ->dfl_cgrp. The css_sets
+	 * which share a key are linked through ->key_node, newest first, and
+	 * only the newest is on the table. See css_set_table.
 	 */
-	struct hlist_node hlist;
+	struct rhash_head hash_node;
+	struct list_head key_node;
+
+	/* node on css_set_list, protected by css_set_lock */
+	struct list_head all_node;
 
 	/*
 	 * List of cgrp_cset_links pointing at cgroups referenced from this
@@ -369,6 +375,9 @@ struct css_set {
 	/* dead and being drained, ignore for migration */
 	bool dead;
 
+	/* on css_set_table, the newest with its key */
+	bool hashed;
+
 	/* For RCU-protected deletion */
 	struct rcu_head rcu_head;
 };
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..bc0e077d4539 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -46,7 +46,8 @@
 #include <linux/spinlock.h>
 #include <linux/percpu-rwsem.h>
 #include <linux/string.h>
-#include <linux/hashtable.h>
+#include <linux/jhash.h>
+#include <linux/rhashtable.h>
 #include <linux/idr.h>
 #include <linux/kthread.h>
 #include <linux/atomic.h>
@@ -717,12 +718,12 @@ struct css_set init_css_set = {
 	.mg_src_preload_node	= LIST_HEAD_INIT(init_css_set.mg_src_preload_node),
 	.mg_dst_preload_node	= LIST_HEAD_INIT(init_css_set.mg_dst_preload_node),
 	.mg_node		= LIST_HEAD_INIT(init_css_set.mg_node),
+	.key_node		= LIST_HEAD_INIT(init_css_set.key_node),
 
 	/*
-	 * The following field is re-initialized when this cset gets linked
-	 * in cgroup_init().  However, let's initialize the field
-	 * statically too so that the default cgroup can be accessed safely
-	 * early during boot.
+	 * Set statically so that the default cgroup can be accessed safely
+	 * early during boot. It is also a part of the hash key and never
+	 * changes.
 	 */
 	.dfl_cgrp		= &cgrp_dfl_root.cgrp,
 };
@@ -946,26 +947,132 @@ static void css_set_move_task(struct task_struct *task,
 }
 
 /*
- * hash table for cgroup groups. This improves the performance to find
- * an existing css_set. This hash doesn't (currently) take into
- * account cgroups in empty hierarchies.
+ * Hash table of css_sets, for finding an existing one. The key is the csses and
+ * the cgroup on the default hierarchy. css_sets which only differ in their
+ * cgroups on other hierarchies share a key. They are linked through ->key_node
+ * with the newest first, and only the newest is on the table, so that a css_set
+ * can be taken off without walking the others.
  */
-#define CSS_SET_HASH_BITS	7
-static DEFINE_HASHTABLE(css_set_table, CSS_SET_HASH_BITS);
+struct css_set_key {
+	struct cgroup_subsys_state	**subsys;
+	struct cgroup			*dfl_cgrp;
+};
 
-static unsigned long css_set_hash(struct cgroup_subsys_state **css)
+static u32 css_set_hash(struct cgroup_subsys_state *const *subsys,
+			const struct cgroup *dfl_cgrp, u32 seed)
 {
-	unsigned long key = 0UL;
-	struct cgroup_subsys *ss;
-	int i;
+	seed = jhash(subsys, sizeof_field(struct css_set, subsys), seed);
+	return jhash(&dfl_cgrp, sizeof(dfl_cgrp), seed);
+}
 
-	for_each_subsys(ss, i)
-		key += (unsigned long)css[i];
-	key = (key >> 16) ^ key;
+static u32 css_set_key_hashfn(const void *data, u32 len, u32 seed)
+{
+	const struct css_set_key *key = data;
+
+	return css_set_hash(key->subsys, key->dfl_cgrp, seed);
+}
+
+static u32 css_set_obj_hashfn(const void *data, u32 len, u32 seed)
+{
+	const struct css_set *cset = data;
+
+	return css_set_hash(cset->subsys, cset->dfl_cgrp, seed);
+}
+
+static int css_set_obj_cmpfn(struct rhashtable_compare_arg *arg, const void *obj)
+{
+	const struct css_set_key *key = arg->key;
+	const struct css_set *cset = obj;
+
+	return key->dfl_cgrp != cset->dfl_cgrp ||
+		memcmp(key->subsys, cset->subsys, sizeof(cset->subsys));
+}
 
-	return key;
+static const struct rhashtable_params css_set_rht_params = {
+	.head_offset		= offsetof(struct css_set, hash_node),
+	.hashfn			= css_set_key_hashfn,
+	.obj_hashfn		= css_set_obj_hashfn,
+	.obj_cmpfn		= css_set_obj_cmpfn,
+	.automatic_shrinking	= true,
+};
+
+static struct rhashtable css_set_table;
+
+/* the newest css_set with @key */
+static struct css_set *css_set_table_first(const struct css_set_key *key)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	return rhashtable_lookup(&css_set_table, key, css_set_rht_params);
+}
+
+/* the next older css_set with the same key, @first is the newest */
+static struct css_set *css_set_table_next(struct css_set *cset, struct css_set *first)
+{
+	cset = list_next_entry(cset, key_node);
+	return cset != first ? cset : NULL;
 }
 
+/*
+ * Add @cset. Its key has to be final, because a table resize hashes it without
+ * css_set_lock.
+ *
+ * This can fail, which fails e.g. the first CLONE_INTO_CGROUP into a cgroup.
+ * The table usually grows from a work item. If css_sets are added faster than
+ * that, the insertion grows the table itself with an atomic allocation and
+ * fails if that does. Such a failure could be retried after waiting for the
+ * work item, which this doesn't do yet.
+ */
+static int css_set_table_add(struct css_set *cset)
+{
+	struct css_set_key key = { .subsys = cset->subsys, .dfl_cgrp = cset->dfl_cgrp };
+	struct css_set *first;
+
+	lockdep_assert_held(&css_set_lock);
+
+	first = rhashtable_lookup_get_insert_key(&css_set_table, &key, &cset->hash_node,
+						 css_set_rht_params);
+	if (IS_ERR(first))
+		return PTR_ERR(first);
+
+	if (first) {
+		/* @cset is the newest with its key and takes @first's place */
+		WARN_ON_ONCE(rhashtable_replace_fast(&css_set_table, &first->hash_node,
+						     &cset->hash_node, css_set_rht_params));
+		first->hashed = false;
+		list_add_tail(&cset->key_node, &first->key_node);
+	}
+	cset->hashed = true;
+	return 0;
+}
+
+static void css_set_table_del(struct css_set *cset)
+{
+	struct css_set *next = list_next_entry(cset, key_node);
+
+	lockdep_assert_held(&css_set_lock);
+
+	if (cset->hashed) {
+		int ret;
+
+		/* the next newest takes @cset's place if there is one */
+		if (next != cset) {
+			ret = rhashtable_replace_fast(&css_set_table, &cset->hash_node,
+						      &next->hash_node, css_set_rht_params);
+			next->hashed = true;
+		} else {
+			ret = rhashtable_remove_fast(&css_set_table, &cset->hash_node,
+						     css_set_rht_params);
+		}
+		WARN_ON_ONCE(ret);
+		cset->hashed = false;
+	}
+	list_del_init(&cset->key_node);
+}
+
+/* all css_sets in the order they were created, protected by css_set_lock */
+static LIST_HEAD(css_set_list);
+
 void put_css_set_locked(struct css_set *cset)
 {
 	struct cgrp_cset_link *link, *tmp_link;
@@ -984,7 +1091,8 @@ void put_css_set_locked(struct css_set *cset)
 		list_del(&cset->e_cset_node[ssid]);
 		css_put(cset->subsys[ssid]);
 	}
-	hash_del(&cset->hlist);
+	css_set_table_del(cset);
+	list_del(&cset->all_node);
 	css_set_count--;
 
 	list_for_each_entry_safe(link, tmp_link, &cset->cgrp_links, cgrp_link) {
@@ -1097,9 +1205,9 @@ static struct css_set *find_existing_css_set(struct css_set *old_cset,
 					struct cgroup_subsys_state **template)
 {
 	struct cgroup_root *root = cgrp->root;
+	struct css_set_key key = { .subsys = template };
+	struct css_set *first, *cset;
 	struct cgroup_subsys *ss;
-	struct css_set *cset;
-	unsigned long key;
 	int i;
 
 	/*
@@ -1131,8 +1239,10 @@ static struct css_set *find_existing_css_set(struct css_set *old_cset,
 		}
 	}
 
-	key = css_set_hash(template);
-	hash_for_each_possible(css_set_table, cset, hlist, key) {
+	key.dfl_cgrp = cgroup_on_dfl(cgrp) ? cgrp : old_cset->dfl_cgrp;
+
+	first = css_set_table_first(&key);
+	for (cset = first; cset; cset = css_set_table_next(cset, first)) {
 		if (!compare_css_sets(cset, old_cset, cgrp, template))
 			continue;
 
@@ -1193,9 +1303,6 @@ static void link_css_set(struct list_head *tmp_links, struct css_set *cset,
 
 	BUG_ON(list_empty(tmp_links));
 
-	if (cgroup_on_dfl(cgrp))
-		cset->dfl_cgrp = cgrp;
-
 	link = list_first_entry(tmp_links, struct cgrp_cset_link, cset_link);
 	link->cset = cset;
 	link->cgrp = cgrp;
@@ -1227,7 +1334,6 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	struct list_head tmp_links;
 	struct cgrp_cset_link *link;
 	struct cgroup_subsys *ss;
-	unsigned long key;
 	int ssid;
 
 	lockdep_assert_held(&cgroup_mutex);
@@ -1260,17 +1366,29 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	INIT_LIST_HEAD(&cset->dying_tasks);
 	INIT_LIST_HEAD(&cset->task_iters);
 	INIT_LIST_HEAD(&cset->threaded_csets);
-	INIT_HLIST_NODE(&cset->hlist);
 	INIT_LIST_HEAD(&cset->cgrp_links);
 	INIT_LIST_HEAD(&cset->mg_src_preload_node);
 	INIT_LIST_HEAD(&cset->mg_dst_preload_node);
 	INIT_LIST_HEAD(&cset->mg_node);
+	INIT_LIST_HEAD(&cset->key_node);
 
 	/* Copy the set of subsystem state objects generated in
 	 * find_existing_css_set() */
 	memcpy(cset->subsys, template, sizeof(cset->subsys));
 
+	cset->dfl_cgrp = cgroup_on_dfl(cgrp) ? cgrp : old_cset->dfl_cgrp;
+
 	spin_lock_irq(&css_set_lock);
+
+	/* this can fail, so do it before anything which needs undoing */
+	if (css_set_table_add(cset)) {
+		spin_unlock_irq(&css_set_lock);
+		free_cgrp_cset_links(&tmp_links);
+		kfree(cset);
+		return NULL;
+	}
+	list_add_tail(&cset->all_node, &css_set_list);
+
 	/* Add reference counts and links from the new css_set. */
 	list_for_each_entry(link, &old_cset->cgrp_links, cgrp_link) {
 		struct cgroup *c = link->cgrp;
@@ -1284,10 +1402,6 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 
 	css_set_count++;
 
-	/* Add @cset to the hash table */
-	key = css_set_hash(cset->subsys);
-	hash_add(css_set_table, &cset->hlist, key);
-
 	for_each_subsys(ss, ssid) {
 		struct cgroup_subsys_state *css = cset->subsys[ssid];
 
@@ -2191,7 +2305,7 @@ int cgroup_setup_root(struct cgroup_root *root, u32 ss_mask)
 	struct cgroup *root_cgrp = &root->cgrp;
 	struct kernfs_syscall_ops *kf_sops;
 	struct css_set *cset;
-	int i, ret;
+	int ret;
 
 	lockdep_assert_held(&cgroup_mutex);
 
@@ -2263,7 +2377,7 @@ int cgroup_setup_root(struct cgroup_root *root, u32 ss_mask)
 	 * objects.
 	 */
 	spin_lock_irq(&css_set_lock);
-	hash_for_each(css_set_table, i, cset, hlist) {
+	list_for_each_entry(cset, &css_set_list, all_node) {
 		link_css_set(&tmp_links, cset, root_cgrp);
 		if (css_set_populated(cset))
 			css_update_populated(&root_cgrp->self, true);
@@ -6605,12 +6719,10 @@ int __init cgroup_init(void)
 
 	cgroup_lock();
 
-	/*
-	 * Add init_css_set to the hash table so that dfl_root can link to
-	 * it during init.
-	 */
-	hash_add(css_set_table, &init_css_set.hlist,
-		 css_set_hash(init_css_set.subsys));
+	BUG_ON(rhashtable_init(&css_set_table, &css_set_rht_params));
+
+	/* add init_css_set to the list so that dfl_root can link to it */
+	list_add_tail(&init_css_set.all_node, &css_set_list);
 
 	cgroup_bpf_lifetime_notifier_init();
 
@@ -6673,10 +6785,9 @@ int __init cgroup_init(void)
 		cgroup_unlock();
 	}
 
-	/* init_css_set.subsys[] has been updated, re-hash */
-	hash_del(&init_css_set.hlist);
-	hash_add(css_set_table, &init_css_set.hlist,
-		 css_set_hash(init_css_set.subsys));
+	/* init_css_set.subsys[] and ->dfl_cgrp are final now, hash it */
+	scoped_guard(spinlock_irq, &css_set_lock)
+		BUG_ON(css_set_table_add(&init_css_set));
 
 	WARN_ON(sysfs_create_mount_point(fs_kobj, "cgroup"));
 	WARN_ON(register_filesystem(&cgroup_fs_type));
-- 
2.56.1

