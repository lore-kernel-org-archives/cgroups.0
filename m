Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553483;
	b=lU5YVg3hkOMJFNs1Dax4MNBxH8S2apG/ATlKd4LignjOzSrszsk356/lB38UR9ICuOmS
	 1qIU8LldM3hzuWStUAnPCMB7PeVj/IkQubg0HIfHUF4kY+9jHtkRBsGRF3MIy9q0SuGD7
	 OiI9fJAhxc8Kc2QcVmTLyF9KF3u6Z0q6g9bbl0O7/AnXmnYaAUwteoKHj22Jt9YSY8uPN
	 xUinoM+ZXUhv77N1GHVJICFBHKcuXF+QwXWe9Y5krQQ9Awjxty29gPV4ObXZ6nHCAulV2
	 b4wmVXurLO1zU7yLL2E0cslEkwswkiOEgSjVOiS+zATtSihq9EzlmnJo1wLpFEBZoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553483;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=UAxNRRYZaOEdzmMRzDdx5nzo38UZJgM+ObETOKBA27E=;
	b=g+X7npa0cX4epIjMDdBZORj8R4OngroT3lMicFVF9qRF5nSBgdJGldPt7qv6BhmQ4prZ
	 Out2SsbIre1jrT3UWKeuMSav9evMjfmE1aX0vo6Lb58bieNoPwpqtHVy0QcBYYIv8QyTG
	 ryrQZLSzWujyW8/1lD9vWZUNDw5ZUl61h4kUe8yjw78tRNS+aOF7MC3LqMQw9Wnt5EAn7
	 9n6iOjWHbhW9HJnX9juN33Efyf0cxmXj6R8iB+HPaL/cpZCHa80LgfsoV4J0iz1FYmOTN
	 Jhbt4JFKmPm7wlJz0PdWM6PwXTRsM9TEecaOODP2JZijtzoryDpsHOvVKGNlL/FbL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG89l3kU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E92606A32C;
	Fri, 18 Dec 2026 00:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG89l3kU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861851F000D9;
	Fri, 18 Dec 2026 00:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553483;
	bh=UAxNRRYZaOEdzmMRzDdx5nzo38UZJgM+ObETOKBA27E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YG89l3kUZoYLkZ7M1VtgTo0RXOrb73Pi+/cG7jryXgdB17u0Gf/PHsKQVgTly4ntQ
	 9pjiBcPU/SQ8UaSzrgM/4vCm/JAglenEBCsnBmFOrGEwpwCWBDG536OrSlzToo9LfG
	 dj4iBMRkOX4/kHWNkYKcLnyaxc9FHK+8g7+bbRwehCFS3upL+G7Ht6aKznnFoSs4D3
	 pPZL/FJaGmtylZutnUTLfKdTOdEpbMkzROxIIj/fCD7pCJXFXzgXslw9x2tiTidZH3
	 0mUG8384ToOx6cpb8hOLaDUX/gB+JeUAymYMK8OBnwaoosxr9nq2ih0BPD3+U7bsId
	 ESjadXDOfHeGw==
Content-Type: multipart/mixed; boundary="===============4122948030541249102=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <2188486b0321eabc9c8aa7bef6422f9d4a2f8add588c520b7b1d96ed8a3ca569@mail.kernel.org>
In-Reply-To: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
References: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:39 +0000 (UTC)

--===============4122948030541249102==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader

TL;DR: BPF_PRELOAD_OOMD_REACTIVE is selectable on PREEMPT_RT, where the
verifier rejects bpf_timer, so the policy may fail to load and attach at every
boot. Should it depend on !PREEMPT_RT?

> diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
> --- a/kernel/bpf/preload/Kconfig
> +++ b/kernel/bpf/preload/Kconfig

[ ... ]

> @@ -18,4 +18,12 @@ config BPF_PRELOAD_UMD
>  	help
>  	  This builds bpf_preload kernel module with embedded BPF programs for
>  	  introspection in bpffs.
> +
> +config BPF_PRELOAD_OOMD_REACTIVE
> +	bool "Built-in BPF OOMd reactive policy"
> +	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && BPF_LSM && DEBUG_INFO_BTF

Can this option be selected on a PREEMPT_RT kernel?  The embedded policy
uses bpf_timer: start() calls bpf_timer_init() and bpf_timer_start(), and
its subprograms pgscan_wq_cb() and pgscan_timer_cb() call
bpf_timer_start().  The verifier rejects these helpers on RT:

    static int process_timer_func(...)
    {
            if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
                    verbose(env, "bpf_timer cannot be used for PREEMPT_RT.\n");
                    return -EOPNOTSUPP;
            }

Since the light skeleton loads all programs in one go, a verifier failure
of start() makes oomd_reactive_bpf__load() fail, and
bpf_preload_oomd_reactive_init() goes to out and prints "failed to attach
the reactive OOM policy" on every boot.

The struct_ops handler oomd_reactive_oom, which does not need the timer,
is then never attached either.  The enabled module parameter still reads
Y.

PREEMPT_RT does not conflict with any of the listed dependencies, so this
configuration is selectable.  Should the entry also have
"depends on !PREEMPT_RT"?

> +	help
> +	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
> +	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
> +	  turns it off.
>  endif


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4122948030541249102==--
