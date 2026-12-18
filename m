Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552348;
	b=SKm6GLd76O+TFGh6/tz+5lT5ifeWUMZURsenG4EeqTutp++1q+LhsMKxOc/MmjDw/XzY
	 pmtMBNYGZR5duEhO6WGr+DBkV2JIUneTLu/1Y2hUTWY20fVBbxKTUQN7h8wYzROaflOo0
	 6TMFoZn4DRgln9jk6PkMEDkDaayGc2WD0GtMQYJgrQD+bSN0Fz3oZHuwzX50ejN99CW/p
	 fJYA8fsIQs5bkUV3abE4jkW2MmDkhIeE3BSvq4NSEvdLBQaAwVVxUMlQms5bf83IuNHhq
	 54B/WmJXdTciXmg5tJu2u9g9Rxm0t1BVg3Cv4S3f82RcWS27HPMCVSq/wnhxv1JyudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552348;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=xBA1CJnVhFBNtzLKrknX5c/U52doqGfVqkpmu3p9Hks=;
	b=nU5QsCZmQCLuD58AOEIRT4/ByOqfjmzLxZRf6sHm9nxx5i3e1Mu1ibUSWR1QWkmoe7/F
	 AWJO47K7knpbWTpIRRGUcKrkdv6G6kfIoK6GRZdTNQTwr1xOoxx+LGGm9FijYbNyK9tRt
	 wE3IUIoJ0nV0EBmQUG/XA/pEPWPJRIobNUID+9kwkO+uhZKmM8AoeiMdnnAXzrzCDVeOk
	 xOYLrypGs/gXXwADJfCZa82xXHv/Hf4Q9jqUdw7tGjy4s45xCSKIr4GPCfI9bX8I8DBQo
	 +7WYhOvE3vxUkSd4XY7jtCqy7NSTrrSgkwIFdFpi+J672wM2+vL1+O3peJxGR9aBQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqYyvCBu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E00E606A323;
	Fri, 18 Dec 2026 00:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqYyvCBu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05B51F000DA;
	Fri, 18 Dec 2026 00:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552348;
	bh=xBA1CJnVhFBNtzLKrknX5c/U52doqGfVqkpmu3p9Hks=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=QqYyvCBuvei7gp5dHHU4SVgjCZVS2s/TFLb0v5v5KA6MfgO2ihsZyywB0lr1g23hE
	 nxX/9xWCQkeEullEO32pWyOqmZZj6aarzOWseN/oG0uaexmwdyBhqBn1i7umw2Gb/+
	 scLYf+rK9oje3pwMkfMiqnla52VVxb0yts2Bq4U9Jod6I8dCCz59CoCMMIAGj8QAt9
	 kk14R8tGyG8Q/o3BP4T6WL+4uHKI+xamH7R9wBDsLz0BsTyv8JCpgbQ2zRcr3AAwSS
	 sry93RQA/3NAOjmqf9RqO9JJ+FFog9fj8ogp4PuPJrWWAce84JcIDHDdjIukfUlT/h
	 hAZogKp4h5t4g==
Content-Type: multipart/mixed; boundary="===============6950890839461152247=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <aa11836090d926be25861354bca3dbad76ad7e5052b30aebf33670d699c728a9@mail.kernel.org>
In-Reply-To: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
References: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:43 +0000 (UTC)

--===============6950890839461152247==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader

TL;DR: Nits only, in the new selftest: param_enabled() duplicates a differing
copy in test_oomd_reactive.c, and the cgroup setup in
test_builtin_oomd_threshold() copies part of ctx_setup(). Asks to share both
helpers.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> @@ -800,6 +802,134 @@ static void test_clean_file_cache_credited(void)
>  	ctx_cleanup(&ctx);
>  }
>  
> +static bool param_enabled(const char *path)
> +{
> +	char c = 0;
> +	int fd = open(path, O_RDONLY);
> +
> +	if (fd < 0)
> +		return false;
> +	if (read(fd, &c, 1) != 1)
> +		c = 0;
> +	close(fd);
> +	return c == 'Y';
> +}

This isn't a bug, but param_enabled() looks like a second copy of the
static helper of the same name in prog_tests/test_oomd_reactive.c, and the
two already differ: that one accepts 'Y' or '1', this one only 'Y'.

Could param_enabled() live in a header both tests already include, such as
memory_holder.h, instead of being duplicated?

> +
> +static void test_builtin_oomd_threshold(void)
> +{

[ ... ]

> +	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
> +		goto out;
> +
> +	test_base_fd = create_and_get_cgroup(TEST_BASE_CG);
> +	if (!ASSERT_GE(test_base_fd, 0, "create_base"))
> +		goto out;
> +	snprintf(limit_buf, sizeof(limit_buf), "%lu", TEST_BASE_LIMIT);
> +	if (!ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "memory.max", limit_buf),
> +		       "set_base_max") ||
> +	    !ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "cgroup.subtree_control",
> +					 "+memory"), "enable_memory"))
> +		goto out;
> +	write_cgroup_file(TEST_BASE_CG, "memory.swap.max", "0");
> +	test_base_id = get_cgroup_id(TEST_BASE_CG);
> +	if (!ASSERT_GT(test_base_id, 0, "test_base_id"))
> +		goto out;

This isn't a bug, but this block looks like a near copy of the first half
of ctx_setup() in the same file (setup_cgroup_environment(),
create_and_get_cgroup(TEST_BASE_CG), the memory.max, cgroup.subtree_control
and memory.swap.max writes, then get_cgroup_id()).

ctx_setup() also loads and attaches private skeletons, which this test must
avoid, so some split is needed.

Could the TEST_BASE_CG setup be pulled into a small helper that both
ctx_setup() and test_builtin_oomd_threshold() use?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============6950890839461152247==--
