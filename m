Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014402;
	b=X7hV83zc4KpMqQkgIh29IqLuQ04D2I/oC4gGWaHHiQkZ8CgZY+PBDq5MN1trYXKEwwij
	 h9zm96OeEMMMOlNzLzSbQBn9hXVkusqpXNVTUwdfu5/igXNH6HtmC61EQUH+mnQetQIqL
	 JTZK5pziz2mLlceT9II/0HmIhcwLEF1gL+6wg5Xlasy+e5K+GE+g7lOnhfTwLE+zfINfB
	 XpHN4np21A8P8VzcArbzX/3ZHxmYT80ZikZlq087WHTlbji6kpIEwCRJQGWkOpSIHLjPh
	 +Kj423pSelwr4A+LQwOcLGBJl7GaCchKxHpbY5SvUIGtAl1wK4Q6FBO5tllElIhakuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NvKEolkMDWwraE9MYJcqm3BdK2FxCGfEhlEtFVfj/1U=;
	b=XQqOyNmwkh9ab8bsnaVkdnGgf3jZLX+vNvJhwPBHzDsl2YWBZVhJMKweYzMMuPiXvdiZ
	 rhJCWggJ1txvEtW9rfLm3WPdU5aw1ivvIpjQZQDvuv5BcYFrph1ChGtcPFHhfYo6j/nbC
	 2zosQS9sTVsxB58faR8HFWXhhEyFRHWpxbgDt+C7qpsAHNJUIdaXgtyy8iYfOGKZZnFD/
	 kd+cLfPT+N5Ux+QUAPXyO+JxcCoXLX5PLMusJVWXqQXdT9lmsvgAq6AXoSRQ8YDDBh8RA
	 0dd847GxIenOgjm5HZvmDX8vYn3QI4KJL7lFZVtk6shTSxxl218gbfKaEeKhyD0dq7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RamN1O2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799FD606A31A;
	Wed, 23 Dec 2026 08:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RamN1O2S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014402;
	b=wHNVPKijnkrb35DzoaE0+MQekffqBeVvmTn6s99xYPcJ5JYlMEIjt2EoFB2IwizOSR1h
	 XBs3d3DdP10XTGMm2dk+dOCLKfVX5lLrBAmRgMKUAotKDiUL2IHvIxWkN4zwR4T5yz/Vx
	 5uuDkh55pYOAvPy0bkLo/4jGII4Cxka/oK7LpL4jY0QBOolqSD0PMAkpVMiHCfwnPWFzZ
	 shbO/HXBnaw3vr769LYxHKTMNcB8XnLWfXeTNcIXnzAelWwMUORy7bNb4+lpr49NEeP/g
	 741lfbNbyrNa+nyMiHWtGU1JEeB79zShjG7UeT0HCnH/GwInUdJby8Qv5mlZcG8P6pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NvKEolkMDWwraE9MYJcqm3BdK2FxCGfEhlEtFVfj/1U=;
	b=AalfHXzbHKH/UgFF0iTkxAsK804u/4u0BNOXEt/LA3R6arDGRvHX8Tpo3XWQ6fgCf7Yc
	 0WlRbvh3Ou1ymh8YAvWE6uopiJ1dw6fNcbEDkatchlqDZBVsZ26+NdN7mU5+tIXYKfefz
	 42zt1rT3Sdukfgu3HgFdoZBZQgz3wTCYhORInSKsGjbMu+0XQnA4kh49Q+Hogh/DWA3uP
	 87qH5jZY0n3cg7d6jYKzs9bsUngy+TmGdxvV048s8IjT0c5AlZbWerNptzxg4tnLdSsXt
	 Kefb9xY+69cxGhFWzo9NbVkYbxCTtIz3XYWKJ15sc1WEwsZEny1F346TqAehHYwS8vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B7241F000D9;
	Wed, 23 Dec 2026 08:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014402;
	bh=NvKEolkMDWwraE9MYJcqm3BdK2FxCGfEhlEtFVfj/1U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RamN1O2SoJU69nH7bjEFMvf7H0heXbBbSrFQid5+peRQpZvY7ILzrP8mFYsv9+s79
	 7Smz6ii9BA9I+CWdul6PY8tKVRF5SkTOJL5x6BsPtbk4/HLxelqdtBti+AeuKfg5gc
	 06jMlbg78apQFpVMI9tvk6wswsCashxGQfB9LyLyw7jyi29qPeXeY9Tq1DmtlEBvSz
	 BMe8RQHWah5ljmpBgRB7EwEtGj2W3bp0wG0EMCWtfBZvuF9vr15jBBN1uEGkZpN/Wk
	 4AAeJa1RB4DJuCCIZSphTyZyppDI0okv2seYMhSmU9sGr5ECjzomd/oB+ZcTi8dsJ9
	 DoGe8pR62In8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B222F56E87;
	Wed, 23 Dec 2026 08:26:40 +0000 (UTC)
