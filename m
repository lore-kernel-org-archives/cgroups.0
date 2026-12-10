Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908740;
	b=tPg8wfttO0qLgh7aW59z9NG98IllrYm48YW1is/wvBG6wuNNBC9Vnmxl/e1x0r4L7Fgv
	 aT4Z4nF41O0gYZpXzIWCLbXOPoRygq6/PBnjOu3aLb3aAcX8H2SEf79siqHOU2bQuz6mn
	 vi9f+aIxnqKAPRzSXnxEyGwjZiZDIkbefbCJG7MxdovOK3wLvMBz5CtrbsDMTb7CqXGrE
	 SHlxZmvOVhEPNxo0IB4oE71ImtfMggs7hsGU2IOnDl6rm21gAlRI6/Qf+v/j84yxh6Gtd
	 InrqcePRKLG42ovfZGhbuFPCNRszT2PxE7+ySiz/5IBqwJcSlGVgE1T6gKZbDF+5kFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908740;
	h=DMARC-Filter:DKIM-Signature:Message-Id:References:Content-Type:Date:
	 Content-Transfer-Encoding:In-Reply-To:Subject:Cc:From:Mime-Version:
	 X-Mailer:X-Original-From:To:X-Lms-Return-Path;
	bh=2LFSmf7CroO5BoaZmLLLtlp+xHdf/yEBaO0OgNOhJg0=;
	b=ro/+sVOg2b4MduN9ILRh7iFWWCeHv8YfdL7Lr73psRG2CYed2WP2NeKxyEZc9LPTNHYz
	 5UVKpKRCyrXqWR2inP5wo5x8wKF6AgJB5VzvtnORvVS19hnbtzfyW/lHOo3o/fij3iURZ
	 qSipfq2hfFgidHf4OddPbjHSOEKbgKk/eE7vIG/kglR2MYVj4eAwCi8BffcJXHarNMgUF
	 sAWJqyRovQJ3ZR0BCd6cs8AnSoYXWdBi/DumKCl/jAxHH2GoSJYKrCIw+gUsFrYbmD8N5
	 QmVSYI6hEOTbPZxjm2f2eHm286bJVi5QxEOsNOqpF/1BkADqIyZQmfybHZFLOQcmf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=brNj3Dzf;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F35606A69A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 13:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F35606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=brNj3Dzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796908735; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2LFSmf7CroO5BoaZmLLLtlp+xHdf/yEBaO0OgNOhJg0=;
 b=brNj3DzfIjhnbnP/u51qPSI0q0sOhyOib6ofkq63BTaHHqrnWLW55Fh2RzBt78QwLJdawz
 OgFFqI98ZLPG85LiGHbKKm1n1HEwzaSM6qBE9tAt3mxvUNV20wiMF91b8vJG390i3YvXmB
 6044djkCbTSTw3TyhsU2VqW/hgUz8NRCOhcjw7VCMcd2Wi0udMYl3PBsZUEk1teoyrbqkh
 FIL6mhi4nNIORBQOwTzd7HNE5eQvEg1miDi4p8nlnAqn5p3ZU6Nd3fw0pr2tKCwFLUg6BA
 jc91KJi2mlisJa4H4mlIzrtdXgeEaE8f+BQsqUV7uWc2fAtneeO1NYXfN4yQIw==
Message-Id: <ade3533adc21df6770b8c0c3ef7c17c2160ac121.1796907506.git.changfengnan@bytedance.com>
References: <cover.1796907506.git.changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 13:18:15 +0000
Content-Transfer-Encoding: 7bit
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
Subject: [PATCH v2 1/4] blk-cgroup: skip bio association until a non-root blkcg is created
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Yu Kuai" <yukuai@fygo.io>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"Nilay Shroff" <nilay@linux.ibm.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, <linux-block@vger.kernel.org>, 
	<cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
To: "Tejun Heo" <tj@kernel.org>, "Jens Axboe" <axboe@kernel.dk>
X-Lms-Return-Path: <lba+26b1aa6bd+1880d4+vger.kernel.org+changfengnan@bytedance.com>

When CONFIG_BLK_CGROUP=y is enabled, every bio associates with a blkg on
initialization and drops that reference on completion even when the root
blkcg is the only block cgroup on the system.

