Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803059;
	b=dHGZ8GNmgtPPlYxZXFlBWl1F9DNyvzpYQ6Y6E1/+P1ofNS+PUjp43s+WmwWvA52OFGgt
	 u6z59QM946JXgq+Wx/7Aenp3u74VB9vLj3m4SVhd8tf76G3xbrf37CC+YSUMDx7Om6BrB
	 +ObPNTLy/J2SIridu1AdOmrnGWpoXRZxjqh6aEciCD2QuCJpPznL7Ex1jgCkDQ+uLHneK
	 nLPwaxC5RT3RA3FvkkQBFkUltC3S2IPAnVEN/Eb5koj4OyxS5C48eJflqQVsn5is8LvJl
	 KM1gn9cjA9No8YeLLpPJoHwy0fJ1mD2esFxC7dU1NdKzqk2st9bHyRo5L7qsjB1Lwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803059;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dwVHVz8TC+CArpo2HX1tSpLb4IvhHDE3uKZxAFML1uE=;
	b=EOUEzDwofis4/H7fULLFAICv7OGyftdNQocpi0h8C88EEjl9pCoT5rVUaJtFQWUb/8Ac
	 eNFtByGhZN56Kr2UFjW9WchM/x9Eww7LOtE/ygh8IcyEDmtdKgk0tFUkd8AdtV7ut5bOo
	 wlxRRP37j7wgusyAlWyp43NrOSfVgRpUHpR3IS0cZVPz8TT9uM32m1Ts+6vbX4DrdeyoU
	 omtv8ni1QvcmRnKxh/CyCMiCdbBqpJW30LtF9qIzKS4OrpDH3pt5MBl4isFg/9Z1h6Kmy
	 8M8RxonSkipY8+g8mRANTcSKz8Eb9pkkW9VroK++XS0CLR3q08djPqTvmBACIDJrWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C0PTgaLG;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE5F606A688;
	Wed,  9 Dec 2026 07:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE5F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C0PTgaLG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796803050; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=dwVHVz8TC+CArpo2HX1tSpLb4IvhHDE3uKZxAFML1uE=;
	b=C0PTgaLG+yOQ0LGGtsvdhc6emOzQ8kgLv9/D1395Vky9yveQxcvsW85HFI8KYyiD7bPU6fDWNgqu1nWwChyPtTR+tjzSO+aai4i4VdlcZOxRDIPb6hKq42GSqBAbbNaBap2cWNV3dkiWNlNq5JXKTlJdwe2DszNi0H5TXnwoGl4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGsTDVe_1796803047;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsTDVe_1796803047 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:57:28 +0800
Message-ID: <60290376-55c3-4c87-860e-5b6de4ee846d@linux.alibaba.com>
Date: Wed, 9 Dec 2026 15:57:27 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
To: Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
 Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
 Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>,
 Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
 <20261204173929.2355221-2-hannes@cmpxchg.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 1:39 AM, Johannes Weiner wrote:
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
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
