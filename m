Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434187;
	b=d52/eF9y+42m+iVbOejKMFJ9OyLb8xqVzwydedtOxHS544fnINdlOW8P5OyUamFA4ap/
	 heSVUfLb4Uyiq5Ix5cSybnBJ0J+1bkO66UkaN7lT9LNrpPfGDTWxjK0huKVMkOpu3UlVO
	 2tH3PhwMQPaEPLdhPDl8RvOaujF5CMcY+0rcmbSyzE5TpQf//4eFWkFpQeD16fTMElmdB
	 UfKcjpqsk0eRUS/Rndyd6rhjML8zYi3ao5DezvAQ3PudYvIlIFyLZdr7p2KdFbQjsur6D
	 TEXGB7a5h9FDtudx1lUjxevQfjzSSzR4T4ns5c4fzxoVfEvlEUClbVsaCKtEZuLwOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434187;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:References:In-Reply-To:
	 X-Lms-Return-Path:From:Subject:Content-Transfer-Encoding:X-Mailer:
	 Content-Type:X-Original-From:To:Message-Id:Mime-Version;
	bh=z2gnyVj0rAadu4zdpxrmv8CYfG0WWjErSpjOiqOaGPQ=;
	b=AldCL8QlS1wtD5ZHFHbOASUyoEkitmvhkRIGnbfw80rB6IoBAZptdwM12YjwHY7zOgHC
	 LigwSFPL+xoyfnEgkPYF4DcvxDuklHdUIJbKEZlmVQaMmxI+hZn9JECFjlTb5rTffFbmW
	 VvymqCXbMokCSqExVUCLrrPCQqZ/7mnxH+b612nchWjEQ18p8O/atCojYSYOj000odbBa
	 9qs/04W4pxKhiMrBLkdaL7Yiu5yJGfwmV2LBEy3wzdAtjMGDCaBk+NfKgbbPLSSXAg9BX
	 9qS/Ho+ZakD4CYHzRWkRxlI2CzRV5oh1jufeg5v491yNcb2vX5SLpxalZnLFjFp4KGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WNsZqlpB;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2B9606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WNsZqlpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434182; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=z2gnyVj0rAadu4zdpxrmv8CYfG0WWjErSpjOiqOaGPQ=;
 b=WNsZqlpBM+uuVIqjhmJHNxsQa8RQMfwbHHtXt6cm8+HqmKw8HCKZgjyExaJWoCOuscIhwo
 MeBdUwfAuV8nJlW/pCteV/US9sO4Z0EzFnjl4z13ftihuOlQqWw5TVxzjhgkse4XfgW0O7
 E1sUhVDHZxMBmUJHsW/lMHDsmjs0uCOPbK5GSJxkbacXViJ0InAUxqRgMAfccAfX8Kr+rn
 Z1umHlygIm84o5UP4HW4smTTzML9A8TOXKLoHPdjap9E4I5tfpYDasHgwy8dLNu4feFiGc
 gZFQludznNalXHXdIllQrkgYjO2iZRXQ8q7MKuQQq/8b90nB8n/FXLCPk7sE9w==
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Wed, 16 Dec 2026 23:15:12 +0800
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b22ab44+aba5be+vger.kernel.org+zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [RFC PATCH 3/6] cgroup/rstat: Use per-CPU locks for base rstat flushes
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Message-Id: <864ac9a4892ca2087700f44b725b5e89c9fac48c.1797406441.git.zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Reading cpu.stat in a non-root cgroup requires taking rstat_base_lock
once for each possible CPU. The lock is dropped between CPUs to bound
the time spent with interrupts disabled.

Readers of unrelated cgroups contend on this lock even when flushing
different CPUs. The update tree, flush list and subtree totals are all
per-CPU. Even propagation to the parent updates only the parent's
total for the CPU being flushed.

Use a separate base lock for each possible CPU, indexed by the CPU
whose backlog is being drained. Hold it while processing the update
tree, propagating the deltas and sampling the subtree total. This
also covers pending updates on CPUs that have gone offline.

BPF programs attached to bpf_rstat_flush() can update a shared parent
counter without atomic operations. Preserve mutual exclusion across
CPUs by taking a separate global lock around each callback.

Flushing subtrees with many active descendants can still cause
contention on this lock even when no BPF program is attached.

On a two-socket system with 240 logical CPUs, readers sampled cpu.stat
for 48 cgroups about every 100 ms. Each cgroup ran four busy tasks on a
disjoint set of four CPUs. No BPF program was attached to the hook.

The table shows the median time to read all 48 files. A single reader
has to access a separate lock cache line for each CPU and sum the
per-CPU totals without benefiting from reduced lock contention.

    Readers    Global totals and lock    Per-CPU totals and locks
          1                  1.003 ms                    1.273 ms
          4                  4.602 ms                    0.674 ms
         16                  4.082 ms                    0.262 ms

A second test used 1024 cgroups. Each cgroup had a quota of two CPUs
and could run on four randomly chosen CPUs. Each of its two threads
used about 500 us of CPU time every 20 ms.

Each reader repeatedly scanned all 1024 cpu.stat files using its
own file descriptors. The table shows total reads per second across
all readers, using the median of three 3-second runs.

    Readers    Global totals and lock    Per-CPU totals and locks
          1                    32,334                      29,780
          2                    15,239                      35,248
          4                    10,261                      68,369
          8                    10,839                     134,516
         16                    11,340                     266,875

