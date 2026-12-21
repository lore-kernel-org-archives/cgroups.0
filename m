Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846423;
	b=EvB+6owgSktK8LPBIcMJli9BijeUYrq2Dt2Is35YqDlySGpgHxLDJANiC3zjIN38jKM/
	 Gd8r65k89vSc5ggRccgq7KlcKks+GYm2RsznjlnfeHj0xsqCvbuQH32qMfPeppggeVwjj
	 Wzr3SEAViSmJyJmUwMhPncgt6/4dmTEdRARvYteGSZpc5Ak5XCkGaniMa9Wz7+s7wxFUq
	 BKrQPko5F4eNL0Z9p2F+ZopMUtjHGvthRxu1zey7BleZZD9VeT8AEEwfTKgPfUvCS7EDG
	 eKs97JpKptDAYwqQ13dmXoxyyKmiCl4ZWCc3Jx/vHbxQ4Q3pbGJypXXVbx43uDRlsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846423;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:X-Lms-Return-Path:
	 Content-Type:Cc:From:Date:X-Original-From:References:Subject:
	 Mime-Version:Content-Transfer-Encoding:X-Mailer:In-Reply-To;
	bh=kLYv2o6SPCItcpD2JcgjcbG8kOxoeEZKNvAgAMQb1dc=;
	b=Jdk701G6CVTtFt3tvOj3+ILhNVofROznR7u2QbhXTMz3oEVqfPpPST/8j2PSdzfBsuKX
	 ErUnzDMrMYKZQ7zMrDqnKZEUDGLKELyjl0rOZvmOqVCXPRAPsD8jMwwd9aIeFC6dVJCQ/
	 7cTvLQnNPiYd3M2jhBc/MlWDWi6+PcSgMZoxBqN2iUwxvv03lKyzCEH3yvcMPpcS++xAW
	 2F5HODcGWueo37AE5sHf/JuvufVEgM42ZAlV3jniyWdDRKZIJwoiDj44TEkopzmWTy0hu
	 3xY7AL9gcKHaGmmxSxAr+vWq6EP0NO2NoLEIsEmQXrnR9kjs8yPhlhxa5+wVsfMdajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="HgJtE/J6";
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD218606A31A
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 09:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD218606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=HgJtE/J6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797846418; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kLYv2o6SPCItcpD2JcgjcbG8kOxoeEZKNvAgAMQb1dc=;
 b=HgJtE/J6DXsNT72g+ymRr1gFuJGg9/G0IO03tySAgi+XbPEktWkczctLWbjStuGs/k8aWJ
 XMeXddoVGJH/sOxpE39cYY9cXn2bIIrj+2BQaVoxOL/o/J+1DX+z3lH/0VgBTo51WdUaPx
 uvhNUbG4SbMZXmO9p3L2cFCf6swDmPjP84oAA8pYAf1sU5becWXWjpg7o5BXBs8qYj5bxc
 7uL5YeEaqqAe4n2uIcWNz9aV6n3GFd3K7hyizYvcsHRY9ch4Dp+CIcReElNHLueWe8BQNi
 yC/a07pyRjANMYPbAi+lTHhkUK38xVzv6ztFspgM9YZ+q0XKfDuGhj3vXd8VbA==
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Message-Id: <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b28f590+2c9f4b+vger.kernel.org+zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Mon, 21 Dec 2026 17:46:04 +0800
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
Subject: [RFC PATCH v2 1/4] cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
In-Reply-To: <cover.1797845576.git.zhouchuyi@bytedance.com>

Base statistics, blkcg and memcg each have a separate rstat lock.
css_rstat_flush() takes the corresponding lock once per possible CPU
to drain that CPU's backlog and flush the target subtree.

On a system with 240 possible CPUs, reading cpu.stat for a non-root
cgroup takes rstat_base_lock 240 times for the flush alone, even if
only four CPUs have pending updates. Readers of unrelated cgroups
contend on the same lock just to find out that there is no work.

A concurrent flusher can leave the backlog empty and the target
css off the update tree while counter updates are still pending.

Add a sequence counter to each per-CPU backlog to detect concurrent
flushes. Cover backlog processing and subtree flushing with a single
seqcount write section under the existing lock. Leave producers
lockless. Skip the lock if the backlog is empty, the target css is
off the update tree and no concurrent flush overlaps the checks.

