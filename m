Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624229;
	b=C6gZ8i9LB19SoAH/6WrLm+9kcqhyBFu5j96lY2Kvdi6+AX5//hFmc+eiE7wAizck32CW
	 0tVlQcsO7gOpAkxF3o0+lrMmc+61D0vPzqRgVEswOZVZDYxgMvcWCqjUOgY+USvgBRSlh
	 Z7QMQ1kEISILGBcJiRgWiL5TVwXZ6HEOGges0ejE6J9BZzrLu9iKlC2opWKtIOBqanzBY
	 lEkvw3dxRUqlrBJE1inY6QrJbKsqngYmhyExzQEvj/nnNnFCN3id44698JL8WKj87qw/z
	 H1qrI3kbBBkEtckBNXHFM/oCoNNV0r41bAi4ZqmPzlrKLJuqdQ5hJucREDYHvLZHCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624229;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Lms-Return-Path:
	 Content-Type:To:Subject:Mime-Version:Content-Transfer-Encoding:
	 X-Mailer:Cc:Date:From:X-Original-From;
	bh=mp1pgD+smo8XZOfZdEVu558N91srfcqk9RmZkeIMTp4=;
	b=UI3053Ms7aJuvest0WhMja477vGntw/D6B97pPfSppJ00aKR0t2Qpr81XdQ6sm8ritw+
	 dLGONfSocXMUqOfwHgZxW09016+QJEkmRwaMM61NHqcM+Gd0F2/NAPVYgzWoYKKGZUW3W
	 UgVd9gGZmBhBKCueFHkz+kREaYc6xOC5aRXq/zAi4yKT/xIXDau9vckytNOfz6r7RoHR/
	 0IIh097wiXvcXcKd5vqP/Si+w4JVo9HqzBIEYLLnlmBJ8BEcfUq50Eb7LEPWwgbtkx9JS
	 +Yig1L5R43rkyy3GvQDxHO7KiNnan7Jrt0pPZDG2XZXGeqO6iMASOCDAleDxg0vhW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p1nDpgGQ;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B68606A321
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 06:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B68606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p1nDpgGQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796624223; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=mp1pgD+smo8XZOfZdEVu558N91srfcqk9RmZkeIMTp4=;
 b=p1nDpgGQy5J9+MjW1g6ZQUh3SVWSOuwuOAq2n6I7iGsvsdvl5zPKQblOr6tfjs63t5iqei
 lHBiWYBAUpgFTiv9LODT5S4rYcVaigJNMTZYq7dXSxjEq6HaqoN3ctDRKV8Z/MJYChiN+P
 TwMdHIaTmb1qmBEzxlXwvQSC4xtT2JUk6Qgdkr0SrumgoER9jcmHc3EmzcezjoCI+kcDuq
 CwL4B6zjJIIgOzTM24e0aW1TZXBDUL3J0qMaT4e/wSdigFepaNbJa17OQiXuDN3c8nqtWx
 TbgrlQoGJZmVLyl0TVnLiV6OMNQilfAovHF5kCc7HRWROVW03oeq2qjm07OLBA==
Message-Id: <cover.1796614246.git.changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b164f5d+4ed75a+vger.kernel.org+changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>
Subject: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Date: Mon,  7 Dec 2026 06:16:43 +0000
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>

Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
BLK_CGROUP=y is on in every MEMCG=y build with BLOCK=y.  As reported
earlier (see Link below), that costs IOPS on single-core io_uring 4K
random reads: in the tests below, v7.4-rc4 with that commit reverted and
BLK_CGROUP=n gets 2.3-13.6% more IOPS than v7.4-rc4.  This series
reduces that cost.

Patch 1 lets bio_associate_blkg() find and reference an existing blkg
inside a single RCU read section.  Patch 2 sets the blkg lookup hint
when the I/O path creates a blkg, so the radix tree walk is skipped; the
hint still covers only one disk per cgroup.  Patch 3 checks bio/request
adjacency before the more expensive blk_rq_merge_ok(); it touches only
block/blk-merge.c and doesn't depend on the other patches.