From: Ivan Bush via B4 Relay <devnull+zzallirog.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 10:26:40 +0200
Subject: [PATCH v2] block, bfq: fix null pointer dereference in
 bfq_end_wr_async()
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-bfq-end-wr-null-v2-1-4f490fb279d6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAL+FK2sC/3WNyw6CMBBFf4XM2jG2KIgr/8Ow6GMKY6BoC6gh/
 LuAa5cnOffcCSIFpgiXZIJAI0fu/AJyl4Cpla8I2S4M8iAzIWWK2j2RvMVXQD80DZ4KaZVVxTn
 VDpbVI5Dj91a8lT+Og76T6dfMatQc+y58tstRrN7/+ihQYJ6ZLDfHQmjlrlWruNmbroVynucvA
 WDTs8AAAAA=
X-Change-ID: 20261223-bfq-end-wr-null-592dada983bf
To: Yu Kuai <yukuai@fygo.io>, Jens Axboe <axboe@kernel.dk>
Cc: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ivan Bush <zzallirog@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014399; l=4327;
 i=zzallirog@gmail.com; s=20261223; h=from:subject:message-id;
 bh=dosoZWpDJiwdkHxY8e7RS7uFDzGLvVPMiPJM4LAs+jM=;
 b=MYl9jItl5mgwewE6HHrfN8d8iqBnGZePP3AhEamsR2he82HT5/xRSyZ1klt67jolForHvFLXp
 2JVtRYTMELAALXRZvXcn7EnIPm1ykLVY/7rWGdTqFnvFkziKnlWa/Q0
X-Developer-Key: i=zzallirog@gmail.com; a=ed25519;
 pk=lZz+81R9r898iMEbjgrAixZS1qFnOWjDZHnIMbutqi4=
X-Endpoint-Received: by B4 Relay for zzallirog@gmail.com/20261223 with
 auth_id=1972
X-Original-From: Ivan Bush <zzallirog@gmail.com>
Reply-To: zzallirog@gmail.com
Content-Transfer-Encoding: 7bit

From: Ivan Bush <zzallirog@gmail.com>

Writing 0 to the low_latency attribute of bfq oopses if the queue was
switched to bfq while a removed cgroup had bios in flight, and these
bios are still not done:

  BUG: kernel NULL pointer dereference, address: 0000000000000160
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP
  CPU: 1 UID: 0 PID: 206 Comm: sh Not tainted 7.3.9 #1 PREEMPT(full)
  RIP: 0010:bfq_end_wr_async_queues+0x18/0x70
  Call Trace:
   <TASK>
   bfq_end_wr_async+0x6c/0xb0
   bfq_low_latency_store+0xfa/0x120
   elv_attr_store+0x5a/0x80
   kernfs_fop_write_iter+0x108/0x160
   vfs_write+0x126/0x190
   ksys_write+0x65/0xa0
   do_syscall_64+0xbc/0x300
   entry_SYSCALL_64_after_hwframe+0x4b/0x53
   </TASK>

