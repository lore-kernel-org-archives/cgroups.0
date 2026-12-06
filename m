Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597991;
	b=PQDyOEoYBT2SJ3IBHl6+ckjxU7v9xOEHxiuEFM3uZpOU3GZHMN2s9MsxIU4y+6XvI1Dy
	 KPWLWYoNN3d39vo2ePPsmCSfknreqqhHGLyA3KCK8p5aBEIZZPWJSdwbMgMk3SR4t6VNh
	 eYfISmLVGQFNvGbazpPQBduPaDlwtR0e9+hujfHYr3EoFLgukOtcVFQXxWWQ8O/LH2b5t
	 /fj6ljwtlHwFQ611y/ZxpepqyC5w7kwFeHsy76SE9AtL6C64k07Q+huPdnQ3cQNZZNf2v
	 eDTnffYV3C6uFlQva4OdC5fG7hI34z71Adw3fJ08rGEitdMYLkA9VVm0vAs4bAo69+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qYq5xs3S+GPIbylVY5FKGvm2P4P7vghyQlvvypXiM4g=;
	b=4/539ym04YKqKJi+4CwHsOPtkmMGzHrSMVgOQuE4kvrr2/6lFso2+Iqv1X5rRyBHcpjK
	 KQKOeSkMyOdDTWoZay+tP98lQYGo4bDsbE35ECLMkRW/YhlBDcPVZ/6zfBkrIjXi89fDc
	 n4XsE2lcxXS6/QUVnsBmTWOw8nUStk/2oqtTajBe3OIV3zTmJr5rWuTD8x9+3uWriECxi
	 SMew8Hmb1D/zkTcxwJoMOhZMFggNUfmD7vkvAgYUdlydNAfthxgbvQyldTQsj0gKOe1Wu
	 8yl1q5k5ApLNu0pYCR1cCe5Ae1LTstdBztoCvL/JTnVMIGD437cccDB2lk06sB0P8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="HrW4/Pk6";
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0167A606A31F
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 22:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0167A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HrW4/Pk6
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XclyseP/A5mOtI2FH1ubd5Id0usPN4EVujO6s/UKSfM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796597988; v=1; x=1797202788;
 b=HrW4/Pk6LbXc2eg2pvINLJp9Ho9Q2FKPZ9SxdyqcAy4D44XEyFH8gcdSnOw5IYxJ5XtWRASP
 OVXjhEa220hBghW3kJqfgN3m0C8EA6nf/yvUsftUS2LasKHBtnco63US+T/Q3bQ63Z9S8v5enMi
 gK2LgC54P/uDQBVJbExA0Y4s=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 873dc6a9dc379660;
	Sun, 06 Dec 2026 22:59:48 +0000
X-Mizu-Trace-ID: 873dc6a9dc379660
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:59:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>, 
	Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
Message-ID: <axXoylkVVgaJEKER@linux.dev>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
 <20261204173929.2355221-2-hannes@cmpxchg.org>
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
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>

On Fri, Dec 04, 2026 at 12:39:29PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> If many child cgroups each create files on many filesystems, they can
> consume several times their parent's memory.max in kernel memory that is
> not charged to any memory cgroup.
> 
> A memcg-aware list_lru needs one struct list_lru_memcg per memory
> cgroup, and each superblock has two such list_lrus: its dentry LRU and
> its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
> cgroup first allocates an object for that list_lru, and stores it in the
> XArray lru->xa. The struct stays until the cgroup goes offline or the
> list_lru is destroyed, even if the object is freed right away. So N
> child cgroups that each create a file on each of M filesystems leave
> 2 * N * M structs behind, plus the XArray nodes that hold them.
> 
> None of this memory is charged: __memcg_list_lru_alloc() masks
> __GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.
> 
> Charge the structs and the XArray nodes to the cgroup they belong to.
> __memcg_list_lru_alloc() makes that cgroup the active memcg for the
> duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
> the nodes, which the XArray allocates itself, are billed to it rather
> than to whichever task is running. This covers every list_lru,
> whether the object came from kmem_cache_alloc_lru() or the caller
> allocated the lists directly.
> 
> The deferred split lists are allocated right after a large folio was
> charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
> a failed charge fails the way the folio's would, and the fault falls
> back to smaller pages instead of invoking the OOM killer.
> 
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Hugh Dickins <hughd@google.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
