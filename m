Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248746;
	b=KsoJtYLPY/yzcSIzSVJutWF9XFHLCPU0HLlpVs/KXSWo0IdVTtTWKBFa7mca2zbUSpv4
	 6Lm4cSGi2wkuNuotts7PB1RHVKQe3rLG3gRuG5cMm3QKAdo+rNFkH/hlzv8rho++se5DR
	 SUdf6C1iK2ylciZfsM7l8AiUd6nzVd26CQFiYVcmYPi0JiNfkBBe62nRgdtka8QscSGce
	 17sSZtZLzVVPgwt6y6Y5zbNFo9Nunq+/80C4lsM/JsRl2r4iDg+vYX5deWV/CGVh0kVlO
	 a7yhYwdvN2pbRa55WuwEqw7kwaMB8wE4N4sIkoFxanuDDK8EpvO+DgqaoQX3hf9M50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248746;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Iw8A/UEbgeYG2+nTzhfFTlE6kyEOVKSWAzRS6p4uQGc=;
	b=Avb1pYfQY3JPN8sM2IPbjjJhqbScjxHzFXtXrrl23rMMu7Cr+VF57G6GSDSnJI8r6FiR
	 mmO0dc9MxByeniHKyr2yu6/Oe1tw0V447RI331xyNzKwEfMtfxSsuBdhYcttWmDgfnXg4
	 +o8kLWl2VSVkXWprYaBmjvLoMAsfoByMqif76sSR7mB0XhX/vzWoUm8VKID2HgpTLFmFG
	 h09yAjJ0fZm4IaJeTlJle1ucDh7JYN7f1mLKKHR3g8Cn1roij4uB3aacQe1RF3hdkWQy5
	 IlLdkSQp7+Ryywstws+W/xHTVIi/JO6OEvNOOElqtmbC332dfBz/W4zqKop1ncldD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Qan0QO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5197A606A32F;
	Wed,  2 Dec 2026 21:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Qan0QO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33F1A1F00939;
	Wed,  2 Dec 2026 21:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248745;
	bh=Iw8A/UEbgeYG2+nTzhfFTlE6kyEOVKSWAzRS6p4uQGc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=a+Qan0QOuA6WMEbUsdNND4vfvRpdisfbWpBUpax0Nk//8BZ+GSYpXiW1AtyYTaOC1
	 VCuL0OMoTiemX1RBebZ9hMTSA0agNJjRVmka/vuZYvSFfBEvK96aRyVNgtYBa6O63c
	 9OueC+EapKxKsdzZxS3EVcfpRNSo8FfZdNU0EcAZtNKeZu9SfQoCJA84gtRtrDWyN/
	 ioaf3FSzQ2EnFuxD8m06ZgFnxrQg8JZR1psNDm8BFgVbmBOrVERDJGl0zt/g8/huxm
	 XxDpAIm3KWASWbVGxtPRWSO3ucPEuWtS7qzlVPqNXOTMnGenzSTwz7zGl+2owjwWi2
	 v7YTQomvK6JdA==
Content-Type: multipart/mixed; boundary="===============3303527564547597226=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <21f18a2c74a444895ff8daf1b42a4991873790df70b904b5f4934a99d7a7f373@mail.kernel.org>
In-Reply-To: <20261202210415.517651-3-bgardon@google.com>
References: <20261202210415.517651-3-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 02/17] mm, bpf: introduce BPF OOM struct ops
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,john.fastabend@gmail.com,mhocko@suse.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:59:02 +0000 (UTC)

--===============3303527564547597226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce BPF OOM struct ops

TL;DR: BPF OOM handlers run under oom_lock but may still call sleepable
mm-accessing copy_from_user kfuncs, which look able to deadlock (on mmap_lock
or oom_lock); a kfunc filter or non-sleepable handlers may be needed.

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> --- /dev/null
> +++ b/mm/bpf_oom.c

[ ... ]

> +static int bpf_ops_handle_oom(struct bpf_oom_ops *bpf_oom_ops,
> +			      struct cgroup *cgrp,
> +			      struct oom_control *oc)
> +{
> +	int ret;
> +
> +	oc->bpf_handler_name = &bpf_oom_ops->name[0];
> +	pagefault_disable();
> +	ret = bpf_oom_ops->handle_out_of_memory(oc, cgrp);
> +	pagefault_enable();

[ ... ]

> +static const struct bpf_func_proto *
> +bpf_oom_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
> +{
> +	switch (func_id) {
> +	case BPF_FUNC_copy_from_user:
> +	case BPF_FUNC_copy_from_user_task:
> +	case BPF_FUNC_get_task_stack:
> +		return NULL;
> +	default:
> +		return bpf_base_func_proto(func_id, prog);
> +	}
> +}

The helpers that can fault in or lock another task's mm are hidden here, and
the handler runs under pagefault_disable() with oom_lock held.  Can the
kfunc versions of the same operations still be reached?

common_btf_ids is registered for BPF_PROG_TYPE_UNSPEC in kfunc_init(), so
every struct_ops program can call bpf_copy_from_user_task_str(),
bpf_copy_from_user_mm(), bpf_copy_from_user_mm_str(),
bpf_copy_from_user_task_dynptr() and bpf_copy_from_user_task_str_dynptr().
All are KF_SLEEPABLE | KF_PERFMON.

Sleepable handlers are accepted because bpf_oom_ops_check_member() exists
(check_struct_ops_btf_id() rejects prog->sleepable only when
st_ops->check_member is NULL).  Later patches in the series need sleepable
handlers in practice, since bpf_oom_kill_process() is KF_SLEEPABLE.  A
trusted task argument can come from bpf_task_from_pid().

These kfuncs go through __copy_remote_mm_str()/__access_remote_vm(), which
call mmap_read_lock_killable(mm) and then get_user_page_vma_remote(), which
faults pages in via handle_mm_fault().  pagefault_disable() does not stop
this, since it only affects the arch exception path.

Two deadlocks look possible.  First:

Task A holds mmap_write_lock(A->mm), e.g. in mmap(), and allocates:
  __alloc_pages_may_oom()
    mutex_trylock(&oom_lock) fails, sleeps, did_some_progress = 1, retries

The BPF handler holds oom_lock and calls bpf_copy_from_user_task_str() on A:
  mmap_read_lock_killable(A->mm)   <- blocks

Neither side can make progress.  The in-kernel OOM code avoids this by never
blocking on mmap_lock (the oom reaper uses mmap_read_trylock()).

Second, the handler reads a swapped-out page of a task in a memcg at its
limit.  GUP faults the page in and charges it to that memcg:

  try_charge_memcg()
    mem_cgroup_oom()
      mem_cgroup_out_of_memory()
        mutex_lock_killable(&oom_lock)

which blocks on the mutex the same task already holds.

No later patch in the series changes mm/bpf_oom.c or filters these kfuncs.
Should the handler use a kfunc filter that rejects mm-accessing or
KF_SLEEPABLE kfuncs other than the OOM-specific ones, or should handlers be
non-sleepable apart from an explicit allowlist?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============3303527564547597226==--
