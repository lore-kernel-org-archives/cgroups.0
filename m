Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552317;
	b=XG7E5E4mT/6sIqT/49u3DEClZiHmuAZJEaeP7gvBEI3Zj2vOtOYOCtgdS6nbIl4qv0ZK
	 bD0NGOnQ0sAbyxouzK+dXJ1Rf9pCmB88r7ZtEABCSgqyVH4e/LrUjiSSF8ktAzV2MlXMd
	 505xEOA9zifm9aaei9qobHjAk+hQAqYpoqn2fa/IkEOoy+ysyxSw3hb5GMz6W+8uumOXP
	 9FuDH94G/WZUzMgpttX40LNEzDk2NYblmwbUUgH56RFB8UyGrlNJLw0f8ovqHzn4aWCnI
	 Ciak7WgK8cvBT9PA3Zera02zxgo1WP9+OGoR8acjQt6O9Y2eoQ6K9TV/Cx+WIf7kONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552317;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=sd+Dqc9IBuuXiQ8KUvvl2J7aMumcPXrjPapW21S5wgU=;
	b=T6TqHNORIxSo04jP3vFk3XGF+BQBcPZVzcr2LzXebgffKENGN0Q98NVgKVXlqXYUo95F
	 4FfOyhyqToDiA7a6BjN/aLCImOFYpwqNjNj729+rRxBvlWA1Z0D+3m6Kjq4Nx+VG11dE1
	 SjuB5jbzhDlBs1fk6jlTVqLuFC2nOxoA5IngReA4B1oUrl7oORgJJFq+9Wth9OzMrz+d8
	 fY5y41NnrSMGQmIv6U3uU2P7OG8xtgUC6P1j2XwedUbjuTMCR/une++3K01lRsF/VJGs+
	 35yTkUQs92Ul/JwHUBe9khgNZqbLQdRKgpj8MyVJuHcOv/5me73HqSb3rZfhfbC4X4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5nSWN80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74063606A31D;
	Fri, 18 Dec 2026 00:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5nSWN80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C594C1F000D9;
	Fri, 18 Dec 2026 00:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552316;
	bh=sd+Dqc9IBuuXiQ8KUvvl2J7aMumcPXrjPapW21S5wgU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=K5nSWN80CYW8h9JUG4QpfxAOiZiUn7vi9V+M7Sl1IPqwMIfiZKTXV/qe454anJ8li
	 /SThjR+B89kUghCWFVoW9aZEiA8EJUEhh3E7dLuabFosMjEzY7/3Ie+45zngezTMyy
	 px8o9DeEYTR4jAVHpGXf4MLDa76YeEUloSNjVDWpk6HrRHWgJC6WcO4a1RfhEHQp9K
	 bwWDd5kQ2wQ71Ttn53jp98DnYa80izTqhn5n/4tSR5eN3c0R8Eu4c78CjzBQHR4UFR
	 TuGOoZ8ncvoNDNgwwr/adkyO1OjaA8xUK/UJOYldUGoOntW3Oma3++6hAvp2D8yU6O
	 KiW1MM/E7gQUA==
Content-Type: multipart/mixed; boundary="===============5205276494669047253=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <26117fc235ace8c0878cb871bfe6b6c00b03932f1ddfbb9eff7cb9c2d66fbfaa@mail.kernel.org>
In-Reply-To: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
References: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 36/36] Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:12 +0000 (UTC)

--===============5205276494669047253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies

TL;DR: Docs-only nit: the bpf_out_of_memory() entry in bpf_oom.rst omits the
CAP_SYS_ADMIN requirement, several -EINVAL cases and the return value
semantics.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst

[ ... ]

> +Kfuncs for Proactive OOM
> +------------------------
> +
> +``int bpf_out_of_memory(struct mem_cgroup *memcg__nullable, int order, u64 flags)``
> +  Callable from ``BPF_PROG_TYPE_SYSCALL`` programs (and their sleepable
> +  ``bpf_wq`` callbacks) and ``tp_btf/psi_avgs_work_tp`` (via sleepable
> +  ``bpf_wq`` / ``bpf_task_work``). Acquires ``oom_lock`` (waiting
> +  interruptibly for fatal signals if ``BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK``
> +  is set, else returning ``-EBUSY`` on contention), accounts
> +  ``MEMCG_OOM`` for non-NULL ``memcg``, and runs ``out_of_memory()``,
> +  invoking any attached ``bpf_oom_ops`` policies and falling back to
> +  ``select_bad_process()`` if unhandled. Root ``memcg`` is normalized to
> +  ``NULL``; dying memcgs return ``-EINVAL``. BPF-declared OOMs do not

This isn't a bug, but is this entry complete relative to mm/oom_kill.c?

bpf_declare_oom_syscall_filter() and bpf_declare_oom_tracing_filter()
return -EPERM unless capable(CAP_SYS_ADMIN), so both the SYSCALL and
psi_avgs_work_tp callers need CAP_SYS_ADMIN.  The bpf_mem_cgroup_raise_max()
entry states this, but this one does not.

The -EINVAL cases are listed only for dying memcgs.  The code also returns
-EINVAL for flags outside BPF_OOM_FLAGS_ALL, for order outside
0..MAX_PAGE_ORDER, and for a memcg with mem_cgroup_oom_kill_disabled().

The return value is not documented either.  Should it say that 1 means
forward progress was made, 0 means none, and a negative value is an errno?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5205276494669047253==--
