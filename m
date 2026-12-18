Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552329;
	b=NELbedyEiABEDVJqfU12rvVBOZdckp6OQVDTq2CZETCDypx6yZ3OCw6S+do4Jw46yNda
	 kbuaPdNzZPkarA439hyUzBFGo9BQAepb1in/8jJpONmg2CDwuKshTXFYgyrWv0qxLF/lB
	 vY6Kki55ESJlPBA79fDA1VFUI0alT+Ue2bX5VDeAUCrH3CJZ0IxWp5RLOykq3fh0gcakC
	 fSukT3Wj+FdMQpq5MK5ZdsiPLcmFwf+PyKYXkc20fLYQ24PDuWcpsNnPKjmRebzKOLKXx
	 6JdLnNpPSxzFUpLnSSOFPjohpkbM0a8NPFZQohwYJnEiU48X1U7VrsqAOHFMm1/MJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552329;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=FIsD8yheHZJzuX25s36V0BM2oKCn8X9yfNo4L9obR68=;
	b=WSOjAmv58BIafmJ6t6pMIq9U7Ww1eFpq36c5TQypPxR4GF4jilmtnw6u87D9Fy083b0A
	 GBFVIy3piS0m8XDRGxNeQ+V1omp5BlHsdXnaw+LVLkuOAupbNSYX/banslFXTrOAEITMN
	 A4HLjFyzEsNfFhadnbPJi12IiHB3HIq1KN+mXO/ooufhwyaJLF7FdxcdgCzGBUUynTW0g
	 M/0ATO0i5ffh2QNLl5nKUYJBx7UWYa7rot/21rqpwK/edZDEBZL3aE17AL2DJ8fS6gcAb
	 /oQZZ2/I53rIo4bbhXwN0JiVLqcCayaseRnc89YnM+LaAeFBqjAJb0BjObFaFSl4oZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GBH/cTqA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CF1606A323;
	Fri, 18 Dec 2026 00:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBH/cTqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4351F000D9;
	Fri, 18 Dec 2026 00:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552329;
	bh=FIsD8yheHZJzuX25s36V0BM2oKCn8X9yfNo4L9obR68=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GBH/cTqAwAZqqZb/31rQ43nSMmRP4LNVEXlw+/XTjvdWhNRxGtP3OdT/CHaHQo99h
	 THTKAR7csbUZNtBtRXBAs01tX0oToV6v1HHHRqmX4Ckwt78tZh7bgCdrW+BLQ2btch
	 HZPRMk6KIlBhfQI7MIb8d0gqdypul3DAk34zkkqzQXfhNclfJOj+gPZ4LJKnUpOLSz
	 C7hwNhVf1/uNKOmruQtISR/6Cc0mqVqxlZRrYXYvzgVhN8J8PyJLBlhnd8bOQRjK8S
	 XeU+Ne/XOP15NToVOV555dTcCb78F6NTjjfqCPUM+ao2zcX9aDZ5LkxdxqxzxRLy48
	 gxh66HFVbuOkA==
Content-Type: multipart/mixed; boundary="===============3284758353390661394=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <08cb7d05b428438e329b8b21d64b16fb6531d32024e67b135fc70d4cbc81ca97@mail.kernel.org>
In-Reply-To: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
References: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to psi_avgs_work()
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:25 +0000 (UTC)

--===============3284758353390661394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> sched/psi: add a tracepoint to psi_avgs_work()

TL;DR: Commit message omits the cgroup teardown reorder of psi_cgroup_free()
in css_free_rwork_fn(). The new comment's rationale (psi_avgs_work() seeing
freed parent->psi) looks inaccurate. Suggests splitting the hunk or Cc'ing
cgroup maintainers.

>     sched/psi: add a tracepoint to psi_avgs_work()
>
>     Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
>     monitor memory pressure.
>
>     Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.
>
>     Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
>     Co-developed-by: Ben Gardon <bgardon@google.com>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the commit message does not mention the change to
css_free_rwork_fn() in kernel/cgroup/cgroup.c, which moves psi_cgroup_free()
ahead of cgroup_put(cgroup_parent(cgrp)) and kernfs_put(cgrp->kn).

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5768,6 +5768,13 @@ static void css_free_rwork_fn(struct work_struct *work)
>  		bpf_cgrp_storage_free(cgrp);
>
>  		if (cgroup_parent(cgrp)) {
> +			/*
> +			 * Cancel and free PSI before dropping the parent ref so
> +			 * psi_avgs_work() cannot observe a freed parent->psi
> +			 * via group->parent.
> +			 */
> +			psi_cgroup_free(cgrp);
> +
>  			/*
>  			 * We get a ref to the parent, and put the ref when
>  			 * this cgroup is being freed, so it's guaranteed
> @@ -5776,7 +5783,6 @@ static void css_free_rwork_fn(struct work_struct *work)
>  			 */
>  			cgroup_put(cgroup_parent(cgrp));
>  			kernfs_put(cgrp->kn);
> -			psi_cgroup_free(cgrp);
>  			kfree(cgrp);

This reorder changes cgroup teardown ordering, and kernel/cgroup/cgroup.c is
not covered by the PSI MAINTAINERS entry.  Could the changelog say that the
free order changes and why?

The new comment says psi_avgs_work() cannot observe a freed parent->psi via
group->parent, but psi_avgs_work() and its callees (collect_percpu_times(),
update_triggers(), update_averages()) don't appear to dereference
group->parent.  Is the real reason that probes attached to the new
trace_psi_avgs_work_tp() can follow group->parent, so the child's avgs_work
has to be cancelled while the parent reference is still held?  If so, could
the comment name the tracepoint consumers instead?

Would it also make sense to split the cgroup.c hunk into its own patch, or
at least Cc the cgroup maintainers?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============3284758353390661394==--