The cpu.stat tests ran on a two-socket system with 240 logical CPUs.
Readers ran on fixed CPUs. Workers could run on four CPUs per cgroup
(bound) or on all 240 CPUs (unbound). No BPF program was attached to
bpf_rstat_flush(). Each entry is the median of three runs.

Each of 48 cgroups ran four busy tasks. The bound groups had disjoint
CPU sets. Readers split the 48 files evenly and scanned them about
every 100 ms. Each run measured the median time to read all 48 files
over 20 scans.

    Time per scan (ms)
                     Bound                  Unbound
    Readers     Before     After        Before     After
          1      0.987     0.274         1.116     0.334
          2      2.511     0.394         2.569     0.409
          4      4.162     0.524         4.173     0.548
          8      3.650     0.882         3.717     0.906
         16      3.461     2.454         3.539     2.795

In a second test, each of 1024 cgroups had a two-CPU quota and two
threads. Each thread ran for about 500 us every 20 ms. The four CPUs
for each bound group were chosen at random. Readers either split the
files evenly or each scanned all 1024 files in the same order. The two
cases are identical with one reader.

    Total reads/s over three seconds
                               Bound                  Unbound
    Scan      Readers     Before     After        Before     After
    Split           1     32,173    63,154        31,922    60,656
                    2     15,397    31,390        14,767    30,362
                    4     11,270    33,407        11,059    31,565
                    8     12,419    30,788        12,092    29,273
                   16     12,832    24,072        12,422    23,170

    Full            2     15,694    33,770        15,166    30,870
                    4     11,480    35,848        11,343    34,605
                    8     12,823    34,496        12,601    33,218
                   16     13,239    26,437        13,005    26,287

With 16 readers scheduled to scan once a second, each reader read 64
files in the split case and 1024 in the full case. Each run measured
the median time for all readers to finish over ten scans.

    Time per scan (ms)
                     Bound                  Unbound
    Scan        Before     After        Before     After
    Split        79.23     44.39         81.57     46.91
    Full       1273.22    621.55       1299.14    628.41

With 1024 cgroups, single-reader throughput nearly doubles in both
layouts. When 16 readers split the files, their combined throughput
increases by 87-88% but reaches only 38% of single-reader throughput.
Since all cgroups in a subsystem share a backlog per CPU, an
update to one cgroup can still force readers of unrelated cgroups
to take the lock.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com/
Link: https://lore.kernel.org/bpf/e4061512-f4f1-4c7f-a249-16a17c221e80@bytedance.com/
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h |  2 +-
 kernel/cgroup/rstat.c       | 54 +++++++++++++++++++++++++++++++------
 2 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..51091ceccbb0 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -892,7 +892,7 @@ struct cgroup_subsys {
 	unsigned int depends_on;
 
 	spinlock_t rstat_ss_lock;
-	struct llist_head __percpu *lhead; /* lockless update list head */
+	struct rstat_backlog __percpu *rstat_backlog;
 };
 
 extern struct percpu_rw_semaphore cgroup_threadgroup_rwsem;
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index d72fe721cea0..b6b08c7da3cc 100644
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
@@ -394,6 +406,22 @@ static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 	spin_unlock_irq(lock);
 }
 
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
 /**
  * css_rstat_flush - flush stats in @css's rstat subtree
  * @css: target cgroup subsystem state
@@ -421,10 +449,15 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 
 	might_sleep();
 	for_each_possible_cpu(cpu) {
+		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *pos;
 
+		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
+			continue;
+
 		/* Reacquire for each CPU to avoid disabling IRQs too long */
 		__css_rstat_lock(css, cpu);
+		write_seqcount_begin(&backlog->seq);
 		pos = css_rstat_updated_list(css, cpu);
 		for (; pos; pos = pos->rstat_flush_next) {
 			if (is_self) {
@@ -434,6 +467,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 			} else
 				pos->ss->css_rstat_flush(pos, cpu);
 		}
+		write_seqcount_end(&backlog->seq);
 		__css_rstat_unlock(css, cpu);
 		if (!cond_resched())
 			cpu_relax();
@@ -530,14 +564,18 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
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
-- 
2.20.1
