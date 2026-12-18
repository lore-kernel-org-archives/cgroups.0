Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553443;
	b=4b9P6Sw3+Rv4UG1mQVnB4LrHo/6WqNHGGV6TmstgxzHZ2L44kO9Oj7lIlKF224kS4a6L
	 1zxFe/NDFfyLcQLewl3QZ07nLjJNBXlRw1ZzpczlVqhK7JV4Aj8Yn9OdlqQ5vAs4ImJ/d
	 JyK63ZyPAC3tDolX8dTbMX8f9CiUD5hI45Xwx0sZz5HBlgzFJ7hRkD6zQHoR2bmR+9Q3O
	 dLieiv7ZWYKiLH4c54byITq12eBVhdfkfzJYrMuNVIxG1NDe8SkQe0MYIVrhyVEATEOlg
	 UR33byDJbFKuEs8CJR76ZrHVdVgaRHNIS1viCLLKqxITLgTAzkrqi1fJTS7Kv8viMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553443;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Gj5zYsFEpp1BIo0RnlRiraFZfxWbXDaw/F0Vre6kRSo=;
	b=eEwwuN0sMG2cUfgX6ubtSxC46tWgOSLl1r8nD3XMmm93E54gt4DWqyOSasmGe+53R//5
	 lmHdS134+JzGI678RBun42HrxlitcbP3yIBdu6tuBTAectJmJ6uijl0nNhVwLBbpN+tMZ
	 FNaAS3hiF90/Y0+2Qwg3hp/AgpVwuSjUc2iyk4tJODzQLSc5tcd9pBwFbLYqZ1fbeevGE
	 O/MYypldTm1+KAao6fpBtWniQmRyg6w94WhwvnxcFEvhz/FeYWMibgT6TOJPiCshCtxh3
	 Ltmd2nq+y4gat2n+wRAmYdnjfiw8nAwgYJJjSogSf+NmWWJtT1G6ctPddhc5R4I6FCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjEnKi+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130EF606A334;
	Fri, 18 Dec 2026 00:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjEnKi+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22521F000DD;
	Fri, 18 Dec 2026 00:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553442;
	bh=Gj5zYsFEpp1BIo0RnlRiraFZfxWbXDaw/F0Vre6kRSo=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BjEnKi+S8NTEgVDlMh/Vw8uX3lBaD0DUgXnDrIIYpfSW9KEmUJIbzaA08ZnN6aOu8
	 XY+pvPlLXdHzBXVWBbTE2MtwxjvzYrR3vaSWMWC34PSoPJOs6y+198LRXtiCeJiAzZ
	 Umr1qjYmsnQFgfUblBOAMt23qnUWf4vGe6VFs+EnQLBvAgdQv9MzBGGweOD62b6+Zb
	 oqd59+i8OaKEQufHvHabfZG+rW/eRKjLmak9KFsmF4mWCDhvVTYrX6jCQWZmNSw3sp
	 716h7VHak6K9aU5RPqDJXNjors48hhaL1LKTu9ZKMlaMKEfXPfRjk627PeKxw75iG2
	 JTQBZjL1BpfXw==
Content-Type: multipart/mixed; boundary="===============7777662702578038351=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <6178b0a365f552f93ce695796818b1a3f4a34cc4c8d54ae93e6714f2f9bb1aef@mail.kernel.org>
In-Reply-To: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
References: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 34/36] mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:58 +0000 (UTC)

--===============7777662702578038351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc

TL;DR: The kernel-doc Return: line for mem_cgroup_raise_max() may be
incomplete: on cgroup v1 it can return -EBUSY (or -EOPNOTSUPP without
MEMCG_V1), so callers may not retry. Documentation issue only.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> +/**
> + * mem_cgroup_raise_max() - Increase a memory cgroup's hard limit
> + * @memcg: target non-root memory cgroup
> + * @max_pages: new limit in pages (must exceed current memory.max)
> + *
> + * Return: 0 on success, or -EINVAL if @memcg is root/dying or @max_pages
> + * does not satisfy limit bounds.
> + */
> +int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
> +{

[ ... ]

> +	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
> +		int ret = memcg1_raise_max(memcg, max_pages);
> +
> +		if (ret)
> +			return ret;

Is the Return: description complete?  On cgroup v1 this passes through the
result of memcg1_raise_max(), which does:

	if (!mutex_trylock(&memcg_max_mutex))
		return -EBUSY;

so a caller can see -EBUSY whenever mem_cgroup_resize_max() or
memcg_update_tcp_max() holds memcg_max_mutex.  With CONFIG_MEMCG_V1=n the
stub memcg1_raise_max() returns -EOPNOTSUPP.

A caller relying on the kernel-doc would treat any non-zero result as a
permanent -EINVAL and would not retry after a transient -EBUSY.  Should the
Return: line also list -EBUSY for the cgroup v1 contention case?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7777662702578038351==--
