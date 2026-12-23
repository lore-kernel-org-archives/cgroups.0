Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044707;
	b=GRBlhCx5KbpX0BYCCh9oJytxKx6mlfwx1SmTCpmiyQOt6OscOFpHPHLk0A1Y4/8ht4C8
	 LXGkei81nnmMODrvy1yuaIISa/d/4OOC63OJ9/ZImxsGEtMYpkKZ3MRSvP5ItrITx44p8
	 7cK+OgYACz6Pg+4WYdLxOPWu6bv9atmpXnOWyKXTn7+xop2vm3urWBIJrW5uyS9/WVsO7
	 U6IqRN1x1D6EqvKykYKoGoPMOAAWQqh+nyMKKh94Mzhe9ea/dpXgdemDNrk+vqzgqGo7/
	 JB5tY8eQXRHk02rD+yAv0zDus+bv73LY4vmL84zD5nLC1Ivbnxob+uNs7pfieJhH0Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044707;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Lms-Return-Path:To:Subject:
	 Date:Mime-Version:References:X-Mailer:Content-Type:Cc:From:
	 Content-Transfer-Encoding:X-Original-From:In-Reply-To;
	bh=ccTpmdwLixmJgOIZp2dO/zLk5IbF7txj3bs2eEQWMfI=;
	b=n8c0iK3CXNm3ynKaDUKFdGkW+sA2bO0Buu9JIhpNnLZtxrztGMDzJIc1+T+jYh7YZmxZ
	 vYk9Sl2tnrFIbMfnLtRV7eiQ+OLyP6B7O4ktYo0YzKYGEED1UcIDBx5k6SO8tRchssBKO
	 TGw38O/FO13Sp/woFrAt7JjLyOdaekoBqugja5U5imi8sBtX+zQ4nNBBzGSe5w0J9iMIz
	 NP7cWWMe3xe6sG1nXRFNGeKMvgd4FjWjeZ71QpxuHaA2mxGmpGShN2FGFcdFoeGbXMIQU
	 +w+f8I7c9TWJtRt2VLA7icjXMWY2hrpHT6yIbUnCYsRGMe1UB4L/sNQMOOsVPNnZpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=cgkFzFU3;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD3606A31A
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=cgkFzFU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044701; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ccTpmdwLixmJgOIZp2dO/zLk5IbF7txj3bs2eEQWMfI=;
 b=cgkFzFU3t8FV90g43a77Mcj5gMa/pmUZzM6zgT3RnI8DvfPTIg8yys3gIw6AEpFRglegbA
 wQWMA3Z7zdmFBQyupvqSzWEEEKoZiPr2+dOJRcJFNVX0+twkfXuVCaOdZ6mZsBu4zSd9+g
 OJbOUwzKgWUWYcB4SJDxqNAX2wah4YNTvZFBKLOXTPierUHwRoVxV84Uba4ILWbAeo8VFp
 dXol00QFwV9kVUGRY9Q7gegC63sNWfj+o9IXKugXKXY57FxC08LzQPR0OlU6HTjaWVmM5s
 vg0H/w96+duxEkKN6z1fHh5f/dJsFdQUH57eyQ3VunpwLTcAKH32buPD0+Ea4Q==
Message-Id: <20261223165031.435143-4-zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b2bfc1c+ed9173+vger.kernel.org+zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: [PATCH v3 3/5] cgroup/rstat: Make the flush list per-CPU
Date: Thu, 24 Dec 2026 00:50:29 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>

css_rstat_flush() builds a list from each CPU's update tree and
flushes children before their parents. The trees are per-CPU, but
each css has a single ->rstat_flush_next pointer shared by all CPUs.

The subsystem rstat lock protects that pointer until the entire list
has been consumed. Building lists for different CPUs in parallel
would allow one flusher to overwrite another's links.

Move the link to struct css_rstat_cpu. Use the CPU whose tree is
being flushed to select the link when building and walking the list.
The same css can then have a different successor on each CPU's list.

Only the forward tree links are needed to walk a detached subtree.
Put ->updated_pprev and ->flush_next in a union. The subsystem
rstat lock already keeps a requeued css off the tree until the
flush list has been consumed.

