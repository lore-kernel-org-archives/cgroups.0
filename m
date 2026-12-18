Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552354;
	b=4dqyIbyESj9kw6DZeXW6cCRgBKiglGbSHWQ36G1gOEbNNpXUN8W90AasIkBYF8tMK09a
	 0wwklK4I8F8Urrn0xzw+xhDQpyDyH6pQgfVDDl2RzueaMWextXvIKE4aTLA991klI84VU
	 RK3rVSeU7BXBGAvCoJDd9ejcWT1JrfrXTQQDRp7pBsDe4o0N3fKmdHn0SrgMNGVStq2U+
	 KiKZeApPwWjUS0PupK7J3PszfcqupxC5/weMtr0MlPQLJzcPFeEMm/ekZkgItGv74G+J4
	 V2yloSDGwifpLFgbMg/dmrGtvlMtd/PnCBmIBGZZMRS29yzfSIUE6P/+DVZ8hSPhwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552354;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=DFiwWG4VBrUmOxGJbnphnRKU9bqZ6owNA9W4Ok3adM0=;
	b=12XeJS4tSKU7hI8wFmVLbyvsW91CY4Jx65Kr0Nzkn0r8Zvagt2aOQAbN0odkW5oEBFjI
	 w21LOyRVj/BKRSnYqz9Lfoaq9OwiFoCzRypfTEVUz58pj/hZK6LNfiHXKq1ddjCsT9746
	 mA01pguRSlaA4wsKkGuGAf74yu3QDz4X7B3z8hoLIwcAC5heSXgfTqvv7u8Yflg7rToeE
	 f+15kp5rCoaG8+0bK+uW97mi5yBdGCMMg5k3/l2FXALMZDKim8iDfA+gu9pHiEfCNZaGQ
	 5A6IJVMeeTAzU7Fv46a2/ogB5A1ANbPe7PABq9kKc53kunfIlTw/QqnyTfaDUS4DpiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9syik6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FF6606A323;
	Fri, 18 Dec 2026 00:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9syik6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477C41F000DA;
	Fri, 18 Dec 2026 00:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552354;
	bh=DFiwWG4VBrUmOxGJbnphnRKU9bqZ6owNA9W4Ok3adM0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=e9syik6kc6XOIr0p5J5gvrLkG8JFGqmzZvJ/YHh6oqMu/7jRFMtj6mNGYIJJOPnL0
	 NkjtiDh2w9i7/hhYjNPkFfsM/1N/ph/AdWCe8Tm+z+fmUXHVM9QN/aOGUjMVlTd9oX
	 aGIJ4PIMcHkOCJojZOy039s/MVZwXgawG3+3Xo+oOymSid8cCH7NybRqD9V9Ld7Bgr
	 EJvZPlLq+hzU9vkCRVO7moceH3ABQO1Hwh4fLugUYmYf94I0/HBeZDv2Hnn80act7/
	 dKyRm096I3J67C0TnE7qKLIufuAw5TjD0l5VOh60EAIdnqZFqe4mO++9JL9mDJHj2u
	 KhRvoLTbc/UoQ==
Content-Type: multipart/mixed; boundary="===============5446347302283228338=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5f8be53c3c9504ad69ef4f868beee403b676eaa15d8d50df17ccfe37f3e6ba38@mail.kernel.org>
In-Reply-To: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
References: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 13/36] bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:50 +0000 (UTC)

--===============5446347302283228338==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale

TL;DR: Commit message only, no bugs found: it claims reactive policy ranking
changes that came from an earlier commit and doesn't explain the no-op
min_priority floor; the xattr mapping comment is also duplicated.

>     bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale
>
>     Add kernel/bpf/preload/oomd/oomd_priority.h and map cgroup OOM xattrs to
>     a scalar priority on the oom_score_adj scale [-1000, 1000] (higher
>     values are terminated first):
>
>       - user.oomd_omit="1" (or user.oomd_priority="-1000") -> -1000 (exempt
>         from OOM termination)
>       - user.oomd_avoid="1" -> -500 (deprioritized)
>       - user.oomd_priority="<int>" -> parsed integer in [-1000, 1000]
>         (out-of-range or malformed values fail with -EINVAL and are treated
>         as unset)
>       - unmarked -> inherits parent priority (default 0 at root)
>
>     If multiple of the above xattrs are applied to a cgroup, the lowest
>     (most protective) priority wins.
>
>     Non-root-owned cgroups continue to have their xattrs ignored so
>     unprivileged users cannot exempt delegated subtrees. Add a min_priority
>     floor to oomd_select_victim_memcg(), update oomd_reactive.bpf.c to rank
>     by priority, pgscan delta, then memory.current, and add the
>     user_oomd_scalar_priority selftest (covering -1000, out-of-range
>     rejection, and user.oomd_avoid precedence).
>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the changelog doesn't seem to match the diff in two
places.

The message says oomd_reactive.bpf.c is updated "to rank by priority, pgscan
delta, then memory.current".  oomd_better_candidate() already compares prio,
then delta, then usage, and that ordering came from the previous commit
6732397827e3 ("bpf, preload, oomd: add pgscan delta ranking to reactive
policy").  In this commit oomd_reactive.bpf.c only gets a new header comment
and the .min_priority initializer.

The message also adds a min_priority floor without saying why.  The only
caller sets .min_priority = OOMD_PRIORITY_OMIT + 1, and omitted cgroups are
already skipped before that check, so the floor has no effect here.  Its real
consumer, proactive_min_priority, arrives later in 68e0a268cf2d.

Could the changelog drop the ranking claim, and say why min_priority is added
here, for example that the proactive mode later in the series needs it?

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> index a51183be7ea5..fa4bdca0b9b5 100644
> --- a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
> @@ -1,15 +1,21 @@
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  /*
> - * Root-owned cgroup xattr policy resolution for BPF OOMd.
> + * Root-owned cgroup xattr priority resolution for BPF OOMd.
>   *
> - * Reads systemd-oomd-style cgroup xattrs (user.oomd_omit, user.oomd_avoid)
> - * only on root-owned cgroups so unprivileged users cannot exempt delegated
> - * subtrees.
> + * Maps root-owned cgroup xattrs onto the oom_score_adj scale [-1000, 1000]
> + * (higher values are selected first):
> + *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
> + *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
> + *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
> + * When multiple xattrs are set, the lowest (most protective) value wins.
> + * Non-root-owned cgroups have their xattrs ignored so unprivileged users
> + * cannot exempt delegated subtrees.
>   */

[ ... ]

>  /*
> - * Read the local root-owned xattr policy on @cgrp. Returns true and stores
> - * the policy in @out if an xattr is set, or false if unset (caller inherits
> - * parent policy). Caller must hold bpf_rcu_read_lock().
> + * Read the local root-owned priority on @cgrp in [-1000, 1000]:
> + *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
> + *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
> + *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
> + * When multiple xattrs are set, the lowest (most protective) value wins.
> + *
> + * Returns true and stores the priority in @out when set, or false if unset
> + * (caller inherits parent priority). Caller must hold bpf_rcu_read_lock().
>   */

This isn't a bug, but the xattr-to-priority mapping is written out twice in
this one header, in the file header comment and in the comment above
oomd_cgroup_priority().  The same list also appears in the header of
oomd_cgroup_selection.bpf.h, in oomd_priority.h and in the header of
oomd_reactive.bpf.c.

Could the mapping be documented once, say above oomd_cgroup_priority() or in
oomd_priority.h, with the other comments pointing to it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5446347302283228338==--
