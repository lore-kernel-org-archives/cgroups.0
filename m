Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713761;
	b=S9cvSiSS4+GiDbrDuBP3ZU2ho4bKD9SqOT0uMZKS4HIv3LRR25OSZy6mQjbYbxuGqhaj
	 9m8O6+w78buBYJ1+8p4R3szT1lymsCL9S+Q35OgVbV76pIP0ijEWV8DFn2AfUt6B1dJ0D
	 wXhz+HVw7MeAiJy7xD4Hf2ASJ7y/FijANrh9wJiSlWd5uJ7A/nCEmGBUsR0griCMA0dgK
	 UyyjhaFZVyIjfBoA8MJ78iXWHeli2U1PBxGiKN8b2zjoTVFoKLqnb8kCoIp6jm5WbjI50
	 ENQjYc2wqEfkCERopYjs2jsvm6sEBNr8Mu3StFHxkCOyl9qCNN2nmTtUwVTFT373avw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713761;
	h=DMARC-Filter:DKIM-Signature:User-Agent:Content-Type:Date:
	 Content-Transfer-Encoding:X-Original-From:X-Lms-Return-Path:
	 Mime-Version:Cc:Subject:To:Message-Id:In-Reply-To:References:From;
	bh=IjvQJTB0toa/sJhCLRFhbeArK2d/9+CvDSPAXiicySA=;
	b=u/gt3BXOnEJezlRlWpayd+mxZkZF+O2wCJ4R2wLsaszV+NQQAaJ68clvCZclKtcaIESl
	 9mJ65ae77nKPEHfkrtEII8cDa47dm6ikGqlEUBwtU6fETOERB3RTT72EvnJKKiHJPY4YJ
	 r6KebZ+FThMXg7JsTH8zYTwKkq4GUSVLDGIdY1Tu6wn7lRVR8bUqVj8s9b4h39JnFmI5s
	 Ermk0Vul6HqtE/Gx35k9bKyN2np7hwsDylqkRDTUj3mLQ2DsNrXG+HIAeO3wWaVXvdkke
	 DKEcqVjLSJSooINA/eZlJFix/BeiPDQS7IMkRCvb4uAXt6qcXP+6oFuBuDDvTWKT8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pPRmtoJo;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FB2606A68B
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 07:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FB2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pPRmtoJo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796713755; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=IjvQJTB0toa/sJhCLRFhbeArK2d/9+CvDSPAXiicySA=;
 b=pPRmtoJoz37m6dLHjAGGxZBxYI2+whzZfWJLGC0FAECC9lFEgyxQUvqXjIAi9QkTdoLr9S
 ZjjrCnlgAPGNPUtvPIDQ+tASzdKNrd/zFtdj+SflXmgaTztOsORHumR2bUz4FsJDj9W5T8
 82c7d91th8KEjxCifFySLGCaaqvxy3ri4Dm+42igXrxMJO/yT6yi45FlXQlPCB3LF760A4
 xcMScWWYUNqSQ/XCKTrHOpygTkw8c5/gu0JYGHlGr0By3YLYKtnw2Ccgka8S/itms5uZmv
 htKYJ24dQOLRmY24ChJjd+vopb+9i3TfkwKb/GVgnjnumGr3EC4zHFWMGHt8qw==
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
Date: Tue, 8 Dec 2026 15:08:59 +0800
Content-Transfer-Encoding: quoted-printable
X-Original-From: Fengnan <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b17ad19+2f3b3d+vger.kernel.org+changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>
Subject: Re: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
To: <yukuai@fygo.io>, "Jens Axboe" <axboe@kernel.dk>, 
	"Tejun Heo" <tj@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>
Message-Id: <0709f9eb-d562-4825-9806-fcd1b5f709cf@bytedance.com>
In-Reply-To: <c847e709-7a5a-4661-b760-1cc920cf6628@fygo.io>
References: <cover.1796614246.git.changfengnan@bytedance.com> <c847e709-7a5a-4661-b760-1cc920cf6628@fygo.io>
From: "Fengnan" <changfengnan@bytedance.com>

Hi Kuai:

