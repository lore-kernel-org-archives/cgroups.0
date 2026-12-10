Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908755;
	b=FOUmMWbzkq2R0X8r4E8HivTK9GlJnGD71h7PpF6DzF+vCFXssD4ahcdm7Z4u00gTnD1y
	 7jJ2zwTpNkqRfBN+Gnrpj3+fy+1QmUBnqjJG9pWXfuRM+KKMHjy3l2iT2EiSGf5KVtQWo
	 Amff1mnRte5+HMCiysJm72xOQufi0H9CUrRiGHq49NI6kaBFwmjTxsBMAer/tNAAz/ItG
	 VxWXl4GanCMy2/GoFdOIevMx5xb/hGLOUV0YqOvbQnw8W7DC+me8D/HN4uBJ6+SS6aw0u
	 EOF9D628uA/mApgZMOlVIPYtxUDt1m+lMaOmrNxKGgFSb7IcDa+r0dO648NCsBg+PfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908755;
	h=DMARC-Filter:DKIM-Signature:To:From:X-Lms-Return-Path:Message-Id:
	 In-Reply-To:Content-Transfer-Encoding:X-Mailer:Subject:Mime-Version:
	 References:X-Original-From:Cc:Date:Content-Type;
	bh=iESCLBItDBRNXgWDYhJMBZmtNRUDPx85PvnssD+Tl/o=;
	b=ELGUfYdwkUlqBBoSmTqz69a5v8Uqzh59PF5rNLQhCGWcgh5fYvyEOwDpYcu802fXV7xF
	 9CfL3ZXpxSZDVME7J24HeYxNWReGiupDxHZrkByRdFwhxrzOZXEfu/5MCLZZgFLxL4KCV
	 D4DHHSP5SE5BFC/WhkVbmmCJEuX86mhN6ZperfgunwqlL03ZCFzfUisJ+aE+ImxVRlZAS
	 40Q3wa3LdC6o7889Jot3wI8LewOA3XK7eBk1vVTBApkj/eNDdrxNZLeGRMD4KpNF/nyf9
	 CcUtiiiaMWv4g3EwG2DPMTw268uqRI7OgqHpW9Ty235kjDbLs2V4OhT0OEMiREK803w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V667druD;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C340A606A32D
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 13:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C340A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V667druD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796908750; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=iESCLBItDBRNXgWDYhJMBZmtNRUDPx85PvnssD+Tl/o=;
 b=V667druD3U4V42uvZwKZc2wOJl/7oOHwTDzh3Sf9xfENRDg4rYUgmVxd1Sff8cXM3qRf3F
 jlzypsBURTp3IdEwQQZX5YRz+olA4DOW3mQGgXhdrapPkpnZXqqwjM5Z8M9Yvqav/pc8x5
 ZL5eeQVlzWFAHgh5031KG5GoBMuXRxabFEEX9i8u6fX06GKJDMis40C2NdCOZCvvKodXWL
 we3Kg69o4Hy7GXaGgvms49232KPMJP8W+X+ZyJ0HR+VRI2eaNW2nWxUJqZyPIkXpfisAlo
 wBkzXdJhgY6MMbXwEpT3JlJLvzOc/4MX4C+5jERm/gipAPNxvyrrMC8W9XM7PA==
To: "Tejun Heo" <tj@kernel.org>, "Jens Axboe" <axboe@kernel.dk>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b1aa6cc+377e63+vger.kernel.org+changfengnan@bytedance.com>
Message-Id: <e70bee24534d3ee5a0ae4b19db72e8cf8ba03ea5.1796907506.git.changfengnan@bytedance.com>
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
Subject: [PATCH v2 2/4] blk-cgroup: unify bio blkg lookup into a single RCU path
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796907506.git.changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Yu Kuai" <yukuai@fygo.io>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"Nilay Shroff" <nilay@linux.ibm.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, <linux-block@vger.kernel.org>, 
	<cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Date: Thu, 10 Dec 2026 13:18:16 +0000
Content-Type: text/plain; charset=UTF-8

In bio_associate_blkg(), looking up an existing blkg for a fresh bio
currently takes a temporary css_tryget_online() / css_put() pair and
enters multiple RCU read sections across bio_associate_blkg(),
bio_associate_blkg_from_css(), blkg_tryget_closest(), and blkg_tryget()
(or blkg_get() for root).  With PREEMPT_RCU, where rcu_read_lock() and
rcu_read_unlock() are out-of-line calls, that is a noticeable share of
the per-bio cost.