Since commit 5e9220389920 ("blk-cgroup: skip dying blkg in
blkcg_activate_policy()"), blkcg_activate_policy() skips a blkg that
blkg_destroy() has already unhashed, so such a blkg gets no bfq policy
data. It stays on q->blkg_list until blkg_free_workfn() runs, that is,
until the last bio that refers to it is done. When blk-throttle holds
these bios back for a limit of the parent cgroup, that takes seconds.
bfq_end_wr_async() walks q->blkg_list and passes blkg_to_bfqg(blkg),
which is NULL for this blkg, to bfq_end_wr_async_queues().

A queue that was just switched to bfq has low_latency set, so the first
0 written to the attribute takes this path.

The task dies with q->blkcg_mutex, q->queue_lock and bfqd->lock held and
interrupts disabled. Every CPU that submits IO to the disk after that
spins on bfqd->lock in bfq_bio_merge() with interrupts disabled. If it
is the system disk, the machine hangs.

Skip the blkgs that have no bfq policy data. They have no async queues
whose weight raising could be ended.

Fixes: 5e9220389920 ("blk-cgroup: skip dying blkg in blkcg_activate_policy()")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Bush <zzallirog@gmail.com>
---
Reproducer (cgroup v2, as root):

 1. Create a cgroup P with "+io" in cgroup.subtree_control, and a
    cgroup C in it.
 2. Write "none" to queue/scheduler of the disk.
 3. Write "MAJ:MIN rbps=4096" to P/io.max.
 4. Drop the page cache and let a task in C read a large file from the
    disk with buffered reads. Its readahead waits in blk-throttle.
 5. After 0.7 s kill the task with SIGKILL and remove C. cgroup.stat of
    the root cgroup shows nr_dying_subsys_io 1.
 6. Write "bfq" to queue/scheduler.
 7. Write "0" to queue/iosched/low_latency. This write oopses.

Tested on v7.3.9 in a QEMU guest with 2 CPUs and an emulated NVMe disk,
with PROVE_LOCKING, PROVE_RCU and DEBUG_OBJECTS enabled:

 - without the patch: oops at the first attempt in 3 boots out of 3
 - with the patch: 3 attempts out of 3 pass
 - stress with the patch: 144 cycles in 6.5 minutes, no warnings. A
   cycle throttles the writes of a cgroup, kills the writer, removes the
   cgroup, lifts the limit, switches to bfq and writes 0 to low_latency,
   while other cgroups do IO and are created and removed.

The CachyOS build of v7.3.9 oopses the same way in 4 boots out of 4.

Affected, by code inspection: master, 7.4.y, 7.3.y, 7.2.y, 6.18.y, 6.12.y
and 6.6.y. In 6.1.y blkg_destroy() takes the blkg off q->blkg_list, so
that branch is fine. The patch applies as is down to 7.2.y; 6.18.y,
6.12.y and 6.6.y need a one-line context change.
---
Changes in v2:
- Sign off with my name.
- Trim the commit message and the notes.
- No code changes.
- Link to v1: https://patch.msgid.link/20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com
---
 block/bfq-cgroup.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c63..a9c8eef 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -953,6 +953,10 @@ void bfq_end_wr_async(struct bfq_data *bfqd)
 	list_for_each_entry(blkg, &q->blkg_list, q_node) {
 		struct bfq_group *bfqg = blkg_to_bfqg(blkg);
 
+		/* a blkg that was dying when bfq was activated has no bfq data */
+		if (!bfqg)
+			continue;
+
 		bfq_end_wr_async_queues(bfqd, bfqg);
 	}
 	bfq_end_wr_async_queues(bfqd, bfqd->root_group);

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-bfq-end-wr-null-592dada983bf

Best regards,
--  
Ivan Bush <zzallirog@gmail.com>


