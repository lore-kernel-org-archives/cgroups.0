Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651382;
	b=FsQHbOOqI18yA7dBUvKRSEEPn7AAJ13HwssLvw3kuq3U+dTOwXPHwj5r1Yn1jihmAbqx
	 5Qh7kxoFbaJeaqkpEW/3KuO+gFaL1PaCMKR9H9NlPwBEL6IQpTkGkKtHDJBbA5EqPjnzD
	 fGog5Noycs6DqKafBX5xGD2YD0stYWcH+tmCbtT3+X3d+so6shbjgJtkTgZk+BItcW3hn
	 GWCjYxs5wZD6lZrGY622tfSFFthziAE3Q/YC5g9Eri9/k5i4ZJFqfeoQJYJCNJ2VW1abq
	 nlazF6gut2Qc1vzU93fz/e/1WcH3nRRInEGLmSAf18jIcwZ51u2nHvcQ+gzPn0B4Veg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651382;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Da7ycG9csMP+fpUjRosdOWWteH8STFbXKXMfhRXfdNw=;
	b=x32KW+QJ2cDYxGuCuZYPYdkGDrqmLfrsnodssYdHLGpJJ91CIFXnK0wVJqCKOeh3u9o3
	 ZeiErL8nb4unxz57Ou9XUittnDbR9bQDBaW+8BnYJ5vMdZ7vrr0z7FtzIDScDnuUliwY3
	 Kxdj0WtXsljGQX4nLYujkfbjG00Zm+HQd+e3IRbe6J/WGDIXQGdb5mSdazxoDapUuOciU
	 05ORBuQwFPOH4B/MrY1Ug+MpDOGLIJRmKIodYoYo5iFP046HszoEuZaSOQWXPxKZgjIMC
	 LHkYf+9tTfZSTEaXphXXKeFSZWLVtQkRVoteLuHp3TQpZUPbcQubLkSnU3LTHLJ+53w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDpHddic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6806D606A32D;
	Mon,  7 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDpHddic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5251F0093B;
	Mon,  7 Dec 2026 13:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651382;
	bh=Da7ycG9csMP+fpUjRosdOWWteH8STFbXKXMfhRXfdNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kDpHddicn3OaeZkrxboJ0iSGjWdHjDJYxYLdOBJqR0BsKY73Q6QqyiA6AZOqQYzBB
	 xBGOWNAoI88WRRZH5AE6w58MfedTPeGxcjSFFhn6jhUtcP3GHraRwGTFeFXqRDIrV4
	 fVZomyQmbteqjbK8RobrlhMPgUb/NuXZ7FDLuLiG5Xa17PJetyPvUm7qCQTo8mNjpe
	 CpTw0V8wsL6+FuBg2iaVjqM6OeCus25VJMx1uobdJa+wvul6KpVc5ZmR6PYA6/6LqV
	 tf69zLf6ck1JjcXLVAvU+SlaoHqJvPlbBK7D+E5oKXkprbquRJ/Hq8GwmaCXfI5Ntb
	 jf8aaG3Cvrz0A==
Date: Mon, 7 Dec 2026 13:49:40 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa5F__BzAO1J3nu@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <axY59QWm-COPkVam@chrisdown.name>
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
In-Reply-To: <axY59QWm-COPkVam@chrisdown.name>

On Sun, Dec 06, 2026 at 08:45:41PM -0800, Chris Down wrote:
> Hi Harry,
> 
> Thanks, I see the warning in lru_gen_exit_memcg() and the skewed nr_pages
> left behind on the parent and have verified that this fixes both.
> 
> As such feel free to add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Thanks a lot for quickly reviewing and testing it, Chris!

I'd keep the tags with Qi's suggestion adjusted (as it's a trivial
change).

-- 
Cheers,
Harry / Hyeonggon
