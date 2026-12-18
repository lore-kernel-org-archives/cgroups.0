Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553425;
	b=VqUZvJ5k2ZAYGf9KXHz/MZ055XgetFEthTzJKpIMQcUwDg+D/LsEWBr8hZ9XtMScCBth
	 rzsd5oH9rL55vHGn2Pf/xVa6b2W1fsGKtC1PsBySFHZkXN6Q4VwVRvVAr1KPjrERIp92q
	 Ut1Vl83n5IbuPd8Y8r8SV2TXD+YB4E8e1MBnvgRJiNQVwI0pH371XVdLpjTabw8yJ5tuz
	 VTiJsLXZ01rTUoRmNDl/gDIgZTrc8F/xF3blqQi4tjrIvWg9+PVe2j/MG2a2zhcwWENaU
	 J/f14eITFcC8H4aSMJduDbQyyem8NC5aahXs4zxhvwvv1vR0/iOHbfxRdHmUMHbqRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553425;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=OsOyL0XDmbWb2ycW7QjHlxlnlbmW9AO9Und15pH/IFE=;
	b=x8SnVtRH6pnkZ57/DJ8jV2mes1/X1pnDEN/Q5KI7Z4Rw04E+zPIBpYn2ghMLWKCpKdxN
	 wQ6UO0FoRu9Hn3TgDXYZMPhTXptbcAAiUeeXprEUhknfhmVqzW15EQRYzMoA74SGll88r
	 iyL5EQwIf3+n28jaQgFp8po3/eCaO/HVgZUNAycIqLNOukii+dB6weRV8C0yU4H2fHGKz
	 OG0yfAzXIADKSps5VRySWtKjJTuoBRgYeCZ9vVxcuSy3iP3BPFSVi1fN1wKIOgGUrwEEX
	 tPRKX+L+46AAuc8KJrg8qSsx/barao7U+YY5W4NGVbNb7eIDwNYbVGpDg7nf8lSMBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTuyPpCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5680606A31D;
	Fri, 18 Dec 2026 00:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTuyPpCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8281D1F000D9;
	Fri, 18 Dec 2026 00:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553424;
	bh=OsOyL0XDmbWb2ycW7QjHlxlnlbmW9AO9Und15pH/IFE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mTuyPpClz8ci2/ki4A088AyzFZKc273BoW4k9jPIr0BUYINMAQFJxJQYHOCnTTwN2
	 RRv6hhKuBh1qbXyDLl1dVmzkHcq8KgURVZt/VptV+M5bdAmf8FxBdbmWj7DYnynHLc
	 0vZ6A5Z/ufKSjZ0SBM6X96rGE5OW1DZ/naIN/MC0RMJJxq/uMCUQocWmvCg4WSBGpd
	 mO/LONvtrgBdirAyoqw3PMhvdvkCL7BPodvuNrJzkSWH0mZVkxOinMK9bT8UWZXn8Q
	 ZKlYBh57LKS53q2cXM54cF9waCgNCOV7oRvIiLFppwu3cVmfOVkf2xxIwt2C7C+Ez9
	 /mV5cDZ7Bb0fA==
Content-Type: multipart/mixed; boundary="===============4164189253753465947=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <debb60712b39a3609b6d4362e4564439ce49fc442c305d4025c7bcd05fb2fe19@mail.kernel.org>
In-Reply-To: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
References: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 18/36] selftests/bpf: Test userspace-initiated OOM termination
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:40 +0000 (UTC)

--===============4164189253753465947==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test userspace-initiated OOM termination

TL;DR: Test nit only: handler_calls and handler_skipped counters in the OOM
proactive-kill selftest program appear unused by any subtest; assert on them
or drop them.

> diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c

[ ... ]

> +int last_kill_ret;
> +int handler_calls;
> +int handler_skipped;
> +int handler_misses;

[ ... ]

> +	handler_calls++;
> +
> +	if (!oc->bpf_declared) {
> +		handler_skipped++;
> +		return 0;
> +	}

This isn't a bug, but are handler_calls and handler_skipped meant to be
checked by a subtest, for example to confirm that a terminating subtest saw
no undeclared OOM?

Nothing in prog_tests/test_oom_proactive_kill.c reads them, and the commit
message describes the !oc->bpf_declared pass-through, but no subtest
asserts on it.  If they are not needed, could they be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4164189253753465947==--
