Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044697;
	b=AGlO4KjoRTo1NOlIlcpYdAPbR7fNb23SBTdTSIGFixgPF19vEp7sadQ/qSKDaDBffQwG
	 qVvZMjQ3vlMx34sqDkR61KIchnGP6Zgivc22+Hz/D91ypgYX8DuufwgPOlA8LQW6AXzPR
	 XWLzzIBvcXOHFawqeFbZGH2jCeoXQ6mC5uz8o8n4IDbNywtLRlIwPP2JQb56p1sNewH3A
	 Ajl5rgEB70X9lzSYM+1DRuvWU6vD0YCa8kkgPbfRH7mpjmjm2tbgS3DOGhQZICtfEVil3
	 RwQ97lLBHFl+GfvDskjT0zAs3iuhxpINROtDUKb2oz042U8TNg4i8chk/FgpU05gdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044697;
	h=DMARC-Filter:DKIM-Signature:Subject:Date:In-Reply-To:
	 Content-Transfer-Encoding:Cc:From:Content-Type:X-Original-From:
	 References:To:Message-Id:Mime-Version:X-Lms-Return-Path:X-Mailer;
	bh=sUOATLCY7nc/fuL+j4IR6rV6yA7NxCXZo6OEoB3RwR4=;
	b=sT12nXGI7N1Ucnb//Q7PmeyaMNNGXkgputYbgZgkHatpGKg2SvxMWLFIH+K8RB64eK0v
	 IG6Q0GmZYXCRdAm0FKNauXzJyLkDKCh1JIINgc+RwBw8ptKY9DNzuyjbqMkRqHuNUXgqD
	 XEdu6M/hOXP52038bcuUot4sIjsEAPXLX0di+8ZnOQLhy3qNFdlUFdD5dY1kpLZ584rVT
	 CQpIw66/dp5mZTwYYPeSm5LD4iyZkoNNO+S05ww3mSb91DdL6k27aIdMYyOLSBo8FfLzi
	 qDPV0xZU1GfU7unX0v5COZ99XKP5fuJpghzswwxd4V4g2k2E7laRXViLegqA6Z+F8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pkK8Zpyq;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D1C606A31F
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pkK8Zpyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044691; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=sUOATLCY7nc/fuL+j4IR6rV6yA7NxCXZo6OEoB3RwR4=;
 b=pkK8ZpyqtZVbaZatLG5F5p3nyiTpyRVZTSSBOmxMK+XCcfvO7dshNgM56aOeN/GlngYNQO
 guFgexlubltJIN+8fqF/z5YnUKEvEXZGePjwjVHbJFbb6WdSh+GMKvyhgpB4KXecqqqqsl
 JKDwY9K/8mLiPseflZG67M+R4gURoCmymBir0aL/JH3HJOdpz/bfChxl0rT4ZkyCjajJuH
 0dNWGBpyYz5srNmi4HnalaSwaDU769hE2ePGXtbZlm5PF8c64RjgH88ngz/wcMCR2Cj49O
 hA2AetEunZXdGnpF6d35ocofSiCDrvDUm9s6rZmu7Fqi9rBzEPBm6bLTSRvgnQ==
Subject: [PATCH v3 2/5] cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
Date: Thu, 24 Dec 2026 00:50:28 +0800
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Message-Id: <20261223165031.435143-3-zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2bfc12+825900+vger.kernel.org+zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1

Base statistics, blkcg and memcg each have a separate rstat lock.
css_rstat_flush() takes the corresponding lock once per possible CPU
to drain that CPU's backlog and flush the target subtree.

On a system with 240 possible CPUs, reading cpu.stat for a non-root
cgroup takes rstat_base_lock 240 times for the flush alone, even if
only a few CPUs have pending updates. Readers of unrelated cgroups
contend on the same lock just to find out that there is no work.

A concurrent flusher can leave the backlog empty and the target
css off the update tree while counter updates are still pending.

Add a sequence counter to each per-CPU backlog to detect concurrent
flushes. Cover backlog processing and subtree flushing with a single
seqcount write section under the existing lock. Leave producers
lockless. Skip the lock if the backlog is empty, the target css is
off the update tree and no concurrent flush overlaps the checks.