=E5=9C=A8 08/12/26 09:55, yu kuai =E5=86=99=E9=81=93:
> Hi,
>=20
> =E5=9C=A8 2026/12/7 14:16, Fengnan Chang =E5=86=99=E9=81=93:
>> Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
>> BLK_CGROUP=3Dy is on in every MEMCG=3Dy build with BLOCK=3Dy.  As report=
ed
>> earlier (see Link below), that costs IOPS on single-core io_uring 4K
>> random reads: in the tests below, v7.4-rc4 with that commit reverted and
>> BLK_CGROUP=3Dn gets 2.3-13.6% more IOPS than v7.4-rc4.  This series
>> reduces that cost.
>>
>> Patch 1 lets bio_associate_blkg() find and reference an existing blkg
>> inside a single RCU read section.  Patch 2 sets the blkg lookup hint
>> when the I/O path creates a blkg, so the radix tree walk is skipped; the
>> hint still covers only one disk per cgroup.  Patch 3 checks bio/request
>> adjacency before the more expensive blk_rq_merge_ok(); it touches only
>> block/blk-merge.c and doesn't depend on the other patches.
>>
>> Test setup: 2x Xeon 8457C, PREEMPT_RCU, t/io_uring 4K random reads
>> pinned to one CPU, raw NVMe block device (polled QD512 and IRQ QD128),
>> and polled QD512 on ext4 and xfs files, from the root cgroup and from a
>> non-root cgroup (blkio on v1, io controller enabled on v2).  All kernels
>> were built with the same compiler (gcc 8.3): v7.4-rc4, rc4 plus patch 1,
>> 1-2 and 1-3, and rc4 with that commit reverted and BLK_CGROUP=3Dn, witho=
ut
>> and with patch 3.  Each comparison uses two boots of each kernel
>> (forward and reverse kernel order), with 3 runs per case per boot.  The
>> averages of the two boots are mostly within 0.5% of each other (at most
>> 2.1% apart).  Instructions per I/O were taken with perf stat on the test
>> CPU.  The per-patch numbers in the patches are each against the previous
>> kernel.
>>
>> Whole series, IOPS change against v7.4-rc4:
>>
>>                        non-root cgroup      root cgroup
>>                         v1       v2         v1       v2
>>    raw bdev, polled  +10.9%   +10.6%      +5.0%    +4.7%
>>    raw bdev, IRQ      +6.6%    +5.1%      +3.6%    +3.0%
>>    ext4, polled       +7.9%    +7.6%      +3.3%    +2.8%
>>    xfs, polled        +6.0%    +6.2%      +3.5%    +3.9%
>>
>> Patch 3 isn't specific to BLK_CGROUP, so to see what BLK_CGROUP=3Dy stil=
l
>> costs, this compares the series against v7.4-rc4 with that commit
>> reverted, BLK_CGROUP=3Dn and patch 3 applied:
>>
>>                        non-root cgroup      root cgroup
>>                         v1       v2         v1       v2
>>    raw bdev, polled   -1.1%    -2.5%      -1.4%    -1.0%
>>    raw bdev, IRQ      -2.6%    -4.1%      -2.8%    -2.3%
>>    ext4, polled       -2.9%    -1.2%      -2.8%    -0.2%
>>    xfs, polled        -2.8%    -3.4%      -1.5%    -1.2%
>>
>> On BLK_CGROUP=3Dn, patch 3 alone gives 1.5-1.8% on raw bdev IRQ, 0.6-1.3=
%
>> on ext4 and about 2% on xfs; raw bdev polled doesn't change measurably.
>>
>> The v1 ext4 numbers are less certain than the rest.  When the kernel
>> with the whole series was tested again, its v1 ext4 IOPS were 2.4% lower
>> at the same number of instructions per I/O, and I don't know why.  The
>> table against v7.4-rc4 and the numbers in patch 3 have the higher
>> result, the table against BLK_CGROUP=3Dn has the lower one.  With the
>> lower one, patch 3 would gain only 0.1-0.3% on v1 ext4 instead of
>> 2.6-2.7%.
>>
>> Step by step, raw bdev polled against BLK_CGROUP=3Dn without patch 3:
>>
>>                        non-root cgroup      root cgroup
>>                         v1       v2         v1       v2
>>    v7.4-rc4          -11.1%   -12.0%      -6.5%    -6.6%
>>    patches 1-2        -4.9%    -5.8%      -4.9%    -4.6%
>>    patches 1-3        -1.4%    -2.7%      -1.9%    -2.2%
>>
>> What is left in a non-root cgroup on v2 is spread over several places.
>> In the raw bdev polled profile, finding the css and the blkg takes about
>> 2.0% of the cycles, the io controller's per-bio iostat update about 1.3%=
,
>> and rcu_read_lock()/rcu_read_unlock() about 1.2% more than with
>> BLK_CGROUP=3Dn.
>>
>> Link: https://lore.kernel.org/r/20261203130234.3718286-1-changfengnan@by=
tedance.com
>>
>> Fengnan Chang (3):
>>    blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
>>    blk-cgroup: set the blkg lookup hint when the I/O path creates a blkg
>>    block: check request adjacency before blk_rq_merge_ok()
>>
>>   block/blk-cgroup.c | 46 +++++++++++++++++++++++++++++++++++++++++++++-
>>   block/blk-merge.c  | 11 +++++++++--
>>   2 files changed, 54 insertions(+), 3 deletions(-)
>=20
> Does following patchset fix this performance problem? IO fast path no lon=
ger create
> or reference a blkg anymore:
>=20
> [PATCH v4 0/3] blk-cgroup: store blkcg in bio before blkcg_mutex=20
> conversion - Yu Kuai <https://lore.kernel.org/all/20260920092351.2434283-=
1-yukuai@kernel.org/>
>=20
I rebased v4 onto v7.4-rc4 and tested it side-by-side against v7.4-rc4
and this series (same setup, gcc 8.3, BLK_CGROUP=3Dy with no blkcg
policies, 2 boots per kernel and cgroup version).

