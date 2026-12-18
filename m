Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553461;
	b=IEx3L97TP4yESsZLnUrZ9ke/xmMIDMtLR6a5hNlPmpPdezO9uj7+yncWgWm0Wvs81FMe
	 ZO4KHkMTwsmNPPPj+RoY/qTCfUrAkwbSxfsh8pkSldU69+shEV4P+iNgAc0j2MC6aMFd2
	 dHK18I+VEO4VqKOrnEXSqYRJIqKEH8wtXLBOY2CHMf4kCHRPgpwzJD6N1ds1PTUGWIpIW
	 okKQmVRvXZ1Ti3wRyLK7Oq8u3KvFN+I2i1n9A5+QzOiiOkcTKc12cCHdE2jQCVcLSM/uL
	 RJ3Vnjq/A+5u2jt1YMRmOzKw9LLkEeNaUJRZyviYwCsqRwEgbG61aRzOhYW+InjZ9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553461;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=GC0zQwfJ8Lchnsw+370v/61C2trnZgLvWr9nrGUfbSw=;
	b=OWJ6Dpkm04gp7trOW+ep0vsQunNLBnyQy5trj2280R5butRUPrIPjSdAhYrPnX94tT6r
	 Iovjtp+gtAMdzSgD/bHRvbJk3JhWlGJWQZ2nptbiRUIReMRD4FM1ny/Rl9f+dxa3CNA4y
	 TpVegHlpegJemhobu7rbrjdicARbKx7KJkMnwHNENw8+4mtpobyMOQluKkKHn5kyKCi0D
	 WJ5B7t4AO+UaqhMJ1CZs2QYCDtmy6Y8flZHaosZmRx/5fYQnVO9mmkutyORCIy+Yz5kbv
	 dU80oFzTGhSaUCLa7uvAiE3uoVRyyt3YAaFMDC37fmu3fXXAo6bppjmeMYf9eFJltsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDf04pyZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B6F606A334;
	Fri, 18 Dec 2026 00:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDf04pyZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A541F000DA;
	Fri, 18 Dec 2026 00:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553460;
	bh=GC0zQwfJ8Lchnsw+370v/61C2trnZgLvWr9nrGUfbSw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gDf04pyZtBFkubIKCXqjjYnuTSSFvlPI8PSNqVCsfj1Iti6hjcGix7dl5y6ETPAXj
	 YybWt4PK823kluNhnKs/UcuvyKxphCBF3oB2yH0uXcBHDIrOpxZrGtA+UeBOaeMcv5
	 /F8xTS5UVDqAOTWug4elpAqm/Jrqtk1Fm8IT2F8OpUGNIBJiwC+Q/cxUYuUYB/Ciri
	 XYffxaAZXPArWkkqec1YZ4gkc7XYfHXf2VMuIClYs1MstoCO3dGlmeuCdZhvlmxixK
	 rL3ExpA1QGE6zypco9vX1p32PA7SuEFdM9rIchMCYmPxqoXtTjpfB0PC3heGzrhWGT
	 Y42lx3qrGks+w==
Content-Type: multipart/mixed; boundary="===============7149108623541491154=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <b7e8ab9023ec6541c8c2df9b71b049a8a6d31dcab9ea4658a76f1b3c58ce80a9@mail.kernel.org>
In-Reply-To: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
References: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 11/36] selftests/bpf: Add BPF OOMd reactive policy xattr tests
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:16 +0000 (UTC)

--===============7149108623541491154==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add BPF OOMd reactive policy xattr tests

TL;DR: Test-only nits: the new cgroup setup/teardown helpers duplicate those
in test_oom.c, and the second root-cgroup attach in
run_user_oomd_xattrs_test() looks redundant.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> new file mode 100644
> index 000000000000..0fe07cd1730e
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c

[ ... ]

> +static void reset_cgroups(struct oomd_cgroup_desc *descs, size_t n)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < n; i++) {
> +		descs[i].fd = -1;
> +		descs[i].id = 0;
> +		memory_holder_init(&descs[i].worker);
> +	}
> +}
> +
> +static void cleanup_workers(struct oomd_cgroup_desc *descs, size_t n)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < n; i++) {
> +		memory_holder_cleanup(&descs[i].worker);
> +		if (descs[i].fd >= 0) {
> +			close(descs[i].fd);
> +			descs[i].fd = -1;
> +		}
> +	}
> +}

This isn't a bug, but these helpers look very close to reset_cgroups(),
cleanup_workers() and setup_environment() in test_oom.c.

Could the common cgroup setup and teardown move next to the
memory_holder helpers so both tests share it?

[ ... ]

> +	LIBBPF_OPTS(bpf_cgroup_opts, opts);
> +	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
> +	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
> +	struct test_oomd_reactive *skel = NULL;
> +	int root_cg_fd = -1;

[ ... ]

> +	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
> +						  descs[0].fd, &opts);
> +	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
> +		goto cleanup;
> +
> +	root_cg_fd = get_root_cgroup();
> +	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
> +		goto cleanup;
> +
> +	root_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
> +						root_cg_fd, &root_opts);
> +	if (!ASSERT_OK_PTR(root_link, "attach_oomd_root"))
> +		goto cleanup;

This isn't a bug, but is the second attachment to the root cgroup needed
in run_user_oomd_xattrs_test()?

The /oomd_test link is first in the effective array and always kills
batch-b and returns 1, so bpf_handle_oom() never reaches the root link.
Both links run the same program here, and nothing comments on the second
attach.

It looks like either attachment alone would give the same result.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7149108623541491154==--
