Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565688;
	b=2zAwGOx038ix9K30DLQ+ywAHirfaMXGAJggmALijnxG72JS9vTFKIreLdyhB4hgNZiWa
	 Am7zOOc39AjkuLTrAjkkCBRb0wokmrfJ+O6wtokQF7JP299f4MWtEP1/fWJmtIpP05Tpe
	 /LSYnTrJUz7UI856G5wN0j0vM8hwaSaFlgCUTGob/qESQRYkFHGwqbTp5R69XixMhxhq+
	 TpqVQ8SsOVWmtBAC0AGOAi0qtIO2Uq8nGKGOLycoHhOLgUn9TBMuS6xDbQX2Bc9abgaz6
	 XTh7tNXSQejarieuZKs1YE2YShxEMb5efniMi2Sb7uJfccQVYBgkisBobJE/TNGLohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
	b=qTEv5GAPWfw3pTUJuvRScIB8qwdeS+lzWa+4LZIx4BGBbYXjJhTezir84T+8byYVqPQW
	 mB0FgNdcLna+vDAKFLumROtljnCaIiZSDFMdVvokS1MLsKHyu5AY5f1sbumHuSDLNlzoE
	 dQ2PzO2+0f0+3UMWpkvwVR3hBYFiAjhWi0dxtdo6QuTD20TjRZTJDa3+u1NJHER0HGCL7
	 GGNl8LUs4eoA/ROEoqADDURibG73DNg133UqvWiXwD1cr150UYtiZaRGiiCgfVpWW655b
	 VrDLCAM/S7roWuOMoMQ346Yh3CpZjGW/rP6j/3qYoR6HIMbHCSgFHSsrVYdnQ6YQcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22966606A682
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 17:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22966606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12106495eec.0
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 09:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565687; x=1799170487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=HxmivCeFxXDCocVNitLFnYTLvtKwWwCShRmLQJBMxYL6KQ+J43+3TadFTt717u4jzy
         mfMEPV7jzJDSjpwmkKC/QqeLwXOUc3mLd4b65mG61EOrjJVbbJ2YBwbmLUY0uf1HxdKG
         Voppk8uY5b+OoVWTJqHRKEDQwnqNrBasn2hxr1HMLxiEwcmQE+9TstBej71I0SY4B8fQ
         T5bYd5ERdfJJW61RGN7JzdHN9Q/Ois7bf60YdL9sb69S/iq3/TCcUy32UGDhUyEEEs+W
         Kg3j74XB8pWVaILFMUV7j1Yxa7cNcfxYUdIDr36r6GwANPDEgd2fVLiGBHt+o0t/1Gor
         +XjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565687; x=1799170487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=sM8FN0sWaWOyHZM3T4hlmRnS0BikRHZsS707ImgI5EDvtQgz04PZucvAV34lXRgiE6
         r6ph01GbECx2cs3vhUhXtlk4o9XdfF/wM4ih3bvnteCj+xDsMzrb6Cp84LOQ1d4qlllx
         GhD3Vukd/DhDC7oyb5AUr/sQcRMKNY4+Hi7kSVG98e85EherDZvp/f+xXYA8TRLvrwoj
         R2vdGdeBE+vjbFUNCfQJPMzCVTDmSKrg/UroNs6uvE+VgjiK+y2+jiijI+Z8JySH06Rx
         fp1wZpUZkPgIR3zxZoOzXsAqfzxsM6+5X/H6+Sg2dcvXyRrtpG7R4zWExSxojRlfQsoD
         1d4w==
X-Gm-Message-State: AB4q+uEOJK+MLnwbfPVnC41rjuKo17Vtyqh+Ul2v5ivDXxb5Dnu2JKAo
	gEgKo0gIhA/PiXodpJOI1m2j5F9Q4Z9dI1vpawcd+xL0254BaCEu0xpa