IOPS and instructions/IO vs v7.4-rc4 (cgroup v2):

                         non-root cgroup                root cgroup
                      v4         this series         v4         this series
  raw bdev, polled   +0.1% (-120)  +10.1% (-290)   -1.3% (-62)   +4.4% (-18=
6)
  raw bdev, IRQ      +1.9% (-116)   +5.2% (-272)   +0.6% (-74)   +2.6% (-16=
0)
  ext4, polled       +0.8% (-116)   +7.5% (-338)   -0.8% (-67)   +2.9% (-17=
2)
  xfs, polled        +0.7% (-122)   +5.4% (-278)   -0.4% (-70)   +3.0% (-15=
8)

cgroup v1 shows the same picture: v4 is +1.0% to +2.8% in non-root (-148
to -168 insns/IO) and -1.4% to +0.9% in root (-64 to -69).  The two
v7.4-rc4 boots on v1 differ by up to 3.7%, so the instruction counts are
the better measure there.

Perf profile (v2 raw bdev polled, non-root, self % of cycles):

                                           v7.4-rc4  this series     v4
  __rcu_read_lock                            1.33%      0.55%      1.22%
  __rcu_read_unlock                          2.60%      1.46%      1.93%
  bio_associate_blkg                         1.07%      1.11%        -
  bio_associate_blkg_from_css                1.02%        -          -
  __radix_tree_lookup + radix_tree_lookup    0.84%      0.73%        -
  blk_cgroup_bio_start                       0.71%      0.98%      1.76%
  __css_rstat_updated                        0.25%      0.30%        -
  bio_associate_blkcg                          -          -        0.55%
  bio_associate_blkcg_from_css                 -          -        0.52%
  bio_put_blkg_ref                             -          -        0.19%
  blk_rq_merge_ok                            1.13%        -        0.99%
  blk_integrity_merge_bio                    0.22%        -        0.19%

So v4 saves instructions, but recovers little of the IOPS.  What is
left, from the profile and the code:

- For every non-root bio on v2, blk_cgroup_bio_start() now enters RCU
  and does an rhashtable_lookup(), and goes from 0.71% to 1.76%.
- A non-root bio on v2 still enters 4 RCU read sections
  (bio_associate_blkcg(), css_tryget_online(), blk_cgroup_bio_start()
  and css_put() in bio_endio()), against 6 in v7.4-rc4 and 2 with this
  series.


Patches 1 and 2 here conflict with v4.  If v4 goes in first, I can redo
the fast path work on top of it.

Thanks.
Fengnan


> It's been a while, I'll resend this reviewed set soon.
>=20
>>
