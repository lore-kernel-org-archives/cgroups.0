Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624249;
	b=WwVa6Ve/9xhfYGDW0yjeD4Pje9cMOSOWHxfseGrMno2nl0uK7GxM8qHWw4sg8TUCxL0t
	 zaJG/RbA0131Mm97ARgAqa7v/vszV6EhZDkpw81YWZd09QJ21rVHvj2ON2vk5S4OUTqT7
	 nptaHNylpjaJ4tOo60sBmUMNdAInRMNJ6Pga//CGQfFv902gr4Gmu2r9WF+uRV7XH9ZHN
	 ejHPuuY7ZA6JO6ruENVjrt5bqzCLbHYsVCV7Q6u39ZIoIdlRkxqLs0g8Iuw2CZ6WOv/5L
	 kqM93CzkP54TbQS6dkJwU2WW9vobHTktAKtO8gpzN+wPFvl8keNueDLfnIhzGjkvUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624249;
	h=DMARC-Filter:DKIM-Signature:To:X-Original-From:In-Reply-To:
	 Content-Type:Cc:References:X-Mailer:Date:Mime-Version:From:Subject:
	 Message-Id:Content-Transfer-Encoding:X-Lms-Return-Path;
	bh=5LiKDFnPh+iX+MK6qNPmdh1Mr7gl39Y0pt1KYBNL6JQ=;
	b=Zc/fgH14k4cp120j8gEKiYcA90Wbh8mWoVrlnKduiA8dr59WPIIfCtou+dPlpNx5RMMZ
	 udNnIisbJyn+NVn9pYZ7fJg4V2oKL2VVYSr4e7XcFkX9fCyDWMUSUKEzVagPT187cUo51
	 HKPv6ciGFdPLNU2lCOsOT768LekshJkFZabjr9nJ2oiBWG15lgFZSLv7r+Q2/mFduoB6P
	 ltqfEpX/zpOJqIJ9oXd/PT1RS0lMgkspOmeGCv8x881PLykX2fy4EhHSQHo/HF+Yr8WXA
	 Pm7U1Z7f1nWZl/4LeNMduZ6DwTvpUoKxe9j14Z5CpfzgWLnMXx0XcjcG3tsUIcCnFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=O6nLUR0z;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C63B606A321
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 06:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C63B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=O6nLUR0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796624244; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=5LiKDFnPh+iX+MK6qNPmdh1Mr7gl39Y0pt1KYBNL6JQ=;
 b=O6nLUR0zybMwgR6Lw+4xkgEgWZvXggc6nb76sdhpzxlwzGOhdc35pEUYp8mIRYHXbABXFj
 BxuWdkwmAqQp65R2a/SQevEE2OhtK5vPVQYnsHPho1f9wcFEAlK1QafG40t+tf4xCqv6Ig
 Z8iMXNVdU4FT9dgCepp2x/45C9OWj/1bpBsMACcQTPoKzHj2k8djH7G6hKub/ZKeCYF5R5
 HOdtgCZFOZi3G8NuOJXHzUNdQZwmyZhWvibEiWEdYulUKLZXFyuClyEZH/w8agVU1E5F+2
 grXLyIJ5jN+ZSDrCuUp1j+l6xNgolIpKO13jhUD3rOp0Q+bte3Nvc1hWQygPyA==
To: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
In-Reply-To: <cover.1796614246.git.changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
References: <cover.1796614246.git.changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
Date: Mon,  7 Dec 2026 06:16:45 +0000
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 2/3] blk-cgroup: set the blkg lookup hint when the I/O path creates a blkg
Message-Id: <b5707450efb35d27193aee621566a6c5ae93ab3a.1796614246.git.changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b164f72+f7012c+vger.kernel.org+changfengnan@bytedance.com>

blkg_lookup() checks blkcg->blkg_hint and falls back to the radix tree
on a miss.  The hint is only written by blkg_lookup_create() when it
finds an existing blkg under queue_lock, and that path only runs after
the lockless lookup has already failed.  It is not set when a blkg is
created, so the hint of a non-root cgroup usually stays NULL and every
bio walks the radix tree.

Set it in blkg_lookup_create() once the blkg the I/O path asked for has
been created.  Like the existing update at the top of that function,
this is done under queue_lock, which blkg_destroy() also holds when it
clears the hint.  blkg_create() itself doesn't touch the hint: it is
also called by blkg_conf_prep(), which stopped updating the hint in
commit 5765033cf77c ("blk-cgroup: don't update the blkg lookup hint in
blkg_conf_prep"), and for the ancestors created on the way down, which
the I/O is not for.

This doesn't cover every case.  The hint is a single entry per blkcg,
and a lookup that finds the blkg in the radix tree doesn't move the
hint, as before this patch: that lookup runs without queue_lock, which
blkg_destroy() relies on to keep a destroyed blkg out of the hint.  So a
cgroup that issues I/O to several disks only hits the hint on the disk
whose blkg was created last, and keeps walking the radix tree on the
others.  The same goes for a blkg that blkg_conf_prep() created before
the cgroup's first I/O.

Same test as the previous patch, non-root cgroup, IOPS change against
the previous patch:

                       v1       v2
  raw bdev, polled   +0.9%    +0.9%
  raw bdev, IRQ      +0.9%    +0.4%
  ext4, polled       +1.4%    +1.6%
  xfs, polled        +0.3%    +0.9%

The hint is hit in the raw bdev runs on v1 and in the ext4 runs.  That
is 56-62 fewer instructions per I/O, and the radix tree walk drops out
of the ext4 profile (self % of cycles, before -> after this patch):

                            v1              v2
  __radix_tree_lookup   0.69 -> -       0.66 -> -
  radix_tree_lookup     0.13 -> -       0.23 -> -
  bio_associate_blkg    1.26 -> 1.14    1.14 -> 1.09

The raw bdev profiles still show the walk, on v1 too: they were taken
after the ext4 runs, when the hint already pointed at the ext4 disk.

The xfs and the v2 raw bdev runs show the case above, where the hint
points at another disk.  The xfs filesystem is on the same disk as the
raw bdev runs, so its blkg already exists when the ext4 runs create one
on a second disk and move the hint there.  In the v2 raw bdev runs, the
writeback of the benchmark's own output files creates a blkg on the root
disk.  The instruction count changes by only -15 to +9 in these runs, so
their +0.3% to +0.9% IOPS should not be credited to this patch.

The root cgroup doesn't use the hint either way; its IOPS moved by -0.5%
to +1.0%, and the instruction count by -13 to +12.  IOPS differences of
this size are thus within the noise between builds, and the instruction
count is the better measure of what this patch saves.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-cgroup.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 4eafd40c24bf9..12b901ab2a828 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -521,8 +521,12 @@ static struct blkcg_gq *blkg_lookup_create(struct blkcg *blkcg,
 			blkg = ret_blkg;
 			break;
 		}
-		if (pos == blkcg)
+		if (pos == blkcg) {
+			/* blkg_destroy() clears it again under queue_lock */
+			if (blkcg != &blkcg_root)
+				rcu_assign_pointer(blkcg->blkg_hint, blkg);
 			break;
+		}
 	}
 
 	return blkg;
-- 
2.39.5