X-Gm-Gg: AZFdTZevsQXIpW4ht++L2+IATc+PGu/l7XSe1HUNpXCvPXYVEsNsWLddNIxunWpSuZE
	G0acSt3Nsz/739IhHqhXxUPB7QkrJrKMpO6F2NycFwLUNJkyCWz1+d6zR9s48qxtIMv3hvpoCto
	+FM23sK6qQ9Nm7RXqEFwj7DbhOLCOHx2hyBdZCt/sWhwOW+XoothD3Sc0Mrsi/Cl+eLMdst4/3u
	qXRY9Tn3eyNNolXUM6m12OvluCAsl9Kecb8WJPu084RrxncvDroPS7NkpWAp0BXiUhJMKBlkt+C
	S+LObm+fXHdMQ8IMpp0v+FbeRnGsTYdOeToBFQp3pX+/fqn2SDCMzf9tEA8Us8at5moqE065+qD
	7n39zQ/2u9DaWKSs21D7ZdfmShtQvbEUXYMHD/6PKbiSH86xxZqVcEMEY1k22VdH5O+Sx9eAxPi
	QwmZlqDS3d5Rk5cb7UnkbpFgsnFRrwjGokiiWezpJQcaHgNawL7apNA+0cMJ8rhprFN2AVxE2xg
	/RgHU7qVRJedXy7QTA7KPBNWqvSdYiuQjdPsTlXFWwMLLI/e+dCrHSNTMjXnLMVgXl9Ec9LTfxW
	iAzi6Nv5iDb4WpgZOr4NeI4DMWCDb0BacgJWkBtChSwFtsIXAK/78g6+s7AFcVGJCJT4jfc6+ii
	lpIOaahGPIIHCIpz0GbwShII=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr32870383eec.6.1798565687106;
        Tue, 29 Dec 2026 09:34:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm54467541eec.27.2026.12.29.09.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:34:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Jens Axboe <axboe@kernel.dk>,
	Yu Kuai <yukuai@fygo.io>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+810e8f3d667f9bed@bugs.sh
Subject: [PATCH] block, bfq: unlink bfqq from old group position tree on move
Date: Tue, 29 Dec 2026 09:34:24 -0800
Message-ID: <20261229173423.997527-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
which is skipped when bfqd->nonrot_with_queueing is true. Because
bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
runtime, a queue inserted into old_parent->rq_pos_tree before the flip
keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
frees old_parent, and bfq_remove_request() later calls rb_erase() on it:

  BUG: KASAN: slab-use-after-free in rb_erase (lib/rbtree.c:443)
  Write of size 8 at addr ffff88800f87e5b0 by task kworker/0:1H/129
  Workqueue: kblockd blk_mq_run_work_fn
  Call Trace:
   rb_erase (lib/rbtree.c:443)
   bfq_remove_request (block/bfq-iosched.c:2433)
   bfq_dispatch_request (block/bfq-iosched.c:5310)
   __blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:307)
   blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:329)
   blk_mq_run_work_fn (block/blk-mq.c:2612)

  Allocated by task 132:
   ...
   bfq_pd_alloc (block/bfq-cgroup.c:517)
   blkg_alloc (block/blk-cgroup.c:372)
   blkg_create (block/blk-cgroup.c:419)

  Freed by task 0:
   ...
   kfree (mm/slub.c:7014)
   rcu_core (kernel/rcu/tree.c:2920)

Unlink bfqq->pos_node and clear bfqq->pos_root before dropping
old_parent's reference in bfq_bfqq_move().

Fixes: 8cacc5ab3eac ("block, bfq: do not merge queues on flash storage with queueing")
Cc: stable@vger.kernel.org
Reported-by: <co+810e8f3d667f9bed@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 block/bfq-cgroup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..a2d3d3d0e522 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -685,6 +685,11 @@ void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
 		bfq_deactivate_bfqq(bfqd, bfqq, false, false);
 	else if (entity->on_st_or_in_serv)
 		bfq_put_idle_entity(bfq_entity_service_tree(entity), entity);
+
+	if (bfqq->pos_root) {
+		rb_erase(&bfqq->pos_node, bfqq->pos_root);
+		bfqq->pos_root = NULL;
+	}
 	bfqg_and_blkg_put(old_parent);
 
 	bfq_reassign_last_bfqq(bfqq, NULL);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

