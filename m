Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045649;
	b=FXeNg4Eo/hggudeYP6JKYDFbW/JanWwkZPWN0jSlz4f9M0Q2MKE6448Sc0JWB91L+vSS
	 DVrTbdbGb/ZEiw+60BqM57v6L6wb229SjL60JU0FFkbwkhwbbWpJuXsYW3UmeRbktQSCm
	 1oZpoFgT+I4wjIO3XYJOWQPGREXAsA+i8YWzrgLi5UdWgY3cTkCHdjVXD435NFlV4kkQq
	 uE3qXtgIP+6XS1z+cn49GFBUINstwKjjoFa7jaDHjweeb8eIiB9AzWLArIaqwgBCL+67X
	 7AsqGne5hFVFX9sW7Or8CZTH6CttaVKuWl/34qQ96pTseEFI7Juq95ITOgV7ckwd5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
	b=yELAW2b3AKtIwnF9Tot7Y85xDSwvdojVUk63Prgh66ZmbBJtjtbzvMD38zZuU5qn+VG+
	 eEUs4UUJ+BjA90IrvrXLjQsnzWyJDgVwiQFEb/298Z5aVnudRJ3EeB5+u21lDTWSYndCK
	 rXJcJyHJLfuWDiiURveokwTKWs8RGIBDLNOE+zCDa0GrlZWgR8bDVnGSlNuga+NLvjVbJ
	 7prUk0eeQFGkZLP15sJRyQNjpZ0/2NTSVUn/h6AUqv1beMlfNQqdi36dwAKJ3l7P/rGLg
	 J4vqfClbukI6o5VeCUhSwBcXpoiuqiYpLb8jgWtOc0UmY2GdPUpjFebMUGUMlq+lTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUOFzrEP;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD0606A31C
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 13:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECD0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUOFzrEP
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b29b83fdf1so5375897b3a.2
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 05:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045649; x=1796650449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
        b=gUOFzrEPDneMX9SsW82XhfmNJ74Rl+b7qkAXGaiIMncf6NiM0oCMEXRMaz5c5QPOKY
         K4YRcPKaEi734Oww+QSFexpbUzoKA60+bwOYL+m+QI4d95FTjgOM29rfBqUu88GoEq4I
         7YJBOY4RdbFM0lzz8Gw3dbGRneFBylcmV6u+aZSD++4kPXPF1wmHr9mZxhOzUjV6Gzl9
         q4l8jdpBt95TNrHM8fpe1JOwcgGrbpRxfkxzKLBydRhpKlTqaMTHqvnZtkse208KTG3q
         U+MO+Zy3/caMVqsmg3+jnPYW42sGLgJRHcJRsKunTz0hjADt944tWy1RA0Zl9vx3k82r
         ud1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045649; x=1796650449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
        b=V/VM19qX4BOU5uwugLK32+tCfQoP86Ud1+JkZNF3w1QgC9Bg3Vv825bvsxNaOrrmOE
         gr4SfDuSux38wq0qbcHER7A6FltZB6wZacmo6RENi1yPS7Nd27YCL5yD6AyNDYZdv27U
         Kb4rOjLHOw7K70aSB60RaWUFP4f5REIwL5F5BzviKRvprX+PB5Nradq3STEJ2QmNCMod
         qUSAzbqZuj6TP1VUTS8EiN07TZOKbsIwtMypV9KbPwAjFjQJLWWnvCfXFfqUfKAodRjf
         mSf2FicCUGeRZqJGgjnA3Re9v+rxUa/X+0JSR6rgTx3ze0rDJ7C2yjwtIYfiVpMNHyQ8
         DCoQ==
X-Gm-Message-State: APuU4Z+Evf8/G/rZ0HNtCYWgRXzO2O4zKpRKJKNztQq2BRniEfM4NbQo
	wIYyokjXtw6F3jO0QkpzgrRKUNBqGhburF3CqGSE6g/Biob/qO0Q0iQa