Restructure blkg_tryget_closest() in place to take a non-NULL struct
blkcg * and handle both root and non-root lookups under the caller's
single rcu_read_lock() using percpu_ref_tryget_live_rcu(), moving
q->queue_lock acquisition into blkg_lookup_create() (whose sole caller
is blkg_tryget_closest()) and removing blkg_lookup_tryget().  Mark
blkg_tryget_closest() __always_inline and blkg_lookup_create() noinline
so the lookup fast path stays inline in bio_associate_blkg() while
keeping creation and queue_lock handling out of line.  Using
percpu_ref_tryget_live_rcu() instead of blkg_tryget() / blkg_get() also
skips a dying blkg in favor of its parent and avoids dereferencing a
NULL root_blkg during teardown.  Both bio_associate_blkg() and
bio_associate_blkg_from_css() share this single path.  RCU keeps css
alive during lookup and creation (blkg_alloc() still enforces
css_tryget_online()), and once referenced the blkg itself pins the css,
so bio_associate_blkg() no longer needs a temporary css reference.  For
a dying non-root css in bio_associate_blkg(), fall back to &blkcg_root
as before while leaving bio_associate_blkg_from_css() free to look up
dying writeback cgroups.

Single-CPU t/io_uring 4K random reads pinned to one CPU on NVMe SSDs,
PREEMPT_RCU, active cgroups (blkcg_active_key enabled), IOPS and
instructions/IO against v7.4-rc4:

                    non-root cgroup               root cgroup
                     cgroup v1     cgroup v2       cgroup v1    cgroup v2
  raw bdev, polled  +5.7% (-199)  +3.9% (-186)    +1.3% (-75)  +0.6% (-68)
  raw bdev, IRQ     +3.6% (-172)  +3.6% (-170)    +1.2% (-79)  +1.3% (-71)
  ext4, polled      +4.6% (-195)  +4.4% (-187)    +1.4% (-68)  +1.0% (-74)
  xfs, polled       +2.9% (-186)  +2.3% (-176)    +0.5% (-72)  -0.3% (-66)

(Measured directly against patch 1 on cgroup v2, that is +3.2% to +7.3%
and 176-210 fewer insn/IO in a non-root cgroup.)

Profile of the raw bdev polled case, self % of cycles on the test CPU,
v7.4-rc4 -> patch 2 (one perf record run each, "-" is not in the
profile):

                                       non-root cgroup
                                  cgroup v1        cgroup v2
  __rcu_read_unlock              2.77 -> 1.46     2.48 -> 1.24
  __rcu_read_lock                1.27 -> 0.68     1.32 -> 0.59
  bio_associate_blkg             1.02 -> 0.89     1.04 -> 0.92
  bio_associate_blkg_from_css    1.06 ->    -     1.11 ->    -

                                         root cgroup
                                  cgroup v1        cgroup v2
  __rcu_read_unlock              1.54 -> 1.22     1.61 -> 1.30
  __rcu_read_lock                0.70 -> 0.71     0.82 -> 0.61
  bio_associate_blkg             0.62 -> 0.76     0.69 -> 0.73
  bio_associate_blkg_from_css    0.80 ->    -     0.72 ->    -

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-cgroup.c | 106 ++++++++++++++++++---------------------------
 1 file changed, 41 insertions(+), 65 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index d5456eb9517ff..b588415779499 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -486,22 +486,23 @@ static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk *disk,
  * Returns the blkg or the closest blkg if blkg_create() fails as it walks
  * down from root.
  */
-static struct blkcg_gq *blkg_lookup_create(struct blkcg *blkcg,
-		struct gendisk *disk)
+static noinline struct blkcg_gq *
+blkg_lookup_create(struct blkcg *blkcg, struct gendisk *disk)
 {
 	struct request_queue *q = disk->queue;
 	struct blkcg_gq *blkg;
+	unsigned long flags;
 
-	rcu_read_lock();
+	lockdep_assert_in_rcu_read_lock();
+
+	spin_lock_irqsave(&q->queue_lock, flags);
 	blkg = blkg_lookup(blkcg, q);
 	if (blkg) {
 		if (blkcg != &blkcg_root &&
-		    blkg != rcu_dereference(blkcg->blkg_hint))
+		    blkg != rcu_access_pointer(blkcg->blkg_hint))
 			rcu_assign_pointer(blkcg->blkg_hint, blkg);
-		rcu_read_unlock();
-		return blkg;
+		goto out_unlock;
 	}
-	rcu_read_unlock();
 
 	/*
 	 * Create blkgs walking down from blkcg_root to @blkcg, so that all
@@ -533,6 +534,8 @@ static struct blkcg_gq *blkg_lookup_create(struct blkcg *blkcg,
 			break;
 	}
 
+out_unlock:
+	spin_unlock_irqrestore(&q->queue_lock, flags);
 	return blkg;
 }
 
@@ -2098,53 +2101,29 @@ void blkcg_add_delay(struct blkcg_gq *blkg, u64 now, u64 delta)
 	atomic64_add(delta, &blkg->delay_nsec);
 }
 
-static inline struct blkcg_gq *blkg_lookup_tryget(struct blkcg_gq *blkg)
-{
-retry:
-	if (blkg_tryget(blkg))
-		return blkg;
-
-	blkg = blkg->parent;
-	if (blkg)
-		goto retry;
-
-	return NULL;
-}
 /**
- * blkg_tryget_closest - try and get a blkg ref on the closet blkg
+ * blkg_tryget_closest - try and get a blkg ref on the closest blkg
  * @bio: target bio
- * @css: target css
+ * @blkcg: target blkcg
  *
- * As the failure mode here is to walk up the blkg tree, this ensure that the
- * blkg->parent pointers are always valid.  This returns the blkg that it ended
- * up taking a reference on or %NULL if no reference was taken.
+ * Look up (or create) the blkg for (@blkcg, @bio) and take a live reference on
+ * it or the closest live ancestor.  Must be called under rcu_read_lock().
+ * Returns the blkg that it ended up taking a reference on or %NULL.
  */
