Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044717;
	b=n+7DSGP2vhrSSgSDgJnNfQv8ZR37ZpJFEvFmjdi25l385nI4bwKoHC+lZcUWN9ysa70E
	 M0v17/8G0cXLtCHFFCc5puG1O6IvRm70lyWww54g6V8o586rFS6KxJiYYOb4hjOReKn3j
	 r3Ee7DG4MrVIlV3lnKW/aitsvZ3vf2hO/wxl6iyQHi4RPD7bsbfxcBRleJkkj0uA83diy
	 78kOzxtrfWF+8Rief/qy2FNy6VdZ0sqXm7OHepevX1Ied6SsO3SHiII6G1APDwQimPH43
	 srkvM29kecXpQ1eZO+iYDccVPiAGdFiBBEnSLzWjCAKpKAO4Hi7qmrLcwwefduQ7d4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044717;
	h=DMARC-Filter:DKIM-Signature:Date:References:Content-Type:Subject:
	 From:X-Mailer:Cc:Mime-Version:X-Lms-Return-Path:Message-Id:
	 Content-Transfer-Encoding:In-Reply-To:X-Original-From:To;
	bh=ohHmI/KkGw8cv681fSoBl+i2gn36IGOoCJ/9BwaEhjk=;
	b=IuEV+fx0XBgsKwtzXH5c2A7AikQL0LOtHHJoJPJ2dzcyLX9nbqaxQJhK1XnS7ivwftm9
	 xqqspBuBT8uJ18FmbxB2HYfNwEwunVBh0sjaPdQc/8BQ5WneMP4lMSc1hWj3L991c2HnL
	 GefG69wlnP9c2pRZ/eMbv3QHI5/qphTLtPwa1rnTmVQv0YwteJvk1G4u5cGfjVob3Kale
	 GrWvIZHAhIjkh0ulfdDBlFQV/sxChZ71WdnbrfrynKCeoWNc6tU7xJaQGvz1XiOljb743
	 ZJEwGAhKnzbP5I7zDsp3FA1IxEFfCAqsSO6bh0q23DBo976ZFGdAAvmcvBmX/S3Tbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RjusoyrJ;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF98606A333
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF98606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RjusoyrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044712; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ohHmI/KkGw8cv681fSoBl+i2gn36IGOoCJ/9BwaEhjk=;
 b=RjusoyrJizIMy0384q8pVXloJ2RVytJfS5t3MUKx9nKna7bxNXz39WWmrrBYW6y9PwHLOd
 L1ypf2FVdwU4vhQl7Mgv/Dk6Am8pFn28geRcbMNWdvjH8TSNU1sjNx+vzQ577YteTQ8wqx
 f6xVSkWPoWzT4Q9SuSMjLyYjWSARiGKEq31jvoXzi9/M0wBouWkh6Ga9eOcLHRO4uvbYKB
 B9le9vl35h2i7ttHJ/wb3KZdX7VgZh/DSt+hrScA3ZJJSPXswF8116sg29aGhq0qsHwBEb
 fpAG9PAC5xpWmQmMTV/frx11KuSw3ItBwJGmkh2ZmgPR5qZ/co0kkyiFAdlSag==
Date: Thu, 24 Dec 2026 00:50:30 +0800
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v3 4/5] cgroup/rstat: Use per-CPU locks to build flush lists
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2bfc26+09befb+vger.kernel.org+zhouchuyi@bytedance.com>
Message-Id: <20261223165031.435143-5-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>

css_rstat_flush() holds the subsystem rstat lock while draining a
CPU's backlog, building the update tree, detaching the target subtree
and flushing its statistics.

All cgroups in a subsystem share the backlog for a given CPU. An
update to one cgroup can force a reader of an unrelated cgroup to
take the subsystem lock just to find out that it has nothing to
flush. The same lock serializes flushers working on independent
trees for different CPUs.

Add a spinlock to each per-CPU backlog and associate the sequence
counter with it. Use this lock to drain the backlog, build the update
tree and collect the target subtree into a flush list. Leave producers
lockless.

Keep the backlog lock until the list has been consumed. Otherwise,
another flusher could overwrite ->flush_next with ->updated_pprev
when linking a requeued css back into the tree.

For a non-empty list, take the subsystem lock while holding the
backlog lock. This keeps shared counter updates and flush callbacks
serialized, including calls to bpf_rstat_flush().

On a two-socket Xeon 8582C system with 240 logical CPUs, each of 1024
cgroups had a two-CPU quota and two worker threads. Each worker ran for
about 500 us every 20 ms and could run on any CPU. Readers ran on
fixed CPUs and split the cpu.stat files evenly. No BPF program was
attached to bpf_rstat_flush(). The tables show three-run medians.

Readers scanned the 1024 files ten times at one-second intervals.
Each run measured the median wall time and average system CPU time
(sys) per scan, with sys summed over all readers.

    Time per scan (ms)
                  Wall time            Total reader sys
    Readers     Before     After        Before     After
          1     17.820    18.136        17.794    18.139
          2     32.035    13.565        63.376    26.882
          4     30.804     7.890       122.681    30.830
          8     33.249     5.299       265.562    41.089
         16     43.223     4.598       692.237    70.488

