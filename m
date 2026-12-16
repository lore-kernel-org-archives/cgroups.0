Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434174;
	b=eNQQAuLCQB1LfphJMsoqtaftpVd6hXQef6Gy+Q/2ZM+cBPBkdkRan2rUbtrv2OnR+y0f
	 sesMa+7L6DdRzNE8r3Hwea+1B2UxmHED9E6e1/R7nBzMUqA8CpS8Reg+JGBoFY4V19K8u
	 tGZqWFj/LAamKOAo/EZBm+b98jkz64QL7OOnDKBg3ktPUv2MYETaekDZ4bEQ4RowbJ1Gn
	 uTgacqlfSi+YX0aULq+xXNeJza7PJqDrkpAnLBlUoWqGhjnzB3RUORYBmTP2VjTS0gq4D
	 wTyyAtRcerJ3WS/QgCAqYsTMuBqFgphh1DW/7G9GjY9UkxOr2h6mqGsHRgjvcrCD5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434174;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:X-Original-From:Date:
	 Content-Transfer-Encoding:Content-Type:Subject:Mime-Version:X-Mailer:
	 X-Lms-Return-Path:Cc:From:References:In-Reply-To;
	bh=dSKeY8bhXJMyOvCEOYwR/zOdlNJ9S0TJ5IGiM2q7zJM=;
	b=LtA+8O69QSPLY8Z3OVL75mxuEpnRgUSpb7jpBeyyM1ZZXH82DDbBkcUW99dBZGQactlf
	 imxRCRGg1g3ImB3f8mo8aSKvHgVEEGln6OJSRBWvOU1LnVmb+GhNzShws11hKXbyvC9DK
	 Bxgxd3cjMJ2oqWPpHKCGeqs9p243RKDChjXnfkkLTNtyCIOxbJj9Yqlh1n1/qxIjnAI0/
	 fzX/gGxX/v7J3BsVfGYpEJqS17BTqDU0WScLSF0rcgC6OBFPM7RjolK/HFVL/SAZnu0qp
	 P73ffMSZ8WvfB6nmQpai7bHXBslzklajC9FsN12eY9wbSWqnlq77SsTSFPENZpLf08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=L20EfloT;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F06606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F06606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=L20EfloT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434166; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=dSKeY8bhXJMyOvCEOYwR/zOdlNJ9S0TJ5IGiM2q7zJM=;
 b=L20EfloTEnyETXxZ7nFIatMQM/DSq7bdig1H4rvRSOZqJcfnTZm7zHw9NFnq2h/kpTFJJo
 jzigSVRovnSVjTxGh1Spil/wLMFPUdJV/uFN9dP9FtAyOyATVXAJvz8nKEshZ9B0bBz6wN
 kTuU20haXz4AZGUx1JzvyJ9TbiZmw54tHM0JQ3wpp7yfihbw/2a8Dhe0MhZlvhWP5vHe2U
 gCT0J4BQfY3gRhh2MgJFMGNRwNi7/Ts99bKmUqAAdapHS/y9jrnsm2fNBRUFygl42EKDig
 TtqWml/pUtS10MIKzeJ/dlPT2DAQHZqdaRed79Kn9JJNgnELBFjLCV7smXCCzw==
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Message-Id: <2c28b3ad0d94263e27779eef08873e33c237eaaf.1797406441.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Date: Wed, 16 Dec 2026 23:15:11 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Subject: [RFC PATCH 2/6] cgroup/rstat: Sum per-CPU subtree totals when reading cpu.stat
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b22ab35+cc5ecf+vger.kernel.org+zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>

For each non-root cgroup, cgrp->bstat holds the total CPU time of the
subtree. Each CPU's subtree_bstat holds its contribution to that total.
After flushing all possible CPUs, a read of cpu.stat copies cgrp->bstat
and adjusts user and system time under rstat_base_lock.

Maintaining cgrp->bstat requires serialization across CPUs. Even when
flushing two sibling cgroups for different CPUs, both deltas can be
added to the same parent counter.

Compute the total during the existing walk over possible CPUs. Add
the target cgroup's subtree_bstat after flushing each CPU, including
CPUs with no pending updates. Time charged before a task migrated or
a CPU went offline still contributes to the total. Remove the shared
bstat and last_bstat fields from struct cgroup and the corresponding
delta propagation.

With the total accumulated one CPU at a time, locking only the final
adjustment would allow two readers of the same cgroup to pass samples
to cputime_adjust() out of order.

    Reader A                         Reader B
    Sample 10 ms of CPU time
                                     Sample 12 ms of CPU time
                                     Adjust user and system times
    Adjust user and system times

