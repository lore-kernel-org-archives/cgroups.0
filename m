Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553478;
	b=kksSoOyBNa3iGtAc2HhdwsE4iK2MFw1yzPqLpToSX4JF8yTEY7g8JmHNwGSksRXDkNjJ
	 78HYVja54eS1SO+fosoHR5/L1N9xuEjow9dd5tW+caD/G3PUsX645VEODMs0gphg3K+L3
	 PSJs9P6Rrh/X08dQQ/gJOZMbR6P1Ivh/onpHS3s2TWS80Fb4DginO8l5kKW9Ji1WLe+Ra
	 eKIhfdruw4wpPkXpN9tR7H9to4+fvZLM6btGOOMVSR45TJ3jHuD2PJZPp1MSHPjTRmeCf
	 c1HRXLVqev1DH4npHjyJButI9qcul7FDunx0SC0H+T1aCI6jzKhW5N5V3CXW17/2Iyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553478;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ZFKVlkDvAvM5lqoT5L0irdttijEfxuCAiO3x7dLx3sI=;
	b=tSdam/2pctcW331QuvR/ImbuUG5ybeqRnD6rqHUfNowNz4nXRn2HAvrYyzqlZQ1We7q+
	 tf4AZrNOY4+Bw1Jqdp/0KzK1GFvHUfbwY2BlKbz3DL94965XvTseibAadpGh0HFuNxJ2T
	 4AmrLqff/rNPweySjyRG9WdV3S9sDuzFD3isL8/JiX2xzT4Act+/PQrkP3shucsd67UZm
	 jdzIsF122EceDPjTCZytTYr/HNgcXamt+c6r5zmXLwO5hnFMBmkW7jp8eOOL/BcV9IyiU
	 VLOkdHH45EdpsRvgdyahKGQUnnpU5Lg6+VGY6teQPjpCh7NzDr7qUVbI8QlfJIJEDUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbQNijSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43154606A336;
	Fri, 18 Dec 2026 00:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbQNijSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A890C1F000DA;
	Fri, 18 Dec 2026 00:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553477;
	bh=ZFKVlkDvAvM5lqoT5L0irdttijEfxuCAiO3x7dLx3sI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mbQNijSMuDNOPzKqNDnqMXNHITajpl2Dm7MGbaib0zAYr76A+SjxBgTIHBD6N2xHe
	 akse/w60I0/SMp9rv1d8+T2ZPwirRYDiMTHV6qcM/cMzL4KjNB0/zhM4SxQ153dgBP
	 X+C8IcGTnEt3UONHwv7XGGnnJH2hR5ZLCKHEFON36L4tgXjZv9WxSSOwcAaM/qJw76
	 dkv5bm5CPxZIr4ynb2Dbg0qa7eu9XHL3uAYA5GnvFT0zcpU2JyCi+q++bZpUe02j1e
	 v7SuJJGnLsmPdsLoCTQoaMIGoKjiBM0ZR3s6Y6legrC3c7jWVSfIQ8WQh0Ngii19qT
	 klr+J8neasjNw==
Content-Type: multipart/mixed; boundary="===============1329345685072232567=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <96e7426690d4ac07c90c63958fdd7516280384e8b09eebfe04ecbbcbf1e68299@mail.kernel.org>
In-Reply-To: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
References: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 33/36] bpf, preload, oomd: support runtime disable via enabled parameter
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:33 +0000 (UTC)

--===============1329345685072232567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: support runtime disable via enabled parameter

TL;DR: Writing 0 to the PSI enabled parameter may not detach the tracepoint
link if another process holds a reference, contrary to the commit message and
parameter description, which may need rewording.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/preload/bpf_preload_oomd_psi.c
> --- a/kernel/bpf/preload/bpf_preload_oomd_psi.c
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c

[ ... ]

> -static void free_maps(void)
> +static void psi_teardown(void)
>  {
> +	if (maps_registered) {
> +		bpf_preload_maps_unregister(&psi_preload_ops);
> +		maps_registered = false;
> +	}
> +	oomd_preload_detach_and_put_link(&tp_link);
> +	oomd_preload_put_map_uref(&wq_map);
>  	oomd_preload_put_map(&threshold_map);
>  	oomd_preload_put_map(&monitored_cgid_map);
>  	oomd_preload_put_map(&cooldown_map);
>  	oomd_preload_put_map(&stats_map);
> -	oomd_preload_put_map_uref(&wq_map);
>  }
>
> +DEFINE_OOMD_PRELOAD_STATE(psi_state, psi_teardown);
> +module_param_cb(enabled, &oomd_preload_enabled_ops, &psi_state, 0644);
> +MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigger at boot (default: 1; write 0 to disable and detach)");

The commit message says:

> - detaches and puts the kernel bpf_link reference (reactive and PSI),
>   freeing the link_idr entry instead of leaving a zombie link;

Does writing 0 actually detach the PSI tracepoint link?

tp_link comes from skel_raw_tracepoint_open(), so it is a raw tracepoint
link, and bpf_raw_tp_link_lops has no .detach callback:

    static const struct bpf_link_ops bpf_raw_tp_link_lops = {
            .release = bpf_raw_tp_link_release,
            .dealloc_deferred = bpf_raw_tp_link_dealloc,
            .show_fdinfo = bpf_raw_tp_link_show_fdinfo,
            .fill_link_info = bpf_raw_tp_link_fill_link_info,
    };

So oomd_preload_detach_and_put_link() skips the 'if (link->ops->detach)'
branch and only calls bpf_link_put().  The program is unregistered from
psi_avgs_work_tp only when that put drops the last reference.

If another process holds the link, for example via BPF_LINK_GET_FD_BY_ID
or 'bpftool link pin id <id> <path>', then after:

    echo 0 > /sys/module/bpf_preload_oomd_psi/parameters/enabled

param_attr_store()->oomd_preload_param_set_enabled()->psi_teardown() leaves
the tracepoint program attached and running on every psi_avgs_work, the
link stays in link_idr, and the parameter reads N.

The reactive policy differs here, since its cgroup struct_ops link has
.detach = cgroup_struct_ops_link_detach.

Could the commit message and the MODULE_PARM_DESC ("write 0 to disable and
detach") describe the PSI behavior more accurately, for example that the
kernel link reference is dropped and the tracepoint detaches when the last
reference is released?  The documentation added later in the series
(9eb5ffe41ca6) also describes the PSI write as detaching the tracepoint
link.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1329345685072232567==--
