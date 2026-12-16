Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434158;
	b=m1IRLqfrXkZr0iM83hsLJF2hlSdYmv7psRI2MEC5zDbhg0ofjH2pxL2QAF+6CCwmHPvw
	 T2SIZzbAkP4RXbEXB3Nfs8tiPUb+2H0F5fvr8QbJdPjAj//PzWmPFI2Dzpy8HEXLwTUCr
	 0zmTesfMaTJ5eLpt7ZpwC2glN7HSX8LB46VBDFDUMsq5OzjllN9wdtuq5Q3WV8zlI3lYn
	 64/K7Bi9p7yxJPQIBbjXouI4828tG9YkJqIO2k4+dvASTt2jXhK9RJk0TFU3vJBiHmzZS
	 hfW4YI+6l7NYaS8z2N4zw8vuXVQ7nfnb9f3AdOTf9JtJkDHnPMbmOXs+V0zEuYQROMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434158;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:Content-Type:From:In-Reply-To:
	 Content-Transfer-Encoding:Subject:Message-Id:Mime-Version:References:
	 X-Original-From:To:Cc:Date:X-Lms-Return-Path;
	bh=O8AUlw/5iFS0WJUd2RNg3YTu5KPFTFPwG4n+On5zXwo=;
	b=WBo7UghYBBeLJGH3t81ctoRFTLtk0MJlpP4SkCyMPjelyiTS0JJ1KFWBAq5unxN+1Ec9
	 /L2KToxRgJ/kT4R+T/o5fMjXfF/ivPyH6XHF1bZldDk39tm0beNNKFMhwggRdJXfFG4Vi
	 92hUm2BVIhflL0XkDd5NHvFH+snrTtoNBLF61n7O9OSydhLnaM9cqUo3/auHBxeFXCu4x
	 3GOoEiX423ZZCoIUv5jRKRGwtUoyAxS/Uy1RpbgkDsF8/zZ5PdyibjwLuq/S0aRH5Y3ub
	 zw/2lmMJ/RH8rsPwgxj1G83OnFydfP7u6QX/T+KEDrqnMzQ5mMf3d2M9tszQiiH3A7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XcPx8djy;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B707606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B707606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XcPx8djy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434153; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=O8AUlw/5iFS0WJUd2RNg3YTu5KPFTFPwG4n+On5zXwo=;
 b=XcPx8djywqzonOdfbS9n4dvE9ck+ddZyx2h26mi/7QQGB8e8kKG+Ni0V2VNuu4Q+Jzw3Ma
 sB3I3r5dDHOFWJHuYqPPNMc8X15WwiLR95DJxsKGP0v37mIstKp8dhhEAzFdViEPYfTfQ1
 sC9G+i8PMqE26kxgDLEEDdUaQltnhtvSUGVSx2TEsVS/eZtPL1fPiMyOxi6uPgoF/WXlrs
 2dIMIai9DeTUy8g+7GmeTobdkvD3IzdC35IeasGHSEzrHx3UTM8URciS16HYp/apyL8TRu
 E+n17rjOrjM8UqObjcX8h5yyIWaXNYzcrsGRP6t+x6CY1zevwdqzyKb1sPMmTA==
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Subject: [RFC PATCH 1/6] cgroup/rstat: Store base flush list links per CPU
Message-Id: <a4341da04a8866147b1400bd7804df8ebccea51e.1797406441.git.zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Wed, 16 Dec 2026 23:15:10 +0800
X-Lms-Return-Path: <lba+26b22ab27+1d5abd+vger.kernel.org+zhouchuyi@bytedance.com>

Each CPU has its own tree of updated cgroups. For a given CPU,
css_rstat_updated_list() builds a temporary list from that tree so
that children are flushed before their parents.

The same cgroup can have pending updates on several CPUs. Its css has
only one rstat_flush_next pointer. Building a list for one CPU could
overwrite a link in another CPU's list. The global rstat_base_lock
prevents this by serializing both construction and traversal.

Store the link for base statistics in struct cgroup_rstat_base_cpu.
This gives each CPU an independent list at the cost of one pointer
per possible CPU per cgroup.

Keep the link in the css for controllers. Their subsystem locks
already serialize list construction and traversal.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h | 11 ++++++++---
 kernel/cgroup/rstat.c       | 39 ++++++++++++++++++++++++-------------
 2 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..2f97f1d4662d 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -268,10 +268,9 @@ struct cgroup_subsys_state {
 	/*
 	 * A singly-linked list of css structures to be rstat flushed.
 	 * This is a scratch field to be used exclusively by
-	 * css_rstat_flush().
+	 * css_rstat_flush() when css is not cgroup::self.
 	 *
-	 * Protected by rstat_base_lock when css is cgroup::self.
-	 * Protected by css->ss->rstat_ss_lock otherwise.
+	 * Protected by css->ss->rstat_ss_lock.
 	 */
 	struct cgroup_subsys_state *rstat_flush_next;
 };
