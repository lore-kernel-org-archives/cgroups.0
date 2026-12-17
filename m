Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493497;
	b=aN3MsUNXv2Ep4B5PwSDTLWVegab5MWDr27jFa8GB5Tc3T/beK5BXb4a6l6AALZCmfuQU
	 RwhEoRDRWJBTiwvZQWwt38gLbSiSeUN6Bj8jkS8ZPUjIzOWZ/jtLxzfWKTDa/N8CKTeXQ
	 uHRJaj6hECp5haL0ASHiDyRem6WWlzQZpQvs9vDyJgjj04lpqSOC51FolsjJ7ln2uKA9s
	 0PSDV0JjfvPkJkca7B5JL9DOzrsQSMYk8yDHPjC4iyI4r1Qu/DaRV0mW2qOfWEJyEyjeU
	 LAlJDOoOzkjAeC9clZ/UMkopKbtMKtYQYNhszzCJaRBEDPdSpg3Q56yIOuz+jlyvKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493497;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=aY/KT+YkMOazR6PiI36Lfe4loGLS+nqW6td+p3Kw9Ms=;
	b=WENlM56066LwvCZxU0X5k+aSG14f6un4bNGGH/HCDnKlGTOJ6d8bdVot6I5LIiRZyBqm
	 SZg07zdLQRHwEW4y5pZUsn8mVAPQqZkTkC4cePe9vTgGQ6RFLBTtPqAl2tOQrvUq1WjrZ
	 7Q1MG5b6/tvdDGEDtwOuUPvFT5BoFSKMp2ot3X/uP6g8yoiRBulA1WyuD7rW8evAQpy0V
	 +9LUUofo1/X9cjkkMl+EAbEZ7sBkiQUo2hh6bHR/wBrTJrgsL7tlKgr9rNFRCBsnrokpc
	 lzJenjckHNkmLlFX/nh8/5yBz0c/FYpIaQ2/d+Dd+SvFjaF8P8zRsjmtOqOQIU7S4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wzq3/tln";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F62606A329;
	Thu, 17 Dec 2026 07:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzq3/tln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705E01F01564;
	Thu, 17 Dec 2026 07:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493496;
	bh=aY/KT+YkMOazR6PiI36Lfe4loGLS+nqW6td+p3Kw9Ms=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Wzq3/tlnp2ghzLv2jujZKX8kbEeYDOl1mgopZl8oo0c4y8XGKC9AEKAcR2uPTHNMT
	 ON8P3Nv2PzN1VtxmvArBwcZs1IR4trc2kDjJC4zsyDUPetaowcZ40qUGY3FEBrqno1
	 2B0aLsQu1s/+rc4Tg5BWb9FrQHG9L667UniblNFR0Crksb94zMLwVpwEUYFxx0Z4Ia
	 fgEyPYggJzpcQEqy/p5QCW2IadMB/Xf5O58Uy91QfFQEKv+8wehiS70FzKC1P702tK
	 SFMrEhPJSx4nGi48YkG/Epy5H7ZQ2qmCK4ibSnUGxU9N671lvJm95BSeuWrFE43CCE
	 cXnNagrcM+46Q==
Content-Type: multipart/mixed; boundary="===============4821158179947297034=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <79ab171ee7085c0883d6b59d1fd6dca3a37fa82d042f996aca6e09e1d76c268a@mail.kernel.org>
In-Reply-To: <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
References: <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 2/6] memcg_ext: allow BPF to defer memory.high enforcement
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,muchun.song@linux.dev,jp.kobryn@linux.dev,akpm@linux-foundation.org,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,kpsingh@kernel.org,chen.dylane@linux.dev,yatsenko@meta.com,leon.hwang@linux.dev,a.s.protopopov@gmail.com,ameryhung@gmail.com,tklauser@distanz.ch,eyal.birger@gmail.com,rongtao@cestc.cn,haoluo@google.com,peterz@infradead.org,ojeda@kernel.org,nathan@kernel.org,kees@kernel.org,tj@kernel.org,jeffxu@chromium.org,mkoutny@suse.com,kernel@jfarr.cc,brauner@kernel.org,rdunlap@infradead.org,brgerst@gmail.com,masahiroy@kernel.org,willemb@google.com,kerneljasonxing@gmail.com,paul.chaignon@gmail.com,lance.yang@linux.dev,jiayuan.chen@linux.dev,emil@etsalap
 atis.com,ihor.solodrai@linux.dev,baohua@kernel.org,geliang@kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org
