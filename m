Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909480;
	b=ITKVl1C5mVu3YwIKjo8AxDJOnKNxLAnjchFWIKuz06QQExifRQt7JanxhrO3A32cIU8b
	 WwPNW/+d8U6xGrh4JdsYp/SgDHr7uksjukDg/v4nt9DPywbo6vFDSKnXsdBI2Ufjki4mY
	 219T3VE0yZTjqpjfwE+9gRb3g9IeSCzIFBmJKu4qPfT96ssmRjVlAJZXYJs80d6c3y3DL
	 E7CmeD5dHLEfzdjfPkBDK4uMdXKINrKzMk5VJg3ZjoQp3qk+xRED77gMYLIDivKur+ezJ
	 3CRi9KQ8Pryf2ptRMY0UlUVw7Jns5Hr4BL3QbQVeR9Ra3Qg30I7UPgdgiNRt8GznSpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909480;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Content-Transfer-Encoding:
	 X-Original-From:Message-Id:Mime-Version:Content-Type:To:Cc:Date:
	 X-Lms-Return-Path;
	bh=S6LwTrNtFPJGQe2zb8jBAfaU1sgAWQxn9/YeCYNj9AU=;
	b=fMZriTHTVWLolXGHBFLzs/DbAoJgaLoEEqmzlE6pOeNSS9r9HnIc0kZpeO8oN3dOf31D
	 uuconbDqp/ZpxQCfF0GcYQSZfAQDSboDFSJjz7w9HYG22TLZAu/vKiF62AkNBv9GbSSoV
	 kJDKUvNJWhw08Lzqf1owKiHqoiuSN+3+nsAsdSUQK2GJw+jEd7UgrBejnVk4pPQoDwKRf
	 uGfubioACVWvVQv+c0mM4UzlDoZxR+xOMtT3TC/GYhUgM9bpNFduSUWS9USamBHh2sjrV
	 P0qr13Mn8rABUEyzLztC4OzmoHmvKhtFoKhuXOdod2+4MYLdo0U0WZW4ubyA233rKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="Ak8f4LU/";
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D960A2628
	for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 03:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6D960A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Ak8f4LU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909473; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=S6LwTrNtFPJGQe2zb8jBAfaU1sgAWQxn9/YeCYNj9AU=;
 b=Ak8f4LU/qh+snrrup7EzqPm+vVXRaNAcwIxVxNImOND0VVHGGCUp/pPESWsLYGo1sq3m0Q
 DPPVD0hYW3vNfZc6xbxgYklbwZoo+bGNz3j+yhy2rylS87QGsNsyYpYEt0UO3rkUdmYqEO
 XOfhIg7dHHAWRLLgenKMHZAwfu643L4HoM8ulbGVuqFmb6oAp+BadLgMwr11fLlPwSEpVW
 dWUYOQFojxI3hEq0mLPsTaa9ia9D4+ujuqfT/k4f138/kWF4K1LCTksj9PMA6Yg5i2NHmo
 7jVgKyPWt4aNpoG2rONGDuycjA2oQn/58RlKT57FeN1A12fuvvTrX1asKK+uBQ==
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH] memcg, writeback: decouple foreign writeback from mem_cgroup_css_free()
Content-Transfer-Encoding: 7bit
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Message-Id: <20261222111737.1276827-1-maxing.lan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Tejun Heo" <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Andrew Morton" <akpm@linux-foundation.org>
Cc: "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Roman Gushchin" <roman.gushchin@linux.dev>, 
	"Michal Hocko" <mhocko@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	<cgroups@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Date: Tue, 22 Dec 2026 11:17:37 +0800
X-Lms-Return-Path: <lba+26b29ebdf+ac61e6+vger.kernel.org+maxing.lan@bytedance.com>

mem_cgroup_css_free() runs on cgroup_free_wq (WQ_PERCPU, max_active=1),
where it waits in wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL)
solely so in-flight foreign wb_writeback_work items will not dereference
memcg->cgwb_frn[i].done after mem_cgroup_free().  When the target block
device is slow, throttled, or stalled, this head-of-line blocks that
CPU's cgroup_free queue (and across CPUs under multi-cgroup churn,
stalls multiple per-CPU queues simultaneously), delaying teardown for
unrelated cgroups.

Offloading wb_wait_for_completion() to an unbound workqueue would still
tie up kworker threads and pin dying mem_cgroup structures (along with
their per-CPU and per-node allocations) for the duration of slow target
I/O, while pinning memcg->css would also delay css_release_work_fn() and
mem_cgroup_css_released().  Coalescing foreign flushes on the target wb
would require redesigning target-side writeback scheduling and ordering.

