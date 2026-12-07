Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615580;
	b=jLWnL1QjYpzEAl0LQ18q2d+OSfP0667YJoiNVxIRCcuMX3oKcJeY030yn3ZYefIEUKve
	 I5BmST/6Qn+716OH3Bf+QGZ741ftaLxWPl5E8EF9zXSkxW6o2oKfMLERiKdEi41j7mimo
	 uw0ALeFhnUtjWkzGKyqswYIDt1i2MravhmNahzFcyBdcuEK5VZ6xmaJMm6jVrGpXZCTrO
	 S9LNQ+PbyELeN1S+3hGohD3EZBqCGxCAUX15T5AjDqh8fvBXXaDWWUSnrHDcgffxXGsH9
	 4v4yLrxaK5ipUNC2uB0YMr5MyUK8ynpKXUC9wMKllBhBubCvzzUt1yllyOicU7eVqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JdzM433z0QsYXMPqUqf2eqWrn610RM9AUx8ixM6Z29I=;
	b=WzvdvqsW+Xs07koMcGlMWWpDTbPQ8nten0CijWA4g/Ppv6VH4vT9+WyuQxLvDX2Htb7K
	 d09AEq/cPw7uiGL8ikUBsFKdDEKkBkIWXVY0r6EqfL1UXm3wcefvqD0x1aorYQ9sguvcq
	 iRKNbFu4DwHU812e9sSdTxlEhjCT8Pu+0pgYZbpHpBJLzaNkh0EuIfcG6aKw0abuwcVvC
	 XM4e2+QRvCHqO8Wi9aTWRLlOZcq4FfS+5wfd/Y7vLB+QRGaNAvqS+CpFif3QBgY0Oxl4b
	 kDhP7RdIY5Sj+UJ6CunMq65F8ckmEG9jijoBUMXNaJcviW2sBC2o9dlor+qIUTeRshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CTwAyMyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FB1606A31D;
	Mon,  7 Dec 2026 03:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CTwAyMyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB5D1F00936;
	Mon,  7 Dec 2026 03:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796615579;
	bh=JdzM433z0QsYXMPqUqf2eqWrn610RM9AUx8ixM6Z29I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CTwAyMyxwMlD4tVDfLbRW4Ylu01Hty9VbAFewgaWKLVrONguP1TcgeRJMS3x34im/
	 Us4LKMWbgKJGeaOY+nXA2pjv4BGdLJDOGs/0aVi5Zgr+ptnWcziPe8kZtVw+yB4v3O
	 WqBC2GuLBTHEzkl/iatEwc2/0/vlTHfu5eGkKogw=
Date: Sun, 6 Dec 2026 19:52:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 mkoutny@suse.com, david@kernel.org, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, usama.arif@linux.dev, david@fromorbit.com,
 qi.zheng@linux.dev, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, xlpang@linux.alibaba.com, ryncsn@gmail.com,
 gourry@gourry.net, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
Message-Id: <20261206195258.8b0146fd005ea26ab7dc52d7@linux-foundation.org>
In-Reply-To: <4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
	<20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
	<axLPxM7DUjURvh1T@cmpxchg.org>
	<4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 11:39:20 +0800 Qinyun Tan <qinyuntan@linux.alibaba.com> wrote:

> > This also fixes
> > 
> > https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> > 
> > Would you mind adding this to the changelog as well as
> > 
> > Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")
> > 
> > please?
> 
> Thanks for pointing out the debugfs issue, Johannes. Happy to add that.
> 
> Andrew, since this patch is already in mm-new, could you please add the
> following to its changelog?
> 
> This also fixes a NULL pointer dereference in zswap_shrinker_count()
> when the mm-zswap debugfs count file is read with cgroup.memory=nokmem.
> 
> Closes: https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

No probs.
