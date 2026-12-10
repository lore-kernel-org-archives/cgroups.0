Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883036;
	b=Nvvq3hZRS3WSlQcPoVPJIdU0QxJNgNvg2RJuRkvCmGS1dyLoLQSaxnQ17SWyrRqCfILv
	 7z/y9+8WmdrIBU9VR2AzP0EzBe4um1l4LuAkULFTqQIGm8O0qwcLLoQDSCbw6iZjyJ0ae
	 CtBnDt7PXd2HmbILrDoNLIXUHeiVEtQAJ7+TCONGiTEFYMq0EsLU98IyOJ7XNgBfR+p13
	 EQQskm7l/0R5gLc/9xjwHxIWYddEC7U9TQgG6Wl3suBEt4npmZaKMV4JZH9WukzjLnBTN
	 uj1AChnv/N6MByRWIeff1RZqPyxwxgtNK1k7+yaRxOBb7+9kkpkN6umxP85Sql6fHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883036;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PUWmv4ZJNUWhWfjm8PdmXMmOqWrJNlEK6xZRLtzpXb4=;
	b=ljHW0KYzEkyc32p3Ebxhjg64a0k4/f60QPXVt0TlP++gfo8IBNcVqPsc6dtBu0Evglgj
	 WdJUn/zj//wk4qMTpmytx+xmQugNJ3tK+RuwRXM11xYz2pzkMbg1pSlW37kgj9iI1xNFT
	 SFZDfLzSMP0D5P0IoBfsPvyYnX98OOLlKaSr8FGW9IYKJuj21LQttpT5H5P4OiQVnp2tK
	 WyIqCAY7MOI9knmDuawp5F//b9Pf74Ku2Ub80qmyFOiR8IM7nZm8Ww6DAQ3/t7PjQyHNR
	 5+G9TokeMoa+SlaTyUum9R+KFEFHL0id4/oUqKmre08Qk6uGVWl/B0Bykc0p0se+Pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jQ1Y6Fz3;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67097606A31A;
	Thu, 10 Dec 2026 06:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67097606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jQ1Y6Fz3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883033; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=PUWmv4ZJNUWhWfjm8PdmXMmOqWrJNlEK6xZRLtzpXb4=;
	b=jQ1Y6Fz3u9WGNSfyKG3apHIlXr7m2sgEIARi86HPrS4S9T/Z0dXaD0dNxZih71vr6wBEpOXwk+9HdWOyLxA2gdHMWl/1jOOsK7nau3DYhLLo+9fXXI7TWrSlNrn8vjDTKmfRs3QX5QXfhhxWtYnAq8oimoZGDMmy6/D36/kImvk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=23;SR=0;TI=SMTPD_---0XGvlE3-_1796883030;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvlE3-_1796883030 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:10:31 +0800
Message-ID: <9d052161-9f13-48e9-8075-e49ee96d6c86@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:10:29 +0800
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
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 7:14 PM, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>    Workqueue: cgroup_free css_free_rwork_fn
>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>    Call Trace:
>     <TASK>
>     mem_cgroup_css_free+0xc0/0x190
>     css_free_rwork_fn+0x121/0xfa0
>     process_one_work+0x98b/0x18b0
>     worker_thread+0x4e6/0xdb0
>     kthread+0x314/0x3f0
>     ret_from_fork+0x5dc/0x770
> 
> Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
> turned off, and by 2) walking all zones as pointed out by Sashiko [1].
> 
> When MGLRU is off, its folio lists are already empty and only
> nr_pages[] and the active/inactive LRU stats are affected. This adds
> a slight overhead in the reparenting path when MGLRU is
> disabled at runtime. But let's fix the correctness problem and avoid
> optimizing it prematurely with additional complexity.
> 
> Skip gens with zero nr_pages[] but only after splicing the list, as
> it may still hold folios of another generation. Document that as well
> as it is not immediately obvious.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---

Agree with Barry, this patch fixes two issues. Anyway, LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