Instead, allow a heap-allocated struct wb_completion to free itself once
all work items referencing it finish, keeping struct wb_writeback_work,
wb_queue_work(), and cgroup_writeback_by_id() unchanged:

  - Under CONFIG_CGROUP_WRITEBACK, add paired
    wb_completion_alloc_async() (allocating a heap wb_completion with
    waitq == NULL and cnt == 1) and wb_completion_put(), keeping both
    allocation and kfree() encapsulated inside fs/fs-writeback.c
    without exposing a stack-unsafe initializer macro.  In
    finish_writeback_work(), when atomic_dec_and_test(&done->cnt)
    reaches 0 and waitq is NULL, free @done via kfree().  Guard
    wb_wait_for_completion() and wb_completion_put() with
    WARN_ON_ONCE() against mixing waited and non-waited completions,
    update wb_wait_for_completion()'s @bdi kernel-doc now that the
    sole NULL caller is gone, and explicitly check work->done->waitq
    in writeback_sb_inodes() before progress wakeups.

  - Change memcg_cgwb_frn.done to a pointer allocated lazily per slot
    in mem_cgroup_flush_foreign() via
    wb_completion_alloc_async(GFP_NOWAIT) and try_cmpxchg_release()
    (re-reading frn->done on allocation failure and continuing to
    remaining slots, leaving frn->at intact so subsequent
    balance_dirty_pages() passes can retry), and remove
    memcg_cgwb_frn_waitq.  Replace wb_wait_for_completion() in
    mem_cgroup_css_free() with
    wb_completion_put(memcg->cgwb_frn[i].done).  On x86_64 (LOCKDEP=n),
    struct mem_cgroup shrinks from 1600 B to 1472 B; memcgs that never
    flush foreign writeback allocate 0 extra objects, while a memcg
    that uses all 4 slots allocates 4 * 32 B (128 B total, kept until
    mem_cgroup_css_free()).

Lifetime and tradeoffs: mem_cgroup_flush_foreign() runs while the
issuing wb pins memcg->css, and
mem_cgroup_track_foreign_dirty_slowpath() runs under rcu_read_lock() in
mem_cgroup_track_foreign_dirty(), whereas mem_cgroup_css_free() runs
only after css release and a call_rcu() grace period (so no concurrent
writers remain when mem_cgroup_css_free() reads
memcg->cgwb_frn[i].done).  Each queued work increments done->cnt in
wb_queue_work() and decrements it in finish_writeback_work(), so
done->cnt cannot reach 0 until both mem_cgroup_css_free() drops the
initial reference and the last in-flight work finishes.  Removing the
mem_cgroup_css_free() wait also means source cgroup recycling is no
longer slowed by a stalled target device, so pending WB_SYNC_NONE
foreign works and their 32 B wb_completion objects remain queued on the
target wb until target writeback progresses (wb_shutdown() likewise
drains queued works via flush_delayed_work()), rather than blocking
cgroup_free_wq and pinning dying mem_cgroup objects.

Tested in 4-vCPU KVM on next-20261221 (scsi_debug, ext4, cgroup v2;
base -> patched):
  - 4-CPU dying-memcg storm (64 foreign-flushing + unrelated fast dying
    cgroups on throttled target): unrelated dying cgroups cgroup_free_wq
    queue-to-exec p99 29418.0 -> 0.51 ms (max 29420.0 -> 0.51 ms; base
    paired 192 works within the capture window while patched completed
    all 256), rmdir drain 24196 -> 466 ms, peak blocked
    wb_wait_for_completion() kworkers 4 -> 0; single-CPU HoL p99
    557.5 -> 0.89 ms (n=353/400).
  - Umount with active foreign flushes (source memcg css_free completed
    2.49 s before the last writeback_written event) completes cleanly
    (27/27 foreign works written).
  - 0 errors and kmemleak=0 B across all 4 KVM suites under KASAN +
    LOCKDEP + PROVE_LOCKING + kmemleak; 0 KCSAN reports in
    memcg_cgwb_frn_get_done, wb_completion_alloc_async/put,
    finish_writeback_work, and mem_cgroup_css_free under KCSAN_STRICT.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/fs-writeback.c                | 57 ++++++++++++++++++++++++++++----
 include/linux/backing-dev-defs.h |  2 +-
 include/linux/backing-dev.h      |  4 +++
 include/linux/memcontrol.h       |  2 +-
 mm/memcontrol.c                  | 55 ++++++++++++++++++++++--------
 5 files changed, 98 insertions(+), 22 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894..440bac745 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -171,9 +171,13 @@ static void finish_writeback_work(struct wb_writeback_work *work)
 	if (done) {
 		wait_queue_head_t *waitq = done->waitq;
 
-		/* @done can't be accessed after the following dec */
-		if (atomic_dec_and_test(&done->cnt))
-			wake_up_all(waitq);
+		/* @done can't be accessed after dec unless we own the kfree */
+		if (atomic_dec_and_test(&done->cnt)) {
+			if (waitq)
+				wake_up_all(waitq);
+			else
+				kfree(done);
+		}
 	}
 }
 
