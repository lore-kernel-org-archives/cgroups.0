Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713754;
	b=wy24OMsnxmFbh0Ghg9eW2LSJ0rOYNirX47Nt3OqgCK2oqjsiPt7BaHxTgBXUN7sKze9S
	 NeEc8XIlxloRpnEcgPJu+5ZAYeZKwhZD6lKsNZhFVD+Xfo+mQ72lXgGCN8fxYqyo2Uw0X
	 ROWJqfZ2zKKn/zXf6u8lNpzcjsrC4Hfc5BidoXrAHqU2hIBI4vHHWIgA9QWSZ6dV++ZFq
	 nISm4QXdXJOhTM/ORf+zpr2dS4cwtxEG3YFOwirOtifBJPQ06ZRjcrSyA3Bfz7Xc1Dzgp
	 xnNYWC9hv2pebs/iUsDXyLseUPEdvGYQ2W/gkXvmKRALMHnsh7713BI7zBEUSbb//rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713754;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Lms-Return-Path:
	 X-Original-From:To:Cc:Subject:Content-Transfer-Encoding:From:Date:
	 User-Agent:Mime-Version:In-Reply-To:Content-Type:References;
	bh=pJynuqwgMI795QkpNCMW0mM3b9BvZ2aFS0GV8Yh0n+o=;
	b=S8IVFBtAzHi66DReKz3cLq1MV+qLmVNtVfTb2FZEtVLC1bpQml206Ve3sfJk35E4xb+F
	 zby4y32o5D1aZcL2thevAznaFJySu5kz+eb7DVVeO/HlgJrd2jsEZCIrqMTSFTf0K/Dkp
	 zO9J23+h6CRcBonQT82P+fVB93EhVd3Qp6oIJjtlZuElOVjxpNn24nUOmSNXLYK3n5Ohl
	 EqAs7sf17nf2TB9EWi7FopfHke+mNLuqPeqfLkYU4Q+Xwz1Wewv/JIZIVvB/zijiKXl8G
	 up3or5nQxkFdHRF7ikyW4/UUiNqYr8TIHHO/gXZsYRAMXUENwvMjmZmrE6wLnkJLhhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=H1rNaajJ;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00C5606A333
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 07:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00C5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=H1rNaajJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796713745; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pJynuqwgMI795QkpNCMW0mM3b9BvZ2aFS0GV8Yh0n+o=;
 b=H1rNaajJ6Gp8YMxD2GCbo7p9E9SL9wSCfymXXgk9q4BAMI0MUUAoiGVdXCimD0nrzegQ/G
 uxGySarv9MXNGZtqGNAHbhUs43hXK6Tbvq19Y4wC3yXFHjAzITfPPYqaMErrajdoxtojYi
 lwTG1IIQIIxzPZcldbqp0prWi+5OckD6W+7YCpNvCmWhppM7iYQQMDaJ2nvZjbteXLQfxx
 hhq/sBgQ81p83yTj3OXpF/gLJt54J0VabI3NgTzApazw2dMBd26nHd4U2H6MV8Uk6sehhf
 yW/To9MiYqjtZhJt+lbmOlTdmJdyPWWo4ECOpGXUNx3Onagxl4O0xfLuscftow==
Message-Id: <6cbf0581-2278-4983-9d09-f3fdae45d1fa@bytedance.com>
X-Lms-Return-Path: <lba+26b17ad0f+64fd3b+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan <changfengnan@bytedance.com>
To: "Tejun Heo" <tj@kernel.org>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Josef Bacik" <josef@toxicpanda.com>, 
	<linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>
Subject: Re: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
Content-Transfer-Encoding: quoted-printable
From: "Fengnan" <changfengnan@bytedance.com>
Date: Tue, 8 Dec 2026 15:08:50 +0800
User-Agent: Mozilla Thunderbird
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <5f07fab20114f1acef8f9c8cfde817d3@kernel.org>
Content-Type: text/plain; charset=UTF-8
References: <cover.1796614246.git.changfengnan@bytedance.com> <5f07fab20114f1acef8f9c8cfde817d3@kernel.org>

Hi Tejun,

=E5=9C=A8 08/12/26 09:42, Tejun Heo =E5=86=99=E9=81=93:
> Hello, Fengnan.
>=20
> On Mon, Dec 07, 2026 at 06:16:43AM +0000, Fengnan Chang wrote:
>> As reported
>> earlier (see Link below), that costs IOPS on single-core io_uring 4K
>> random reads: in the tests below, v7.4-rc4 with that commit reverted and
>> BLK_CGROUP=3Dn gets 2.3-13.6% more IOPS than v7.4-rc4.  This series
>> reduces that cost.
>=20
> A bigger point. While the root blkcg is the only one, can't most of this =
be
> turned off with a static key? Skip the association and leave bio->bi_blkg
> NULL until the first non-root blkcg is created, and treat NULL as the roo=
t
> blkg where it's used. It's fine to have some inaccuracies when the first
> blkcg comes online. That should remove most of the overhead when blkcg is=
n't
> in use.

Agreed. I'll add this in v2. But it doesn't help once there is a non-root b=
lkcg,
e.g. on container hosts, so I'd like to keep the active-path changes as wel=
l.

>=20
>> Patch 1 lets bio_associate_blkg() find and reference an existing blkg
>> inside a single RCU read section.
>=20
> This adds a fast path next to the existing one. blkg_tryget_closest() sti=
ll
> has its own RCU lookup and a miss in the new path repeats it, and the roo=
t
> and non-root cases are now told apart in two places. Can you restructure =
the
> existing path so that there's one lookup path which does this, instead of
> two parallel ones?

Yes, I'll restructure it.


>=20
>> Patch 2 sets the blkg lookup hint
>> when the I/O path creates a blkg, so the radix tree walk is skipped; the
>> hint still covers only one disk per cgroup.
>=20
> It'd be better to keep the hint more up to date. With this, it's set only
> when the I/O path creates a blkg and never follows which blkg is actually
> being looked up.

Right, I avoided updating blkcg->blkg_hint directly in blkg_lookup()
because blkg_destroy() relies on queue_lock to prevent a destroyed blkg
from being written back after it clears the hint.

However, Yu Kuai's v4 series [1] removes blkg_hint and the radix tree,
and stores the blkcg in the bio instead of the blkg.  I posted numbers
for it in my reply to Kuai.  The static key and patch 3 make sense
either way, but patches 1 and 2 would have to be redone on top of it.
Do you want v2 based on v4, or on the current code?

[1] https://lore.kernel.org/all/20260920092351.2434283-1-yukuai@kernel.org/

>=20
>> Patch 3 checks bio/request
>> adjacency before the more expensive blk_rq_merge_ok(); it touches only
>> block/blk-merge.c and doesn't depend on the other patches.
>=20
> This one looks fine to me.

Thanks.

>=20
> Thanks.
>=20
> --
> tejun