The cpu.stat tests ran on a two-socket Xeon 8582C system with 240
logical CPUs. Readers ran on fixed CPUs. Workers could run on four
CPUs per cgroup (bound) or on all 240 CPUs (unbound). No BPF program
was attached to bpf_rstat_flush(). Each entry is the median of three runs.

Each of 48 cgroups ran four busy tasks. The bound groups had disjoint
CPU sets. Readers split the 48 files evenly and scanned them about
every 100 ms. Each run measured the median time to read all 48 files
over 20 scans.

    Time per scan (ms)
                     Bound                  Unbound
    Readers     Before     After        Before     After
          1      0.995     0.282         1.102     0.350
          2      2.632     0.397         2.653     0.425
          4      4.004     0.531         4.063     0.543
          8      3.606     0.927         3.623     0.853
         16      3.458     3.145         3.393     2.308

In a second test, each of 1024 cgroups had a two-CPU quota and two
threads. Each thread ran for about 500 us every 20 ms. The four CPUs
for each bound group were chosen at random. Readers either split the
files evenly or each scanned all 1024 files in the same order. The two
cases are identical with one reader.

    Total reads/s over three seconds
                               Bound                  Unbound
    Scan      Readers     Before     After        Before     After
    Split           1     31,463    58,574        31,726    58,582
                    2     15,069    33,543        14,782    33,373
                    4     11,737    36,222        11,646    34,559
                    8     12,749    33,375        12,494    31,807
                   16     13,104    25,324        12,898    25,346

    Full            2     15,317    33,861        15,029    33,810
                    4     11,821    38,769        11,790    37,223
                    8     12,976    36,026        12,810    34,728
                   16     13,347    26,432        13,207    27,059

With 16 readers scheduled to scan once a second, each reader scanned 64
files in the split case and 1024 in the full case. Each run measured
the median time for all readers to finish over ten scans.

    Time per scan (ms)
                     Bound                  Unbound
    Scan        Before     After        Before     After
    Split        77.25     42.97         78.12     42.02
    Full       1246.37    616.65       1255.79    604.97

With 1024 cgroups, single-reader throughput nearly doubles in both
layouts. When 16 readers split the files, their combined throughput
increases by 93-97% but reaches only 43% of single-reader throughput.
Since all cgroups in a subsystem share a backlog per CPU, an
update to one cgroup can still force readers of unrelated cgroups
to take the lock.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com/
Link: https://lore.kernel.org/bpf/e4061512-f4f1-4c7f-a249-16a17c221e80@bytedance.com/
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h |  3 +-
 kernel/cgroup/rstat.c       | 69 +++++++++++++++++++++++++++++++------
 2 files changed, 60 insertions(+), 12 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index d8fbd5498e6a..d27dffc63b6d 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -30,6 +30,7 @@ struct cgroup;
 struct cgroup_root;
 struct cgroup_subsys;
 struct cgroup_taskset;
+struct rstat_backlog;
 struct kernfs_node;
 struct kernfs_ops;
 struct kernfs_open_file;
@@ -897,7 +898,7 @@ struct cgroup_subsys {
 	unsigned int depends_on;
 
 	spinlock_t rstat_ss_lock;
-	struct llist_head __percpu *lhead; /* lockless update list head */
+	struct rstat_backlog __percpu *rstat_backlog;
 };
 
 extern struct percpu_rw_semaphore cgroup_threadgroup_rwsem;
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index c5cd4bfc077e..36eb7ddc2adf 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -3,6 +3,7 @@
 
 #include <linux/cpumask.h>
 #include <linux/sched/cputime.h>
+#include <linux/seqlock.h>
 
 #include <linux/bpf.h>
 #include <linux/btf.h>
@@ -10,8 +11,13 @@
 
 #include <trace/events/cgroup.h>
 
+struct rstat_backlog {
+	struct llist_head lhead;	/* lockless update list head */
+	seqcount_spinlock_t seq;	/* odd while this cpu is being flushed */
+};
+
 static DEFINE_SPINLOCK(rstat_base_lock);
-static DEFINE_PER_CPU(struct llist_head, rstat_backlog_list);
+static DEFINE_PER_CPU(struct rstat_backlog, rstat_base_backlog);
 
 static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu);
 
@@ -46,11 +52,17 @@ static spinlock_t *ss_rstat_lock(struct cgroup_subsys *ss)
 	return &rstat_base_lock;
 }
 
