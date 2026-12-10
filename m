Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908785;
	b=OodG+D/fZZPFNsejVJbtcLv0SJEKKd6j+HG0wXHda/J/kGPmx//so8sQgHotUoN0PEu2
	 5Y9G5MXnjN95OPek3xuSQpJbPlIxvwXspod3AfHyQMQ4LjhXXWuTPhSqZvfKT57UWdODm
	 QTPHhDHsXj3TqGp2AAIskwChb1LmfI3fy7AqHlJS9Dylh06qtjYPN4sNLhD+xlQ+iYjW9
	 lSKEmNXbIVrA+cgiwcTGKpQn6VjAaEFhWOUAvEylzvzZ7CvD995L29uKZS9BrgsQBsw0i
	 lifhvvxY7k4E5sqG2qHVdbAY+JuBi0fU3LOUHoR4mS/XcrJA40CeTUT8rx/Cz5ALUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908785;
	h=DMARC-Filter:DKIM-Signature:To:Cc:X-Mailer:Content-Type:From:
	 Message-Id:Mime-Version:X-Lms-Return-Path:In-Reply-To:Subject:Date:
	 Content-Transfer-Encoding:References:X-Original-From;
	bh=2Jcg9NbbNnNrIk5sPsSGClFfFlcRXALvj9pI9IuZ9vs=;
	b=MbpONawA6o5qQcxvbDIISfjAhNUlpC/KQbQ5KSMkKA5DUZnhtbra9/GWZP9jrT7mDpMN
	 sKUbLWBzwBUPzXiG2A3nR77or9Gzsp/Yoij7+bzFbOjRt4CwC4wTjVFNqvazLpPXDG/2q
	 1zSC2lGpp33/TBm3Fo2nbGgfFqADc0/CGon7q5/C8on8TqlO5qeZa9+1c1fd1X21HFuXr
	 +gP/Wu1iZLXSnD8EsWRlK316aYD8mB3nhJEZgaU8ne8TI2mZqv/E/9vHR4WD2GKbMChJ5
	 4nAqlXAOsW0oVreoipDFSnG+xv1wwW2wEAmJ0cWFEiUdEaBc6A5+CZfbzGCV2651Opw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ey8nCdP4;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B295606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 13:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B295606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ey8nCdP4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796908780; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2Jcg9NbbNnNrIk5sPsSGClFfFlcRXALvj9pI9IuZ9vs=;
 b=ey8nCdP4jx88F4sG1EriTP9/sUePIoHOkxmAQppZDHNpdkxAZCoxWjL/JGquqW2VvkbNKs
 27c+DPIi41Pm/Tu92rp7ywBzqAW5EwGOyyn4RF/5UU0gNyP6/FnsWD9TAJs3Kyo6lHBQ+L
 qjZeSwjZtwcDGrwOkbdVKeJuRAP/Oqh/PdwlvSwt03uBnOnl+4S6KmutSmuOEwG0kqHV6T
 mkneYFJ6H4D4xusL54RhQsQMAsK5yXJeoAfEcJ6ciDD0tBfe9A9iAqueq3As2gHTzou/cS
 d2qkcGB2ExKNRAfPj3mUnXy2ApMIFxQoJoDsMiBMOgSsBYFfMJPzDQ0uYvASKw==
To: "Tejun Heo" <tj@kernel.org>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Yu Kuai" <yukuai@fygo.io>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"Nilay Shroff" <nilay@linux.ibm.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, <linux-block@vger.kernel.org>, 
	<cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
From: "Fengnan Chang" <changfengnan@bytedance.com>
Message-Id: <1f5451a45bf3f06626bce03025fe8afa0c7e3e6c.1796907506.git.changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1aa6ea+193987+vger.kernel.org+changfengnan@bytedance.com>
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
Subject: [PATCH v2 4/4] block: check request adjacency before blk_rq_merge_ok()
Date: Thu, 10 Dec 2026 13:18:18 +0000
Content-Transfer-Encoding: 7bit
References: <cover.1796907506.git.changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>

