Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493489;
	b=0hBEErQKSWcOFVYOOkv842nXk1ZHajOT8WwEzNu6srQ8c7JV0SoARY6XvBUA8V7wWgfI
	 7oIkWiKHuO2/p8esmDYFZAy1dKfFypnySVs74TNQchvyY7KUIZvpQgtZax5+0Bon+zLl5
	 tdvFc3SZgUfurSRY97eLvp8+rsZ+jNZM+aM+nzgHGDBamRIil+sufV0bMUFTh77p0zldO
	 G7shw0K18mx5yTf2cSFOX4mJmYF6Eiz/Xc0qIN2qqnk9qCU845ijmbKwn3UfKi39TInGD
	 VwTmKsSdVhRsZ/7momj8IFL6ZEZzvHi+ZCJHfw0OXZ/mfYuyMTAQFhlgD4X074Zh7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493489;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=s5jBSbSMHQYBiGQlLPxuYN9jrvsamYCfr/i2MR7Kv4o=;
	b=IhRUy8bB3rk8XSkbtMf7TcKz8cCGwxitMhEzQKjMEX2Mysqlxh3JLh//Ot7hG/gbEU4U
	 Kw4w4TNo8MjHsdJFiNQHuKe8JsnXvioC14o8NtOCTD0FnEuS5k0oAMHzmmjUa2xz4l+7I
	 OneIiGo8q6ElM7r/AmkoNzoo46qbJ6MUhCs91l4XQ0GNzGOpnVQxMW4TUjHs9M0I2XrED
	 kF5c5VS57iVEqK4wWhdv0rRrMgGJ4MN8VZGPKL1ziDEdTZlezvHaNS1zp65O5/Obz8i+7
	 bCFRXintnAl9R+X0tqpwJoJJI5dfCVbm2mACYoBdbCsRUrvCt8h7hGbw0T3OwiPFpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glBi3FxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7363606A329;
	Thu, 17 Dec 2026 07:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glBi3FxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9481F01564;
	Thu, 17 Dec 2026 07:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493488;
	bh=s5jBSbSMHQYBiGQlLPxuYN9jrvsamYCfr/i2MR7Kv4o=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=glBi3FxXIvBL8wn2oFCfIznMtcnLheHZoKMU39/LyVPyhXNIXuDNTwznG9pE8ytp9
	 mH/yrv7LzamG+IIGyrBr9SeY7xpujTuJyjBcn0+1ZuHKkoz4F+Iy9mvhBO7ICGoQoW
	 7mx+Y2kOYkB+OBmNlXRkS75gOkCPi0uzxfGbSt9zos+Gf3XO1rAiC8lQURqgJ0aYzj
	 VpQyu6u3GMaYFGYayVypaslKs/vVQmOZmwhS2kH74E/DZ1a6mJnpPcxyHVzfRDGFUX
	 9eBkYA6+iTcotRznyIykuZp/tiA0Saw87Gj2fh2EBAZSYMVqVlNEEROUtf1unjXEqZ
	 iNuyVnOjKnLHQ==
Content-Type: multipart/mixed; boundary="===============5431872283290858233=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a9a7d4b1b6d405e5aa72549bbcc1dde77a789fe3a4464e7c404b4e426b612c85@mail.kernel.org>
In-Reply-To: <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
References: <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 5/6] memcg_ext: arbitrate low protection requests like memory.low
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,muchun.song@linux.dev,jp.kobryn@linux.dev,akpm@linux-foundation.org,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,kpsingh@kernel.org,chen.dylane@linux.dev,yatsenko@meta.com,leon.hwang@linux.dev,a.s.protopopov@gmail.com,ameryhung@gmail.com,tklauser@distanz.ch,eyal.birger@gmail.com,rongtao@cestc.cn,haoluo@google.com,peterz@infradead.org,ojeda@kernel.org,nathan@kernel.org,kees@kernel.org,tj@kernel.org,jeffxu@chromium.org,mkoutny@suse.com,kernel@jfarr.cc,brauner@kernel.org,rdunlap@infradead.org,brgerst@gmail.com,masahiroy@kernel.org,willemb@google.com,kerneljasonxing@gmail.com,paul.chaignon@gmail.com,lance.yang@linux.dev,jiayuan.chen@linux.dev,emil@etsalap
 atis.com,ihor.solodrai@linux.dev,baohua@kernel.org,geliang@kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org
