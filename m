Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737631;
	b=qY1yesJc7o6gDkz5D6fvmyBJYBuUnNf6gLzXq2kQoKT6lMwVWBQCneEIPlopX0otihtx
	 h2ZFfYwaqgE4MEwNdWWrYS8brlQncrur8lwUf7HZ2Iq6GyiFs3yzJGo1EfJroyQEtWB+c
	 s0P0ZPuE0zsDD32Jfl+arFAiv2i71eV+N4Py/ngLBfMBM+8M1/ngGpsO6SjQ5ucNZ1T0r
	 wlupxMwqTPHYzbjYHSOHWpptEmDbxUfiNu0ZIIhQaWkyOJxZcDVMK9d5wi4BDKkhvjx86
	 cmejKQYTOwP0y7T/khKl4crTeNv2Brk4WzhlFML8DWkfqU11ytOhiBtbF62gIkxBSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Xu+bP+80Zts3WY/8cxgKEx12f6TAFF6PNSnv09YBsA=;
	b=FRSJh7V3K5F70U7HIYl411U+9czK9WfD61Lf++S3i8jXc36Dz8BvrdPIq0Z0JfBplT/H
	 62kq3ELvMgHwJUnSxwPeEwQiDAmgyOyiKV2vKd5iaqY1l4rYpQbdIEfIUa+gtdz4qVQzq
	 /DcVsBWHVMZe0YRgOpeDbbgtdxW94n69kA7DbWAKYWbFAileZ1foM+HNX+j0Z8O0xrjEe
	 VAirGhIn7RUq+oexirXgcsQdvp+zvBowZfTqiKyiJcK6vGZqjFbiwg3C30+IyotptV6t4
	 HpIxtrTpb8okLhAW6CJf7gZcS+Lrt+HpZRtPNbhfr+YEPLK8NlBRDTppWKCQpjtJWjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19qNSKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972A1606A31D;
	Tue,  8 Dec 2026 13:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19qNSKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081C41F00936;
	Tue,  8 Dec 2026 13:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737631;
	bh=3Xu+bP+80Zts3WY/8cxgKEx12f6TAFF6PNSnv09YBsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W19qNSKwO7bmFuibr8eWr31j9exbLxhOCz0t+tb4SC4HZ/PM41uRKJd3fIh2OY8ZO
	 dlvTyDHH44+Ty8bCG7aov7j2cwczA4UZWZfUR1lM3mxiMfy4WSq5JIGxJcgNZ3kiPX
	 me51f/yn6Tkc5kQ1w7Gp/SzcTlZO375caa7fh4vdtz2aHCtypEoYXiV1WTiqdgsyVD
	 W9SD9hb4Gcx1rituF8g8ahFkv2tV63Eu+OlWfC8vKhfnPPz/yBjw1dRjn68M+gOH7/
	 gAGFW4YyigM47WYkZ7ybbGHgWzsOOoQDYBsJOv567izv/MAjIjs/lozm5DbyGm0urC
	 972ZWxTR8TPCQ==
Date: Tue, 8 Dec 2026 13:47:09 +0000
From: Harry Yoo <harry@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dave Chinner <david@fromorbit.com>, 
	Kairui Song <kasong@tencent.com>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Message-ID: <axgIAe6elnjZmeoH@thinkstation>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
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
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>

On Fri, Dec 04, 2026 at 12:39:28PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
> and relies on the XArray to free each node once its last entry is
> gone. That is not how an XArray is torn down. A node can exist
> without entries, and nothing frees that one; it also keeps the count
> of its parent up, so the parent and everything above it stay
> allocated as well. The API has xa_destroy() for this: free the
> entries, then call it to free the nodes.
> 
> Empty nodes come from a store that gave up partway. xas_create()
> builds the path to a new index one level at a time, and links each
> node into the tree before it allocates the next. If that allocation
> fails, the linked node stays. This is by design: once xas_nomem()
> has refilled the cache, the retry descends into the node and
> completes the path, and later stores reuse it too. But if the retry
> cannot allocate either, the store returns -ENOMEM and the node stays
> empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
> page cache allocates a node under memory pressure.
> 
> The leak is small, a few nodes per list_lru, and shows at umount.
> 
> Fix it by calling xa_destroy() once the entries are freed.
> 
> Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
