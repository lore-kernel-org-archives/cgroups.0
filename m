Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553437;
	b=iDqMM/SIpOK3wTjNiHzbH5AN7gtsS5gs7YltVje0oAT85CJTFZughry+zsoXF5gfoJCw
	 lST9EFz9pBCGzrb0sPQE46UntgXqkQzJhSksW250XvceJHU2k9TLjt4TvbcDCaqkefs7V
	 8N7K225HkFY0fSJx51nR1EkXZRwtkSN3SX2Q+49eucpYAJixRibcvdaToWBZ7ZUTEh1H9
	 Og6+8iSz/cthbB9q03AW/9Oh1icHy4nx0VGcu2ViAlwODFVe9JJ8sMiwLrtRrDXI0xrsn
	 +MVfMShnorzQMxATgVVR4m7vBU9qXJ2C4XRqw7KpRZXsjRgOY2eXbH9heWzfgpCPp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553437;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=RrKGkXuZPKxj4/1XpcdWW+ZenOkkoRR0ztF95GFhygQ=;
	b=0THIjqWnUrYVBJeOlHQTYDIHRQhXzOPO9dQKf7I2lAfj9Hz6nFlAJ9mQI6cHgfFG/q4o
	 4PAJUNF8Xl1NStbaMfKeV/1fWrzDZb5UYGxm5XxHmYsn3ICHuQtVs6wXNrxkaaYn4HXUi
	 sup2iOHW/5JB/VHHNt4zMfpWQygZC1wxk2qGik9SDKyyM2ldrruRyuLOx1CixPW9hW5dc
	 kfF40ME9mP6vTA8PLB16Q9MrfUwIW6/u8zfYU5zSAuWZ0mOdr+ixd3zAkN3pNurgfooBb
	 0BfWvfFQlK75cRJSexds/vMb+EFf3PJrzy25Plv1A2hQrh68YHKVIVKCrEr0HNp51iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLV9MH89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A140606A331;
	Fri, 18 Dec 2026 00:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLV9MH89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2D11F000DA;
	Fri, 18 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553437;
	bh=RrKGkXuZPKxj4/1XpcdWW+ZenOkkoRR0ztF95GFhygQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LLV9MH89xY0wWQPH9XRs3W+dLKNRjumaFMrD+WWeiffStCs1LJep1WUQzt06oZUlU
	 qX+zA46GQiUKb5oU6unJ8VCm6kUymnWo50RA/FIA9qFvhDsdC+2FsFh+KU4D74SFiw
	 8TeqxUtSLn0PuIGSiPy5qti4dNSE4gjOoi+ABJH+uVxGeZOo2opyi+LOluXubkPW32
	 yVOQJN1Xudpa9NWBM8idGJZP6mj9DYfvYoj2V9iG1GHUUOvfet9N7j8MiUeXuWP8Xt
	 VHnhzrqCA+dSVkHz683wBXhPKcv5OSriTkcBlxpistp8S2OwsrBic6U2IkRMoaSXd3
	 YwGuKrfYHFCrw==
Content-Type: multipart/mixed; boundary="===============1485508421615592518=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4019a42a09e6f617eb065a2ed35ff42ce688f3cf0cccfed4a73329dc56d1dde5@mail.kernel.org>
In-Reply-To: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
References: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 17/36] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:52 +0000 (UTC)

--===============1485508421615592518==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_out_of_memory() BPF kfunc

TL;DR: Commit message only: it omits that BPF-declared global OOMs also skip
the OOM notifier chain (e.g. balloon deflate), so a task may be killed without
notifiers freeing memory first.

> mm, bpf: introduce bpf_out_of_memory() BPF kfunc
>
> Introduce bpf_out_of_memory() to allow BPF programs to declare an
> OOM proactively.
> BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
> kernel when no killable tasks remain or panic_on_oom is set, skip
> sysctl_oom_kill_allocating_task, task_will_free_mem(current), and
> oom_cpuset_eligible(), and suppress dump_header() noise.
> Registered directly on BPF_PROG_TYPE_SYSCALL with a CAP_SYS_ADMIN kfunc
> filter (extended to PSI tracepoints later in the series) so CAP_BPF-only
> programs cannot SIGKILL arbitrary host tasks and bpf_oom_ops or arbitrary
> tracing/LSM hooks cannot deadlock on oom_lock.
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Co-developed-by: Ben Gardon <bgardon@google.com>
> Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the list of behaviors changed for BPF-declared OOMs
appears to be missing one.  out_of_memory() also skips the OOM notifier
chain for BPF-declared system-wide OOMs:

    if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc)) {
        blocking_notifier_call_chain(&oom_notify_list, 0, &freed);
        if (freed > 0 && !is_sysrq_oom(oc))
            return true;
    }

Notifiers registered with register_oom_notifier() (virtio_balloon deflate on
OOM, the s390 and pseries CMM drivers, the i915 shrinker) used to run first
on every non-memcg OOM and could free memory so that no task was killed.

With a BPF-declared global OOM a task is now killed without giving those
notifiers a chance to return memory.  For example, a guest with an inflated
balloon would lose a task where an allocation-triggered OOM would have
deflated the balloon first.

This may well be intended, since a proactive OOM is a policy decision, but
neither the changelog nor a code comment says so.  Could the changelog
mention the notifier skip and the reason for it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1485508421615592518==--