X-Gm-Gg: AZFdTZdJBHHdfttv2f2rSDmzo9zdQVQUmw0Nb87f7XM0kgqnKWDqOhM4ndQNrxuhXNT
	B/PA9JDD6sKUPjDu5KUjtjtz+s2Yc9rK9W5WOFM3ybPGGXTkqWAycQpBDAK0PU98P/XSJMD1Jt0
	niBBbhzryPXm+toiyUlggreJReKrQmqwdlmDxDHkVZ7c1dJmC5H3Y48+LyTvJGL2427QHG57fW8
	0hRqNT/6cn3FP75YwKV3D+wptjCx56e4w0PIDmEva8V0T9IWK/l7oeb4vzcw5IEui5wOHQnVWwz
	UOE4U7PbMJ1//ElH8ac5d2IIyRDElpveYaYweLo8rQG9xBWyM0ubtLu0G/+su4eJturNTHkgRSf
	vCRlr6WPLM6Hf4Lu6asuQb0pC9fJHZF8Df/7wyzLgNJK6SYZ8XIaoO4vS1qCLLzZIIKZ+WAoubw
	PV8Z5/HAW8LDAr/TZPk53PYIZuyJSwQrfRfkOOAFTFiMi+qNdq0pkGxrlgtE/W467kEpBU3v/6w
	8c3sTmcChLZpTSJMbQe/4y7rFS5YGYGnKnJRPd0u1v1yMHLrtd457axpkTjdEg0FXle7dz2dD40
	MbijcyTCInlbZdurt20Td/jE+J0PKnI9/OkVUTPUjRUscdf8bmpbPHnKXrT2qOmLZHSTJOLn4Vw
	Gn64enotCOIn6HCsRfmncH95mXU76vFn6PzCN6RzXC6rC1pWaQ2BwJDZo
X-Received: by 2002:a05:6a00:4513:b0:898:efb4:ec4 with SMTP id d2e1a72fcca58-8c87d51890amr28637581b3a.55.1796045648705;
        Mon, 30 Nov 2026 05:34:08 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm17568584b3a.48.2026.11.30.05.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:34:08 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>
Subject: [PATCH] blk-cgroup: publish delay before enabling throttling
Date: Mon, 30 Nov 2026 21:34:03 +0800
Message-Id: <20261130133403.3789095-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

blkcg_set_delay() sets blkg->use_delay to -1 before storing
blkg->delay_nsec, so another CPU can see throttling enabled with a zero
or stale delay:

  // Initially: use_delay == 0, delay_nsec == 0

  CPU 0                               CPU 1
  -----                               -----
  // blkcg_set_delay()                // blkcg_maybe_throttle_blkg()
  atomic_try_cmpxchg(&blkg->use_delay,
                     &old, -1);
                                      use_delay =
                                        atomic_read(&blkg->use_delay);
                                        // sees -1
                                      this_delay =
                                        atomic64_read(&blkg->delay_nsec);
                                        // sees 0, skips throttling
  atomic64_set(&blkg->delay_nsec,
               delay);

Store delay_nsec before enabling use_delay, and pair
atomic_try_cmpxchg() with atomic_read_acquire(&blkg->use_delay) in
blkcg_maybe_throttle_blkg() so the delay_nsec load is ordered after the
use_delay check.

Fixes: 54c52e10dc9b ("blk-iocost: switch to fixed non-auto-decaying use_delay")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 6df8e84aa6b5.
---
 block/blk-cgroup.c | 3 ++-
 block/blk-cgroup.h | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6..cf0a85a821d7 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -1944,7 +1944,8 @@ static void blkcg_maybe_throttle_blkg(struct blkcg_gq *blkg, bool use_memdelay)
 	int tok;
 
 	while (blkg->parent) {
-		int use_delay = atomic_read(&blkg->use_delay);
+		/* Pairs with atomic_try_cmpxchg() in blkcg_set_delay(). */
+		int use_delay = atomic_read_acquire(&blkg->use_delay);
 
 		if (use_delay) {
 			u64 this_delay;
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c..a0b092cdd2fd 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -437,11 +437,11 @@ static inline void blkcg_set_delay(struct blkcg_gq *blkg, u64 delay)
 {
 	int old = atomic_read(&blkg->use_delay);
 
+	atomic64_set(&blkg->delay_nsec, delay);
+
 	/* We only want 1 person setting the congestion count for this blkg. */
 	if (!old && atomic_try_cmpxchg(&blkg->use_delay, &old, -1))
 		blkcg_inc_congestion_count(blkg->blkcg);
-
-	atomic64_set(&blkg->delay_nsec, delay);
 }
 
 /**

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1


