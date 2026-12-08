Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694142;
	b=k1lbol6cQp2FThfLZPbCF4wDvr10iJoi+gt5yIpcdK8x3m5suCjWUpo3riMIm1lNu5Yh
	 qe9E8Vj/ob0yXoWym5Pz7ejyXc8SBOFiv7J0QXf36srzHb+DG55BSvXerfqfwOQluj1An
	 BlIdI/a0/AjdscbOHHqBmFbt0Ju2meILgLMMfCLSISZq1s/+ZYlaQG2ylmwUf7w+szKdi
	 jT4QkonFk7NWVw8evrl8u6bgVY2pulmhWae+6fS4SSJ/gvLK+Dhx3pfjLt4fABOvbxYPZ
	 4UCQWxuRYAW+CjUORfLuh2Vtf9OYUbTdgA1ZzNGot6SPx2FgcS3j37B+rmLCNZqeWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694142;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3UuafAs41LysPhd0cwFyNVNRyL7UC4bfe2as5ppJBK8=;
	b=nDgXRSasKx2IE6kngofCsWzK80DEGt3TbPRRdDDZWsdiJMFLTMFygIFIX9MPJ5u+hhu1
	 Wa4AQar/2AXRwCOcFSOAd2rCpD4RfT7HrmjBWWpeGBgg1yTUwWuGtXCotLk3GXbTT98B5
	 lImRJW2xfoA1Qk5SUV8eUo63VNvGxSGO9K+a1OWNCdxAUmNK7PttyybtDTxeM0x+B0We8
	 5DQwEBGPD7m8tNOFC6Hl/H6XvFalhJyH+buI9AHaSB4x/O4P8W1PkDq1OeBburHyH/Ttm
	 sIAJf1XsKAkh+iWiJlOuIbm3jmAdegTIGiCWC7oYn2zrSztPMExt+FV54U/8pxvvC8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWvssfqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74624606A31D;
	Tue,  8 Dec 2026 01:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWvssfqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D469C1F0092B;
	Tue,  8 Dec 2026 01:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694142;
	bh=3UuafAs41LysPhd0cwFyNVNRyL7UC4bfe2as5ppJBK8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YWvssfqFoy/wwdsVaMoyOk9j8kXCPpyw3NvZ9kd+kvOw1VjMCf0t0hd1JGuSrCOt2
	 B2mQeAFw+5fQf4MxdJ7XXYpjWFH49bc5Vh+eNY9acFrQHpeExOYb9fzUNPCX0+BbJJ
	 HiTlt8Z3AnNiHSVjeSkHkYVS5TCx5X1O3V+0SXvKlcqaJJTi+hbj6w8sy+nalfa6+6
	 DYaVDabCJhPqkDXMx9W31wJXKhgxQjSVsBGUlPh5bpF1cW4Uv/OZVy1E7w9QBqBUAG
	 mJWJ8GGiDPVsmIU/F7aTl/jLzsmafuE19Usd91jg9ZCQV8u8OnBLQ9HXUIpl2tY/Mz
	 DiVnTCnEm+j/Q==
Date: Mon, 07 Dec 2026 15:42:21 -1000
Message-ID: <5f07fab20114f1acef8f9c8cfde817d3@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Jens Axboe <axboe@kernel.dk>, Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH 0/3] blk-cgroup: reduce the per-bio cost of BLK_CGROUP=y
In-Reply-To: <cover.1796614246.git.changfengnan@bytedance.com>
References: <cover.1796614246.git.changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Fengnan.

On Mon, Dec 07, 2026 at 06:16:43AM +0000, Fengnan Chang wrote:
> As reported
> earlier (see Link below), that costs IOPS on single-core io_uring 4K
> random reads: in the tests below, v7.4-rc4 with that commit reverted and
> BLK_CGROUP=n gets 2.3-13.6% more IOPS than v7.4-rc4.  This series
> reduces that cost.

A bigger point. While the root blkcg is the only one, can't most of this be
turned off with a static key? Skip the association and leave bio->bi_blkg
NULL until the first non-root blkcg is created, and treat NULL as the root
blkg where it's used. It's fine to have some inaccuracies when the first
blkcg comes online. That should remove most of the overhead when blkcg isn't
in use.

> Patch 1 lets bio_associate_blkg() find and reference an existing blkg
> inside a single RCU read section.

This adds a fast path next to the existing one. blkg_tryget_closest() still
has its own RCU lookup and a miss in the new path repeats it, and the root
and non-root cases are now told apart in two places. Can you restructure the
existing path so that there's one lookup path which does this, instead of
two parallel ones?

> Patch 2 sets the blkg lookup hint
> when the I/O path creates a blkg, so the radix tree walk is skipped; the
> hint still covers only one disk per cgroup.

It'd be better to keep the hint more up to date. With this, it's set only
when the I/O path creates a blkg and never follows which blkg is actually
being looked up.

> Patch 3 checks bio/request
> adjacency before the more expensive blk_rq_merge_ok(); it touches only
> block/blk-merge.c and doesn't depend on the other patches.

This one looks fine to me.

Thanks.

--
tejun
