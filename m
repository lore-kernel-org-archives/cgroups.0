Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493688;
	b=B4BAHi9H9FL0WaUd6AsHp9hsf0sE+8bbJn9hoEhU5Sj7PBTDp2nUgkCTMJ/fGpKhhS1z
	 XXvnwnhnilscx9kFi+jtW1sFPLSNf/TwjfpR6QLPpxm3uOX9vnAvEveyqLyglI77yHyYy
	 jrupV95ruxX7FtprDFud1GAxpPk1wkAs/qBQb7GADhR/vCfNwy96ELsvpImegCFPXrt6X
	 35qt2eodNssGw5mu11FFo1OvnbZ/7qiRQfKn0aYyqr48qrCHUa4rF9XZO1n8JOI80QGHT
	 WdIOu3BTEVrEt5As4LUcTgoJ+hr0l0sCPiyMHErqU/1DsFgcfy0Qd+pL5UdaBVy5tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=16K2xGU0KV9cuPlmIpvOnkMZXHmjFU+sFYJL2SCj+3Q=;
	b=2SwWgmdPlotDYEFdCBeuR0iraUjFHdrgu0tX0foGCoXPxrakimDY4uQSqbnnwth6xxj/
	 QVpAsYwRjO3E+Tkh5Rtbe0gQm5s0w1KCmhp+M7syMK+7QZo+YKjzjh1pPLY2QAbmat+MM
	 l1XWAT27lILETkXTDRGYex34HuM9vhbpITK3LNFB2HqklhjGG9I35L2TVJE9fhkGVmIGr
	 Z/JSdO/1MpYgQKxKLMLOZWDPoA4XTcsqguGUoV80SsYZGhSpgsZEpj+C8qXGgTtTFQr76
	 d6iyKP4QVNbL229RmUU/yLx2LpAHNWKFjbEm2o9Gge1RG5ouNpyFf13dPJQrpcGKPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaqRxB6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B9D606A31F;
	Mon, 28 Dec 2026 21:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaqRxB6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 814301F000D9;
	Mon, 28 Dec 2026 21:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798493687;
	bh=16K2xGU0KV9cuPlmIpvOnkMZXHmjFU+sFYJL2SCj+3Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gaqRxB6jazpBQBQX3ssLl2To/I3/5Yw5S7qQIGuJaowWzQNt88C9fVwwiV9QbO2H7
	 WbaPXI3eIKJq7MsueWOlOkQw9eiho6mKDdjWG4DyFz8sFt2OvwcczabotF6REksyDH
	 6sV4dArni9KtaHQQyGL4B+vcJ0lVCtB7OCZs3iE+d1tHyfjPGSODKUocwbPpGFAqNY
	 3o41xd08iax8eWT8QdER6gkQvn5IFXPGTyttr0jfmmpkly3+qz4CSLFVqOEeCdgSLN
	 0qTSyPmebbvpt1qTvwHLEkM9UybN2tktDYEmPrgcjmZYA3J2V0gYm0wwjQCjG78Io/
	 Wmx44phsH4RAg==
From: Roman Gushchin <roman@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org,  cgroups@vger.kernel.org,  Shakeel Butt
 <shakeel.butt@linux.dev>,  Andrew Morton <akpm@linux-foundation.org>,
  Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun Song
 <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com> (Robert
	Kolchmeyer's message of "Mon, 28 Dec 2026 09:54:40 -0800")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Mon, 28 Dec 2026 21:34:47 +0000
Message-ID: <7ia4ecb13x8o.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Robert Kolchmeyer <rkolchmeyer@google.com> writes:

> Hi all,
>
> We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
> 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> multi-memcg percpu charge cache").
>
> Environment & workload
> ----------------------
> - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> - Standard Kubernetes containers under cgroup v2 with small memory limits
>
> Before / after observations (6.12 vs. 6.18)
> -------------------------------------------
> 1. Higher memory.current without a matching change in memory.stat:
>    On identical hardware and workloads, system containers reported a mean
>    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>    memory.stat remained unchanged.
>
> 2. OOM kills on small-limit containers:
>    - In production, a container with memory.max=50M was OOM-killed on ~96% of
>      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
>      container with memory.max=50M was OOM-killed while actual memory usage
>      was ~29 MiB.
>
> Reproducer
> ----------
> On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
> memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
> lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
> memory.stat stays near actual usage.
>
> Workaround
> ----------
> Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
> behavior) eliminated the production OOM kills and brought memory.current
> reporting back in line with 6.12. We're currently carrying this change in our
> kernels to avoid this regression.

Thank you for the report!

It's not completely unexpected, a larger NR_MEMCG_STOCK leads to
a potentially larger charge sitting idle in stocks. And the flushing
mechanism on the oom path is fully async and best effort.

But reverting it back to 1 upstream is not a good option either - it
will regress scenarios with multiple cgroups.

What I'd try instead on ARM64 is to reduce MEMCG_CHARGE_BATCH, which is
64x4k pages on x86-64.

I have some longer-term ideas here, but likely too invasive to backport.

Thanks!
