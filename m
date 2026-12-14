Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252557;
	b=GovRCD89KxbBG8IrslMCV2w245DI7hiXbHRmXk7uKQBUU0+iU0Q0DyOiHhfs30Ctw2Ox
	 uGhwT0waw4dKYGzmsMCB28pQN4adPXG529kOqhLgBTUlkdd2wBxf+1wY2KRrCHNsgjyQk
	 9UPrXW23SdqB5dJgt3x38wU/xc/+/RMnUdRNzORgvOgKMbT3JfRqcxnIQ2VnrOPGjzvXW
	 EeUeiWZBJb4hLyLfXY7KVrtN+99yhIX+aaM+fab6wpYzAi7qgZA2wAV3Jl3cMwZBw+D/B
	 cd0ZqNpH6Yyn/gy6OTGJFswxjO8suYh8V4Qb7xaj/WhO4MdGXYrJCdQ9iSwoHyMsorg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252557;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:Content-Type:Cc:Date:
	 X-Mailer:X-Original-From:X-Lms-Return-Path:Subject:
	 Content-Transfer-Encoding:From:Mime-Version;
	bh=C5+xXPbsUHCXHfGNyDMjT37yLZoo6XFh83uu25G1hO4=;
	b=r+7tZdSDe+f8ijnJbdQC/5JYmV6SWaLwo2Zuy0U4QC9mcMduL/aUaPH8nyPWTlvn+6wB
	 Gl7JxEurDydywFOxbIyDO6jU3QjzKPJoK0EYQhlGsi1fDSEVevZWKNX9OhTsxks7D9Sw0
	 4aLn/hUgeKvZR7a7BoZkLSWDWhwg/t+ZtzlRLhRCjfEWaSc0Kpo5M3ZnPtoKL0kDj3wVW
	 FNkgvGlpyBb9EpiL7XgVy9wk/ByIK7CDN33Bdkz42Iypo/F9TUBcLXFToAdNRJzMi48Lv
	 BD2L/yjt0E/SJkiqF4YDsz6WP7pOsQcTwIM49MV6IJxO5bVST0JUSRybdKbXIjrsaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Lys6kbxf;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4F6606A329
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 12:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Lys6kbxf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797252551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=C5+xXPbsUHCXHfGNyDMjT37yLZoo6XFh83uu25G1hO4=;
 b=Lys6kbxfy8lyz+YFxgfb6ol/h1foWRlCUWGOzMvqjump29t2cS6xwuckmYI5NUrU2o6f4e
 tYcGZgTjOIMPx5NKaMWtNf9a43drSorgvlp+R+ZygLB1zhwN4VA7rP2DrCS0TLSQP3A6wX
 3kXoT5G51nKNzGis2EqH8hoOiewBwRtUzpqxKO5oNNhb9LZmlGxaAOVuIS3hzZwdE/6BxQ
 kuBCaEg24SWYmhuQDDPL65YpmV6sYnv017GoDUznFcyBzFTC9yygctgIWNM9TZcRaAtbfL
 Z3Q5c/R4XUyZsPcOqKz/TSNLS+48VfPFALLWGDd0Me0UBKQ7MKbycXcOtaQ/pw==
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	"Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Message-Id: <20261214124906.60735-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-fsdevel@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 14 Dec 2026 20:49:06 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b1fe5c5+626cc5+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: [PATCH] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
Content-Transfer-Encoding: 7bit
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
entire isw batch, keeping it held across mid-loop cond_resched() and any
preemption between unlocking the wb list_locks and up_read().

On busy storage/container colocation and short-lived container hosts, a
batch of up to 126 inodes with many dirty folios can be rescheduled or
preempted repeatedly while scanning i_pages. The accumulated runqueue
delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
subsequent switch workers, and cgroup_writeback_umount().

When need_resched() is set with inodes remaining, break out of the loop,
drop both list_locks and wb_switch_rwsem under preempt_disable(),
finalize the processed chunk, and cond_resched() before resuming.

4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):

                                        Before           After
  sched_switch holding read lock            49               0
  wb_switch_rwsem hold p99/max   5.9 / 12.8 ms    0.7 / 1.6 ms
  sync_inodes_sb() wait p99/max  3.0 / 17.3 ms        3 / 3 us

Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/fs-writeback.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..1f6da3b9eeaed 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -524,17 +524,14 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 {
 	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
 	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
-	unsigned long nr_switched = 0;
-	struct inode **inodep;
+	struct inode **inodep = isw->inodes;
+	struct inode **donep = isw->inodes;
+	unsigned long nr_switched;
 
 	/*
 	 * If @inode switches cgwb membership while sync_inodes_sb() is
 	 * being issued, sync_inodes_sb() might miss it.  Synchronize.
-	 */
-	down_read(&bdi->wb_switch_rwsem);
-
-	inodep = isw->inodes;
-	/*
+	 *
 	 * By the time control reaches here, RCU grace period has passed
 	 * since I_WB_SWITCH assertion and all wb stat update transactions
 	 * between unlocked_inode_to_wb_begin/end() are guaranteed to be
@@ -544,7 +541,10 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 	 * gives us exclusion against all wb related operations on @inode
 	 * including IO list manipulations and stat updates.
 	 */
-relock:
+again:
+	nr_switched = 0;
+	down_read(&bdi->wb_switch_rwsem);
+
 	if (old_wb < new_wb) {
 		spin_lock(&old_wb->list_lock);
 		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
@@ -558,31 +558,39 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
 			nr_switched++;
 		inodep++;
-		if (*inodep && need_resched()) {
-			spin_unlock(&new_wb->list_lock);
-			spin_unlock(&old_wb->list_lock);
-			cond_resched();
-			goto relock;
-		}
+		if (*inodep && need_resched())
+			break;
 	}
 
 	wb_io_lists_depopulated(old_wb);
+	/*
+	 * Release wb_switch_rwsem before enabling preemption so a pending
+	 * reschedule on spin_unlock() does not preempt us with the read lock
+	 * still held.
+	 */
+	preempt_disable();
 	spin_unlock(&new_wb->list_lock);
 	spin_unlock(&old_wb->list_lock);
-
 	up_read(&bdi->wb_switch_rwsem);
+	preempt_enable();
 
 	if (nr_switched) {
 		wb_wakeup(new_wb);
 		wb_put_many(old_wb, nr_switched);
 	}
 
-	for (inodep = isw->inodes; *inodep; inodep++) {
-		struct super_block *sb = (*inodep)->i_sb;
+	for (; donep < inodep; donep++) {
+		struct super_block *sb = (*donep)->i_sb;
 
-		iput(*inodep);
+		iput(*donep);
 		cgroup_writeback_unpin(sb);
 	}
+
+	if (*inodep) {
+		cond_resched();
+		goto again;
+	}
+
 	wb_put(new_wb);
 	kfree(isw);
 	atomic_dec(&isw_nr_in_flight);
-- 
2.39.5 (Apple Git-154)
