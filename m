Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553431;
	b=s2bOsZAG2OgxXuRkvKmcRQoF4Sf37MMZN/lSBwUjXW33TTQPwcbiz7FUJeg1I8v6WQoK
	 aan8L7VOK6ijFZZNfswUepspONoFrY0Fv69I7DFQ8VUgRlkt3u6aVr7TjB7zj7mzpoxNt
	 r18y9riEF3ER9LzIfBkGyFfwMZ1URI6jiNNzFpS1wqyWPVk8PpFgZT5a3gixZ3f85G5Np
	 IIkmiff+c5PUIpph6iXv7PttEo3dr4gJPUIBgikufSruAdDUwm7BisBSTDW3BbOMz7REW
	 96uwSX7TtW//+kUT1fWJXJnjvjkXTzPHibDh6HW/JHq5c6feUIZv+2YkNGZRsq4FNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553431;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=yCaqCPH5nXZEkXNQZm0dApHJOqqtlfcN0Wv3IFv/KkU=;
	b=Cab0E4MA+DsqZYiHHHXD63LUPAmBgDB9stwLN/6Yz4uV6xidGF0abt4BWEWY2wbXxQ22
	 HBFHo09oGQIokIKdMxRTLITTq91nXnUAKUPdM+FyUR45GHhLUwXINNjZcUlV0jBaqSdCw
	 4ZS1YaIM7lqwt76WhFwCk0Re/my7InISLaaDru6QfGrW5wnjEfaA8u4kTkP+TctMWwPCy
	 wTg+XpOsnwX8sdD4N0FVZ+YlAl69iQB87c4VZUuj/n/LWQtMqZtn56dG4tXPu2o1RyHdG
	 nxicIvFs9genJGD/lbwFiqIILFs6KXCdMzuS12u+QJMyWEkXcQc1pyj2isVZHiTZqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNwPLswf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5E9606A32D;
	Fri, 18 Dec 2026 00:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNwPLswf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A671F000D9;
	Fri, 18 Dec 2026 00:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553430;
	bh=yCaqCPH5nXZEkXNQZm0dApHJOqqtlfcN0Wv3IFv/KkU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=lNwPLswfx+EKF0CcbJv/zLlg4xh0GQOcvuFbHru6O4qRABSrqgWBNBErMG3jpSDhK
	 8QGl2eF7mKCjYBILiheYF85bqMYlLI3U8Vg7cEha0DlCibCgI6w1Y1U5LrX5h2Vo5b
	 LfG+XibMEttBh6O9tWrUpE9qiMWMfCbpiuspt7eR2xwxdHWc2dWUK8GhiV9MWqzmF2
	 mZKs1m/T4pX/7u3s292eJV7RXh8egipzrhbu+R5PmweH8ldp4+Ulib5FeaY/BY6ng+
	 6sVHK/Sqz6nriBmdvbVEd4+R9y8EZoYxfLQRilnfrF8dorphP6m7mE3azoVjG2TBdr
	 LOnPbriAEnZhA==
Content-Type: multipart/mixed; boundary="===============0811330165338212748=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <3718e1467136a65e20ac3638bc9fdbf7bb222c1355a82268b8aba7ea3b5be293@mail.kernel.org>
In-Reply-To: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
References: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 23/36] bpf, preload, oomd: add generated lskel headers for threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:46 +0000 (UTC)

--===============0811330165338212748==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add generated lskel headers for threshold policy

TL;DR:
- Typed weak ksyms vm_zone_stat/vm_node_stat may not resolve in the lskel, so
  the threshold policy may silently never declare OOM when base_cgid is 0
- Commit message wrongly says reactive headers gain new fields; only line info
  changed

> Add precompiled little-endian and big-endian light skeleton headers
> generated from kernel/bpf/preload/oomd/oomd_threshold.bpf.c via
> `bpftool gen skeleton -L`, and refresh the reactive light skeleton
> headers to include proactive_min_priority and skipped_min_priority.
>
> Signed-off-by: Ben Gardon <bgardon@google.com>

Is the description of the reactive refresh accurate?

