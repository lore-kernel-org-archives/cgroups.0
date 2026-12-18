Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552361;
	b=OAcg/1zIj+i0uG5GmfcY+SRtFwGpoCEeTK9Gu0Q4fh2XJH1cSnuGgwxeG+/2D0flIh/6
	 cHuYa/eZ5vUrik0fTZ5w+qhgqQTMqHa/oypoECRCgRcL6pnB30EQr2C4Xnt/AEp6s5oqA
	 mdA3yKMXVLeZixL/D+Ac9Ubm/cqTdrYzMCgCiZD7NuXoZjCPsZt+lmBiUhxbuGpmwOi98
	 dQE4kGp4zV5DTC97t4puC0DhrkoBXT0msAlD2rkvmNLT1047ipiHoOrShu7YYjGza4uMN
	 kA6YzuBwonzlXyFTn5iaaWqsWGbW5sOpJFd8nfbS+P1BNOuVWpkXq8+auwELPzmNFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552361;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=2qYDbaDQcOSc5OTGngcizq+hnmbXWethNRUvN3xkLzA=;
	b=IeehnruuugrlCxzIfcrUtMNp/xZQkpi/jOAX2mt++GerzXWmebm+uBcPoxmSbuwS0ino
	 OVNxjGFKP1tSRzxB+zzADfNzXkOjXXidatrQZ/QIr/qT+9MTzmaOttxM/kyTb/4t3SXFP
	 gwTgEj3/NuBuMTEWxfutgT5O8dwl3jmeDbYSAEVyK9c2MFCShE2zMaaEgsAAGOUAxHtCy
	 8u6GH6f1111H0RVv545pblEhESDxEE5OFWGI8jth3R4/DhOUSHwOQLxyJV/SEbLbKjnEm
	 BWVpvOvs0cnZLNmhImjJsuZry+gtbt5vqxwRoNQwHzw3GKvLh8PvxeG/qp8BOYfICYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWhfguCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765B9606A337;
	Fri, 18 Dec 2026 00:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWhfguCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A4E1F000D9;
	Fri, 18 Dec 2026 00:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552361;
	bh=2qYDbaDQcOSc5OTGngcizq+hnmbXWethNRUvN3xkLzA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=bWhfguCl297loHR+8zvNtCsKwgkfsEIDCPTk7BS0wV1FcWAuvvu3uMv6foy+PXluE
	 28QVizzhv9pzFFFF80d0pfJYsBDjstVkok3O2+VYFJqxMTVxkjfwyR6lsWwbnXsxTv
	 nsIiPysQDoszMMF1aTttRtYJ6jBkEY7N3KCltFcWg/r4j9JP2kybhfJ8qxcIlnQe35
	 yoE3kDJFOaa9gGRxy/UBvxsCohzdPQilhPbkEiT7EZ5o0OCTEDXb4CcXTNmYyJZY9L
	 a1kLWw9eRd2xckVc+33Xl/Iy/S+qrSE2LqGOkRDSD8n3cMzbvOpdPwhj9e6apaxMHV
	 lzFy4NVEPl2eQ==
Content-Type: multipart/mixed; boundary="===============6787312446339207124=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ba665517ad93ff732f25adefa545b235b2bfc8c3a23270ba9e2a2cde1f0b6521@mail.kernel.org>
In-Reply-To: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
References: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean file cache in threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:56 +0000 (UTC)

--===============6787312446339207124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: account for clean file cache in threshold policy

TL;DR: Nits only: the new clean-file-cache helpers and selftest duplicate
existing code (host vs memcg helper, memory_holder.h), and the CO-RE enum
guards may be unnecessary.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> --- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c

[ ... ]

> +static __always_inline __u64 host_clean_file_bytes(__u64 page_size,
> +						   __u32 long_sz)
> +{
> +	__u64 file_lru = 0, dirty_wb = 0;
> +
> +	if (!bpf_ksym_exists(&vm_node_stat))
> +		return 0;
> +
> +	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
> +		file_lru += host_node_stat_bytes(

[ ... ]

> +	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
> +}

[ ... ]

> +static __always_inline __u64 memcg_clean_file_bytes(struct mem_cgroup *memcg,
> +						    __u32 long_sz)
> +{
> +	__u64 file_lru = 0, dirty_wb = 0;
> +
> +	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
> +		file_lru += memcg_stat_bytes(
> +			memcg,
> +			bpf_core_enum_value(enum node_stat_item,
> +					    NR_INACTIVE_FILE),
> +			long_sz);

[ ... ]

> +	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
> +}

This isn't a bug, but memcg_clean_file_bytes() looks like a line-for-line
copy of host_clean_file_bytes().  Both have the same four
bpf_core_enum_value_exists() blocks for NR_INACTIVE_FILE, NR_ACTIVE_FILE,
NR_FILE_DIRTY and NR_WRITEBACK, and the same
"file_lru > dirty_wb ? file_lru - dirty_wb : 0" formula.  They differ only
in the reader they call, memcg_stat_bytes() versus host_node_stat_bytes().

Could the two share one helper, for example one that takes the memcg (NULL
for host-wide) or the already-resolved indices?

Also, are the bpf_core_enum_value_exists() guards needed for these
long-standing node_stat_item entries?  The NR_FREE_PAGES lookup in
base_free_bytes() is read without one.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> +static void test_clean_file_cache_credited(void)
> +{

[ ... ]

> +	cache_pid = fork();
> +	if (!ASSERT_GE(cache_pid, 0, "fork_cache_holder"))
> +		goto out;
> +	if (cache_pid == 0) {

[ ... ]

> +		if (prctl(PR_SET_PDEATHSIG, SIGKILL) < 0 ||
> +		    getppid() != parent_pid)
> +			_exit(1);
> +		close(start_pipe[1]);
> +		close(ready_pipe[0]);
> +		if (read(start_pipe[0], &c, 1) != 1)
> +			_exit(1);

[ ... ]

This isn't a bug, but this child setup looks very close to
memory_holder_spawn() and memory_holder_cleanup() in memory_holder.h.  It
repeats the PR_SET_PDEATHSIG plus getppid() check, the pipe end closing,
the wait for a start byte, the ready byte write, and the sleep(1000) loop.
The parent side and the out: label also repeat spawn_holder(),
memory_holder_start(), memory_holder_wait_ready() and the cleanup.

The only real difference is the work step, which mmaps and touches
/proc/self/exe instead of doing malloc plus memset.  The copy also uses
write() on a pipe where memory_holder_start() uses send() with
MSG_NOSIGNAL on a socketpair.

Could memory_holder grow a file-backed mode, or take a work callback, so
this test can reuse the existing handshake and cleanup?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============6787312446339207124==--