With tick accounting, cputime_adjust() preserves the last adjusted
values if the runtime goes backwards. Reader A could then report
10 ms of usage with user and system times adding up to 12 ms.

Serialize sampling and adjustment with a mutex on the target cgroup.
Propagation to ancestors does not require taking their mutexes.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h | 13 +++---
 kernel/cgroup/cgroup.c      |  1 +
 kernel/cgroup/rstat.c       | 85 +++++++++++++++++++++++--------------
 3 files changed, 59 insertions(+), 40 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 2f97f1d4662d..245102668a32 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -427,7 +427,7 @@ struct cgroup_rstat_base_cpu {
 
 	/*
 	 * Snapshots at the last reading.  These are used to calculate the
-	 * deltas to propagate to the global counters.
+	 * deltas to propagate to the per-cpu subtree_bstat.
 	 */
 	struct cgroup_base_stat last_bstat;
 
@@ -441,7 +441,7 @@ struct cgroup_rstat_base_cpu {
 
 	/*
 	 * Snapshots at the last reading. These are used to calculate the
-	 * deltas to propagate to the per-cpu subtree_bstat.
+	 * deltas to propagate to the parent's per-cpu subtree_bstat.
 	 */
 	struct cgroup_base_stat last_subtree_bstat;
 
@@ -614,14 +614,13 @@ struct cgroup {
 
 	/*
 	 * Add padding to keep the read mostly rstat per-cpu pointer on a
-	 * different cacheline than the following *bstat fields which can have
-	 * frequent updates.
+	 * different cacheline than the following cpu_stat_mutex and
+	 * prev_cputime fields which can have frequent updates.
 	 */
 	CACHELINE_PADDING(_pad_);
 
-	/* cgroup basic resource statistics */
-	struct cgroup_base_stat last_bstat;
-	struct cgroup_base_stat bstat;
+	/* Serialize sampling and cputime adjustment of this cgroup only. */
+	struct mutex cpu_stat_mutex;
 	struct prev_cputime prev_cputime;	/* for printing out cputime */
 
 	/*
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..86c3464cd034 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2139,6 +2139,7 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	cgrp->dom_cgrp = cgrp;
 	cgrp->max_descendants = INT_MAX;
 	cgrp->max_depth = INT_MAX;
+	mutex_init(&cgrp->cpu_stat_mutex);
 	prev_cputime_init(&cgrp->prev_cputime);
 
 	for_each_subsys(ss, ssid)
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 3ebb5e69a1a6..4455aec83a8a 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -14,6 +14,8 @@ static DEFINE_SPINLOCK(rstat_base_lock);
 static DEFINE_PER_CPU(struct llist_head, rstat_backlog_list);
 
 static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu);
+static void cgroup_base_stat_add(struct cgroup_base_stat *dst_bstat,
+				 struct cgroup_base_stat *src_bstat);
 
 /*
  * Determines whether a given css can participate in rstat.
@@ -231,7 +233,7 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	/*
 	 * The rstat lock must be held for the whole duration from
 	 * here as the flush list is being constructed to when
-	 * it is consumed later in css_rstat_flush().
+	 * it is consumed later in css_rstat_flush_stats().
 	 */
 	lockdep_assert_held(ss_rstat_lock(head->ss));
 	*css_rstat_flush_link(child, cpu) = NULL;
@@ -373,10 +375,8 @@ __bpf_hook_end();
  * Helper functions for locking.
  *
  * This makes it easier to diagnose locking issues and contention in
- * production environments.  The parameter @cpu_in_loop indicate lock
- * was released and re-taken when collection data from the CPUs. The
- * value -1 is used when obtaining the main lock else this is the CPU
- * number processed last.
+ * production environments.  The parameter @cpu_in_loop indicates the
+ * CPU from which data is being collected.
  */
 static inline void __css_rstat_lock(struct cgroup_subsys_state *css,
 		int cpu_in_loop)
@@ -407,26 +407,19 @@ static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 	spin_unlock_irq(lock);
 }
 
-/**
- * css_rstat_flush - flush stats in @css's rstat subtree
- * @css: target cgroup subsystem state
- *
- * Collect all per-cpu stats in @css's subtree into the global counters
- * and propagate them upwards. After this function returns, all rstat
- * nodes in the subtree have up-to-date ->stat.
- *
- * This also gets all rstat nodes in the subtree including @css off the
- * ->updated_children lists.
- *
- * This function may block.
+/*
+ * Non-root cpu.stat readers pass a zeroed accumulator. Add the target's
+ * subtree total once per CPU while the lock still protects it against
+ * updates from other flushers. A NULL sum requests propagation only.
  */
-__bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
+static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
+				  struct cgroup_base_stat *sum)
 {
 	int cpu;
 	bool is_self = css_is_self(css);
 
 	/*
-	 * Since bpf programs can call this function, prevent access to
+	 * Since bpf programs can call css_rstat_flush(), prevent access to
 	 * uninitialized rstat pointers.
 	 */
 	if (!css_uses_rstat(css))
@@ -447,12 +440,41 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 			} else
 				pos->ss->css_rstat_flush(pos, cpu);
 		}
