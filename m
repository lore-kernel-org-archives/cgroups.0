Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588112;
	b=YHvXXxl5Whe6c/KA7WlQIqbZ6Eyw9cLdrtIFzu6n7MpER2087sR06ZQZrOCoCPTxzDW7
	 WPxtyx9Z9yExmsexIbMefdhPMq3H1gyLFfuP1AXMutyuDE9mZuLrMXhwoMK/RZwry3cVM
	 D7ywRNJn/yxsGTMAUOf8eb6teKjeITHWxh/9OQL2etve4igbNDWHuWR0NAPwoj29G5nqs
	 bA4FOTPc+tLvFe7/801QmMTal5oVEqqFopVMQCcw6dJmPOeu1WYKW2EfDabJkQXeOzzs8
	 kQhPAEBOzW8K26eUOCpqg5/V6l3x4iLdZq3dkfTI/te9ns2wE5jpQerVyrRTYCZWI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588112;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G8S7Oznklk+6Doq4gbhywxnWDF2mD5+pghWmqc8xYlE=;
	b=YS1wxI61HS5i2FZ5gYVq/Bg1cOCLI7DjsrqCW+0NnfmAtsCNnw7/0O8rehogZgs3qyKI
	 S129fD3RbrmWQX/nO3abH36Lpyh6vDaUs4b3S5iQ1ZSirrbV2quzE2A9GcHFRx1CUkTI/
	 Pp/w9RUQLNbxdad9Jhn6WRBa8ZoC0PbRLoBQQAorbzR1S6iR+osCq/dPHTqythXzbN9nt
	 gmIpeddTPSoFxu99qrsNoueLF2ezN/J1KDuj5IGhETh2ZUNPh4z4dUmHKRnid5RM7v8h5
	 q4g/mGdyMyjPQXCW+mIQol6H2pyyOm2A6/mmChOLuzkjqApy8LvGn1wYbBQFWkl9YLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxj0M81v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B2606A31F;
	Tue, 29 Dec 2026 23:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxj0M81v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8EF1F000DA;
	Tue, 29 Dec 2026 23:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588112;
	bh=G8S7Oznklk+6Doq4gbhywxnWDF2mD5+pghWmqc8xYlE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xxj0M81vP6qHiIQxbhVLw/CW4utR3oDRL5gVZPzUrSLJdC8LCsR7vBy+YpATGPF4N
	 5OIIwbKtNdYEbJ5sB9ib6tXoVKXu9igpaz3MWOgvco4VtGFjY0ETbXAfs10xDs35g7
	 oETiUR4xuattQQ+3t4niBH0HkBx6k4lY9fBIwMwSCfE3F4N8dQCAEMTEdtZ5jGbHX2
	 RtIXn6AIgqjJ85/6z6JlpWtEQg9ltxaWjBlS+kVKALGmjUsBysnwqigMVnZikMe3PW
	 baEPZ2BhyALantKW+/ixNVtKZee7R9/Cy2WmEMq4yT7MmIMCP0akO9KynvUbbWNXag
	 YV9VVcp79mnVg==
Date: Tue, 29 Dec 2026 23:48:30 +0000
From: Harry Yoo <harry@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Mohamed Bekheira <moha.bekh.pro@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Tejun Heo <tj@kernel.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from
 kmalloc_nolock()
Message-ID: <azRFy6hiKdhv5LKI@kernel.org>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229154955.141199-2-moha.bekh.pro@gmail.com>
 <7ia48q17stqa.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia48q17stqa.fsf@castle.c.googlers.com>

