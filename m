Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694952;
	b=D+MD2DoAxd8BqcTAOROTXRI52qe0q5KYe+wxBi2ffFPL8RPhCTV4welj64uGula1+d41
	 kl+m1OTpOU6OLYJXqgvuc+S5mX70EWoSOsrS24vA28wOQv5lYbUWwwRH8vx/FcooKCEfS
	 6wXwYnfNEMl/s79w7kT4gjTX5xGYwUT8C0eD2ZveedPApoTi7tiNadFncma9862ldA+Dk
	 B7FNOyaFZQ1dnWhRqOxsbNrDZkOnhLRr0nhEo7hHg1ka6Yt9l6Y0gZlgpSTzqmQUnY4R6
	 fzCjOdWOzlcSsvUPe7Bk0hFZUzRM9nsK3plIpI1YfHX8ECn/hMoBnyRs01Cy4cM1B9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694952;
	h=DMARC-Filter:DKIM-Signature:To:X-Original-From:User-Agent:Received:
	 Reply-To:Cc:From:Date:Mime-Version:In-Reply-To:
	 Content-Transfer-Encoding:References:Subject:Message-Id:Content-Type:
	 X-Lms-Return-Path;
	bh=8m2qn58bN/mF8EcvWnySKga7oi1zNJVZj2IBKTQPJrA=;
	b=l2LcD3CnKEEzhQhab2nYKoiaHk7ZjxiQh0wgqtuSI1XTFvagXhMhLVJ2+gVJ/4gl+qoB
	 vqRlswGNaBkxY5l+SNZNxmk7MFbve0QeZLKb8swU0HykOw/Ruylx1vu1j7tZ74TubFgmQ
	 kECTCp4zvZFFClz6i4eFw/Edwer+4p7sjBoba0e0KcISwbCyzLXlwAMpRrJhiVc7VqDDL
	 6EYxFeLDOWsHMMz19ddyB8JApaA9JKvvH13JsIJ/N2QXHn/S7RqTETBcroNAeBUeH1HCu
	 JCeVwJUcfyILQ799EiRstdHE2NPt6KTidE2zzj3GGl32AGtiMY4I+OGgPML1mQDsWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=acNwVRm5;
	arc=none smtp.remote-ip=209.127.231.57