blk_attempt_bio_merge() calls blk_rq_merge_ok() before checking whether
the bio is adjacent to the request with blk_try_merge().  For random I/O
almost every candidate request fails the sector adjacency check, yet
blk_rq_merge_ok() still inspects the request and bio flags, cgroup
association (blk_cgroup_mergeable()), crypto context, integrity, and
write stream before blk_try_merge() immediately rejects the merge.

Check blk_try_merge() first and call blk_rq_merge_ok() only when the bio
is adjacent to the request (or eligible for discard merge).
blk_try_merge() only reads rq->cmd_flags, rq->__sector, rq->__data_len,
rq->q->limits.max_discard_segments, and bio->bi_iter with no side effects,
so swapping the order does not change which requests can merge.

Single-CPU t/io_uring 4K random reads pinned to one CPU on NVMe SSDs,
PREEMPT_RCU, active cgroups, IOPS change against patch 3:

                      non-root cgroup          root cgroup
                      cgroup v1  cgroup v2     cgroup v1  cgroup v2
  raw bdev, polled     +3.8%      +3.6%         +3.5%      +3.5%
  raw bdev, IRQ        +1.8%      +2.1%         +2.2%      +1.9%
  ext4, polled         +3.1%      +3.7%         +3.0%      +4.1%
  xfs, polled          +2.6%      +2.9%         +2.8%      +2.7%

That saves 80-104 instructions per I/O on raw IRQ, ext4, and xfs (and
120-245 on raw polled).

Profile of the raw bdev polled case, self % of cycles on the test CPU,
patch 3 -> patch 4 (one perf record run each, "-" is not in the
profile):

                                       non-root cgroup
                                  cgroup v1        cgroup v2
  blk_rq_merge_ok                0.87 ->    -     0.94 ->    -
  blk_integrity_merge_bio        0.11 ->    -     0.19 ->    -
  blk_attempt_bio_merge          0.58 -> 0.32     0.60 -> 0.41
  blk_try_merge                  0.27 -> 0.34     0.35 -> 0.27
  blk_attempt_plug_merge         0.38 -> 0.17     0.33 -> 0.29

                                         root cgroup
                                  cgroup v1        cgroup v2
  blk_rq_merge_ok                0.91 ->    -     0.82 ->    -
  blk_integrity_merge_bio        0.13 ->    -     0.21 ->    -
  blk_attempt_bio_merge          0.53 -> 0.35     0.57 -> 0.44
  blk_try_merge                  0.27 -> 0.27     0.31 -> 0.18
  blk_attempt_plug_merge         0.31 -> 0.29     0.30 -> 0.31

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-merge.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/block/blk-merge.c b/block/blk-merge.c
index 501ddc01c4499..0e151ab45a436 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -1090,10 +1090,17 @@ static enum bio_merge_status blk_attempt_bio_merge(struct request_queue *q,
 						   unsigned int nr_segs,
 						   bool sched_allow_merge)
 {
-	if (!blk_rq_merge_ok(rq, bio))
+	enum elv_merge type = blk_try_merge(rq, bio);
+
+	/*
+	 * Check for a contiguous or discard merge first: it does not
+	 * dereference @rq->bio, whereas blk_rq_merge_ok() inspects @rq's first
+	 * bio and random I/O almost never finds a mergeable neighbor.
+	 */
+	if (type == ELEVATOR_NO_MERGE || !blk_rq_merge_ok(rq, bio))
 		return BIO_MERGE_NONE;
 
-	switch (blk_try_merge(rq, bio)) {
+	switch (type) {
 	case ELEVATOR_BACK_MERGE:
 		if (!sched_allow_merge || blk_mq_sched_allow_merge(q, rq, bio))
 			return bio_attempt_back_merge(rq, bio, nr_segs);
-- 
2.39.5
