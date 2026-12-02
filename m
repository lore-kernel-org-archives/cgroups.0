Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248713;
	b=5cS876VInxPOF/m6COVZQsakTZJc9vBFb6CaG9BmaSOh0p3nCGNvpWFOPve26wfsVVZp
	 jgaruV/lrZW71Pge6oBrCefJDbUhE6O5NGErJZZtYJOO5UtOIhH4TcP4AfW/OSLsc1IJ1
	 pfxyvOpP/fOv01EsLeFT/ZGu0zQ9ISgrr/ho8uh/FsdfUIRgj3POBm0K5P7LbIZXkZodZ
	 s5FO2WUMS1GcISU6v3CVeefo5kkkLuHfqJgVkQmmm8kHj3ITrp7xv4m+FamiP1IGxU6MD
	 UnLQRm63b8Agx8A5OmTQYYxIoOmByzkBUw4JTCkJ3MSP6c78fHFqZRByVi8gFcomnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248713;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=dU4/2oVSOf7tQzQdqUtR8xac4wZnRdggtZ5+F01GKOk=;
	b=N4orFHK7bav+2x32mJRB/Dbhm9apRKOT0yk/1vRQAvioYxJeREijw8KgSaa7Xz4iy1nL
	 sTK4Tx5MTAjZdt/V82oO7RLo1xSf4vACERYVuvEutbWp20QhQc2o3krYml59zhrh6N/54
	 YR9Tg3mkBKbUb+ghqYYP0qB1i7DWUaTDK9nMitnYNT5Ym3IdQyxaLgrCLhbuG/OPXFAuz
	 VZxxQ3SjV5/2JMx7f3u7WfYiGwou5ptM2Hntm1EMPnNr2jNyKyJTUtNU/biF6XfqpgDuQ
	 GkTouu9y+1G2mKqtlQNCNKxNtU/H31qw46U31rV8JYCnEe2iS7svE+c+7XfTy+AOt1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/i7Vzvk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCC0606A338;
	Wed,  2 Dec 2026 21:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/i7Vzvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A861F00893;
	Wed,  2 Dec 2026 21:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248712;
	bh=dU4/2oVSOf7tQzQdqUtR8xac4wZnRdggtZ5+F01GKOk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=H/i7Vzvk+mCblZ7ObbXW61oZxpSPpXQo/d3EqXXrJ2WG/Ej4gcFqiuvLdPQD+Ll9l
	 SjHpSchSkVHOBYvx+Ewl2lAo+gr0+dNe5KCgCpJhfTNTwLN/JmVOBuDXOuIlKZmljr
	 4dgzrmuVJ4bz7EgFSmqAp+u1r/+hxUYxPAZGolR6TXaTBAve3YACvahj+e5W1WDYP/
	 TsAHiYR05Nn+V2NZU6OWDYCUMvCyMb0FwV7kTPdkN9hI13CIEKem4WLdLjcytLJhM/
	 04PCQvg1bsW30mMmsKQhMa/Nwqy6AVdtxR9FUp4WneND92W89nqW3t6sB4bE7iUVzI
	 4+sPwAAWQTdOA==
Content-Type: multipart/mixed; boundary="===============5180565946832035652=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e58828a4286a97b92cb2475c6009027759777b940208e394353848fbc7aaf145@mail.kernel.org>
In-Reply-To: <20261202210415.517651-18-bgardon@google.com>
References: <20261202210415.517651-18-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 17/17] Documentation/bpf: Document BPF OOM handling and kfuncs
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,linux-doc@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:28 +0000 (UTC)

--===============5180565946832035652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> Documentation/bpf: Document BPF OOM handling and kfuncs

TL;DR: Documentation-only issues in bpf_oom.rst: it may overstate
dump_header() suppression (no-victim path still dumps), implies multiple
supported tracepoints, and misplaces handler validation (attach, not load).

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,138 @@

[ ... ]

> +2. **Proactive OOM invocation and termination** via BPF kfuncs callable
> +   from ``BPF_PROG_TYPE_SYSCALL`` programs and select tracepoints (such as
> +   ``tp_btf/psi_avgs_work_tp``) to trigger OOM handling or directly
> +   terminate a chosen task without a separate userspace OOM daemon.

Is "select tracepoints (such as tp_btf/psi_avgs_work_tp)" accurate?

bpf_declare_oom_tracing_filter() in mm/oom_kill.c accepts exactly one
tracing attach point and returns -EACCES for any other:

    prog->aux->attach_btf_id == bpf_oom_trace_ids[0]

Should the text name psi_avgs_work_tp as the only supported tracepoint
rather than implying a set?

[ ... ]

> +- ``handle_out_of_memory(oc, cgrp)``: Sleepable callback
> +  (``SEC("struct_ops.s/handle_out_of_memory")``). ``oc`` is a read-only
> +  ``struct oom_control *`` whose ``oc->memcg`` field is verified as
> +  ``TRUSTED_OR_NULL`` (``NULL`` for global OOMs, trusted pointer for
> +  memcg OOMs). ``cgrp`` is the cgroup where this policy instance is
> +  attached. ``handle_out_of_memory`` is required and validated at map
> +  load time.

Is "validated at map load time" correct?

bpf_oom_ops_validate() is the struct_ops .validate callback, which is only
called from __bpf_struct_ops_map_update_elem():

    if (st_ops->validate) {
        err = st_ops->validate(kdata);

That runs on BPF_MAP_UPDATE_ELEM of the struct_ops map, which libbpf issues
from bpf_map__attach_cgroup_opts() rather than from bpf_object__load().
An object that leaves handle_out_of_memory unset (or uses an invalid name)
loads successfully and fails with -EINVAL only at attach.

Could this say the check happens when the struct_ops map is updated or
attached?

[ ... ]

> +``int bpf_out_of_memory(struct mem_cgroup *memcg__nullable, int order, u64 flags)``
> +  Acquires ``oom_lock`` (waiting interruptibly for fatal signals if
> +  ``BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK`` is set, else returning ``-EBUSY`` on
> +  contention), accounts ``MEMCG_OOM`` for non-NULL ``memcg``, and runs
> +  ``out_of_memory()``, invoking any attached ``bpf_oom_ops`` policies and
> +  falling back to ``select_bad_process()`` if unhandled. Root ``memcg`` is
> +  normalized to ``NULL``; dying memcgs return ``-EINVAL``. BPF-declared
> +  OOMs do not panic the kernel if no eligible task exists, skip
> +  ``sysctl_oom_kill_allocating_task``, and omit ``dump_header()`` noise.

Is the claim that BPF-declared OOMs omit dump_header() correct for the case
where no eligible task exists?

The suppression is only in oom_kill_process() and check_panic_on_oom().
The no-victim path in out_of_memory() still calls it unconditionally:

    select_bad_process(oc);
    /* Found nothing?!?! */
    if (!oc->chosen) {
        dump_header(oc);
        pr_warn("Out of memory and no killable processes...\n");
        ...
        if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
            !is_bpf_declared_oom(oc))
            panic("System is deadlocked on memory\n");
    }

Only the panic is skipped there.  If bpf_out_of_memory() is called on a
memcg whose tasks are all OOM_SCORE_ADJ_MIN (or that has no tasks) and no
bpf_oom_ops handler returns > 0, the full header, including dump_stack()
and meminfo, is printed on every call.

Should the documentation limit the dump_header() claim to the kill path, or
should out_of_memory() get an is_bpf_declared_oom() check before that
dump_header()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============5180565946832035652==--