On Tue, Dec 29, 2026 at 08:43:41PM +0000, Roman Gushchin wrote:
> Mohamed Bekheira <moha.bekh.pro@gmail.com> writes:
> 
> > kmalloc_nolock() is meant to be callable from any context, including
> > with a raw spinlock held. BPF uses it for local storage, so it runs from
> > sched_ext callbacks and from tracepoints with a runqueue lock held, and
> > charges the map's memory cgroup through __memcg_slab_post_alloc_hook().
> >
> > That charge can end up dropping a css reference that is the last one of
> > an offline memcg. When the per-CPU objcg stock gets a new slot,
> > __refill_obj_stock() may uncharge whole pages, and
> > obj_cgroup_uncharge_pages() hands them to refill_stock(). If the memcg
> > is not cached in the per-CPU memcg stock and there is no free slot,
> > refill_stock() evicts another memcg from its slot and drops the stock's
> > css reference to it. A memcg that went offline while it still had live
> > sockets (a container that exits) can be pinned only by that stock slot,
> > since its socket memory is charged and uncharged through the stock after
> > rmdir. The css_put() then releases it, and css_release() queues
> > css->destroy_work, which wakes up a worker: try_to_wake_up() takes the
> > runqueue lock of another CPU while this CPU holds its own.
> >
> > This deadlocked a 24-CPU host (v7.3.7, where the eviction goes through
> > drain_stock()) running a sched_ext scheduler whose ops.running() creates
> > task local storage, with Docker containers being started and stopped.
> > CPU 16 holds its rq lock:
> >
> >   raw_spin_rq_lock_nested+0x27/0xb0
> >   try_to_wake_up+0x261/0x860
> >   __queue_work+0x191/0x5c0
> >   queue_work_on+0x91/0xb0
> >   drain_stock+0xaa/0xb0
> >   refill_stock+0xb3/0x1d0
> >   obj_cgroup_uncharge_pages+0x47/0xe0
> >   __memcg_slab_post_alloc_hook+0x405/0x540
> >   __kmalloc_nolock_noprof+0x473/0x4c0
> >   _kmalloc_nolock_noprof+0x4b/0x70
> >   bpf_map_kmalloc_nolock+0x46/0x80
> >   bpf_selem_alloc+0x6e/0x250
> >   bpf_local_storage_update+0x3d0/0x6a0
> >   bpf_task_storage_get+0xb8/0xd0
> >   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
> >   bpf__sched_ext_ops_running+0x4c/0xac
> >   scx_start_task_running+0x10a/0x130
> >   set_next_task_scx+0x189/0x230
> >   __pick_next_task+0x1b1/0x230
> >   __schedule+0x155/0x17c0
> >
> > while CPU 15, holding its own rq lock, waits for CPU 16's in
> > ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
> > other CPUs pile up behind both.
> >
> > The same path can be hit without sched_ext: a tp_btf/sched_switch
> > program that creates task storage, with offline memcgs pinned by
> > sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM running
> > mainline, this gives on the first trigger:
> >
> >   WARNING: possible circular locking dependency detected
> >   memcg_nolock/119 is trying to acquire lock:
> >    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x10e/0x800
> >   but task is already holding lock:
> >    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
> >   [...]
> >    __queue_work+0x10e/0x800
> >    queue_work_on+0x61/0xc0
> >    css_put+0x11d/0x130
> >    __refill_obj_stock+0xec/0x3e0
> >    __memcg_slab_post_alloc_hook+0x4a8/0x6f0
> >    __kmalloc_nolock_noprof+0x5bc/0x660
> >    [...]
> >    bpf_task_storage_get+0xaf/0xc0
> >    bpf_prog_2d1adad092bd89be_mnl_switch+0x81/0xa8
> >    bpf_trace_run4+0x205/0x4d0
> >    __schedule+0x921/0x1d60
> >
> > (refill_stock() is inlined into __refill_obj_stock() and tail-calls
> > css_put() on the evicted memcg), and the CPU then hangs in
> > try_to_wake_up() (RCU stall).
> >
> > try_charge_memcg() already avoids refilling the memcg stock when
> > spinning is not allowed. Do the same on the uncharge side:
> >
> > - obj_cgroup_uncharge_pages() gets an allow_spinning argument. When
> >   spinning is not allowed, it does not touch the memcg stock and
> >   uncharges the page counters directly, and it looks up the memcg under
> >   RCU instead of taking and dropping a css reference.
> >
> > - __refill_obj_stock() does not evict another objcg from the objcg stock
> >   when spinning is not allowed, because drain_obj_stock_slot() drops an
> >   objcg reference and a css reference of its own. It falls back to
> >   objcg->nr_charged_bytes, as when the stock lock cannot be taken.
> >
> > - The flag comes from the slab allocation flags in
> >   __memcg_slab_post_alloc_hook() and from kfree_nolock() through
> >   memcg_slab_free_hook().
> >
> > The deadlock was found while developing a sched_ext scheduler, and the
> > analysis, the reproducer and this patch were prepared with the help of
> > Claude (Anthropic's AI coding assistant). I reviewed the change and the
> > test results myself.
> >
> > Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> > Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
> 
> Thank you for the report and reproducer!
> 
> Good catch! But I believe a better fix would be something like
> what ac6615d926a5 ("mm/memcontrol: defer obj_cgroup_release() to
> irq_work") does applied to css_release().

Agreed, teaching the code 'is it okay to drop reference' complicates
things a bit too much and that was why I switched the approach from
the RFC.

> Thanks!

-- 
Cheers,
Harry / Hyeonggon
