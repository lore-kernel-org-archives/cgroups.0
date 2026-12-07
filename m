Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624240;
	b=GzWfnwn2igFzi6mIHRpEAod8OABg2w0Y0g8yY0mQVwgzvJ93JXUQXYjOcht53/5C79OL
	 knZCVwU8DiOf28oww8itp7pTxOdPDXBRdkQ12mtzk889zjcVz/wBqy//HpP4m3lOEkiTN
	 K9kma1U0xFyzg6CBF6gi6uSTfeqsUXgP/FJX1mw+EBt7gdEBL30Tf0sRDqMWEZc/f+pW0
	 q/0vdMUxnQTiVw6HE4Tb/k7No8iLANaK0NOg50hUTKP3qFrIIQYqffiv0kw/EmPY8/tyH
	 MODzn/SVvGSjVP9eJzblTennPPfS9dMpCPF14yvb6+g9vSu8ptLkeiPJdZCdYlBpv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624240;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Subject:Message-Id:
	 Content-Transfer-Encoding:References:In-Reply-To:X-Lms-Return-Path:
	 Date:Mime-Version:X-Mailer:X-Original-From:Content-Type:To;
	bh=F/fhJDQqPak9gDvfCQgCL6wJAbb0r6bff+S2w2rmo5s=;
	b=poBnxXf0id4gpOusaXLY5OHwxVfHQxTJIRfJmrkC3DKy2nfnUUz+PKWvhAqCC5Jdozwi
	 s9Up4GOuLwpKjBsyL+cigk1jRv7CRJZimJMbfCQ3nbz6DVEDwIwiB8sWStiFhGUV/71S7
	 crTN70++pzJBtTSooU8TxWX/XjsCgAaLQ2GZAJbBC+BJ2Pjn5Rfz5L8qhayJ4jcg5WScX
	 jEO6GqWFC4Z+jb+kL2lAji5gDNTCq8xmMIyBoStFGBXjDMT+xS4fSDu3GigsJ0LkgdH4p
	 Bd/puBjsd4y+2RCaIbHxsAuCM5Egseisypk+2dlm8BzmwsqGQMTKvJ2a3OXXeX1PdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="YWPgh/EC";
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D59606A31D
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 06:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=YWPgh/EC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796624233; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=F/fhJDQqPak9gDvfCQgCL6wJAbb0r6bff+S2w2rmo5s=;
 b=YWPgh/ECcIvHD7SoagajLW9EhS2W5ORrpzY/qgwwASKLBC2CM4D6wnNBvZzEbWR+cTJ9sy
 d1dDnRXbPOzTZUbCqVZ9+KWiGyD04L4dB+9bobqv/F6mJTBPuMFkgVvGNSLJfDR+qFQkJE
 L6lMUB/bOhLKagT4Ar3S8eQO14ck06HSg0Ekrrrui06oSeYcYsdf74PKPFzuQVnD/R0ege
 aahFNQjhroZ3xah7m1pxNXl4HiWtHF2PohNgP9k0EHTEGw4u1zINI1vU0DFl1IHuJFF8OE
 1tEpuRDOp3goWS359prtQpLv84r2PTFIn0M6aGpIWbBdTgPKpLbJjl74S/8/HA==
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 1/3] blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
Message-Id: <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <cover.1796614246.git.changfengnan@bytedance.com>
In-Reply-To: <cover.1796614246.git.changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b164f68+3a4c52+vger.kernel.org+changfengnan@bytedance.com>
Date: Mon,  7 Dec 2026 06:16:44 +0000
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
Content-Type: text/plain; charset=UTF-8
To: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>

bio_associate_blkg() runs for every bio.  For a bio that is not
associated yet it enters an RCU read section to find the task's css and
takes a reference on it with css_tryget_online(), leaves RCU, then enters
another RCU section in blkg_tryget_closest() for the blkg lookup, takes the
blkg reference with percpu_ref_tryget() (one more RCU section), and
finally drops the css reference again.  With PREEMPT_RCU, where
rcu_read_lock() and rcu_read_unlock() are out-of-line calls, that is a
noticeable share of the per-bio cost.

In the common case the blkg already exists.  Try to find it and take its
reference inside the first RCU read section, with
percpu_ref_tryget_live_rcu().  No css reference is needed there: RCU
keeps the css alive during the lookup and the blkg reference pins it
afterwards.  A blkg found under RCU can't be freed before the read
section ends, and the live tryget refuses one whose refcount has already
been killed.

