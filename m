Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636394;
	b=EZlLY4wv7ofW2G2pIs0GECngXybchfck8fDwWni7wx3pH3m1Yfbh87gkiWfWzXuPDJ53
	 2pGN74T55mvedO8+yK/9MVh0y5NmsLaJsxxL5UJqlpwjkfdHxLqArjVX+b4ZdR56lWr8r
	 Y2gEBGuTOQ3m7XNmwC/8czwTn75dEirLZ81dCQwa6CnCW8Qgu8tPZaGgLq+nn+zFwt0nL
	 NfS9PcB11awfTqYEV6K/MkDg1KiA4mev84jLXj8tyl6wOdnHsvgpC6D35rgfMo8xftcb4
	 nn8zEw/AJX0OqljggXfiv9hSj6tauEP3G/hupDfYXUKuaIJd14fhB1pWfkAssK/99Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636394;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oXHqeB5dyA2pMc2iit9wihVSZ++9+pOC5HaI/3VF6Q4=;
	b=qMfYOnMQ9sD37qbA+E7iQbB7lIRzEQLgyUIRiGwdcZeFThZn+xqFAbKwljlO6ipGYmFU
	 h/BiA6Z3LiBSc2jYu5YRPHPl/HdD1z6OfTB8GHmPrTr2f5hTjNj332oG0FUy+6bwHgH4K
	 74Xdkw4djCsuzdaHuAH7rlb0nbyzIkQHx9hZfLLDArzAlMdCsUE3Y7Wk9CaFM7SI87OY/
	 N6MAn6raV7E4fU+iLwyN0jAC3MWX+GCmdsDOO6PopQL44sVWUWURyxNrhV6ofkwUW3JUg
	 T0hzoy6vYJ/arq6f9G/P/5uTYXjFaTtg8VZFE6eA7Kju7JmfkfgTOKy3BlK9dL3UIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5udSjC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E508606A31F;
	Wed, 30 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5udSjC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94981F000DA;
	Wed, 30 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636394;
	bh=oXHqeB5dyA2pMc2iit9wihVSZ++9+pOC5HaI/3VF6Q4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I5udSjC6iOItWrbhwWYNOaBGTaPtYYEhu8/44NC22V9Ydic2fDvLkWij5MsocQ1Ut
	 IGNFmI0osE1+19wQ106LL+Mp8hcfkijCyKxjhzDDseGd/nNFzlnk/woV6p0o6IutzM
	 W0JnGUUXTW95d1nzFmpcvJOrcLEHHAYQHUaqqAQ4H+qJPZaO2b64FW10psm8aj5cjo
	 Or8Zfm4BsGi8TZFjc0qeDWNpKHv4Xm3YDUshDL+WZgICOZpFANLLeqfH/NI12yTcfu
	 AekrrMrKHTaowfN/57hEjQUdcJBooPApXeX1P1o9ZhHz1IRpP15hnrwoxoZF2BIrEo
	 qJk39PYiUFK2g==
Date: Wed, 30 Dec 2026 13:13:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cgroup: queue css release work from irq_work
Message-ID: <azT8-6jaTkoRqTIr@kernel.org>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229214205.389094-1-moha.bekh.pro@gmail.com>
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
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>

On Tue, Dec 29, 2026 at 10:42:05PM +0100, Mohamed Bekheira wrote:
> kmalloc_nolock() is meant to be callable from any context, including
> with a raw spinlock held. BPF uses it for local storage, so it runs from
> sched_ext callbacks and from tracepoints with a runqueue lock held, and
> charges the map's memory cgroup through __memcg_slab_post_alloc_hook().
> 
> That charge can drop the last css reference of an offline memcg: when
> the per-CPU memcg stock has no free slot, refill_stock() evicts another
> memcg with drain_stock(), which does css_put(). A memcg that went
> offline while it still had live sockets (a container that exits) can be
> pinned only by that stock slot. css_release() then queues
> css->destroy_work, which takes the workqueue pool lock and wakes up a
> worker: try_to_wake_up() takes the runqueue lock of another CPU while
> this CPU holds its own.
>
> This deadlocked a 24-CPU host running a sched_ext scheduler whose
> ops.running() creates task local storage, with Docker containers being
> started and stopped. CPU 16 holds its rq lock:
> 
>   raw_spin_rq_lock_nested+0x27/0xb0
>   try_to_wake_up+0x261/0x860
>   __queue_work+0x191/0x5c0
>   queue_work_on+0x91/0xb0
>   drain_stock+0xaa/0xb0
>   refill_stock+0xb3/0x1d0
>   obj_cgroup_uncharge_pages+0x47/0xe0
>   __memcg_slab_post_alloc_hook+0x405/0x540
>   __kmalloc_nolock_noprof+0x473/0x4c0
>   _kmalloc_nolock_noprof+0x4b/0x70
>   bpf_map_kmalloc_nolock+0x46/0x80
>   bpf_selem_alloc+0x6e/0x250
>   bpf_local_storage_update+0x3d0/0x6a0
>   bpf_task_storage_get+0xb8/0xd0
>   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
>   bpf__sched_ext_ops_running+0x4c/0xac
>   scx_start_task_running+0x10a/0x130
>   set_next_task_scx+0x189/0x230
>   __pick_next_task+0x1b1/0x230
>   __schedule+0x155/0x17c0
> 
> while CPU 15, holding its own rq lock, waits for CPU 16's in
> ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
> other CPUs pile up behind both.
>
> The same path can be hit without sched_ext: a tp_btf/sched_switch
> program that creates task storage, with offline memcgs pinned by
> sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM, this gives
> on the first trigger:
> 
>   WARNING: possible circular locking dependency detected
>   memcg_nolock/114 is trying to acquire lock:
>    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
>   but task is already holding lock:
>    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
>   [...]
>    __queue_work+0x110/0x780
>    queue_work_on+0x61/0xc0
>    drain_stock+0x179/0x180
>    refill_stock+0x1f0/0x360
>    __refill_obj_stock+0xcf/0x340
>    __memcg_slab_post_alloc_hook+0x4bc/0x720
>    __kmalloc_nolock_noprof+0x5bc/0x650
>    [...]
>    bpf_task_storage_get+0xaf/0xc0
>    bpf_prog_2d1adad092bd89be_mnl_switch+0x8f/0xb7
>    bpf_trace_run4+0x1ce/0x480
>    __schedule+0x952/0x1d10
> 
> and the CPU then hangs in try_to_wake_up() (RCU stall).
> 
> Any css_put() from such a context can hit this, not only the memcg
> stocks. Do what obj_cgroup_release() already does for objcgs: have
> css_release() add the css to a lockless list and queue an irq_work,
> which queues css->destroy_work on cgroup_release_wq as before.
> llist_add() and irq_work_queue() are safe in any context, including NMI.
> The release work runs one interrupt later; nothing else changes.
>
> The deadlock was found while developing a sched_ext scheduler

This is useful, but

> and the
> analysis, the reproducer and this patch were prepared with the help of
> Claude (Anthropic's AI coding assistant). I reviewed the change and the
> test results myself.

I think this part should not be part of the changelog (better to put
it under --- line).

> Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
> ---

Personally I don't really enjoy reading AI written changelog
as it tends to be unnecessarily verbose and less readable.

But this is not too bad.

FWIW, the approach and code looks correct to me, so feel free to add:
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

Sashiko's comment on v2 (to avoid making the struct larger)
seems worth addressing, though.

-- 
Cheers,
Harry / Hyeonggon
