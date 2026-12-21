Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846444;
	b=hNlG3/btlr9BsBxyVOEEeg+vRFUprtaEbZfclXcfFp51oz4jXlL5X1h04OupSkJTHeF3
	 zOD0sxesJJBwR0KbG/oOdklxnf3cfQ4kC2SHL3+IJnWsUdfRELm1yUX7hM9Te5lo7U7wW
	 zHSg44zvJWhsjqSg9Tq1XeHN92mGZfk5H+ZPNCQJ/pQ8ZKK9sGVAN7sFL25V+v7XMQtwi
	 kHETlY71pxL8RwiRTIFyGdx/6ko1RstgNpJCThTpqskkoZR6XDGwZw9Y1MBm778mTlZb1
	 60ZOcXumBouFYrxvDd+zooqyH99r0hYYDoWpAVcQ3hdVMxAEyCzQsQ6bS3eLhk83iGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846444;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Mailer:References:To:Subject:
	 In-Reply-To:X-Original-From:Content-Transfer-Encoding:From:Date:
	 Message-Id:Mime-Version:X-Lms-Return-Path:Content-Type;
	bh=dV2wO39z2+3C70trwByHetg5wZBiu3aMLc/N3yEq2Yk=;
	b=hwUMvv3Xv+kejTbFgRygq/ibn6hJb/yKN0h9snDqLpKkZ4w6ggkZ/GODJFJnmQJESd7I
	 LPTefuUUB+3c2KjDgWdnEI3hZ8TPX2V2PwjmK9lQGoXsAA7Fr5UGagMMftmBg8ujUVl3r
	 scK6o3UJwoD1wFEv8DvLV8wFFK+ZfPj/sNzjcvvpNBuydQgBod3tXSi0oJ5oHzn+PiXh6
	 iNQR+LlZ28SAi1cwYVUXrUSZNIFGGnW3sMH0x+XIfgY5JlYdrOAonYlCuTtLNR91sz+Mf
	 1Xhb8Wn68pwQH87vSEkT5/q5B8BiCWGGS21XxuWp+tiQPqGRcmDl5gEeGfg280wy8AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=kP03Amw+;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FAC606A31A
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 09:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=kP03Amw+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797846439; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=dV2wO39z2+3C70trwByHetg5wZBiu3aMLc/N3yEq2Yk=;
 b=kP03Amw+F8cX5Ri6ikfkDbcOGCLyoldcFwT7cTX/T+TCwKtUP112nkKIKSWSBjitq/berC
 qqynnfhONRJzMBEAsThoHV9yNDghGJKHJJBu/Cj31ZQ8FMk/y1FI1m1RkwIOIkIepGKeaN
 sDX/n5m6Z93iRrZ9unwDkjY1KPr0ddGvtZ59bYe8Ff7V+8mZJMy0OFLzU4jYSnbAsZTrsA
 8QYjyeFC9B36fbroz+5fGSAxGfKVKChxdL7J2O7p2eJD8fD6Q5rFcNh01nDlbYc39XeFz/
 5gyiRrCrymf+sLJqbXgN/Ewj8vEb6PzJu2BY9xc0hWuZH/uQwcMvzoye1TpL2w==
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: [RFC PATCH v2 3/4] cgroup/rstat: Use per-CPU locks to build flush lists
In-Reply-To: <cover.1797845576.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Mon, 21 Dec 2026 17:46:06 +0800
Message-Id: <e137a4d9bf5be90a76afeb760a28df924cffaca7.1797845576.git.zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b28f5a6+0346fe+vger.kernel.org+zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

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

For a non-empty list, take the subsystem lock while holding the
backlog lock. This keeps shared counter updates and flush callbacks
serialized, including calls to bpf_rstat_flush().

On a two-socket system with 240 logical CPUs, each of 1024 cgroups
had a two-CPU quota and two worker threads. Each worker ran for
about 500 us every 20 ms and could run on any CPU. Readers ran on
fixed CPUs and split the cpu.stat files evenly. No BPF program was
attached to bpf_rstat_flush(). The tables show three-run medians.