Cc: laoar.shao@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:50 +0000 (UTC)

--===============4821158179947297034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: allow BPF to defer memory.high enforcement

TL;DR:
- DEFER_INLINE on kthreads (e.g. loop) may disable memory.high enforcement and
  let debt grow
- Link failure with CONFIG_MEMCG=y, BPF_SYSCALL=n: missing stub
- Possible NULL deref on v1 memcg after controller rebind

> diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontrol.h
> --- a/include/linux/bpf_memcontrol.h
> +++ b/include/linux/bpf_memcontrol.h

[ ... ]

> +enum bpf_memcg_high_request {
> +	BPF_MEMCG_HIGH_NO_OPINION	= 0,
> +	/*
> +	 * Skip the inline reclaim and throttle.  The debt is kept and paid on
> +	 * the way back to userspace, where no kernel locks are held.
> +	 */
> +	BPF_MEMCG_HIGH_DEFER_INLINE	= 1U << 0,
> +};

Is it true that the debt is always paid on the way back to userspace?

The debt in current->memcg_nr_pages_over_high is consumed in only two
places: the inline __mem_cgroup_handle_over_high() call in
try_charge_memcg(), which this request suppresses, and
mem_cgroup_handle_over_high() from resume_user_mode_work().

Kernel threads and PF_USER_WORKER tasks never reach
resume_user_mode_work(), so set_notify_resume(current) does nothing for
them.  The loop driver is one example:

loop_process_work()
  loop_handle_cmd()   /* set_active_memcg(mem_cgroup_from_css(cmd_memcg_css)) */
    do_req_filebacked() -> ... filemap_add_folio()
      __mem_cgroup_charge()
        charge_memcg() -> try_charge_memcg()

If a policy returns BPF_MEMCG_HIGH_DEFER_INLINE for such a task, memory.high
stops being enforced for it: no reclaim and no throttle.  Before this commit
a blocking charge handled the debt once it passed MEMCG_CHARGE_BATCH.

Each later over-high charge also adds batch to the unbounded unsigned int
current->memcg_nr_pages_over_high.  When a later charge is not deferred,
__mem_cgroup_handle_over_high() passes the whole accumulated amount to
reclaim_high() as the reclaim target, and calculate_high_delay() scales the
throttle by the same value, possibly against an unrelated cgroup.

Should DEFER_INLINE be ignored for tasks that cannot reach
resume_user_mode_work(), for example (current->flags & (PF_KTHREAD |
PF_USER_WORKER))?  Alternatively, should this comment and the ctx
documentation say that deferring for such tasks disables enforcement?

[ ... ]

> +u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +			  struct mem_cgroup *over_limit, gfp_t gfp_mask);
> +
>  #endif /* _LINUX_BPF_MEMCONTROL_H */

Does this link when CONFIG_MEMCG=y and CONFIG_BPF_SYSCALL=n?

bpf_memcg_high_policy() is declared here with no #if and no static inline
stub, but mm/Makefile only builds its definition under CONFIG_BPF_SYSCALL:

    ifdef CONFIG_BPF_SYSCALL
    obj-$(CONFIG_MEMCG) += bpf_memcontrol.o
    endif

mm/memcontrol.c is built for every CONFIG_MEMCG kernel and calls it
unconditionally:

try_charge_memcg()
  bpf_memcg_high_defer()
    bpf_memcg_high_policy()

CONFIG_MEMCG does not depend on or select BPF_SYSCALL, so vmlinux fails to
link with an undefined reference to bpf_memcg_high_policy in that
configuration, which breaks bisection.