In the throughput test, each reader cycled through its files for
three seconds. The ratios use each kernel's single-reader rate.

    Total reads/s over three seconds
                                   Relative to one reader
    Readers      Before      After       Before     After
          1      59,243     58,667        1.00x     1.00x
          2      32,417     80,140        0.55x     1.37x
          4      33,952    154,175        0.57x     2.63x
          8      31,646    265,096        0.53x     4.52x
         16      24,525    383,518        0.41x     6.54x

With 16 readers, wall time and system CPU time per scan both drop
by about 90%. Aggregate throughput rises from 0.41 to 6.54 times
the single-reader rate.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h |  2 +-
 kernel/cgroup/rstat.c       | 57 ++++++++++++++++++++++++++-----------
 2 files changed, 42 insertions(+), 17 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 850f6eeb74c8..af84a4ef8085 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -419,7 +419,7 @@ struct css_rstat_cpu {
 	 * __css_rstat_flush() can reuse ->updated_pprev as ->flush_next
 	 * to build a temporary singly linked flush list for this CPU.
 	 *
-	 * The subsystem rstat lock is held from list construction until
+	 * This CPU's backlog lock is held from list construction until
 	 * the last flush callback returns. This prevents another flusher
 	 * from linking a requeued css back into the tree and overwriting
 	 * ->flush_next.
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 3680172c3382..1d94c5bdcc36 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -13,6 +13,7 @@
 
 struct rstat_backlog {
 	struct llist_head lhead;	/* lockless update list head */
+	spinlock_t lock;		/* serializes flushers for this CPU */
 	seqcount_spinlock_t seq;	/* odd while this cpu is being flushed */
 };
 
@@ -231,8 +232,6 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	struct cgroup_subsys_state *parent, *grandchild;
 	struct css_rstat_cpu *crstatc;
 
-	lockdep_assert_held(ss_rstat_lock(head->ss));
-
 	css_rstat_cpu(child, cpu)->flush_next = NULL;
 
 	/*
@@ -306,6 +305,8 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 	struct css_rstat_cpu *rstatc = css_rstat_cpu(root, cpu);
 	struct cgroup_subsys_state *head = NULL, *parent, *child;
 
+	lockdep_assert_held(&ss_backlog_cpu(root->ss, cpu)->lock);
+
 	css_process_update_tree(root->ss, cpu);
 
 	/* Return NULL if this subtree is not on-list */
@@ -412,34 +413,57 @@ static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
 	       !read_seqcount_retry(&backlog->seq, seq);
 }
 
+static void css_rstat_flush_list(struct cgroup_subsys_state *head, int cpu)
+{
+	bool is_self = css_is_self(head);
+	struct cgroup_subsys_state *pos;
+
+	lockdep_assert_held(&ss_backlog_cpu(head->ss, cpu)->lock);
+	lockdep_assert_held(ss_rstat_lock(head->ss));
+
+	for (pos = head; pos; pos = css_rstat_cpu(pos, cpu)->flush_next) {
+		if (is_self) {
+			cgroup_base_stat_flush(pos->cgroup, cpu);
+			bpf_rstat_flush(pos->cgroup,
+					cgroup_parent(pos->cgroup), cpu);
+		} else {
+			pos->ss->css_rstat_flush(pos, cpu);
+		}
+	}
+}
+
 static void __css_rstat_flush(struct cgroup_subsys_state *css, bool force_lock)
 {
 	int cpu;
-	bool is_self = css_is_self(css);
 
 	might_sleep();
 	for_each_possible_cpu(cpu) {
 		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
-		struct cgroup_subsys_state *pos;
+		struct cgroup_subsys_state *head;
 
 		if (!force_lock &&
 		    css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
 			continue;
 
-		/* Reacquire for each CPU to avoid disabling IRQs too long */
-		__css_rstat_lock(css, cpu);
+		/*
+		 * A css can be queued again while we walk the flush list.
+		 * Without the backlog lock, another flusher could overwrite
+		 * its ->flush_next before we follow it.
+		 */
+		spin_lock(&backlog->lock);
 		write_seqcount_begin(&backlog->seq);
-		pos = css_rstat_updated_list(css, cpu);
-		for (; pos; pos = css_rstat_cpu(pos, cpu)->flush_next) {
-			if (is_self) {
-				cgroup_base_stat_flush(pos->cgroup, cpu);
-				bpf_rstat_flush(pos->cgroup,
-						cgroup_parent(pos->cgroup), cpu);
-			} else
-				pos->ss->css_rstat_flush(pos, cpu);
+
+		head = css_rstat_updated_list(css, cpu);
+		if (head) {
+			/* Reacquire for each CPU to avoid disabling IRQs too long */
+			__css_rstat_lock(css, cpu);
+			css_rstat_flush_list(head, cpu);
+			__css_rstat_unlock(css, cpu);
 		}
+
 		write_seqcount_end(&backlog->seq);
-		__css_rstat_unlock(css, cpu);
+		spin_unlock(&backlog->lock);
+
 		if (!cond_resched())
 			cpu_relax();
 	}
@@ -578,7 +602,8 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
 		struct rstat_backlog *backlog = ss_backlog_cpu(ss, cpu);
 
 		init_llist_head(&backlog->lhead);
-		seqcount_spinlock_init(&backlog->seq, ss_rstat_lock(ss));
+		spin_lock_init(&backlog->lock);
+		seqcount_spinlock_init(&backlog->seq, &backlog->lock);
 	}
 
 	return 0;
