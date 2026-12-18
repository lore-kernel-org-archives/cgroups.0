Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553466;
	b=FNyrU+zYja0w4lLe8kongHgYyy1+1ZzTh+yJ/RaAEnxxGReGkWQ/ioH+49qmsqLQ5QAi
	 BSvH/5pJlyIvYV6BZYQSrpjyrcVXdHhNyxDsqOjzmJAjX6zE3lSOZgmzlQYTzL4/IXu7R
	 2RBQobib2KkkPZUhkCNUSd2JYkBSA+YxALPUk/Vmf62fnw35yg9rH2S1NWtzO2p5SABP0
	 ARWwuryOpWyth04LkZ+nglOj1o7uGo13qJiKp8qh2QqcXG6hATabQrFX/6quX+3CDNt3F
	 L+stPyey4GQkYURvq1fmNLRfRJARiJYAP3tmQmPAgkFwTukeoaD49wU/8bW33OFeSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553466;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=yyXMNZ3eEUaUwSdWCe4ad8BMqghbvFQ+dcFrL8EamE4=;
	b=vTZ8WFqN7F08dDfKXXc0Qj5CRpOjybU8TRhkf82ZreeHTHHDeqRfupuFyhOjRnHvNwdl
	 l3RDSibYyIJnGacNOdUMvdIJ4iwD9bIzyz6M8a5uFvdpHI0MzpWBT1mhLtgafmqMLGQoR
	 0aFGiOEDED8vHIvJLaGrZtchurPGvh6+vyIdxq6qHwhm5/sI7EwLURYM8nBhQ/jcBEvy4
	 jxl66CDcpjYsE5HC0qHnRVokXNIbHrdJrnQ8lOEZq0cq3EPFnfLmUK7At6HomKm02JH4I
	 D5B2L09U6iAoipKhBgqrWXTbpYx4iRm8xnoLNeTT3lw2Cg9JxWV066/B8/HBuk99YHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g31oUHep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91896606A31D;
	Fri, 18 Dec 2026 00:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g31oUHep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4235C1F000D9;
	Fri, 18 Dec 2026 00:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553466;
	bh=yyXMNZ3eEUaUwSdWCe4ad8BMqghbvFQ+dcFrL8EamE4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=g31oUHepxRQELnbHoyv1ZJfrWXSqATb6VE8xhXuJzBEDJmAKoVBupEfe1z3Hy+IGQ
	 BeX5WzFTQYo5t091Exprswjp+udMspabyiOb8QCW987dw2JCZTBFhwsjncn1EbsnU6
	 mZWqsAhQMqEfgtjO1imhjaFFYz3MuUxwMVkpigSknwiGiUGno59CS4wrM0GEhPDQva
	 8Qpc9c9eTHmyNnK2koiwYGvECBfw2G0BZ2OYnRS5V/xUApBG0vhMUaTJ9Q1+22lXhN
	 FhGdkErFAWew0ohLIMHUbDxw2KMu475aanKX+AElLIImJhDOM+gOxp/6kCbCeF3dCF
	 DXmT3VDuh7IWg==
Content-Type: multipart/mixed; boundary="===============7781944009884672212=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <475d39a982dda048ab0cff5aad9dcbe2a53a61d388660bbcc891ff0c58535bcc@mail.kernel.org>
In-Reply-To: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
References: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 21/36] bpf, preload, oomd: add free memory threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:22 +0000 (UTC)

--===============7781944009884672212==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add free memory threshold policy

TL;DR: Nits only, no bugs found: redundant RECLAIM_RUNS counter with a
misleading "reclaim" name, repeated timer rearm code in timer_cb(), and an
unused start_pgscan parameter in the selftest.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> new file mode 100644

[ ... ]

> +	bump_stat(OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS);
> +	bump_stat(OOM_THRESHOLD_STAT_RECLAIM_RUNS);

This isn't a bug, but is a separate RECLAIM_RUNS counter needed when it is
always bumped together with BELOW_THRESHOLD_EVENTS and so always holds the
same value?

Would a name that says the callback declares an OOM read better than
"reclaim" (RECLAIM_RUNS, reclaim_timer, reclaim_wq_cb), given that nothing
here reclaims and the path ends in bpf_out_of_memory()?

[ ... ]

> +static int timer_cb(void *map, int *key, struct timer_elem *elem)
> +{

[ ... ]

> +	read_config(&target, &base_id);
> +	if (!target) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}
> +
> +	base = resolve_base_memcg(base_id);
> +	if (base_id && !base) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}

[ ... ]

> +	if (err || free_bytes >= target) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}

This isn't a bug, but could timer_cb() use one rearm label, as
reclaim_wq_cb() does, instead of repeating the gen check and
bpf_timer_start() at each of these exits?

[ ... ]

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.h b/kernel/bpf/preload/oomd/oomd_threshold.h
> new file mode 100644

[ ... ]

> +enum oom_threshold_stat {
> +	OOM_THRESHOLD_STAT_TIMER_TICKS,
> +	OOM_THRESHOLD_STAT_RECLAIM_RUNS,
> +	OOM_THRESHOLD_STAT_OOM_DECLARED,
> +	OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS,
> +	OOM_THRESHOLD_STAT_COUNT,
> +};

This isn't a bug, but OOM_THRESHOLD_STAT_RECLAIM_RUNS and
OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS are only ever incremented
together in reclaim_wq_cb(), and the selftest asserts both are 0 in the
same place.

Is a separate counter planned, or could one be dropped?  The "RECLAIM"
name is also misleading, since the policy calls bpf_out_of_memory() and
never reclaims.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> new file mode 100644

[ ... ]

> +static int ctx_setup(struct threshold_ctx *ctx, bool start_pgscan)

[ ... ]

> +	if (start_pgscan &&
> +	    !ASSERT_OK(run_syscall_prog(ctx->react_skel->progs.start),
> +		       "start_pgscan"))
> +		goto err;

This isn't a bug, but every ctx_setup() caller passes start_pgscan as false,
and test_pgscan_delta_ranking() starts the sampler itself with
run_syscall_prog(ctx.react_skel->progs.start).

Could this parameter and its branch be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7781944009884672212==--
