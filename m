Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553472;
	b=KYD56zoErOnIne3fleyD6HOo5JfBq2p8+FpggMakLX9AZyZMZ4ajrEYfeGRnCwZ8jm2X
	 ypAnxRdjSK93r6pG7OxT71R2bKtlH7538SjvT9FMGwTXdPkeXGb1EK9ZMYcz1RnXosE38
	 wXbMbTt0dVnlko15G2z8Xg4CddeN8uVWdmivbDQLu0A9cJN2xyQfU+n8OHOsrOAs+hOpz
	 SwMcfeqsNhTlS9PYbU7Gvl8F+Bc+qJoKyD7wUrBl+VmPPi8Pd5SCte31Fk+CC7yIwrDM7
	 ZCK7xGB2NW6+Qco7ZnDYwnbecA1p7D00gSdaooO1Qi9L309ughz+fTJt/UEEcakblbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553472;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=vqu5BCMjret90vQ8Gx7nCQrw9/y3jL0mDw4RB5x/eBU=;
	b=0pu7gl5bpXCS8pub6J1NP+mD1/Z0i4LUF/iapFLlZK7vfTojUwUic2Z6Q0zx685ZlY7y
	 byFxzqk3LVVnW2qRjGMyupam/FDa9CaEk7kimYZP3Btyfehazwy0rDDp+GF9/kHvIuNCj
	 tCRylfN7afswWs4hbxy7imkRDlYB1C4a0zAT8V5zcEUE0/vmsK4PlLUlHpvLjiN1bSxDb
	 jz6PBf2acfWltoxDV6cbl4O2eKB5DYzm2tZiw3iue8LoaqIOYyp0lYJPGIskKlmnGG71Z
	 64TcN3ntV6A55fG5gsvib6nMHZyYgnl2YbqCT2ykpRZNhY3Sn1Fl/l+prTlnWnFm9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PoK/8156";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11597606A331;
	Fri, 18 Dec 2026 00:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoK/8156
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C904D1F000DA;
	Fri, 18 Dec 2026 00:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553471;
	bh=vqu5BCMjret90vQ8Gx7nCQrw9/y3jL0mDw4RB5x/eBU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PoK/8156p1efnlx9h/llDAeLOoGuIU5auBRi+N+f9Xhxxs9KeQiGA0Yfa232XBEFo
	 Z7VzKG4HZgpH8OGQG2kvy9KCVufs4SvuTW6Q0HT66W8hE0UWuardX0q++cOS+5zXdm
	 fe5lI4qgW+v905iohvFwTMLSxH+0c43406B0iEO4ms9fGC7UUBUT95cy2QG/qoib5k
	 ho3gLgdssBpzKG45wzWPENY5On0sSO+McVl+q6BqypewY729rfec2by/43GqCHIHtW
	 UmpXtHm5RvJ264g3M/zPqwUSe8Ed9WQ+G1GnFVnixgq5b2yPBYcsEFwDxBB/mSEuid
	 08TW4osvUE+Wg==
Content-Type: multipart/mixed; boundary="===============5526738823129795732=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a40b8ce01a5943e71e4c7bde314d364edbb2050d9fec76c6758fd2913af2e41a@mail.kernel.org>
In-Reply-To: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
References: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy source and tests
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:27 +0000 (UTC)

--===============5526738823129795732==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add PSI policy source and tests

TL;DR: The default 5s cooldown in oomd_psi.bpf.c may be shorter than avg10
decay, so one pressure episode could trigger several proactive OOM kills of
other cgroups; a longer cooldown or stall-growth gating is suggested.

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.h b/kernel/bpf/preload/oomd/oomd_psi.h
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.h
> @@ -0,0 +1,16 @@
> +#define OOMD_PSI_DEFAULT_COOLDOWN_MS	5000

[ ... ]

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c

[ ... ]

> +static __always_inline __u64 configured_cooldown_ns(void)
> +{
> +	__u64 *ms = bpf_map_lookup_elem(&cooldown_ms, &key);
> +	__u64 interval = (ms && *ms) ? *ms : OOMD_PSI_DEFAULT_COOLDOWN_MS;

[ ... ]

> +	if ((avg10 >> PSI_FSHIFT) < threshold)
> +		return 0;
> +
> +	bump_stat(OOMD_PSI_STAT_PRESSURE_EVENTS);
> +
> +	elem = bpf_map_lookup_elem(&wq_map, &key);
> +	if (!elem)
> +		return 0;
> +
> +	if (in_cooldown(cgid))
> +		return 0;

Can a single pressure episode trigger several proactive OOM kills here?

The trigger is the decaying avg10 average, but the only rate limit after a
successful kill is the cooldown, which defaults to 5000 ms.  That is
shorter than the time avg10 needs to fall back below the threshold.

calc_avgs() in kernel/sched/psi.c updates avg[0] once per PSI_FREQ (about
2s) with EXP_10s = 1677/2048, roughly 0.819.  With no further stall,
avg10 is multiplied by 0.819 on each tick.  psi_oom_wq_cb() arms the
cooldown right after bpf_out_of_memory() returns, so the first tick that
passes in_cooldown() is about 6s later, when 0.819^3 (about 0.55) of the
old avg10 remains.

Any avg10 of at least about 1.82 x pressure_threshold_pct at kill time
will therefore pass the threshold check again.  This overshoot is
reachable: one 2s period at full stall moves avg10 from x to 0.819x + 18.1,
so for thresholds below about 18% avg10 can jump from just under the
threshold to above 1.82x in one tick.  For example, threshold 10 and avg10
9 give about 25%, then about 13.7% at the first tick after the cooldown,
which is still >= 10.

An -EBUSY from bpf_out_of_memory() (no cooldown armed) or a reactive
back-off (ret = 1, cooldown armed) also delays the kill while avg10 keeps
rising.

The attached policy does not absorb the second declaration.
oomd_reactive_oom() backs off only while oomd_mem_cgroup_has_oom_target()
finds a task whose mm lacks MMF_OOM_SKIP, and that ends once the reaper
or exit_mmap sets the flag, normally well within the cooldown.  Victim
selection does not require current reclaim activity, since pgscan delta is
only a tie-breaker and the default proactive_min_priority is 0.  So the
second proactive OOM can kill another default-priority cgroup in the same
subtree although the first kill already relieved the pressure.

The selftest disarms the threshold right after the first SIGKILL with the
comment "so a second tick cannot overwrite them", which suggests
re-triggering after a successful kill is expected.

The boot-loaded policy later in the series leaves cooldown_ms at 0, so
this 5s default is what operators get once they set
oomd_psi_threshold_pct.

Would a default cooldown that covers the avg10 decay (roughly 15s or more),
or gating on current stall growth (the group->total delta, as
progs/test_psi.c does) instead of the average alone, be more appropriate?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5526738823129795732==--