Received: from va-2-57.ptr.blmpb.com (va-2-57.ptr.blmpb.com [209.127.231.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C54F606A333
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 01:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C54F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=acNwVRm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796694944;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=8m2qn58bN/mF8EcvWnySKga7oi1zNJVZj2IBKTQPJrA=;
 b=acNwVRm5vOisPdurBEewu30GluifU+bfj+JR4yMaskHffXsFODdaDLx+t8ECypCYMPxFvx
 XSxXmGXhQFBaKrO2Bz/2oSrUyq3godYEjsrwvhQZk0PY5nrkiOFS/8d2Wxia1RPd0RmprA
 rx6fJKdLLxNJrnPYFfzKlDcGvaRuVnN7aojz4DdCITqSTK0c5j7UbNe9zVDv5dSt44pwG6
 9ks33rWb/hDS37iUYgpecTU/1kEicluskChyEJNlwDLHVFWtIyTg6j4BqWS6zgMRbkI9P/
 J/QGGE52rA/6JyN2HAFzyDm9TYFiGu0zcjGmrCNpzyqO4m8ny1wNG2ksQ2tUrw==
To: "Fengnan Chang" <changfengnan@bytedance.com>, 
	"Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>, "yu kuai" <yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 01:55:43 +0000
Reply-To: yukuai@fygo.io
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>
From: "yu kuai" <yukuai@fygo.io>
Date: Tue, 8 Dec 2026 09:55:39 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <cover.1796614246.git.changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
References: <cover.1796614246.git.changfengnan@bytedance.com>
Subject: Re: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
Message-Id: <c847e709-7a5a-4661-b760-1cc920cf6628@fygo.io>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b17639f+875077+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/7 14:16, Fengnan Chang =E5=86=99=E9=81=93:
> Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
> BLK_CGROUP=3Dy is on in every MEMCG=3Dy build with BLOCK=3Dy.  As reporte=
d
> earlier (see Link below), that costs IOPS on single-core io_uring 4K
> random reads: in the tests below, v7.4-rc4 with that commit reverted and
> BLK_CGROUP=3Dn gets 2.3-13.6% more IOPS than v7.4-rc4.  This series
> reduces that cost.
>
> Patch 1 lets bio_associate_blkg() find and reference an existing blkg
> inside a single RCU read section.  Patch 2 sets the blkg lookup hint
> when the I/O path creates a blkg, so the radix tree walk is skipped; the
> hint still covers only one disk per cgroup.  Patch 3 checks bio/request
> adjacency before the more expensive blk_rq_merge_ok(); it touches only
> block/blk-merge.c and doesn't depend on the other patches.
>
> Test setup: 2x Xeon 8457C, PREEMPT_RCU, t/io_uring 4K random reads
> pinned to one CPU, raw NVMe block device (polled QD512 and IRQ QD128),
> and polled QD512 on ext4 and xfs files, from the root cgroup and from a
> non-root cgroup (blkio on v1, io controller enabled on v2).  All kernels
> were built with the same compiler (gcc 8.3): v7.4-rc4, rc4 plus patch 1,
> 1-2 and 1-3, and rc4 with that commit reverted and BLK_CGROUP=3Dn, withou=
t
> and with patch 3.  Each comparison uses two boots of each kernel
> (forward and reverse kernel order), with 3 runs per case per boot.  The
> averages of the two boots are mostly within 0.5% of each other (at most
> 2.1% apart).  Instructions per I/O were taken with perf stat on the test
> CPU.  The per-patch numbers in the patches are each against the previous
> kernel.
>
> Whole series, IOPS change against v7.4-rc4:
>
>                        non-root cgroup      root cgroup
>                         v1       v2         v1       v2
>    raw bdev, polled  +10.9%   +10.6%      +5.0%    +4.7%
>    raw bdev, IRQ      +6.6%    +5.1%      +3.6%    +3.0%
>    ext4, polled       +7.9%    +7.6%      +3.3%    +2.8%
>    xfs, polled        +6.0%    +6.2%      +3.5%    +3.9%
>
> Patch 3 isn't specific to BLK_CGROUP, so to see what BLK_CGROUP=3Dy still
> costs, this compares the series against v7.4-rc4 with that commit
> reverted, BLK_CGROUP=3Dn and patch 3 applied:
>
>                        non-root cgroup      root cgroup
>                         v1       v2         v1       v2
>    raw bdev, polled   -1.1%    -2.5%      -1.4%    -1.0%
>    raw bdev, IRQ      -2.6%    -4.1%      -2.8%    -2.3%
>    ext4, polled       -2.9%    -1.2%      -2.8%    -0.2%
>    xfs, polled        -2.8%    -3.4%      -1.5%    -1.2%
>
> On BLK_CGROUP=3Dn, patch 3 alone gives 1.5-1.8% on raw bdev IRQ, 0.6-1.3%
> on ext4 and about 2% on xfs; raw bdev polled doesn't change measurably.
>
> The v1 ext4 numbers are less certain than the rest.  When the kernel
> with the whole series was tested again, its v1 ext4 IOPS were 2.4% lower
> at the same number of instructions per I/O, and I don't know why.  The
> table against v7.4-rc4 and the numbers in patch 3 have the higher
> result, the table against BLK_CGROUP=3Dn has the lower one.  With the
> lower one, patch 3 would gain only 0.1-0.3% on v1 ext4 instead of
> 2.6-2.7%.
>
> Step by step, raw bdev polled against BLK_CGROUP=3Dn without patch 3:
>
>                        non-root cgroup      root cgroup
>                         v1       v2         v1       v2
>    v7.4-rc4          -11.1%   -12.0%      -6.5%    -6.6%
>    patches 1-2        -4.9%    -5.8%      -4.9%    -4.6%
>    patches 1-3        -1.4%    -2.7%      -1.9%    -2.2%
>
> What is left in a non-root cgroup on v2 is spread over several places.
> In the raw bdev polled profile, finding the css and the blkg takes about
> 2.0% of the cycles, the io controller's per-bio iostat update about 1.3%,
> and rcu_read_lock()/rcu_read_unlock() about 1.2% more than with
> BLK_CGROUP=3Dn.
>
> Link: https://lore.kernel.org/r/20261203130234.3718286-1-changfengnan@byt=
edance.com
>
> Fengnan Chang (3):
>    blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
>    blk-cgroup: set the blkg lookup hint when the I/O path creates a blkg
>    block: check request adjacency before blk_rq_merge_ok()
>
>   block/blk-cgroup.c | 46 +++++++++++++++++++++++++++++++++++++++++++++-
>   block/blk-merge.c  | 11 +++++++++--
>   2 files changed, 54 insertions(+), 3 deletions(-)

Does following patchset fix this performance problem? IO fast path no longe=
r create
or reference a blkg anymore:

[PATCH v4 0/3] blk-cgroup: store blkcg in bio before blkcg_mutex=20
conversion - Yu Kuai <https://lore.kernel.org/all/20260920092351.2434283-1-=
yukuai@kernel.org/>

It's been a while, I'll resend this reviewed set soon.

>
--=20
Thanks,
Kuai
