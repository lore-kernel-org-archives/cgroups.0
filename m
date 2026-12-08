Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721743;
	b=Cy2LhkIRp0U5rm+MuK0OQbBOSXIvTzH4e2meiRivjFWatQCtKzGENNgpxRWwDM7J84Ix
	 V/zral5Z/zeunezAmofMQ7h1qW7v4WIptmsO9NiSzwVrvhaP27zsgmO6kiDblCk5R/V07
	 24r7Hfj5/cuOHsrtIuDls1fqevkF4I4Z+YD5Nzqilfu8n816jUrCjhvaTRU1WrvcpJu6C
	 +kiqzOiA2iuAf4SDVnpN7ktIwZ1ELMwRjpBPNDqLtlBXAvmm2x8G+gQD8gh24C3/ktu9N
	 HE9/7R/4MnjK5BCPGRu5FDbk4hrGlHHHluPEA4zHPGCfat0JYXMJEHUkdVsRRskG9Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721743;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=mHZreRWE3WcAl8Q8zdAYfEPmyeDOXIh3FNS3rMLkVLU=;
	b=y0vu4/i+/hhUZyw4z01HTPkIBeskXyiYJCq5x4b0tkZFzoSVXwaDJxb3KqKBz3XlKDlB
	 U/OSp4/+GcewMp6huGAU4/H4KAG0JmCbeUxGMeTkutjpSnXpMwGaY3sb0iMb2QZOrPuLZ
	 wsJX1eMX38dx0wMWsfiupYECFQa8TSR6KsxjXnfixxZH10X8E9htnfn5ik73BTK902hYo
	 oh4YG9uoJWa2D4JXmIagWQoXVFOOnBDgjhGlnzGXWZI1Fh2/KW7amhlriypVpzlfp2KKS
	 oxrtF4Q5DbxygHpdo3+7D50WuHJZ3Rfia3cpNvp1uJI8OI1kVncQIPsCYDCyvslvNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E64606A32D;
	Tue,  8 Dec 2026 09:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id ECC5F68D05; Tue,  8 Dec 2026 10:22:16 +0100 (CET)
Date: Tue, 8 Dec 2026 10:22:16 +0100
From: Christoph Hellwig <hch@lst.de>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>, willy@infradead.org,
	paulmck@kernel.org, rcu@vger.kernel.org
Subject: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <20261208092216.GC1809@lst.de>
References: <cover.1796614246.git.changfengnan@bytedance.com> <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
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
Content-Disposition: inline
In-Reply-To: <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 06:16:44AM +0000, Fengnan Chang wrote:
>   __rcu_read_unlock            2.59 -> 1.25    2.65 -> 1.23
>   __rcu_read_lock              1.34 -> 0.62    1.32 -> 0.51
>   bio_associate_blkg           1.16 -> 1.10    1.17 -> 1.01
>   bio_associate_blkg_from_css  1.11 -> -       0.97 -> -
> 
>                                        root cgroup
>                                    v1              v2
>   __rcu_read_unlock            1.57 -> 1.24    1.49 -> 1.26
>   __rcu_read_lock              0.82 -> 0.56    0.78 -> 0.53
>   bio_associate_blkg           0.65 -> 0.85    0.61 -> 0.95
>   bio_associate_blkg_from_css  0.85 -> -       0.85 -> -

Somewhat tangential:  I'm surprised the rcu reader overhead shows up
so much.  So far the party line was that an extra rcu critical section
doesn't really matter, which is why e.g, a lot of the xarray callers
add their own rcu critical section around xarray lookup plus grabbing
a reference without an optimized version of xa_load that doesn't add
an extra nested criticial section.  Maybe that's actually not a good
assumption and we should look more into optimizing the spread of
RCU critical sections?