@@ -445,6 +444,12 @@ struct cgroup_rstat_base_cpu {
 	 * deltas to propagate to the per-cpu subtree_bstat.
 	 */
 	struct cgroup_base_stat last_subtree_bstat;
+
+	/*
+	 * Per-cpu counterpart of rstat_flush_next for cgroup::self.
+	 * Protected by rstat_base_lock.
+	 */
+	struct cgroup_subsys_state *flush_next;
 };
 
 struct cgroup_freezer_state {
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index d72fe721cea0..3ebb5e69a1a6 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -38,6 +38,20 @@ static struct cgroup_rstat_base_cpu *cgroup_rstat_base_cpu(
 	return per_cpu_ptr(cgrp->rstat_base_cpu, cpu);
 }
 
+/*
+ * Controllers can reuse one link per css because the subsystem lock
+ * serializes their flushes across CPUs. Base flushes use the link for
+ * the CPU whose update tree is being drained.
+ */
+static struct cgroup_subsys_state **
+css_rstat_flush_link(struct cgroup_subsys_state *css, int cpu)
+{
+	if (css->ss)
+		return &css->rstat_flush_next;
+
+	return &cgroup_rstat_base_cpu(css->cgroup, cpu)->flush_next;
+}
+
 static spinlock_t *ss_rstat_lock(struct cgroup_subsys *ss)
 {
 	if (ss)
@@ -201,7 +215,7 @@ static void css_process_update_tree(struct cgroup_subsys *ss, int cpu)
  *
  * Iteratively traverse down the css_rstat_cpu updated tree level by
  * level and push all the parents first before their next level children
- * into a singly linked list via the rstat_flush_next pointer built from the
+ * into a singly linked list via the flush list pointer built from the
  * tail backward like "pushing" css's into a stack. The root is pushed by
  * the caller.
  */
@@ -214,18 +228,17 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	struct cgroup_subsys_state *parent, *grandchild;
 	struct css_rstat_cpu *crstatc;
 
-	child->rstat_flush_next = NULL;
-
 	/*
-	 * The subsystem rstat lock must be held for the whole duration from
-	 * here as the rstat_flush_next list is being constructed to when
+	 * The rstat lock must be held for the whole duration from
+	 * here as the flush list is being constructed to when
 	 * it is consumed later in css_rstat_flush().
 	 */
 	lockdep_assert_held(ss_rstat_lock(head->ss));
+	*css_rstat_flush_link(child, cpu) = NULL;
 
 	/*
 	 * Notation: -> updated_next pointer
-	 *	     => rstat_flush_next pointer
+	 *	     => rstat_flush_next or flush_next pointer
 	 *
 	 * Assuming the following sample updated_children lists:
 	 *  P: C1 -> C2 -> P
@@ -233,28 +246,28 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	 *  C2: G21 -> G22 -> C2
 	 *
 	 * After 1st iteration:
-	 *  head => C2 => C1 => NULL
+	 *  head => C2 => C1 => P => NULL
 	 *  ghead => G21 => G11 => NULL
 	 *
 	 * After 2nd iteration:
-	 *  head => G12 => G11 => G22 => G21 => C2 => C1 => NULL
+	 *  head => G12 => G11 => G22 => G21 => C2 => C1 => P => NULL
 	 */
 next_level:
 	while (cnext) {
 		child = cnext;
-		cnext = child->rstat_flush_next;
+		cnext = *css_rstat_flush_link(child, cpu);
 		parent = child->parent;
 
 		/* updated_next is parent cgroup terminated if !NULL */
 		while (child != parent) {
-			child->rstat_flush_next = head;
+			*css_rstat_flush_link(child, cpu) = head;
 			head = child;
 			crstatc = css_rstat_cpu(child, cpu);
 			grandchild = crstatc->updated_children;
 			if (grandchild != child) {
 				/* Push the grand child to the next level */
 				crstatc->updated_children = child;
-				grandchild->rstat_flush_next = ghead;
+				*css_rstat_flush_link(grandchild, cpu) = ghead;
 				ghead = grandchild;
 			}
 			child = crstatc->updated_next;
@@ -325,7 +338,7 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 
 	/* Push @root to the list first before pushing the children */
 	head = root;
-	root->rstat_flush_next = NULL;
+	*css_rstat_flush_link(root, cpu) = NULL;
 	child = rstatc->updated_children;
 	rstatc->updated_children = root;
 	if (child != root)
@@ -426,7 +439,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 		/* Reacquire for each CPU to avoid disabling IRQs too long */
 		__css_rstat_lock(css, cpu);
 		pos = css_rstat_updated_list(css, cpu);
-		for (; pos; pos = pos->rstat_flush_next) {
+		for (; pos; pos = *css_rstat_flush_link(pos, cpu)) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
 				bpf_rstat_flush(pos->cgroup,
-- 
2.20.1