@@ -216,7 +220,7 @@ static bool wb_wait_for_completion_cb(struct wb_completion *done,
 /**
  * wb_wait_for_completion - wait for completion of bdi_writeback_works
  * @done: target wb_completion
- * @bdi: bdi work items were issued to, NULL for the memcg foreign flushes
+ * @bdi: bdi work items were issued to
  *
  * Wait for one or more work items issued to @bdi with their ->done field
  * set to @done, which should have been initialized with
@@ -229,6 +233,8 @@ void wb_wait_for_completion(struct wb_completion *done,
 {
 	unsigned long timeout, waited;
 
+	if (WARN_ON_ONCE(!done->waitq))
+		return;
 	done->wait_start = jiffies;
 	atomic_dec(&done->cnt);		/* put down the initial count */
 	wait_event(*done->waitq, wb_wait_for_completion_cb(done, bdi));
@@ -243,6 +249,44 @@ void wb_wait_for_completion(struct wb_completion *done,
 
 #ifdef CONFIG_CGROUP_WRITEBACK
 
+/**
+ * wb_completion_alloc_async - allocate a non-waited, self-freeing wb_completion
+ * @gfp: allocation flags
+ *
+ * Allocate a heap wb_completion with waitq == NULL and initial cnt == 1.
+ * The caller owns the initial reference and releases it via
+ * wb_completion_put() instead of wb_wait_for_completion(); the object is
+ * freed automatically once both the initial reference and all queued work
+ * items referencing it have completed.
+ *
+ * Return: pointer to the allocated wb_completion, or NULL on allocation failure.
+ */
+struct wb_completion *wb_completion_alloc_async(gfp_t gfp)
+{
+	struct wb_completion *done = kmalloc_obj(*done, gfp);
+
+	if (done)
+		*done = __WB_COMPLETION_INIT(NULL);
+	return done;
+}
+
+/**
+ * wb_completion_put - drop the initial reference on an async wb_completion
+ * @done: target wb_completion allocated by wb_completion_alloc_async()
+ *
+ * Release the caller's initial reference on a non-waited wb_completion
+ * (waitq == NULL).  If no work items are in flight, @done is freed
+ * immediately; otherwise, the last finish_writeback_work() frees it upon
+ * completion.
+ */
+void wb_completion_put(struct wb_completion *done)
+{
+	if (!done || WARN_ON_ONCE(done->waitq))
+		return;
+	if (atomic_dec_and_test(&done->cnt))
+		kfree(done);
+}
+
 /*
  * Parameters for foreign inode detection, see wbc_detach_inode() to see
  * how they're used.
@@ -2228,8 +2272,9 @@ static long writeback_sb_inodes(struct super_block *sb,
 		__writeback_single_inode(inode, &wbc);
 
 		/* Report progress to inform the hung task detector of the progress. */
-		if (work->done && work->done->progress_stamp && timeout &&
-		   (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
+		if (work->done && work->done->waitq &&
+		    work->done->progress_stamp && timeout &&
+		    (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
 			wake_up_all(work->done->waitq);
 
 		wbc_detach_inode(&wbc);
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 7713fd60c..a7e8918d2 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -64,7 +64,7 @@ enum wb_reason {
 
 struct wb_completion {
 	atomic_t		cnt;
-	wait_queue_head_t	*waitq;
+	wait_queue_head_t	*waitq;	/* NULL: async, kfree() when cnt == 0 */
 	unsigned long progress_stamp;	/* The jiffies when slow progress is detected */
 	unsigned long wait_start;	/* The jiffies when waiting for the writeback work to finish */
 };
diff --git a/include/linux/backing-dev.h b/include/linux/backing-dev.h
index a021b12ff..a8eaa849d 100644
--- a/include/linux/backing-dev.h
+++ b/include/linux/backing-dev.h
@@ -41,6 +41,10 @@ void wb_workfn(struct work_struct *work);
 
 void wb_wait_for_completion(struct wb_completion *done,
 			    struct backing_dev_info *bdi);
+#ifdef CONFIG_CGROUP_WRITEBACK
+struct wb_completion *wb_completion_alloc_async(gfp_t gfp);
+void wb_completion_put(struct wb_completion *done);
+#endif
 
 extern spinlock_t bdi_lock;
 extern struct list_head bdi_list;
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index caef9f40c..045c331d9 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -174,7 +174,7 @@ struct memcg_cgwb_frn {
 	u64 bdi_id;			/* bdi->id of the foreign inode */
 	int memcg_id;			/* memcg->css.id of foreign inode */
 	u64 at;				/* jiffies_64 at the time of dirtying */
-	struct wb_completion done;	/* tracks in-flight foreign writebacks */
+	struct wb_completion *done;	/* tracks in-flight foreign writebacks */
 };
 
 /*
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c..8dc5488ff 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -101,10 +101,6 @@ static struct workqueue_struct *memcg_wq __ro_after_init;
 static struct kmem_cache *memcg_cachep;
 static struct kmem_cache *memcg_pn_cachep;
 
-#ifdef CONFIG_CGROUP_WRITEBACK
-static DECLARE_WAIT_QUEUE_HEAD(memcg_cgwb_frn_waitq);
-#endif
-
 static inline bool task_is_dying(void)
 {
 	return tsk_is_oom_victim(current) || fatal_signal_pending(current) ||
@@ -4005,6 +4001,31 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
  * As being wrong occasionally doesn't matter, updates and accesses to the
  * records are lockless and racy.
  */
+static struct wb_completion *
+memcg_cgwb_frn_get_done(struct memcg_cgwb_frn *frn)
+{
+	struct wb_completion *done = READ_ONCE(frn->done);
+	struct wb_completion *new;
+
+	if (likely(done))
+		return done;
+
+	new = wb_completion_alloc_async(GFP_NOWAIT);
+	if (!new)
+		return READ_ONCE(frn->done);
+
+	/*
+	 * Release-publish the initialized wb_completion; readers rely on
+	 * address dependency from READ_ONCE(frn->done).
+	 */
+	if (try_cmpxchg_release(&frn->done, &done, new))
+		return new;
+
+	wb_completion_put(new);
+	/* Re-read via READ_ONCE() to preserve address dependency on loss. */
+	return READ_ONCE(frn->done);
+}
+
 void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 					     struct bdi_writeback *wb)
 {
@@ -4023,12 +4044,15 @@ void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 	 * written out.
 	 */
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++) {
+		struct wb_completion *done;
+
 		frn = &memcg->cgwb_frn[i];
 		if (frn->bdi_id == wb->bdi->id &&
 		    frn->memcg_id == wb->memcg_css->id)
 			break;
+		done = READ_ONCE(frn->done);
 		if (time_before64(frn->at, oldest_at) &&
-		    atomic_read(&frn->done.cnt) == 1) {
+		    (!done || atomic_read(&done->cnt) == 1)) {
 			oldest = i;
 			oldest_at = frn->at;
 		}
@@ -4067,6 +4091,7 @@ void mem_cgroup_flush_foreign(struct bdi_writeback *wb)
 
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++) {
 		struct memcg_cgwb_frn *frn = &memcg->cgwb_frn[i];
+		struct wb_completion *done;
 
 		/*
 		 * If the record is older than dirty_expire_interval,
@@ -4074,13 +4099,18 @@ void mem_cgroup_flush_foreign(struct bdi_writeback *wb)
 		 * off again.  Also, don't start a new one if there's
 		 * already one in flight.
 		 */
-		if (time_after64(frn->at, now - intv) &&
-		    atomic_read(&frn->done.cnt) == 1) {
+		if (!time_after64(frn->at, now - intv))
+			continue;
+
+		done = memcg_cgwb_frn_get_done(frn);
+		if (!done)
+			continue;
+
+		if (atomic_read(&done->cnt) == 1) {
 			frn->at = 0;
 			trace_flush_foreign(wb, frn->bdi_id, frn->memcg_id);
 			cgroup_writeback_by_id(frn->bdi_id, frn->memcg_id,
-					       WB_REASON_FOREIGN_FLUSH,
-					       &frn->done);
+					       WB_REASON_FOREIGN_FLUSH, done);
 		}
 	}
 }
@@ -4314,7 +4344,6 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	struct memcg_vmstats_percpu __percpu *pstatc_pcpu;
 	struct mem_cgroup *memcg;
 	int node, cpu;
-	int __maybe_unused i;
 	long error;
 
 	memcg = kmem_cache_zalloc(memcg_cachep, GFP_KERNEL);
@@ -4370,9 +4399,6 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	memcg1_memcg_init(memcg);
 #ifdef CONFIG_CGROUP_WRITEBACK
 	INIT_LIST_HEAD(&memcg->cgwb_list);
-	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++)
-		memcg->cgwb_frn[i].done =
-			__WB_COMPLETION_INIT(&memcg_cgwb_frn_waitq);
 #endif
 	lru_gen_init_memcg(memcg);
 	return memcg;
@@ -4556,8 +4582,9 @@ static void mem_cgroup_css_free(struct cgroup_subsys_state *css)
 	int __maybe_unused i;
 
 #ifdef CONFIG_CGROUP_WRITEBACK
+	/* No concurrent writers remain after css release and call_rcu(). */
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++)
-		wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL);
+		wb_completion_put(memcg->cgwb_frn[i].done);
 #endif
 	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !cgroup_memory_nosocket)
 		static_branch_dec(&memcg_sockets_enabled_key);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.5