A dying css is left to the existing path, where css_tryget_online()
checks whether it is still online and sends the bio to the root blkg
once killed.  Its blkgs can still be found after it went offline, until
blkcg_unpin_online() drops the last online pin, and the fast path must
not hand them out.

If the blkg doesn't exist or can't be referenced, fall back to the
existing path, which pins the css and creates the blkg under queue_lock
outside of RCU.  The fast path never takes queue_lock.

Single-core io_uring 4K random reads on an NVMe SSD (t/io_uring, polled
QD512 or IRQ QD128), PREEMPT_RCU, IOPS change against v7.4-rc4:

                      non-root cgroup      root cgroup
                       v1       v2         v1       v2
  raw bdev, polled   +6.1%    +6.1%      +2.2%    +1.7%
  raw bdev, IRQ      +3.9%    +3.3%      +1.8%    +1.5%
  ext4, polled       +3.6%    +3.5%      -0.1%    +0.5%
  xfs, polled        +2.9%    +3.0%      +0.4%    +0.7%

That is 155-192 fewer instructions per I/O in a non-root cgroup and
56-82 fewer in the root cgroup.

Profile of the raw bdev polled case, self % of cycles on the test CPU
before -> after this patch (one perf record run each, "-" is not in the
profile):

                                     non-root cgroup
                                   v1              v2
  __rcu_read_unlock            2.59 -> 1.25    2.65 -> 1.23
  __rcu_read_lock              1.34 -> 0.62    1.32 -> 0.51
  bio_associate_blkg           1.16 -> 1.10    1.17 -> 1.01
  bio_associate_blkg_from_css  1.11 -> -       0.97 -> -

                                       root cgroup
                                   v1              v2
  __rcu_read_unlock            1.57 -> 1.24    1.49 -> 1.26
  __rcu_read_lock              0.82 -> 0.56    0.78 -> 0.53
  bio_associate_blkg           0.65 -> 0.85    0.61 -> 0.95
  bio_associate_blkg_from_css  0.85 -> -       0.85 -> -

Link: https://lore.kernel.org/r/20261203130234.3718286-1-changfengnan@bytedance.com
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-cgroup.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6a..4eafd40c24bf9 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -2170,6 +2170,41 @@ void bio_associate_blkg_from_css(struct bio *bio,
 }
 EXPORT_SYMBOL_GPL(bio_associate_blkg_from_css);
 
+/*
+ * Fast path of bio_associate_blkg(): take a reference on the existing blkg of
+ * @css on @bio's queue without leaving the caller's RCU read section and
+ * without pinning @css, which RCU keeps alive here and the blkg pins once
+ * referenced.  Return %NULL if @css is dying or the blkg doesn't exist or
+ * is being destroyed; the caller then takes the full path, which creates
+ * missing blkgs outside of RCU.
+ */
+static struct blkcg_gq *blkg_tryget_fast(struct bio *bio,
+					 struct cgroup_subsys_state *css)
+{
+	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
+	struct blkcg_gq *blkg;
+
+	lockdep_assert_in_rcu_read_lock();
+
+	if (!css->parent) {
+		blkg = q->root_blkg;
+	} else {
+		/*
+		 * Leave a dying css to the full path, where css_tryget_online()
+		 * checks whether it is still online and falls back to the root
+		 * blkg once killed.  Its blkgs may still be found until
+		 * blkcg_unpin_online() drops the last pin.
+		 */
+		if (css_is_dying(css))
+			return NULL;
+		blkg = blkg_lookup(css_to_blkcg(css), q);
+	}
+
+	if (blkg && percpu_ref_tryget_live_rcu(&blkg->refcnt))
+		return blkg;
+	return NULL;
+}
+
 /**
  * bio_associate_blkg - associate a bio with a blkg
  * @bio: target bio
@@ -2192,6 +2227,11 @@ void bio_associate_blkg(struct bio *bio)
 	} else {
 		rcu_read_lock();
 		css = blkcg_css();
+		bio->bi_blkg = blkg_tryget_fast(bio, css);
+		if (bio->bi_blkg) {
+			rcu_read_unlock();
+			return;
+		}
 		if (!css_tryget_online(css))
 			css = NULL;
 		rcu_read_unlock();
-- 
2.39.5