-static inline struct llist_head *ss_lhead_cpu(struct cgroup_subsys *ss, int cpu)
+static struct rstat_backlog *ss_backlog_cpu(struct cgroup_subsys *ss, int cpu)
 {
 	if (ss)
-		return per_cpu_ptr(ss->lhead, cpu);
-	return per_cpu_ptr(&rstat_backlog_list, cpu);
+		return per_cpu_ptr(ss->rstat_backlog, cpu);
+
+	return per_cpu_ptr(&rstat_base_backlog, cpu);
+}
+
+static inline struct llist_head *ss_lhead_cpu(struct cgroup_subsys *ss, int cpu)
+{
+	return &ss_backlog_cpu(ss, cpu)->lhead;
 }
 
 /**
@@ -391,17 +403,39 @@ static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 	spin_unlock_irq(lock);
 }
 
-static void __css_rstat_flush(struct cgroup_subsys_state *css)
+/*
+ * Skip this CPU if it has nothing to flush. Use the sequence counter
+ * to detect a concurrent flush even when the backlog is empty and
+ * the target css is off the update tree.
+ */
+static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
+				   struct css_rstat_cpu *rstatc)
+{
+	unsigned int seq;
+
+	return raw_seqcount_try_begin(&backlog->seq, seq) &&
+	       llist_empty(&backlog->lhead) &&
+	       !READ_ONCE(rstatc->updated_next) &&
+	       !read_seqcount_retry(&backlog->seq, seq);
+}
+
+static void __css_rstat_flush(struct cgroup_subsys_state *css, bool force_lock)
 {
 	int cpu;
 	bool is_self = css_is_self(css);
 
 	might_sleep();
 	for_each_possible_cpu(cpu) {
+		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *pos;
 
+		if (!force_lock &&
+		    css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
+			continue;
+
 		/* Reacquire for each CPU to avoid disabling IRQs too long */
 		__css_rstat_lock(css, cpu);
+		write_seqcount_begin(&backlog->seq);
 		pos = css_rstat_updated_list(css, cpu);
 		for (; pos; pos = pos->rstat_flush_next) {
 			if (is_self) {
@@ -411,6 +445,7 @@ static void __css_rstat_flush(struct cgroup_subsys_state *css)
 			} else
 				pos->ss->css_rstat_flush(pos, cpu);
 		}
+		write_seqcount_end(&backlog->seq);
 		__css_rstat_unlock(css, cpu);
 		if (!cond_resched())
 			cpu_relax();
@@ -439,7 +474,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 	if (!css_uses_rstat(css))
 		return;
 
-	__css_rstat_flush(css);
+	__css_rstat_flush(css, false);
 }
 
 int css_rstat_init(struct cgroup_subsys_state *css)
@@ -497,7 +532,15 @@ void css_rstat_exit(struct cgroup_subsys_state *css)
 	if (!css->rstat_cpu)
 		return;
 
-	__css_rstat_flush(css);
+	/*
+	 * A flusher may still read the per-CPU state after unlinking
+	 * this css from the update tree. The smp_wmb() in
+	 * write_seqcount_end() orders only stores, so the sequence
+	 * count may appear even before those reads complete.
+	 * Skipping the lock could therefore let us free the per-CPU
+	 * state while the flusher is still using it.
+	 */
+	__css_rstat_flush(css, true);
 
 	/* sanity check */
 	for_each_possible_cpu(cpu) {
@@ -532,14 +575,18 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
 	int cpu;
 
 	if (ss) {
-		ss->lhead = alloc_percpu(struct llist_head);
-		if (!ss->lhead)
+		ss->rstat_backlog = alloc_percpu(struct rstat_backlog);
+		if (!ss->rstat_backlog)
 			return -ENOMEM;
 	}
 
 	spin_lock_init(ss_rstat_lock(ss));
-	for_each_possible_cpu(cpu)
-		init_llist_head(ss_lhead_cpu(ss, cpu));
+	for_each_possible_cpu(cpu) {
+		struct rstat_backlog *backlog = ss_backlog_cpu(ss, cpu);
+
+		init_llist_head(&backlog->lhead);
+		seqcount_spinlock_init(&backlog->seq, ss_rstat_lock(ss));
+	}
 
 	return 0;
 }
