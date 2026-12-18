Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552342;
	b=3OSd8BoCM5kud6X4/PW4zP0x265Zp9XQCihIghnCmOwKC/hpU/tWAkHeENbLwLw9oP4v
	 1w+8lpRCk3NNTL4ai3dqdT+CXaQGqLt68hlfEgYf4UI2ylGKQiAuKRpvqFR3Q7hFsYAdH
	 2AYHFt3H6wa/Q4yxXwXLZpiY8bNv3Ax5lLb2NXaoUgxmMPkxAOoJxIDM8H1F1krwb6QIP
	 KM0lGRw5I76fITiJSUgOS4LujySNtfFIz2zqmBqnL6T58Vd5a+F+OQiyhMEqcxGq5T3wx
	 FQT3cYhNX/l11pQyGfPlimyH4lAFAGMJgi7ea+Q0PFzIL+rYHmCIxuawdAvDE552svA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552342;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=UBkQQAMlT9tpPC1vmqs8Uu5+QaEhvCbviHH8Czq3zH4=;
	b=0YkQTF+fty0p6/1wtov/Agib2Jn2djWQVDxQWP0TrNqrJ8qkpKUUB/VclaKx8hy4KM2H
	 HTbIBZXIU/mzlldoQGviDM6kOXdfGO5o/0D6zf2L1oEA+9CsGh+SMCz8GlSibkn8ksUMO
	 FxBhYDE/Ba5vFWDgHzf8QvX4kousIamSk33bi/J4xHy3J0YeY7879f2D0TwD8vjJThKiu
	 a7JGn1s2UwZIUD74y100DAU7oD56z4gxNxbL9xEaom/GmDpOFl8VVwLKeZrgoBRaz6Qai
	 YEV9Zio7mLOdzZ2UldvaBBv4oY8DUULudgb/PvCcdTJYv9oUx6Mbe2ddUn4G0kcOM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7Qu9YqK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C23D606A323;
	Fri, 18 Dec 2026 00:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7Qu9YqK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D18D1F000D9;
	Fri, 18 Dec 2026 00:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552341;
	bh=UBkQQAMlT9tpPC1vmqs8Uu5+QaEhvCbviHH8Czq3zH4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=h7Qu9YqKKVyN3UlZ+dPHqDRkKTbXP1pwnTR1+13UnNIJW9nQFt094iOlI56Tr1Rgd
	 QIcwS9FKPveo/CqhlU7bogRmgVcTtETo28HMPnglKoTtkfLdiB/KMC06NGLY5ytbCE
	 ZumALkeMOiX7BUMAoVxqVH6uiE+v6x63DzpIU6MGhcUWZaN8MM88SWNTb4R2Cd8xGD
	 tvTtSZeOmazsFVhhVOon47SxLeIv5euv04i5NwIhC3ycw2g5CUr/i6xRs3LRCgn8bN
	 xMbEtDWVlpSQrxxgkhJ0N9h1JNXdi7eN4us6y6CR7NIEjtMWAEAb19MQ4U4RR8+Dhw
	 v9s0YfScG4tMQ==
Content-Type: multipart/mixed; boundary="===============2710536468790841725=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <df967dfdfcb5755a00796ea96332f552e13070a795578dfe167c8f41cc2c127e@mail.kernel.org>
In-Reply-To: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
References: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 07/36] selftests/bpf: Add BPF OOM struct ops test
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:37 +0000 (UTC)

--===============2710536468790841725==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add BPF OOM struct ops test

TL;DR: Nit only, in the BPF OOM selftest: the "css &&" check is redundant
after the root_memcg NULL check, so the cgroup comparison could be simpler.

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing/selftests/bpf/progs/test_oom.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c

[ ... ]

> +SEC("struct_ops.s/handle_out_of_memory")
> +int BPF_PROG(test_out_of_memory, struct oom_control *oc, struct cgroup *cgrp)
> +{

[ ... ]

> +	if (!root_memcg)
> +		return 0;
> +
> +	css = &root_memcg->css;
> +	if (css && css->cgroup == cgrp) {
> +		delegated_calls++;
> +		goto exit;
> +	}

This isn't a bug, but can the css && test ever be false here, given that
root_memcg was just checked for NULL?

Would it be simpler to compare root_memcg->css.cgroup directly with cgrp?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============2710536468790841725==--