This removes one pointer from struct cgroup_subsys_state without
increasing the size of struct css_rstat_cpu.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h | 26 +++++++++++++++-----------
 kernel/cgroup/rstat.c       | 27 ++++++++++-----------------
 2 files changed, 25 insertions(+), 28 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index d27dffc63b6d..850f6eeb74c8 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -270,16 +270,6 @@ struct cgroup_subsys_state {
 
 	/* deferred kill_css_finish() queued by css_update_populated() */
 	struct work_struct kill_finish_work;
-
-	/*
-	 * A singly-linked list of css structures to be rstat flushed.
-	 * This is a scratch field to be used exclusively by
-	 * css_rstat_flush().
-	 *
-	 * Protected by rstat_base_lock when css is cgroup::self.
-	 * Protected by css->ss->rstat_ss_lock otherwise.
-	 */
-	struct cgroup_subsys_state *rstat_flush_next;
 };
 
 /*
@@ -423,7 +413,21 @@ struct css_rstat_cpu {
 	 */
 	struct cgroup_subsys_state *updated_children;
 	struct cgroup_subsys_state *updated_next;	/* NULL if not on the list */
-	struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
+
+	/*
+	 * Only forward links are needed to walk a detached subtree, so
+	 * __css_rstat_flush() can reuse ->updated_pprev as ->flush_next
+	 * to build a temporary singly linked flush list for this CPU.
+	 *
+	 * The subsystem rstat lock is held from list construction until
+	 * the last flush callback returns. This prevents another flusher
+	 * from linking a requeued css back into the tree and overwriting
+	 * ->flush_next.
+	 */
+	union {
+		struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
+		struct cgroup_subsys_state *flush_next;
+	};
 
 	struct llist_node lnode;		/* lockless list for update */
 	struct cgroup_subsys_state *owner;	/* back pointer */
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 36eb7ddc2adf..3680172c3382 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -218,7 +218,7 @@ static void css_process_update_tree(struct cgroup_subsys *ss, int cpu)
  *
  * Iteratively traverse down the css_rstat_cpu updated tree level by
  * level and push all the parents first before their next level children
- * into a singly linked list via the rstat_flush_next pointer built from the
+ * into a singly linked list via the flush_next pointer built from the
  * tail backward like "pushing" css's into a stack. The root is pushed by
  * the caller.
  */
@@ -231,18 +231,13 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	struct cgroup_subsys_state *parent, *grandchild;
 	struct css_rstat_cpu *crstatc;
 
-	child->rstat_flush_next = NULL;
-
-	/*
-	 * The subsystem rstat lock must be held for the whole duration from
-	 * here as the rstat_flush_next list is being constructed to when
-	 * it is consumed later in css_rstat_flush().
-	 */
 	lockdep_assert_held(ss_rstat_lock(head->ss));
 
+	css_rstat_cpu(child, cpu)->flush_next = NULL;
+
 	/*
 	 * Notation: -> updated_next pointer
-	 *	     => rstat_flush_next pointer
+	 *	     => flush_next pointer
 	 *
 	 * Assuming the following sample updated_children lists:
 	 *  P: C1 -> C2 -> P
@@ -259,24 +254,23 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 next_level:
 	while (cnext) {
 		child = cnext;
-		cnext = child->rstat_flush_next;
+		cnext = css_rstat_cpu(child, cpu)->flush_next;
 		parent = child->parent;
 
 		/* updated_next is parent cgroup terminated if !NULL */
 		while (child != parent) {
-			child->rstat_flush_next = head;
-			head = child;
 			crstatc = css_rstat_cpu(child, cpu);
+			crstatc->flush_next = head;
+			head = child;
 			grandchild = crstatc->updated_children;
 			if (grandchild != child) {
 				/* Push the grand child to the next level */
 				crstatc->updated_children = child;
-				grandchild->rstat_flush_next = ghead;
+				css_rstat_cpu(grandchild, cpu)->flush_next = ghead;
 				ghead = grandchild;
 			}
 			child = crstatc->updated_next;
 			crstatc->updated_next = NULL;
-			crstatc->updated_pprev = NULL;
 		}
 	}
 
@@ -330,11 +324,10 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 	}
 
 	rstatc->updated_next = NULL;
-	rstatc->updated_pprev = NULL;
 
 	/* Push @root to the list first before pushing the children */
 	head = root;
-	root->rstat_flush_next = NULL;
+	rstatc->flush_next = NULL;
 	child = rstatc->updated_children;
 	rstatc->updated_children = root;
 	if (child != root)
@@ -437,7 +430,7 @@ static void __css_rstat_flush(struct cgroup_subsys_state *css, bool force_lock)
 		__css_rstat_lock(css, cpu);
 		write_seqcount_begin(&backlog->seq);
 		pos = css_rstat_updated_list(css, cpu);
-		for (; pos; pos = pos->rstat_flush_next) {
+		for (; pos; pos = css_rstat_cpu(pos, cpu)->flush_next) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
 				bpf_rstat_flush(pos->cgroup,
