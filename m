Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552323;
	b=PrLL3ef2WuxhR45ivXD86VC52xy8WV6l6crRmeI9DcIEPTbrYjtctgeDNeJjPOkVnN6X
	 FNU+X0RE5kA26vBoNkK7hDeRA6I6gTn0QOt5gAnf5eSgiyhQnycJn1LyuCELm1fD9LSmC
	 f6w+5r5GYMdnMaeiyKQEtTuNzYnpb0BQB4FSLO1V0WwHXTQWlcOzHoRledJzpyuJKVTlt
	 Bgbly0Tci2Hej84ShIMsGXsRxPjXVUngpfQGcFmTOmPXfhNv8Y2gdo/0bCS1QjZXwzvDx
	 DIUQPlQYA+NJfFP2uvnu8mY3tq2j/Dl1BN513RgEO6BsYElT/hnvPlbWzuG0BttuXfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552323;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=trkDGsdN7inXcvHIjuE6l4bBL+tnPljFlkYQEvSN+nM=;
	b=WoCETt7kr4SueHQyCB2+Wjr3OWgZCGI1J7NB3zVD3rUfvNzZ47O+TK0zRc31eoIpO+Zi
	 QwUpN9jfV5IccegY+XYqjdWmL/ZbT/JC9XrBtqwk9BC5KSlzlqJ2fADW+XZ3GIgx/fmZc
	 3icDrRSf1+jdCd0z8JLi1JZiTRBiW4728+zwT4E+zVZhyE8c1P+iD1yLj4b7TGBtkEjlm
	 EOcoviNANivRGl6lhizEfLvmneP2DAK75s1knsdRaKg4EJchF1YcmoSqPRa9Y+tmkfhM0
	 xWwHobf9LCSJEaSU1XXeGQRKk/fso8ObLEK8IDdtrKlDxHIkGgSftJOEhoQhwjddlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzz+XZ11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90E0606A32D;
	Fri, 18 Dec 2026 00:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzz+XZ11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28A61F000D9;
	Fri, 18 Dec 2026 00:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552323;
	bh=trkDGsdN7inXcvHIjuE6l4bBL+tnPljFlkYQEvSN+nM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Mzz+XZ11sw6kscg4MEouJkIXa46m1Ee/TMnC9/hRfALGfnEmsU/ePk/8BW67KAjtg
	 aYZiNx38GKbSQQrO1tv9Ou8c/nCezCy31hFkI7Hk/2XsI9z0sxwVX5BhCvxILOf01+
	 hLJ4Zg27Vpjvhgfm7Ciaw5rPPy+RdUkuptPYTZ1cM3mnx1FlkIHaz/5M0bxRVWMSSL
	 CatmkcUyO2f/+BSIFJZ2FV1U4vcodK6M5gO4pbOu4eaFnbEqnnP2Xe69oDMqZS9+M1
	 ZzOxZ0d+XK3odx8SamWcgR1Pz8x0HLWjO7QrFM8PU4ZtgB/J+eqSzvs8COKe6NF65k
	 +McBUCiJA5gzA==
Content-Type: multipart/mixed; boundary="===============4651477930893269299=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4d5c0a9c1f5041df36f1cc553182789ade465f69d273031b724bec5d82fa02bb@mail.kernel.org>
In-Reply-To: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
References: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:18 +0000 (UTC)

--===============4651477930893269299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()

TL;DR: Nit only: the new comment on rejecting CSS_TASK_ITER_THREADED without
PROCS in bpf_iter_css_task_new() doesn't say why, since cgroup core allows it.
Explain it or drop the comments.

> diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> --- a/kernel/bpf/task_iter.c
> +++ b/kernel/bpf/task_iter.c

[ ... ]

> @@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
>  	kit->css_it = NULL;
> -	switch (flags) {
> -	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
> -	case CSS_TASK_ITER_PROCS:
> -	case 0:
> -		break;
> -	default:
> +	/* Check only valid flags were passed */
> +	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
> +		      CSS_TASK_ITER_WITH_DEAD))
> +		return -EINVAL;
> +
> +	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
> +	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
>  		return -EINVAL;
> -	}

this isn't a bug, but could the second comment say why BPF rejects
CSS_TASK_ITER_THREADED without CSS_TASK_ITER_PROCS?  cgroup core does not
impose that rule, for example __cgroup_kill() calls:

    css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it)

with THREADED alone.  Or could both comments go, since they repeat the
checks directly below them?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4651477930893269299==--
