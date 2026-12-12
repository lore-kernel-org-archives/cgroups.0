Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036703;
	b=luQEyydyQMqmJ9GmC2ctpN9/2zoArvKy9tW2i7xZ9E+byeWYUfCbMd9c1mUV4qkpf0XS
	 cenAyBCBPlBolYtZvjvfwTAbsLPkDmdbnGnONEmFBbeYtxQuH5J0uYFqXiiixQzBvaUFG
	 Nu0+u6FIkY3k+Xv+zk0YE1LZ6V8LQwhHRKBMcKR6h0Lp6amqXFkTakJvIfIV9GDNz6WD7
	 BYJpMfsEa263YORhWFpXioeIHQfOFxFKQvbybHxqRa7gTuHY9gutFRyWFtBy9mcbDAigO
	 scHDx4IeuDPOjiR8989Kgfe9TkEcWZ2BRNHvjXzLHif2qndlx3XTx+oTHpwuFk77Jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dqcODDIapt7FmMR4G8PZ+NgyPZ1vqFqbeAaMEbIudS4=;
	b=fYP7k6u8FGGATZaN8V+dlzey45ZMjSiHP6aOQmXfs8aDXJLe8i6BF7/rqN1Rx337qvg/
	 LN+a5YSgtL+LXpk9YMgkHJhPKOik+W/+z/Q5LFXpWk63diL48z5lcFfkBas6x8F1E7+Os
	 vJ12OjvVT1uTSu4Fi6moU1nhJ3jUKLA/sLCQUvadnqpWhQ3cC53X4smyFybCLTihLXVoN
	 1ZNSRviB5oGIUAp6fpB0B1m+j2qAuD63InWRfKjvWnVky5cQYOL7wGIkTJqj1rjIh6cSy
	 1lJoT5ZREeg7aspTRRkAYbl0sLbd2iCjGAuRF9xEpDTr/EHhaPeM93EUEQWp17dg9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CAIxt+t7;
	arc=none smtp.remote-ip=91.218.175.4
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA59606A325
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 00:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA59606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CAIxt+t7
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vw5DOTr4+bhZRYj9n0NAisc2NOYnJcyHptxj/C4NXMk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797036700; v=1; x=1797641500;
 b=CAIxt+t7rF/7g+iR+9b4kc4fHPtRGyBE2x4Yk558T6wnpN/7qPS4oSUlSRg1N0sx5qFhygwi
 CB/p3mGTumGDOFt/RsX+b0XmLhwlSpA5nGolYSDXIeYNN66pnjNp248yxV6v7x7RU/iXq8EId4m
 p50/LrEvwQyJSFf1o3m7DAaM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f2b74b14ff86f66c;
	Sat, 12 Dec 2026 00:51:40 +0000
X-Mizu-Trace-ID: f2b74b14ff86f66c
X-Migadu-Flow: FLOW_OUT
Message-ID: <d9015072-7975-4ea7-bfd3-43e7213b1842@linux.dev>
Date: Sat, 12 Dec 2026 08:51:29 +0800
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
Subject: Re: [PATCH v2] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Brian Geffon <bgeffon@google.com>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Xueyuan Chen <xueyuan.chen21@gmail.com>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, Ridong Chen <chenridong@xiaomi.com>, david@kernel.org,
 rppt@kernel.org, vbabka@kernel.org
References: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/2026 9:49 PM, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
> 
> Walk the whole taskset and migrate each mm on finding its owner.  As
> Xueyuan suggested, cache the thread group of the last owner found so
> that later tasks in that group can skip task_lock().  Compile the walk
> only when MGLRU supports page table walks, since lru_gen_migrate_mm()
> is empty otherwise.
> 
> Remove cgroup_taskset_for_each_leader(), which now has no callers.
> 
> In an x86_64 QEMU/KVM microbenchmark, moving a 256-thread process via
> cgroup.procs took 27.36 us, up from 25.41 us on the unpatched kernel
> (7.7%).  For a single thread the increase was about 52 ns (2.8%).
> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Suggested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Tests passed on x86_64 QEMU/KVM.
> 
> Changes in v2:
> - Cache the thread group after finding the mm owner, as suggested by
>    Xueyuan Chen. This reduced the 256-thread cgroup.procs write latency
>    from 32.44 us in v1 to 27.36 us in the same run (15.7%).
> - Drop the unused cgroup_taskset_for_each_leader() macro and its
>    .clang-format entry, as suggested by Ridong Chen.
> 
> v1:
> https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/
> ---
>   .clang-format          |  1 -
>   include/linux/cgroup.h | 17 -----------------
>   mm/memcontrol.c        | 25 +++++++++++++------------
>   3 files changed, 13 insertions(+), 30 deletions(-)
> 
> diff --git a/.clang-format b/.clang-format
> index 395292ab2ac6..f468d47affe5 100644
> --- a/.clang-format
> +++ b/.clang-format
> @@ -123,7 +123,6 @@ ForEachMacros:
>     - 'btree_for_each_safel'
>     - 'card_for_each_dev'
>     - 'cgroup_taskset_for_each'
> -  - 'cgroup_taskset_for_each_leader'
>     - 'cpu_aggr_map__for_each_idx'
>     - 'cpufreq_for_each_efficient_entry_idx'
>     - 'cpufreq_for_each_entry'
> diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
> index 2afb4cb2bb4f..a847ccf49422 100644
> --- a/include/linux/cgroup.h
> +++ b/include/linux/cgroup.h
> @@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
>   	     (task);							\
>   	     (task) = cgroup_taskset_next((tset), &(dst_css)))
>   
> -/**
> - * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
> - * @leader: the loop cursor
> - * @dst_css: the destination css
> - * @tset: taskset to iterate
> - *
> - * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
> - * may not contain any.
> - */
> -#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
> -	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
> -	     (leader);							\
> -	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
> -		if ((leader) != (leader)->group_leader)			\
> -			;						\
> -		else
> -
>   /*
>    * Inline functions.
>    */
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..6879dffa783a 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4762,27 +4762,28 @@ static void mem_cgroup_exit(struct task_struct *task)
>   	task->objcg = NULL;
>   }
>   
> -#ifdef CONFIG_LRU_GEN
> +#ifdef CONFIG_LRU_GEN_WALKS_MMU
>   static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
>   {
>   	struct task_struct *task;
>   	struct cgroup_subsys_state *css;
> +	struct signal_struct *last_signal = NULL;
>   
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> +	cgroup_taskset_for_each(task, css, tset) {
> +		if (task->signal == last_signal)
> +			continue;
>   
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) == task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) == task) {
> +			lru_gen_migrate_mm(task->mm);
> +			last_signal = task->signal;
> +		}
> +		task_unlock(task);
> +	}
>   }
>   #else
>   static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
> -#endif /* CONFIG_LRU_GEN */
> +#endif /* CONFIG_LRU_GEN_WALKS_MMU */
>   
>   static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
>   {
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
> 
> Best regards,
> --
> Aveline Noir <jm5905938@gmail.com>

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