Cc: zhuhui@kylinos.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:42 +0000 (UTC)

--===============5431872283290858233==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: arbitrate low protection requests like memory.low

TL;DR:
- Possible link failure with CONFIG_BPF_SYSCALL=n at earlier commit
  41e36b220199 (missing bpf_memcg_high_policy stub)
- Question: BPF low_request may keep protecting memcgs after css reset/offline

> diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontrol.h
> --- a/include/linux/bpf_memcontrol.h
> +++ b/include/linux/bpf_memcontrol.h

[ ... ]

> +#else /* CONFIG_BPF_SYSCALL */
> +
> +/* mm/bpf_memcontrol.c is only built with struct_ops support. */
> +static inline u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +					struct mem_cgroup *over_limit,
> +					gfp_t gfp_mask)
> +{
> +	return BPF_MEMCG_HIGH_NO_OPINION;
> +}
> +
> +static inline unsigned long bpf_memcg_low_request(struct mem_cgroup *memcg,
> +						  struct mem_cgroup *target,
> +						  unsigned long usage)
> +{
> +	return 0;
> +}
> +
> +#endif /* CONFIG_BPF_SYSCALL */

This isn't a bug in the final tree, but the bpf_memcg_high_policy() stub
looks like a build fix for the earlier commit 41e36b220199 ("memcg_ext:
allow BPF to defer memory.high enforcement"), and it isn't mentioned here.

At 41e36b220199, bpf_memcg_high_policy() is declared unconditionally with no
stub, and mm/memcontrol.c calls it from bpf_memcg_high_defer() <-
try_charge_memcg().  mm/Makefile builds bpf_memcontrol.o only under
CONFIG_BPF_SYSCALL, and CONFIG_MEMCG does not depend on it.

Does CONFIG_MEMCG=y with CONFIG_BPF_SYSCALL=n fail to link at 41e36b220199
with an undefined reference to bpf_memcg_high_policy?

Could the bpf_memcg_high_policy() stub and the IS_ENABLED(CONFIG_BPF_SYSCALL)
wrapper move into 41e36b220199, leaving only the bpf_memcg_low_request()
stub here?

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -4592,6 +4593,7 @@ static void mem_cgroup_css_reset(struct cgroup_subsys_state *css)
>  #endif
>  	page_counter_set_min(&memcg->memory, 0);
>  	page_counter_set_low(&memcg->memory, 0);
> +	page_counter_set_low_req(&memcg->memory, 0);
>  	page_counter_set_high(&memcg->memory, PAGE_COUNTER_MAX);
>  	page_counter_set_high(&memcg->swap, PAGE_COUNTER_MAX);
>  	memcg_wb_domain_size_changed(memcg);

mem_cgroup_css_reset() runs when the memory controller is disabled for a
subtree but the css stays alive because another controller depends on it.
The memcg is then still charged and still visited by mem_cgroup_iter().

Its cgroup is not dying, so in bpf_memcg_walk_begin() cgroup_on_dfl() is
true and cgroup_bpf_tryget_live() succeeds.  A CGROUP_MEMCG_OPS policy in
the effective array (attached at the cgroup or an ancestor) runs again on
the next pass:

mem_cgroup_calculate_protection()
    page_counter_set_low_req(&memcg->memory, req);

So the reset of low_req here only lasts until the next reclaim visit, while
memory.low/min/high/max stay reset.  After css_reset() clears low_req, the
next reclaim pass re-runs the policy on the still-live hidden memcg and
writes the request back.  Is it intended that a policy keeps protecting a
memcg whose controller has been disabled?

The same applies to the reset added in mem_cgroup_css_offline() when the
css is killed by a subtree_control change while the cgroup stays alive.  If
the intent is for reset and offline to drop the request, should the request
path skip memcgs that are offline or hidden, for example by checking
mem_cgroup_online() before running the walk?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============5431872283290858233==--