-static inline struct blkcg_gq *blkg_tryget_closest(struct bio *bio,
-		struct cgroup_subsys_state *css)
+static __always_inline struct blkcg_gq *
+blkg_tryget_closest(struct bio *bio, struct blkcg *blkcg)
 {
 	struct request_queue *q = bio->bi_bdev->bd_queue;
-	struct blkcg *blkcg = css_to_blkcg(css);
 	struct blkcg_gq *blkg;
-	unsigned long flags;
 
-	rcu_read_lock();
 	blkg = blkg_lookup(blkcg, q);
-	if (likely(blkg))
-		blkg = blkg_lookup_tryget(blkg);
-	rcu_read_unlock();
-
-	if (blkg)
-		return blkg;
-
-	/*
-	 * Fast path failed, we're probably issuing IO in this cgroup the first
-	 * time, hold lock to create new blkg.
-	 */
-	spin_lock_irqsave(&q->queue_lock, flags);
-	blkg = blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk);
-	if (blkg)
-		blkg = blkg_lookup_tryget(blkg);
-	spin_unlock_irqrestore(&q->queue_lock, flags);
+	if (unlikely(!blkg)) {
+		if (blkcg == &blkcg_root)
+			return NULL;
+		blkg = blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk);
+	}
+	while (blkg && !percpu_ref_tryget_live_rcu(&blkg->refcnt))
+		blkg = blkg->parent;
 
 	return blkg;
 }
@@ -2167,17 +2146,18 @@ static inline struct blkcg_gq *blkg_tryget_closest(struct bio *bio,
 void bio_associate_blkg_from_css(struct bio *bio,
 				 struct cgroup_subsys_state *css)
 {
-	struct blkcg_gq *old_blkg = bio->bi_blkg;
+	struct blkcg_gq *old_blkg;
+	struct blkcg *blkcg;
 
 	if (!static_branch_likely(&blkcg_active_key))
 		return;
 
-	if (css && css->parent) {
-		bio->bi_blkg = blkg_tryget_closest(bio, css);
-	} else {
-		blkg_get(bdev_get_queue(bio->bi_bdev)->root_blkg);
-		bio->bi_blkg = bdev_get_queue(bio->bi_bdev)->root_blkg;
-	}
+	old_blkg = bio->bi_blkg;
+	blkcg = css ? css_to_blkcg(css) : &blkcg_root;
+
+	rcu_read_lock();
+	bio->bi_blkg = blkg_tryget_closest(bio, blkcg);
+	rcu_read_unlock();
 
 	/* @old_blkg may be the only thing which pins @css */
 	if (old_blkg)
@@ -2190,31 +2170,27 @@ EXPORT_SYMBOL_GPL(bio_associate_blkg_from_css);
  * @bio: target bio
  *
  * Associate @bio with the blkg found from the bio's css and request_queue.
- * If one is not found, bio_lookup_blkg() creates the blkg.  If a blkg is
+ * If one is not found, blkg_lookup_create() creates the blkg.  If a blkg is
  * already associated, the css is reused and association redone as the
  * request_queue may have changed.
  */
 void bio_associate_blkg(struct bio *bio)
 {
-	struct cgroup_subsys_state *css;
-
 	if (!static_branch_likely(&blkcg_active_key) ||
 	    blk_op_is_passthrough(bio->bi_opf))
 		return;
 
-	if (bio->bi_blkg) {
-		css = bio_blkcg_css(bio);
-		bio_associate_blkg_from_css(bio, css);
+	if (unlikely(bio->bi_blkg)) {
+		bio_associate_blkg_from_css(bio, bio_blkcg_css(bio));
 	} else {
+		struct blkcg *blkcg;
+
 		rcu_read_lock();
-		css = blkcg_css();
-		if (!css_tryget_online(css))
-			css = NULL;
+		blkcg = css_to_blkcg(blkcg_css());
+		if (blkcg != &blkcg_root && unlikely(css_is_dying(&blkcg->css)))
+			blkcg = &blkcg_root;
+		bio->bi_blkg = blkg_tryget_closest(bio, blkcg);
 		rcu_read_unlock();
-
-		bio_associate_blkg_from_css(bio, css);
-		if (css)
-			css_put(css);
 	}
 }
 EXPORT_SYMBOL_GPL(bio_associate_blkg);
-- 
2.39.5