Readers scanned the 1024 files ten times at one-second intervals.
Each run measured the median wall time and average system CPU time
(sys) per scan, with sys summed over all readers.

    Time per scan (ms)
                  Wall time            Total reader sys
    Readers     Before     After        Before     After
          1     17.580    17.618        17.376    17.372
          2     35.653    12.145        70.435    23.833
          4     34.643     7.612       138.504    30.010
          8     37.015     5.385       296.547    41.817
         16     47.345     4.334       754.920    67.533

In the throughput test, each reader cycled through its files for
three seconds. The ratios use each kernel's single-reader rate.

    Total reads/s over three seconds
                                   Relative to one reader
    Readers      Before      After       Before     After
          1      60,363     60,659        1.00x     1.00x
          2      29,974     91,503        0.50x     1.51x
          4      30,610    165,273        0.51x     2.72x
          8      28,840    282,147        0.48x     4.65x
         16      22,824    419,452        0.38x     6.91x

With 16 readers, wall time and system CPU time per scan both drop
by about 91%. Aggregate throughput rises from 0.38 to 6.91 times
the single-reader rate.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h |  4 +--
 kernel/cgroup/rstat.c       | 62 ++++++++++++++++++++++++-------------
 2 files changed, 43 insertions(+), 23 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 20400eed086b..94d548c51366 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -417,8 +417,8 @@ struct css_rstat_cpu {
 	 * This is a scratch field to be used exclusively by
 	 * css_rstat_flush().
 	 *
-	 * Protected by rstat_base_lock when css is cgroup::self.
-	 * Protected by css->ss->rstat_ss_lock otherwise.
+	 * Protected by this CPU's backlog lock from list construction
+	 * until the last flush callback returns.
 	 */
 	struct cgroup_subsys_state *flush_next;
 };
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 70db2055d054..07758aee1a61 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -13,6 +13,7 @@
 
 struct rstat_backlog {
 	struct llist_head lhead;	/* lockless update list head */
+	spinlock_t lock;		/* serializes flushers for this CPU */
 	seqcount_spinlock_t seq;	/* odd while this cpu is being flushed */
 };
 
@@ -226,13 +227,6 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	struct cgroup_subsys_state *parent, *grandchild;
 	struct css_rstat_cpu *crstatc;
 
-	/*
-	 * The subsystem rstat lock must be held for the whole duration from
-	 * here as the flush_next list is being constructed to when
-	 * it is consumed later in css_rstat_flush().
-	 */
-	lockdep_assert_held(ss_rstat_lock(head->ss));
-
 	css_rstat_cpu(child, cpu)->flush_next = NULL;
 
 	/*
@@ -306,6 +300,8 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 	struct css_rstat_cpu *rstatc = css_rstat_cpu(root, cpu);
 	struct cgroup_subsys_state *head = NULL, *parent, *child;
 
+	lockdep_assert_held(&ss_backlog_cpu(root->ss, cpu)->lock);
+
 	css_process_update_tree(root->ss, cpu);
 
 	/* Return NULL if this subtree is not on-list */
@@ -422,6 +418,25 @@ static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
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
 /**
  * css_rstat_flush - flush stats in @css's rstat subtree
  * @css: target cgroup subsystem state
@@ -438,7 +453,6 @@ static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
 __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 {
 	int cpu;
-	bool is_self = css_is_self(css);
 
 	/*
 	 * Since bpf programs can call this function, prevent access to
@@ -450,25 +464,30 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 	might_sleep();
 	for_each_possible_cpu(cpu) {
 		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
-		struct cgroup_subsys_state *pos;
+		struct cgroup_subsys_state *head;
 
 		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
 			continue;
 
-		/* Reacquire for each CPU to avoid disabling IRQs too long */
-		__css_rstat_lock(css, cpu);
+		/*
+		 * Hold the backlog lock from the first dequeue until the
+		 * last callback returns. Another flusher must not reuse
+		 * this CPU's flush list while it is being consumed.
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
@@ -574,7 +593,8 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
 		struct rstat_backlog *backlog = ss_backlog_cpu(ss, cpu);
 
 		init_llist_head(&backlog->lhead);
-		seqcount_spinlock_init(&backlog->seq, ss_rstat_lock(ss));
+		spin_lock_init(&backlog->lock);
+		seqcount_spinlock_init(&backlog->seq, &backlog->lock);
 	}
 
 	return 0;
-- 
2.20.1