Test setup: 2x Xeon 8457C, PREEMPT_RCU, t/io_uring 4K random reads
pinned to one CPU, raw NVMe block device (polled QD512 and IRQ QD128),
and polled QD512 on ext4 and xfs files, from the root cgroup and from a
non-root cgroup (blkio on v1, io controller enabled on v2).  All kernels
were built with the same compiler (gcc 8.3): v7.4-rc4, rc4 plus patch 1,
1-2 and 1-3, and rc4 with that commit reverted and BLK_CGROUP=n, without
and with patch 3.  Each comparison uses two boots of each kernel
(forward and reverse kernel order), with 3 runs per case per boot.  The
averages of the two boots are mostly within 0.5% of each other (at most
2.1% apart).  Instructions per I/O were taken with perf stat on the test
CPU.  The per-patch numbers in the patches are each against the previous
kernel.

Whole series, IOPS change against v7.4-rc4:

                      non-root cgroup      root cgroup
                       v1       v2         v1       v2
  raw bdev, polled  +10.9%   +10.6%      +5.0%    +4.7%
  raw bdev, IRQ      +6.6%    +5.1%      +3.6%    +3.0%
  ext4, polled       +7.9%    +7.6%      +3.3%    +2.8%
  xfs, polled        +6.0%    +6.2%      +3.5%    +3.9%

Patch 3 isn't specific to BLK_CGROUP, so to see what BLK_CGROUP=y still
costs, this compares the series against v7.4-rc4 with that commit
reverted, BLK_CGROUP=n and patch 3 applied:

                      non-root cgroup      root cgroup
                       v1       v2         v1       v2
  raw bdev, polled   -1.1%    -2.5%      -1.4%    -1.0%
  raw bdev, IRQ      -2.6%    -4.1%      -2.8%    -2.3%
  ext4, polled       -2.9%    -1.2%      -2.8%    -0.2%
  xfs, polled        -2.8%    -3.4%      -1.5%    -1.2%

On BLK_CGROUP=n, patch 3 alone gives 1.5-1.8% on raw bdev IRQ, 0.6-1.3%
on ext4 and about 2% on xfs; raw bdev polled doesn't change measurably.

The v1 ext4 numbers are less certain than the rest.  When the kernel
with the whole series was tested again, its v1 ext4 IOPS were 2.4% lower
at the same number of instructions per I/O, and I don't know why.  The
table against v7.4-rc4 and the numbers in patch 3 have the higher
result, the table against BLK_CGROUP=n has the lower one.  With the
lower one, patch 3 would gain only 0.1-0.3% on v1 ext4 instead of
2.6-2.7%.

Step by step, raw bdev polled against BLK_CGROUP=n without patch 3:

                      non-root cgroup      root cgroup
                       v1       v2         v1       v2
  v7.4-rc4          -11.1%   -12.0%      -6.5%    -6.6%
  patches 1-2        -4.9%    -5.8%      -4.9%    -4.6%
  patches 1-3        -1.4%    -2.7%      -1.9%    -2.2%

What is left in a non-root cgroup on v2 is spread over several places.
In the raw bdev polled profile, finding the css and the blkg takes about
2.0% of the cycles, the io controller's per-bio iostat update about 1.3%,
and rcu_read_lock()/rcu_read_unlock() about 1.2% more than with
BLK_CGROUP=n.

Link: https://lore.kernel.org/r/20261203130234.3718286-1-changfengnan@bytedance.com

Fengnan Chang (3):
  blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
  blk-cgroup: set the blkg lookup hint when the I/O path creates a blkg
  block: check request adjacency before blk_rq_merge_ok()

 block/blk-cgroup.c | 46 +++++++++++++++++++++++++++++++++++++++++++++-
 block/blk-merge.c  | 11 +++++++++--
 2 files changed, 54 insertions(+), 3 deletions(-)

-- 
2.39.5