Later in the series, commit 8213e58c0bc9 ("memcg_ext: arbitrate low
protection requests like memory.low") wraps the declarations in
#if IS_ENABLED(CONFIG_BPF_SYSCALL) and adds a stub returning
BPF_MEMCG_HIGH_NO_OPINION.  Should that stub be added in this patch, since
this is where the call from mm/memcontrol.c is introduced?

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +			  struct mem_cgroup *over_limit, gfp_t gfp_mask)
> +{

[ ... ]

> +	/*
> +	 * Only the default hierarchy has a cgroup_bpf, and the static key is
> +	 * global, so one policy anywhere turns this on for v1 memcgs too.  A
> +	 * v1 memcg still cannot get here, because memory.high and swap.high
> +	 * are both v2-only and so it never builds the debt that leads to this
> +	 * call.  A hook on a path v1 can reach needs its own cgroup_on_dfl()
> +	 * test: a v1 cgroup has no effective array and an uninitialised
> +	 * cgrp->bpf.refcnt.
> +	 */
> +	cgrp = memcg->css.cgroup;

[ ... ]

> +	if (!cgroup_bpf_tryget_live(cgrp))
> +		goto out;

Can a v1 memcg really not get here?

The memory.high debt belongs to the task, in
current->memcg_nr_pages_over_high, not to a memcg.  The comment in
try_charge_memcg() says as much: "the debt can be left over from an earlier
charge".  A kernel thread, or a task that stays in the kernel, can keep debt
built by GFP_NOWAIT or PF_MEMALLOC charges against a v2 memcg, and
copy_process() does not clear it.

If the memory controller is then rebound from the default hierarchy to v1
(rebind_subsystems() allows this once there are no non-root memory csses), a
later blocking charge against a non-root v1 memcg still sees
current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH.  It reaches
bpf_memcg_high_policy() with cgrp set to a v1 cgroup, and
cgroup_bpf_enabled(CGROUP_MEMCG_OPS) can be on because a bpf_memcg_ops can
still be attached to any cgroup2 directory.

For a v1 cgroup, cgrp->bpf is never initialised, since
cgroup_bpf_lifetime_notify() returns early when
cgrp->root != &cgrp_dfl_root.  So percpu_count_ptr is 0,
__ref_is_percpu() returns true with a NULL per-cpu pointer, and
cgroup_bpf_tryget_live() -> percpu_ref_tryget_live_rcu() does this_cpu_inc()
at per-cpu offset 0.

bpf_cgroup_struct_ops_foreach() then dereferences
rcu_dereference(cgrp->bpf.effective[CGROUP_MEMCG_OPS])->items on a NULL
array.

The preconditions are unusual, but should this path test cgroup_on_dfl(cgrp)
before the tryget, as the comment itself suggests for other hooks?  Commit
8213e58c0bc9 later adds 'if (!cgroup_on_dfl(cgrp)) return NULL;' in
bpf_memcg_walk_begin(), which also covers high_policy.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -2916,8 +2934,17 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  	 */
>  	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
>  	    !(current->flags & PF_MEMALLOC) &&
> -	    gfpflags_allow_blocking(gfp_mask))
> -		__mem_cgroup_handle_over_high(gfp_mask);
> +	    gfpflags_allow_blocking(gfp_mask)) {

[ ... ]

> +		if (!bpf_memcg_high_defer(leaf_memcg, memcg, gfp_mask))
> +			__mem_cgroup_handle_over_high(gfp_mask);
> +	}
>  	return ret;
>  }

Is anything going to pay the deferred debt for a PF_KTHREAD worker here?
The set_notify_resume(current) call earlier in this function has no effect
for a kernel thread, and the only other consumer of the debt is
resume_user_mode_work().

With the loop driver call chain above, a cgroup (or ancestor) whose policy
returns DEFER_INLINE would get no memory.high enforcement for its loop I/O,
with only memory.max still limiting it.  The debt also stays on the shared
kworker and grows by batch on each over-high charge, so a later non-deferred
charge for an unrelated over-high cgroup passes the whole accumulated
nr_pages to reclaim_high().

Should the policy be skipped, or DEFER_INLINE ignored, when
(current->flags & PF_KTHREAD)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============4821158179947297034==--