Gate bio blkg association behind a file-local one-way static key
blkcg_active_key that starts disabled and is enabled permanently in
blkcg_css_online() before online_css() exposes the first non-root blkcg.
Until then, bio->bi_blkg remains NULL and consumers whose NULL behavior
differs from root treat NULL as the queue's root_blkg (or &blkcg_root /
blkcg_root_css).  Consumers that already treat NULL identically to root
(blk-iocost, blk-iolatency, bfq_bio_bfqg()) need no changes;
blk_cgroup_mergeable() compares bi_blkg pointers directly, so bios
issued on opposite sides of the one-time key enable simply do not merge
with each other, which is harmless.  Bio release paths (bio_endio(),
bio_uninit()) continue checking bio->bi_blkg directly so references are
only put when acquired.  In bio_clone_blkg_association(), once the key
is enabled, cloning from a non-passthrough source bio with a bdev and
NULL bi_blkg (allocated before the switch) now associates the clone with
the root blkg via bio_blkcg_css(src) instead of leaving it unchanged,
consistent with NULL standing for root.

Single-CPU t/io_uring 4K random reads pinned to one CPU on NVMe SSDs,
PREEMPT_RCU, root-only boot (cgroup_no_v1=blkio, num_cgroups == 1,
blkcg_active_key disabled), against v7.4-rc4:

  raw bdev, polled   +4.7%  (2.748M -> 2.875M IOPS, -226 insn/IO)
  raw bdev, IRQ      +3.9%  (1.613M -> 1.676M IOPS, -189 insn/IO)
  ext4, polled       +2.5%  (2.083M -> 2.135M IOPS, -186 insn/IO)
  xfs, polled        +2.5%  (1.975M -> 2.024M IOPS, -196 insn/IO)

Profile of the raw bdev polled root-only case, self % of cycles on the
test CPU, v7.4-rc4 -> patch 1 (one perf record run each, "-" is not in
the profile; BLK_CGROUP=n shown for reference):

                                 v7.4-rc4 -> patch 1   BLK_CGROUP=n
  __rcu_read_unlock                  1.65 -> 0.55          0.57
  __rcu_read_lock                    0.78 -> 0.28          0.27
  bio_associate_blkg_from_css        0.85 ->    -             -
  bio_associate_blkg                 0.57 -> 0.12             -
  blk_cgroup_bio_start               0.52 -> 0.16             -
  bio_endio                          1.01 -> 0.89          0.89
  bio_uninit                         0.37 -> 0.33          0.25

With non-root cgroups already active (cgroup v2), this patch alone is
-2.8% to +0.3% (+5 to +34 insn/IO in a non-root cgroup) against
v7.4-rc4; patch 2 recovers this and turns it into a net gain.