With 16 readers each scheduled to scan all 1024 files once a second,
the median time for all readers to finish fell from 1.49 s to 64 ms.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/trace/events/cgroup.h |  2 +-
 kernel/cgroup/rstat.c         | 36 ++++++++++++++++++++++++-----------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/trace/events/cgroup.h b/include/trace/events/cgroup.h
index b736da06340a..091bb00ff03e 100644
--- a/include/trace/events/cgroup.h
+++ b/include/trace/events/cgroup.h
@@ -233,7 +233,7 @@ DECLARE_EVENT_CLASS(cgroup_rstat,
 
 /*
  * Related to locks:
- * global rstat_base_lock for base stats
+ * per-CPU rstat_base_lock for base stats
  * cgroup_subsys::rstat_ss_lock for subsystem stats
  */
 DEFINE_EVENT(cgroup_rstat, cgroup_rstat_lock_contended,
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 4455aec83a8a..8802b13aed10 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -10,7 +10,9 @@
 
 #include <trace/events/cgroup.h>
 
-static DEFINE_SPINLOCK(rstat_base_lock);
+/* Indexed by the CPU being drained, including offline CPUs. */
+static DEFINE_PER_CPU_SHARED_ALIGNED(spinlock_t, rstat_base_lock);
+static DEFINE_SPINLOCK(rstat_bpf_lock);
 static DEFINE_PER_CPU(struct llist_head, rstat_backlog_list);
 
 static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu);
@@ -54,12 +56,12 @@ css_rstat_flush_link(struct cgroup_subsys_state *css, int cpu)
 	return &cgroup_rstat_base_cpu(css->cgroup, cpu)->flush_next;
 }
 
-static spinlock_t *ss_rstat_lock(struct cgroup_subsys *ss)
+static spinlock_t *ss_rstat_lock(struct cgroup_subsys *ss, int cpu)
 {
 	if (ss)
 		return &ss->rstat_ss_lock;
 
-	return &rstat_base_lock;
+	return per_cpu_ptr(&rstat_base_lock, cpu);
 }
 
 static inline struct llist_head *ss_lhead_cpu(struct cgroup_subsys *ss, int cpu)
@@ -235,7 +237,7 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	 * here as the flush list is being constructed to when
 	 * it is consumed later in css_rstat_flush_stats().
 	 */
-	lockdep_assert_held(ss_rstat_lock(head->ss));
+	lockdep_assert_held(ss_rstat_lock(head->ss, cpu));
 	*css_rstat_flush_link(child, cpu) = NULL;
 
 	/*
@@ -376,17 +378,18 @@ __bpf_hook_end();
  *
  * This makes it easier to diagnose locking issues and contention in
  * production environments.  The parameter @cpu_in_loop indicates the
- * CPU from which data is being collected.
+ * CPU from which data is being collected. For base stats, it also
+ * selects the per-CPU lock.
  */
 static inline void __css_rstat_lock(struct cgroup_subsys_state *css,
 		int cpu_in_loop)
-	__acquires(ss_rstat_lock(css->ss))
+	__acquires(ss_rstat_lock(css->ss, cpu_in_loop))
 {
 	struct cgroup *cgrp = css->cgroup;
 	spinlock_t *lock;
 	bool contended;
 
-	lock = ss_rstat_lock(css->ss);
+	lock = ss_rstat_lock(css->ss, cpu_in_loop);
 	contended = !spin_trylock_irq(lock);
 	if (contended) {
 		trace_cgroup_rstat_lock_contended(cgrp, cpu_in_loop, contended);
@@ -397,12 +400,12 @@ static inline void __css_rstat_lock(struct cgroup_subsys_state *css,
 
 static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 				      int cpu_in_loop)
-	__releases(ss_rstat_lock(css->ss))
+	__releases(ss_rstat_lock(css->ss, cpu_in_loop))
 {
 	struct cgroup *cgrp = css->cgroup;
 	spinlock_t *lock;
 
-	lock = ss_rstat_lock(css->ss);
+	lock = ss_rstat_lock(css->ss, cpu_in_loop);
 	trace_cgroup_rstat_unlock(cgrp, cpu_in_loop, false);
 	spin_unlock_irq(lock);
 }
@@ -435,10 +438,18 @@ static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
 		for (; pos; pos = *css_rstat_flush_link(pos, cpu)) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
+
+				/*
+				 * Concurrent BPF callbacks could lose
+				 * updates to shared counters.
+				 */
+				spin_lock(&rstat_bpf_lock);
 				bpf_rstat_flush(pos->cgroup,
 						cgroup_parent(pos->cgroup), cpu);
-			} else
+				spin_unlock(&rstat_bpf_lock);
+			} else {
 				pos->ss->css_rstat_flush(pos, cpu);
+			}
 		}
 
 		/*
@@ -568,9 +579,12 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
 		ss->lhead = alloc_percpu(struct llist_head);
 		if (!ss->lhead)
 			return -ENOMEM;
+		spin_lock_init(&ss->rstat_ss_lock);
+	} else {
+		for_each_possible_cpu(cpu)
+			spin_lock_init(per_cpu_ptr(&rstat_base_lock, cpu));
 	}
 
-	spin_lock_init(ss_rstat_lock(ss));
 	for_each_possible_cpu(cpu)
 		init_llist_head(ss_lhead_cpu(ss, cpu));
 
-- 
2.20.1