+
+		/*
+		 * Even with an empty flush list, the target's subtree total
+		 * includes time charged before tasks migrated or the CPU
+		 * went offline.
+		 */
+		if (sum) {
+			struct cgroup_rstat_base_cpu *bc;
+
+			bc = cgroup_rstat_base_cpu(css->cgroup, cpu);
+			cgroup_base_stat_add(sum, &bc->subtree_bstat);
+		}
 		__css_rstat_unlock(css, cpu);
 		if (!cond_resched())
 			cpu_relax();
 	}
 }
 
+/**
+ * css_rstat_flush - flush stats in @css's rstat subtree
+ * @css: target cgroup subsystem state
+ *
+ * Collect all per-cpu stats in @css's subtree and propagate them
+ * upwards. Base stats are kept in per-cpu subtree counters.
+ *
+ * This also gets all rstat nodes in the subtree including @css off the
+ * ->updated_children lists. Concurrent updates can queue them again.
+ *
+ * This function may block.
+ */
+__bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
+{
+	css_rstat_flush_stats(css, NULL);
+}
+
 int css_rstat_init(struct cgroup_subsys_state *css)
 {
 	struct cgroup *cgrp = css->cgroup;
@@ -601,19 +623,13 @@ static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu)
 		delta = rstatbc->bstat;
 	} while (__u64_stats_fetch_retry(&rstatbc->bsync, seq));
 
-	/* propagate per-cpu delta to cgroup and per-cpu global statistics */
+	/* propagate per-cpu delta to per-cpu subtree statistics */
 	cgroup_base_stat_sub(&delta, &rstatbc->last_bstat);
-	cgroup_base_stat_add(&cgrp->bstat, &delta);
 	cgroup_base_stat_add(&rstatbc->last_bstat, &delta);
 	cgroup_base_stat_add(&rstatbc->subtree_bstat, &delta);
 
-	/* propagate cgroup and per-cpu global delta to parent (unless that's root) */
+	/* propagate per-cpu subtree delta to parent (unless that's root) */
 	if (cgroup_parent(parent)) {
-		delta = cgrp->bstat;
-		cgroup_base_stat_sub(&delta, &cgrp->last_bstat);
-		cgroup_base_stat_add(&parent->bstat, &delta);
-		cgroup_base_stat_add(&cgrp->last_bstat, &delta);
-
 		delta = rstatbc->subtree_bstat;
 		prstatbc = cgroup_rstat_base_cpu(parent, cpu);
 		cgroup_base_stat_sub(&delta, &rstatbc->last_subtree_bstat);
@@ -736,15 +752,18 @@ static void cgroup_force_idle_show(struct seq_file *seq, struct cgroup_base_stat
 void cgroup_base_stat_cputime_show(struct seq_file *seq)
 {
 	struct cgroup *cgrp = seq_css(seq)->cgroup;
-	struct cgroup_base_stat bstat;
+	struct cgroup_base_stat bstat = {};
 
 	if (cgroup_parent(cgrp)) {
-		css_rstat_flush(&cgrp->self);
-		__css_rstat_lock(&cgrp->self, -1);
-		bstat = cgrp->bstat;
-		cputime_adjust(&cgrp->bstat.cputime, &cgrp->prev_cputime,
+		/*
+		 * Never submit an older sample to cputime_adjust() after a
+		 * newer one. Propagation takes no ancestor reader mutexes.
+		 */
+		mutex_lock(&cgrp->cpu_stat_mutex);
+		css_rstat_flush_stats(&cgrp->self, &bstat);
+		cputime_adjust(&bstat.cputime, &cgrp->prev_cputime,
 			       &bstat.cputime.utime, &bstat.cputime.stime);
-		__css_rstat_unlock(&cgrp->self, -1);
+		mutex_unlock(&cgrp->cpu_stat_mutex);
 	} else {
 		root_cgroup_cputime(&bstat);
 	}
-- 
2.20.1
