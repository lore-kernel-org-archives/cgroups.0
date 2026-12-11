Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981320;
	b=1IR16QSM3fTYuZs/yGI/7iD/VZTb7HwCgyG56Kce+JY4I9tjLlUGqU07a75Xslabb9Pp
	 d49iF0k/CDKOeKQOUE4Tl7hujawe+1JwvFvhJp0WAJeTl6KSbzjIp1ceo6w+or06NbH0h
	 eS6uqVuX9tPpvBu6OR6DX5Ao3mqO/2HYs4v66Nc6C4M+MLMn4yKo25goGu5XQkrIYYrQC
	 gg+bU9rqgUoXXdUZNhSNObvmKaWJsqQa180pjTJvlJoyEY6fnUKy0xDJtc5b0teAM9dh9
	 kkJ0IcsjONSyOOZ3r3l/tc34dM5z1afZlPrU1/7pnIbYC40MUtJtsmJfiCR/4eAExAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981320;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D12wOb3NlCoZutL9lPt46FyKeEu6TwWZd1/nKM+QUk8=;
	b=bV6fspPJ8amzp4jrdWQU4J7rsltcLaZSg2S//EdyaOU8jMWmC/wYsdDioN+1fU6lDnQ3
	 kECeeaXhC2Nc4CqiI58wnE4s7NrZwESQl7ZyCsWc57t/nwlPka0/aubzBoUhVwKVJrnJy
	 60SEGSaX/Mxje2pYpJpBc/RGWjvh1zFKIMOfLXRBBDqHx9728QaXLY8yU9xH2AzAQe7a8
	 63oubSyYdjq8GVjFF08bxiImslgXe0XaixC2MDPdIXzbg1P4cu47VDLN4bghjx6TDqmUs
	 BSR2oZD/PntBGFIBUMq94n8082pdteBqGLTFrvQhghChahDDTDHdSm5IVqCjjstp1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pjY5gekX;
	arc=none smtp.remote-ip=91.218.175.48
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBEE606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 09:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pjY5gekX
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hFk2aLj9Hu6MO6sKgFeWhNuqsLfXAIOpfeGpD4RxAMc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796981317; v=1; x=1797586117;
 b=pjY5gekXOIHPKO8VP3YZ6/55ZBQrRNi32/mYa+JUT4et3re4TjgaOV8z6VTiagkmVbj7QxO1
 RZNU1T6GkvkG7WPMMbv+byuQ1kHjou211q8pAlms28+Bpdl1yLQTGpy9HED4L2HnCJf3PAWbcRq
 jmPofddizcjlA2ibjsJnWsBY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68036b9430307d9e;
	Fri, 11 Dec 2026 09:28:36 +0000
X-Mizu-Trace-ID: 68036b9430307d9e
X-Migadu-Flow: FLOW_OUT
Message-ID: <1ff6f4f1-3fbb-48be-a319-c013416cb572@linux.dev>
Date: Fri, 11 Dec 2026 17:28:26 +0800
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
Subject: Re: [PATCH] mm/memcontrol: migrate lru_gen mm for every task in the
 taskset
To: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, "Jan Alexander Steffens (heftig)"
 <heftig@archlinux.org>, Brian Geffon <bgeffon@google.com>,
 linux-mm@kvack.org, cgroups@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261211071357.3145640-1-ridong.chen@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261211071357.3145640-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/2026 3:13 PM, Ridong Chen wrote:
> From: Ridong Chen<chenridong@xiaomi.com>
> 
> mem_cgroup_lru_gen_attach() only looks at the first thread group leader
> in the taskset and moves its mm to the destination memcg's lru_gen
> mm_list.  This assumes a taskset contains a single process, which holds
> for writes to cgroup.procs but not for writes to cgroup.subtree_control
> on cgroup v2: cgroup_update_dfl_csses() migrates every process in the
> subtree with a single taskset.
> 
> The other mms stay on the old memcg's mm_list, and mm->lru_gen.memcg
> keeps holding a css reference to it:
> 
>   - "echo -memory > cgroup.subtree_control" offlines the child memcgs,
>     but all of them except the one of the first leader remain dying
>     until their processes exit.
> 
>   - "echo +memory > cgroup.subtree_control" leaves the new child memcgs
>     with empty mm_lists, so their aging never walks the page tables of
>     the processes they own.
> 
> Reproduce with 8 children of a cgroup, each running one sleeping
> process:
> 
>    # echo -memory > p/cgroup.subtree_control
>    # grep dying_subsys_memory p/cgroup.stat
>    nr_dying_subsys_memory 7
> 
> and after "echo +memory", aging through debugfs lru_gen walks page
> tables for only one of the 8 new children.
> 
> The mm owner is not necessarily the thread group leader either, e.g.
> after the leader exits mm_update_next_owner() hands the mm to another
> thread.  Visit all tasks in the taskset and let the mm owner migrate the
> mm, so the check against mm->owner keeps each mm migrated once.
> 
> This was the only user of cgroup_taskset_for_each_leader(), remove it.
> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Ridong Chen<chenridong@xiaomi.com>

Hi all,

Sorry, this duplicates a patch Aveline Noir sent earlier for the same
issue, which I didn't notice:
https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/

Please review that one instead.

-- 
Best regards
Ridong