The parent commits already contain both fields.  For example, the parent
reactive headers already have:

    struct bpf_map_desc proactive_min_priority;
    skel_closenz(skel->maps.proactive_min_priority.map_fd);

Decoding the opts_data and opts_insn blobs of the parent and HEAD reactive
headers (both endiannesses) shows opts_insn is byte-identical and the C
code outside the blob is unchanged.  Only 19 bytes of opts_data differ, and
they are all bpf_line_info line_col values for oomd_common.bpf.h, each
shifted by 11 lines.  For example, the line for:

    return cgrp ? BPF_CORE_READ(cgrp, kn, id) : 0;

moves from line 101 to line 112.  That matches the lines added to
oomd_common.bpf.h by "bpf, preload, oomd: add free memory threshold
policy" (enum page_size_enum, the bpf_out_of_memory() declaration and
oomd_page_size()).

So no new fields are added here.  Could the changelog say that the reactive
headers are regenerated to pick up the oomd_common.bpf.h line number shift
(BTF line_info only), or could the reactive refresh be folded into the
commit that changed oomd_common.bpf.h?

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h b/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h

[ ... ]

> +	opts.ctx = (struct bpf_loader_ctx *)skel;
> +	opts.data_sz = sizeof(opts_data) - 1;
> +	opts.data = (void *)opts_data;
> +	opts.insns_sz = sizeof(opts_insn) - 1;
> +	opts.insns = (void *)opts_insn;
> +
> +	err = bpf_load_and_run(&opts);
> +	if (err < 0)
> +		return err;
> +	return 0;
> +}

Can the embedded loader resolve vm_zone_stat and vm_node_stat?  The source
declares them as typed weak ksyms:

    extern const char vm_zone_stat __ksym __weak;
    extern const char vm_node_stat __ksym __weak;

Because char has a non-zero BTF type id, libbpf treats these as typed
externs.  In the generated opts_insn there are 19 calls to
bpf_btf_find_by_name_kind(): 17 with BTF_KIND_FUNC and 2 with
BTF_KIND_VAR.  There are no calls to bpf_kallsyms_lookup_name().

vmlinux BTF is built with --btf_features=encode_force,var,... in
scripts/Makefile.btf, which encodes only per-CPU variables, and no
global_var feature is used.  vm_zone_stat and vm_node_stat are plain
globals:

    mm/vmstat.c:
    atomic_long_t vm_zone_stat[NR_VM_ZONE_STAT_ITEMS] __cacheline_aligned_in_smp;
    atomic_long_t vm_node_stat[NR_VM_NODE_STAT_ITEMS] __cacheline_aligned_in_smp;

So the BTF VAR lookup should return -ENOENT.  Since the externs are weak,
the load does not fail, and the ld_imm64 is zeroed.  Then
bpf_ksym_exists(&vm_zone_stat) and bpf_ksym_exists(&vm_node_stat) are
always false:

bpf_preload_oomd_threshold_init()
  oomd_threshold_bpf__load()
    loader prog: BTF VAR lookup fails, imm zeroed
  start() arms the timer
    timer_cb()
      base_free_bytes(NULL, ...)
        if (!bpf_ksym_exists(&vm_zone_stat))
                return -ENOENT;

timer_cb() and reclaim_wq_cb() treat that as err and only re-arm the
timer, so with base_cgid == 0 OOM_THRESHOLD_STAT_OOM_DECLARED never
increments and no error is reported.  host_clean_file_bytes() would always
return 0.

The series seems to expect kallsyms resolution, since
CONFIG_BPF_PRELOAD_OOMD_THRESHOLD depends on KALLSYMS_ALL and the
documentation says it "requires CONFIG_KALLSYMS_ALL=y" and uses host
NR_FREE_PAGES when base_cgid is 0.  Data symbols are resolved through
kallsyms only for typeless ksyms.

The selftests always set base_cgid to a cgroup with memory.max set, so they
would not catch this.  Should both externs be declared as const void
(typeless) in oomd_threshold.bpf.c, with both the little-endian and
big-endian headers regenerated?  The same applies to the big-endian header.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============0811330165338212748==--
