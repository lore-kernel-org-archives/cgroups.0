Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553489;
	b=rszDFiUqrT0J33wEWnbMWlBKPS/LkeON5BzoQhMk6ekqi04NcuaqgE7EoR28wGaHRWcV
	 rf8EvMyzFcFPMn3cRsPw6SJzSMlA08PYP5Rbg4qDXYGdnw6r1i5wHD2HMLCPgs2Rrl64Z
	 z3NtlOVmY1t7qJeBQBcp6XzI7hfTfxbFhNR6zLDCOauW3copfn73dM8unrItjkWyvjk1y
	 aY0i29kNAZ1H0BZFsFqtzGWL//nX7QJic8GkWTmP5Ic/2eF2+/bq5qquGgqWvCeSFPpES
	 +RnKrjh9r5huul7OZTOoEWAReldO2t9lvqelq44niTwVTEi335gJi78MKlJ71+3Br9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553489;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=svsgYQ0uC1fIFx7Ex+7ZpKts3m7HuiKkkRlzIt/3wWs=;
	b=iyDNIV5I1/oZF/VcfRv0noncs17AG5+7mhjFoh+kudQSI0+c6XQGIYfANQ0bXKpInFor
	 8XNEG+yPBmQUWOWI/cHTLlbT7ipMmxRqvQvPA4pMpGtX25IILM9q9IV5LOnDXdOHwwhWN
	 wLXaAbICDwlALanZu1QloFYWPD2Q6yabqlLws0XgYGNjL7cUwo8FRNdJrHI3ma0yCC9P0
	 V0/okpFNwb5WSHrtT+BgmDi4U3zvBD7oxPOqM0qDhEYtAzOq2HeRqDAFjh4tUseXyWjYC
	 q7MmKvKiblI9kSGF1eNfIkSpfZs5CSNbkTCc4Wej6Z5nKLx705n5SiHVo0xvbCeUsmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKeEESCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5A9606A32E;
	Fri, 18 Dec 2026 00:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKeEESCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6411D1F000D9;
	Fri, 18 Dec 2026 00:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553489;
	bh=svsgYQ0uC1fIFx7Ex+7ZpKts3m7HuiKkkRlzIt/3wWs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IKeEESCUrm1OByF92vfkpQl70XhR1uY5OgBBpI2D63HkNlkLDr3dTGc9osRw78wOU
	 /8iY1zeRIiDef44InNX74H1oebNffJU9A8+LAVngSN31chx/FZegXwB/JhnA0xwWHV
	 geGqMgkTCN6VTUD4kgvr+pbMXCvWUxN+Y1vzGCg9k/XNsoPkwA1fd0fD8339pVnlf8
	 Ny796703OiVafRsuAS1rs3Z+Wivj3P8wLvddds3Lxn0URF+MnqVJ3mt97+yWVwuoeQ
	 H+6Zf6osZfyNoIg84kxh9j3+QVajkOXYVg9KclY/I2TjAQG10/kZyCPZyE6VBXquxA
	 qDb/ckGRAiamw==
Content-Type: multipart/mixed; boundary="===============3650192886177165314=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <fdf486fc2079db3e567a4519b3d7d959173c7a1c76ca6a70fb6fd675c74cb641@mail.kernel.org>
In-Reply-To: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
References: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 10/36] bpf, preload, oomd: add reactive policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:45 +0000 (UTC)

--===============3650192886177165314==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add reactive policy

TL;DR:
- Greedy descent may pick an oomd_avoid cgroup while unmarked sibling subtrees
  exist, contradicting the header comment
- Killing each task in a leaf cgroup may emit up to ten full OOM reports per
  event

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> new file mode 100644
> index 000000000000..b6f361b88940
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> @@ -0,0 +1,541 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * BPF OOMd cgroup candidate selection and whole-cgroup termination.
> + *
> + * Candidate selection follows a systemd-oomd-style model:
> + *  - Special xattrs user.oomd_omit and user.oomd_avoid can be set on cgroups owned by root
> + *  - In case of an OOM, a search will be performed to select a cgroup to terminate
> + *  - Cgroups with user.oomd_omit and their children are exempt
> + *  - Cgroups with user.oomd_avoid will only be chosen if no unmarked candidates can be found

