Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553455;
	b=3ouif9d4F5ZY5Xtid3r4XveQv7ugUZCKTLqYCbS35RDwTl7AwyihKrQLQSxPNv6Qn6NC
	 tT4oQASsgj0otnVDO/vSAgmytuO5ZjFm1gN2BxEdluC2uhg4j2qjKgoXrl/DDuAp6A9et
	 ecWCz6otQOmzKtNe/4ZXX0zRuxD6SrL3MZ8Tf9A9QARW3XYrQqcsvEaBCYB6zlOxZ5t2T
	 lHji8m1i1/B9EPmuNA1RYvLiC4K3k1YIidnBQ2BV0UVvucGDoravZffGuxhH8OzI9UVvt
	 q0vF/Vg6vaDLsDaM6g+EW7o+XM1tM7ouTgLBtZ0rKmSj5YlWNxegwFzn+XDzeyvLtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553455;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=r4YjAG4dLketHFaK+peiar58qwqeNLZ1p+GutD+eMZw=;
	b=FH7AlBSPNxm72u+zNr/HoRJTd2tifi+cGkCFY46C5WFg/c7L7dHjnkYPrZU2WX6SMzau
	 RUrGket3xJGJ5ZRHoSUX/8JRsTqFl0sdLpVPXe3fE/s2Bs0Lbw/Ge4zfucMYe6KwjvKiI
	 66oK9erZrwiGEM+z4hm2dfyBY231P05+gEPiLWffm6mhy8tp9UUUVN4EdflSFGJGvIdvk
	 Zh2dISYFt51vJ4wAMkFASpcDihq/o2EOfXVjdY+2hFxfi6CGXyr/dvPjvo6y9OqnWBIdB
	 xW2PN8N8SWAXdBccxvTuXoZbaUv0poty357bfopqLi9M9Bx/0hF6/iuPesa4U530obw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8I7taye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15753606A32C;
	Fri, 18 Dec 2026 00:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8I7taye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9101F000DD;
	Fri, 18 Dec 2026 00:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553454;
	bh=r4YjAG4dLketHFaK+peiar58qwqeNLZ1p+GutD+eMZw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=M8I7tayeHDIm2Uz4sDS811P+y4EBBQXfFRFD3q+5qOeYJ9Ws/spw+hzqZz90sMtHk
	 u0Kwlygc7CFAdGmeHywPV2IWCUZE8UZQUIBkihV4WgdNE5JC1RKmohbzUR3gFpBhFL
	 kaU+0RpYur8C7ilmAswhHE+5JEbBPmRebTKWJh+LCqjPvDMsbnJ2KysL+ILNsr30X5
	 mM6CDcR6b7fqAqZ1X1MYKvVH509tmvnlB9NgJ9rLm4MpRYYR4b76nlyQF8PWF6Paj2
	 smW1h803aeRHS3BQcOxtHP6/uyk04zOgXl7d51WAT5QajS/YHbKjWCYm6oAQbfn4Pt
	 su8xz0QcoLJlA==
Content-Type: multipart/mixed; boundary="===============5877738027879781620=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c749f9da71c2a6de6cccd57a0574318ea72a144f3113fc04fa19a32089dab77c@mail.kernel.org>
In-Reply-To: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
References: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 06/36] mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:10 +0000 (UTC)

--===============5877738027879781620==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

TL;DR: Nits only: the new mem_cgroup_task_in_hierarchy() duplicates
mm_match_cgroup() and could be shared, and its NULL memcg check appears unable
to trigger.

> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h

[ ... ]

> @@ -892,6 +892,20 @@ static inline bool mem_cgroup_is_descendant(const struct mem_cgroup *memcg,
>  	return cgroup_is_descendant(memcg->css.cgroup, root->css.cgroup);
>  }
>  
> +static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
> +						const struct mem_cgroup *origin)
> +{
> +	struct mem_cgroup *memcg;
> +	bool ret = false;
> +
> +	rcu_read_lock();
> +	memcg = mem_cgroup_from_task(task);
> +	if (memcg)
> +		ret = mem_cgroup_is_descendant(memcg, origin);
> +	rcu_read_unlock();
> +	return ret;
> +}
> +
>  static inline bool mm_match_cgroup(struct mm_struct *mm,
>  				   const struct mem_cgroup *memcg)
>  {

this isn't a bug, but this looks almost the same as mm_match_cgroup() just
below it.  Could mm_match_cgroup() call the new helper with
rcu_dereference(mm->owner), so the two share one body?

Also, the "if (memcg)" check here seems unable to fire, since
mem_cgroup_from_task() returns NULL only for a NULL task, and the only
caller passes the task returned by find_lock_task_mm().


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5877738027879781620==--
