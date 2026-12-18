Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631177;
	b=k6P/F3Wt2jlos/9QZ8I6jKmODJ7V/kfLleqQLMTVccTYy4Z6akudsFQjvwjPgWe/n9lO
	 r9psnIUfVTf4YHzeeuAY8jXKyf0/0H0KljQAiWZVMN9LGPUh6gcPij7VlUWIi/b1j6GNl
	 H8ncUm+ZyOm852mgEN8qUiyqGeHtCeJfTNFWNNF1ko+CmzHpX8lnduTKhPGcaPmuWIY0J
	 oHMpWqfjRaWIA1kFHYU5n7KvUZdh7hEXPpV+xsPK4bfnGIN+oMiJZyrS3TLaNKjemJwCq
	 ykSQLMj16/rKBZLQYI7AVFwaBTUeLwSMV3TSAdNFXQZWRoGakFjxBlwrrZW/exad9Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631177;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hQG9jNRUIApSPpRtQVMW2CZb7MYvE/4tCpntvWVZB1E=;
	b=ymuILbqitM8nwNKyvAtcOWj4cSGsDHA4Q0Mb3xLilee498uwhfr0pO68/Lic3u7tRFok
	 YIAnBmUtHAKTLdxlvNYWohh46PmrdkVSGrL+pElKiNYtZxwxn/6eU9V4hReN0dN+MVCrU
	 Wvs21RcSCQype8ebuLoWXge9IpCk/ig/ekk4oCGFO2kmwh9kJCLGLnG0Zd4ZSk5D3/uo5
	 TdZ791JbR6oXUNPvKMeBr9trDQj/MGA4N+/1vcOBwY1iXbBbPyTveGaUIPJpFeRnl0vJZ
	 2IJl+P/pO1O2szpKfscRhSUxNQCB6j/KDAJR1vwcf3gNKxyI76UOwF7mJL243Jx9G2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t3Gyrm32;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FE3606A331
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 21:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FE3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t3Gyrm32
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SSdQyDIWeMwSCLNsPPH5nATMpMb96qx8PZjq14QWgQY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631173; v=1; x=1798235973;
 b=t3Gyrm32ZnFoQRh9a1pZpPRsbAXXdQ1iZ8527937LPNerwOPUozu0Gg3dA51PJMJqINQDPa/
 nxh24gzNQ4Z5udMgqkcjY4L1FmwnRTQmlfoEdUMN5bFqPKh5pcxjg9Nh/RCl4IZuTTtFRRRr/gw
 KHYpeIPJ/42BAhq1KarR0kcE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 086525977665678f;
	Fri, 18 Dec 2026 21:59:33 +0000
X-Mizu-Trace-ID: 086525977665678f
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 13:59:31 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter
 in OOM scans
Message-ID: <ayWr04dDn-If5FWL@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-12-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-12-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:40AM -1000, Tejun Heo wrote:
> mem_cgroup_scan_tasks() walks the leaders in a memcg. A process whose leader
> was left behind exiting by a migration is found in the memcg it left and not
> in the one its threads are in. An OOM in the new memcg doesn't see it, and
> one in the old memcg can pick it.
> 
> Walk the processes that belong to the memcg with css_proc_iter, and hand
> each one's leader to the callback as before. The memcg an OOM victim's
> process belongs to can differ from the victim's own if the victim is an
> exited leader, so look up memory.oom.group and report task_memcg through the
> process's css.
> 
> On cgroup1, the threads of a process can be moved to different memcgs one by
> one. The scans found such a process in its leader's memcg and now find it in
> the memcg of the thread which was moved last. Neither is right for a process
> which is spread over memcgs, and the memory is charged to the memcg of
> mm->owner either way.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Andrew Morton <akpm@linux-foundation.org>

One question below otherwise:

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

> ---
>  mm/memcontrol.c | 32 ++++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 12 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index a05d9a8baa1b..f510c8b0b97a 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -1429,13 +1429,13 @@ static void invalidate_reclaim_iterators(struct mem_cgroup *dead_memcg)
>  /**
>   * mem_cgroup_scan_tasks - iterate over tasks of a memory cgroup hierarchy
>   * @memcg: hierarchy root
> - * @fn: function to call for each task
> + * @fn: function to call for the leader of each process
>   * @arg: argument passed to @fn
>   *
> - * This function iterates over tasks attached to @memcg or to any of its
> - * descendants and calls @fn for each task. If @fn returns a non-zero
> - * value, the function breaks the iteration loop. Otherwise, it will iterate
> - * over all tasks and return 0.
> + * This function iterates over the processes which belong to @memcg or to any of
> + * its descendants and calls @fn for the leader of each. If @fn returns a
> + * non-zero value, the function breaks the iteration loop. Otherwise, it will
> + * iterate over all processes and return 0.
>   *
>   * This function must not be called for the root memory cgroup.
>   */
> @@ -1448,16 +1448,21 @@ void mem_cgroup_scan_tasks(struct mem_cgroup *memcg,
>  	BUG_ON(mem_cgroup_is_root(memcg));
>  
>  	for_each_mem_cgroup_tree(iter, memcg) {
> -		struct css_task_iter it;
> +		struct css_proc_iter it;
> +		struct signal_struct *sig;
>  		struct task_struct *task;
>  
> -		css_task_iter_start(&iter->css, CSS_TASK_ITER_PROCS, &it);
> -		while (!ret && (task = css_task_iter_next(&it))) {
> -			ret = fn(task, arg);
> +		css_proc_iter_start(&iter->css, 0, &it);
> +		while (!ret && (sig = css_proc_iter_next(&it))) {
> +			task = signal_get_leader(sig);
> +			if (task) {
> +				ret = fn(task, arg);
> +				put_task_struct(task);
> +			}
>  			/* Avoid potential softlockup warning */
>  			cond_resched();
>  		}
> -		css_task_iter_end(&it);
> +		css_proc_iter_end(&it);
>  		if (ret) {
>  			mem_cgroup_iter_break(memcg, iter);
>  			break;
> @@ -1842,8 +1847,10 @@ void mem_cgroup_print_oom_context(const struct mem_cgroup *memcg,
>  	} else
>  		pr_cont(",global_oom");
>  	if (p) {
> +		struct css_set *cset = signal_css_set(p->signal);
> +
>  		pr_cont(",task_memcg=");
> -		pr_cont_cgroup_path(task_cgroup(p, memory_cgrp_id));
> +		pr_cont_cgroup_path(cset->subsys[memory_cgrp_id]->cgroup);
>  	}
>  	rcu_read_unlock();
>  }
> @@ -2023,7 +2030,8 @@ struct mem_cgroup *mem_cgroup_get_oom_group(struct task_struct *victim,
>  
>  	rcu_read_lock();
>  
> -	memcg = mem_cgroup_from_task(victim);
> +	/* @victim's own cgroup is not its process's if it's an exited leader */
> +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);

Any reason we are not changing mem_cgroup_from_task() to do this?

>  	if (mem_cgroup_is_root(memcg))
>  		goto out;
>  
> -- 
> 2.56.1
> 