Does oomd_select_best_child() actually enforce this across the hierarchy?

It ranks only the immediate children of the current cgroup, and each
child's priority comes from its own xattr or the inherited cur_prio:

    int cprio = cur_prio;
    ...
    oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf, sizeof(st->xattr_buf), &cprio);
    ...
    if (!best->found || cprio > best->prio ||
        (cprio == best->prio && usage > best->usage) || ...

oomd_select_victim_memcg() then descends greedily into that child and does
not compare against other subtrees unless it backtracks, which only happens
when the subtree has no eligible task.

For example, during a global OOM take root -> A (unmarked, 10G) whose only
child A1 has user.oomd_avoid=1 and eligible tasks, and root -> B (unmarked,
1G) -> B1 (unmarked, eligible).  The first step picks A (prio 0, usage 10G
> 1G).  At the next depth the only candidate is A1, so best.found is set
and the code descends.  A1 is a leaf with eligible tasks, so
oomd_mem_cgroup_has_eligible_task() returns true and A1 is chosen, and B1
is never considered.

An avoided service can then be terminated while unmarked workloads in a
sibling subtree are still available.  Should the comment be narrowed to
"among siblings at each level", or should the ranking account for avoided
descendants?

This was later addressed in part by dc8c434e969d ("bpf, preload, oomd:
generalize oomd xattrs to OOM_SCORE_ADJ scale"), which rewrites this header
comment and drops the claim, but the greedy algorithm is unchanged, so at
this commit the stated contract does not hold.

[ ... ]

> +static __always_inline int
> +oomd_terminate_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
> +		     __u64 *walk_ids, const char *msg, __u64 *out_pid,
> +		     __s32 *out_ret, __u32 *out_terminated)
> +{
[ ... ]
> +		bpf_for_each(css_task, task, &m->css, 0) {
> +			struct task_struct *t;
> +			int err;
> +
> +			if (!oomd_task_eligible(task))
> +				continue;
> +			if (oomd_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
[ ... ]
> +			}
> +
> +			t = bpf_task_acquire(task);
> +			if (!t)
> +				continue;
> +			err = bpf_oom_kill_process(oc, t, msg);

Can a single OOM event produce up to ten full OOM reports here?

For a chosen leaf cgroup without memory.oom.group, this calls
bpf_oom_kill_process() once for every eligible process in the cgroup.  Each
call goes through oom_kill_process(), which runs the whole report path for
each victim:

    if (__ratelimit(&oom_rs)) {
        dump_header(oc);
        dump_oom_victim(oc, victim);
    }

dump_header() runs dump_stack() and __show_mem() (or
mem_cgroup_print_oom_meminfo() for a memcg OOM).  With sysctl_oom_dump_tasks
set, which is the default, it also runs dump_tasks(), which for a global OOM
walks for_each_process() and prints every task in the system.

oom_rs is a static DEFINE_RATELIMIT_STATE(DEFAULT_RATELIMIT_INTERVAL,
DEFAULT_RATELIMIT_BURST), so a leaf cgroup with ten or more processes uses
the whole 10-per-5s budget in one invocation, and the header is then
suppressed for any further OOM event in the next five seconds.  All of this
runs with oom_lock held.

The kernel's own multi-kill path behaves differently.  With
memory.oom.group, oom_kill_process() prints the header once and kills the
other members through mem_cgroup_scan_tasks(oom_group,
oom_kill_memcg_member, ...), printing one 'Killed process' line per member.
The comment above this function says the oom_mm skip exists "so a
memory.oom.group pass does not trigger duplicate reports", but the non-
oom.group leaf case still produces one complete report per process.

Call chain:

out_of_memory() -> bpf_handle_oom() -> bpf_ops_handle_oom() ->
oomd_reactive_oom() -> oomd_terminate_memcg() -> bpf_oom_kill_process() ->
oom_kill_process() -> dump_header()

No later commit in the series changes this; oomd_terminate_memcg() is the
same at the end of the series.

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============3650192886177165314==--