Link: https://lore.kernel.org/r/20261203130234.3718286-1-changfengnan@bytedance.com
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/bfq-cgroup.c          |  2 +-
 block/blk-cgroup-fc-appid.c |  6 ++--
 block/blk-cgroup.c          | 59 +++++++++++++++++++++++++++----------
 block/blk-cgroup.h          |  6 ++++
 block/blk-ioprio.c          |  4 ++-
 block/blk-throttle.c        |  2 +-
 block/blk-throttle.h        |  2 +-
 7 files changed, 59 insertions(+), 22 deletions(-)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index ef9d63e8542ed..6039c6394689b 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -363,7 +363,7 @@ void bfqg_and_blkg_put(struct bfq_group *bfqg)
 
 void bfqg_stats_update_legacy_io(struct request_queue *q, struct request *rq)
 {
-	struct bfq_group *bfqg = blkg_to_bfqg(rq->bio->bi_blkg);
+	struct bfq_group *bfqg = blkg_to_bfqg(rq->bio->bi_blkg ?: q->root_blkg);
 
 	if (!bfqg)
 		return;
diff --git a/block/blk-cgroup-fc-appid.c b/block/blk-cgroup-fc-appid.c
index 3ec21333f393b..e9546919bc99e 100644
--- a/block/blk-cgroup-fc-appid.c
+++ b/block/blk-cgroup-fc-appid.c
@@ -50,8 +50,10 @@ EXPORT_SYMBOL_GPL(blkcg_set_fc_appid);
  */
 char *blkcg_get_fc_appid(struct bio *bio)
 {
-	if (!bio->bi_blkg || bio->bi_blkg->blkcg->fc_app_id[0] == '\0')
+	struct cgroup_subsys_state *css = bio_blkcg_css(bio);
+
+	if (!css || css_to_blkcg(css)->fc_app_id[0] == '\0')
 		return NULL;
-	return bio->bi_blkg->blkcg->fc_app_id;
+	return css_to_blkcg(css)->fc_app_id;
 }
 EXPORT_SYMBOL_GPL(blkcg_get_fc_appid);
diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6a..d5456eb9517ff 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -56,6 +56,9 @@ EXPORT_SYMBOL_GPL(blkcg_root_css);
 /* number of blkcgs with a non-zero congestion_count */
 atomic_t blkcg_nr_congested __read_mostly = ATOMIC_INIT(0);
 
+/* enabled when the first non-root blkcg comes online; never disabled */
+static DEFINE_STATIC_KEY_FALSE(blkcg_active_key);
+
 static struct blkcg_policy *blkcg_policy[BLKCG_MAX_POLS];
 
 static LIST_HEAD(all_blkcgs);		/* protected by blkcg_pol_mutex */
@@ -249,7 +252,7 @@ void blkcg_punt_bio_submit(struct bio *bio)
 {
 	struct blkcg_gq *blkg = bio->bi_blkg;
 
-	if (blkg->parent) {
+	if (blkg && blkg->parent) {
 		/*
 		 * Once it is on the list, a run which is under way can submit
 		 * @bio, and its reference goes when it completes.
@@ -283,15 +286,20 @@ subsys_initcall(blkcg_punt_bio_init);
  * bio_blkcg_css - return the blkcg CSS associated with a bio
  * @bio: target bio
  *
- * This returns the CSS for the blkcg associated with a bio, or %NULL if not
- * associated. Callers are expected to either handle %NULL or know association
- * has been done prior to calling this.
+ * This returns the CSS for the blkcg associated with a bio, %blkcg_root_css
+ * for an unassociated non-passthrough bio with a bdev (see blkcg_active_key),
+ * or %NULL otherwise. Callers are expected to either handle %NULL or know
+ * association has been done prior to calling this.
  */
 struct cgroup_subsys_state *bio_blkcg_css(struct bio *bio)
 {
-	if (!bio || !bio->bi_blkg)
+	if (!bio)
 		return NULL;
-	return &bio->bi_blkg->blkcg->css;
+	if (bio->bi_blkg)
+		return &bio->bi_blkg->blkcg->css;
+	if (bio->bi_bdev && !blk_op_is_passthrough(bio->bi_opf))
+		return blkcg_root_css;
+	return NULL;
 }
 EXPORT_SYMBOL_GPL(bio_blkcg_css);
 
@@ -1474,8 +1482,11 @@ static int blkcg_css_online(struct cgroup_subsys_state *css)
 	 * don't go offline while cgwbs are still active on them.  Pin the
 	 * parent so that offline always happens towards the root.
 	 */
-	if (parent)
+	if (parent) {
 		blkcg_pin_online(&parent->css);
+		if (!static_key_enabled(&blkcg_active_key))
+			static_branch_enable(&blkcg_active_key);
+	}
 	return 0;
 }
 
@@ -2141,7 +2152,7 @@ static inline struct blkcg_gq *blkg_tryget_closest(struct bio *bio,
 /**
  * bio_associate_blkg_from_css - associate a bio with a specified css
  * @bio: target bio
- * @css: target css
+ * @css: target css (%NULL means the root blkcg)
  *
  * Associate @bio with the blkg found by combining the css's blkg and the
  * request_queue of the @bio.  An association failure is handled by walking up
@@ -2149,14 +2160,18 @@ static inline struct blkcg_gq *blkg_tryget_closest(struct bio *bio,
  * and q->root_blkg.  This situation only happens when a cgroup is dying and
  * then the remaining bios will spill to the closest alive blkg.
  *
- * A reference will be taken on the blkg and will be released when @bio is
- * freed.
+ * Does nothing while blkcg_active_key is disabled (no non-root blkcg has been
+ * created yet), leaving bio->bi_blkg %NULL to stand for root_blkg.  Once
+ * active, a reference is taken on the blkg and released when @bio is freed.
  */
 void bio_associate_blkg_from_css(struct bio *bio,
 				 struct cgroup_subsys_state *css)
 {
 	struct blkcg_gq *old_blkg = bio->bi_blkg;
 
+	if (!static_branch_likely(&blkcg_active_key))
+		return;
+
 	if (css && css->parent) {
 		bio->bi_blkg = blkg_tryget_closest(bio, css);
 	} else {
@@ -2183,7 +2198,8 @@ void bio_associate_blkg(struct bio *bio)
 {
 	struct cgroup_subsys_state *css;
 
-	if (blk_op_is_passthrough(bio->bi_opf))
+	if (!static_branch_likely(&blkcg_active_key) ||
+	    blk_op_is_passthrough(bio->bi_opf))
 		return;
 
 	if (bio->bi_blkg) {
@@ -2210,8 +2226,14 @@ EXPORT_SYMBOL_GPL(bio_associate_blkg);
  */
 void bio_clone_blkg_association(struct bio *dst, struct bio *src)
 {
-	if (src->bi_blkg)
-		bio_associate_blkg_from_css(dst, bio_blkcg_css(src));
+	struct cgroup_subsys_state *css;
+
+	if (!static_branch_likely(&blkcg_active_key))
+		return;
+
+	css = bio_blkcg_css(src);
+	if (css)
+		bio_associate_blkg_from_css(dst, css);
 }
 EXPORT_SYMBOL_GPL(bio_clone_blkg_association);
 
@@ -2226,18 +2248,23 @@ static int blk_cgroup_io_type(struct bio *bio)
 
 void blk_cgroup_bio_start(struct bio *bio)
 {
-	struct blkcg *blkcg = bio->bi_blkg->blkcg;
-	int rwd = blk_cgroup_io_type(bio), cpu;
+	struct blkcg *blkcg;
+	int rwd, cpu;
 	struct blkg_iostat_set *bis;
 	unsigned long flags;
 
-	if (!cgroup_subsys_on_dfl(io_cgrp_subsys))
+	/* %NULL bi_blkg is root, whose stats come from system-wide IO stats */
+	if (!bio->bi_blkg || !cgroup_subsys_on_dfl(io_cgrp_subsys))
 		return;
 
+	blkcg = bio->bi_blkg->blkcg;
+
 	/* Root-level stats are sourced from system-wide IO stats */
 	if (!cgroup_parent(blkcg->css.cgroup))
 		return;
 
+	rwd = blk_cgroup_io_type(bio);
+
 	cpu = get_cpu();
 	bis = per_cpu_ptr(bio->bi_blkg->iostat_cpu, cpu);
 	flags = u64_stats_update_begin_irqsave(&bis->sync);
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c8..ecd7efc8832b4 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -459,6 +459,12 @@ static inline void blkcg_clear_delay(struct blkcg_gq *blkg)
 		blkcg_dec_congestion_count(blkg->blkcg);
 }
 
+/* %NULL ->bi_blkg stands for the root blkg, see blkcg_active_key */
+static inline struct blkcg_gq *bio_blkg(struct bio *bio)
+{
+	return bio->bi_blkg ?: bdev_get_queue(bio->bi_bdev)->root_blkg;
+}
+
 /**
  * blk_cgroup_mergeable - Determine whether to allow or disallow merges
  * @rq: request to merge into
diff --git a/block/blk-ioprio.c b/block/blk-ioprio.c
index 8fa8bca350629..e054933820379 100644
--- a/block/blk-ioprio.c
+++ b/block/blk-ioprio.c
@@ -132,7 +132,9 @@ static struct blkcg_policy ioprio_policy = {
 
 void blkcg_set_ioprio(struct bio *bio)
 {
-	struct ioprio_blkcg *blkcg = blkcg_to_ioprio_blkcg(bio->bi_blkg->blkcg);
+	struct ioprio_blkcg *blkcg =
+		blkcg_to_ioprio_blkcg(bio->bi_blkg ? bio->bi_blkg->blkcg :
+						     &blkcg_root);
 	u16 prio;
 
 	if (!blkcg || blkcg->prio_policy == POLICY_NO_CHANGE)
diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index c5e26551956ac..bfe1d241447bc 100644
--- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -1814,7 +1814,7 @@ static bool tg_within_limit(struct throtl_grp *tg, struct bio *bio, bool rw)
 bool __blk_throtl_bio(struct bio *bio)
 {
 	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
-	struct blkcg_gq *blkg = bio->bi_blkg;
+	struct blkcg_gq *blkg = bio_blkg(bio);
 	struct throtl_qnode *qn = NULL;
 	struct throtl_grp *tg = blkg_to_tg(blkg);
 	struct throtl_service_queue *sq;
diff --git a/block/blk-throttle.h b/block/blk-throttle.h
index 1b5775771e078..45f30179fd9c0 100644
--- a/block/blk-throttle.h
+++ b/block/blk-throttle.h
@@ -171,7 +171,7 @@ static inline bool blk_should_throtl(struct bio *bio)
 	if (!blk_throtl_activated(bio->bi_bdev->bd_queue))
 		return false;
 
-	tg = blkg_to_tg(bio->bi_blkg);
+	tg = blkg_to_tg(bio_blkg(bio));
 	if (!cgroup_subsys_on_dfl(io_cgrp_subsys)) {
 		if (!bio_flagged(bio, BIO_CGROUP_ACCT)) {
 			bio_set_flag(bio, BIO_CGROUP_ACCT);
-- 
2.39.5
