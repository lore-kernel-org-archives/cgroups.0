Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575058;
	b=q+5GksZjNcvRV3hZIMJKv991/Q0OM95koDB/DQtyCErtlQ5zj+oyAgBd/u3UFkVfWQIX
	 MhVfCFRLvW1L+cyAQg7pv6bTEPnFBrd7EkgVoCnH1w58kE68nuUcmxxgJecPO4WIIx3yt
	 bD4zgv8BIZSO2GCCfAJzgflPNUR3nmA0yib9PbXoZmx9VZZA+ZeVKOpautCaOg8JwHkjr
	 5tI8/0qNchJ3mO5sO+E1/Hjsh+bd2+XisxD4FlL6uJDMG3fMYoXGWXr0Sz88u3Ktbw8yY
	 tnYBAl4Bw1r2WQFrAHO+xgCYNAJOpmf3pyLXiFLr0+x0ALSd9Eo6x0x60UmSlyP3XvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
	b=cxnkKpUzignjOkodrM7vTMuekUdNtgCrgNhJREOffIRhaH5htXrLdxRYebDezukOi4h/
	 mo9K4L5bfsHFJm4/6atcDB1kN0EMpRiLK4XVsqq7bHjoIBhoYIlx4jYUKQwyTnVQBTOKk
	 OAn9MVgzHFTqC0yD0doQ4b2wPosOyx7MbTOFdUogQtpRl+YylGXxNRwqdv/6GNpcYEUKB
	 Uf/hN/v+z6BOV6+C75zTWsUlWDt6T73GEbEbovCWPjiPEltnT37/gBNcQaqCHR6TnHp6Q
	 AEoduRRMYcuGY7IldrqKxtfjVLpwS7fq1FvObOn98SVeVu7nqZSX1A0ro3GU+QhNehw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="h/GAAlG9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E5E606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 20:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h/GAAlG9
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c353f7919fso38505571fa.1
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 12:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798575055; cv=none;
        d=google.com; s=arc-20260327;
        b=csw6UxD5iP5JI7Zz3Qq9XtxFKnxn2qr5LDBSdiGoaZobinauVMnk74arcpeDgJbfMP
         M62uHPGl6AF6+6VvVPWFfTABbtnWKQ4kI/nntjWsQKum0XEXVtDg0aaHBeqUOpi3iw6N
         BpUe38NbWWApcppO+FN550FnLil7rIMbxS3hB7UZaU2Jy4E9F5ew8DVy8ddMLDTB2fHN
         sV6nnUfz5AfGdLDUnMx8VggzDgG4or7XWpr3hkaMHcWw2mPeEtuz+by0EbDThtjjYl9Q
         3EIhfQ8uTgLOrp1kCXeI1093P7aiMCgmTUctNywO6rx1AOmwnBjXM6RW82ng+Q89M20N
         roGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        fh=98+sWdwSMxlUyoGJ1nC1vth0c11qPcu2R4J+hWf4g5M=;
        b=XcuFBNUVEbqM978Dbc6qPu5ESfmMY2TRcsrX2gmKy2hAO8362AACf4mxwmuZoS2hQ4
         yBJm8MQsrT0tMBRpbROYlfrr4eKhL0dYtF9keqcYYYBJT52oc5ka80qxKnTum8Ceo+vY
         dqUBd2Yi6ga6XphFGC4lezp3/11iCdvm3AyxDuNg3bohEIRaQecgJBRbyX7Qor06eWBu
         fcI3Z3xf8JckpKXdSZRbTt+Fdm2FvZ+AoUZLhIDTqWSFcNBPqkxwhqNFOKnR0GFclTZg
         sPcJ4vQRzSbf5GvDacWcm1HrQZLQt+CykYzA+rebAIwv/5szCidkJ5MQ+/8ybMPbMUMU
         dMUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798575055; x=1799179855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=h/GAAlG95w53XC9tLOQ3GMkmR/RhDUokF+3LLPN2OF1LbalM/DlqqgyNWvKCW/zLQw
         umdxdQg74xH3ik2qcCxhECLHeeO85kYWkkuI6v/WoWOgs3WmNqDJgXNRqflVQNXZJ3Re
         i4Q3ZBoMB8I7vecMfw+4O3UmE26SDtZm0nEdPMIW/MhO9IEvN/9VPZcuAke0gP1nfdxn
         FHP2If/EqdE53rtDTzxcigY1x9brQGt1cVRrGLQKikKWJAkctWVS3mfemaDyJ8Yaarr9
         l9xxmacq/SoriqXX2nB4g8Yftb1LAd8vFWZSJqm3zxSKFNuEUHfdBmAEK4sSfFEpq7W0
         wdtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575055; x=1799179855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=cR+AqerS6J5voLmvr3kFWYUYYRw/2bbEUvPohyDVf+g+yz9aoqHwicSKX6SxGGWhnb
         nLIkPjv15hVsZ6kJDEdkI36ywdgrLUgyRUy8wE4GHXVuLJQMj/9mWgRKQ5gG4NcJY29F
         gH5iuDU+9e0q1nPho5yj03a57IZhbhsJ+hN5oK4v2k9Z34VIdnRQBLZOmqJCu+mmT5CK
         Ije3kLZHsjMhJ5PXkZd/vXC5k8GDkpZk50zjcEzJYeicfVt1uxonPs5Eatp3g34QYAl2
         5eW3UqqHJbe4ddIlt4ifnOgRNsQaQFUcdcBpiG/rZ0YQ6yJZETwk7vRD7NhBePB5J1z9
         TqSQ==
X-Forwarded-Encrypted: i=1; AL+hErH5MQcoUvnzhqI1O/UWFj7z3tSkYDpl4iX6y+uhiTiyF9GFPWBvVPDrcWnAQt3132byBbTdmyyr@vger.kernel.org
X-Gm-Message-State: AB4q+uESYFM5HKRvfRx1WHRfdx6vYuMoM6MW58lrgUkZuwtuOTbvBZt3
	O+mNDK9FqadnLlXE3Qpi06y3agzOP8KDFWrp9amgs5/6jS9FV+Wbhxj14yKjw7xCv3JNR1jFCCg
	B5oIOHcACcN29r32cQaO04EyVBt07sbSnc3mBJKYYTW5pmyMPxK6hJQ9kIA==
X-Gm-Gg: AZFdTZfJdo2KIpD3KH2ko8u7Olo+JbARiue3AdHDINCfH/OzBtSzFegTiAHUOVx+Y4R
	DXmWkxj4+io7lu+wP3WHVn3NrFy2onuyw+HTp88Im+OlcdsN3ko9uUSGV0S0CmA9n/R6YuN4yPj
	bte8BpFe5HqpKgys1jor8prE/5ekKAI/F05qGCOZrx4/dYe/x5IJ4BM62q/AjpHieqQTyfyd+rB
	jMuZRsziaX8UbroLxmi5BMgiLgqPqniPIjFRBhasI+UReQZZ7kW0nt00GortCPFixYx4WTRfkXN
	E/zcg8Wji1UbsbpUvfl9EirXsfefeP3Ra3TP6wVqKICL04raFmSvJoE1pR1eG6uyRKSgQvwZdQ7
	Xud/hKrA0z6U9mOpMzP3C+Y5d/li5pAeuBE96VAUCmxYWOxRD65yHT1F1IUtu+o6m5Oamac5x4Y
	V6+21XVJfxyx+CXbIXJuEpU9dt+hTm8cpzUA==
X-Received: by 2002:a05:651c:e101:10b0:3b6:491e:8b4b with SMTP id
 38308e7fff4ca-3c2550f35c8mr30777741fa.26.1798575054951; Tue, 29 Dec 2026
 12:10:54 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228175443.1531068-1-rkolchmeyer@google.com> <azOARAprF9M7BUnp@tiehlicka>
In-Reply-To: <azOARAprF9M7BUnp@tiehlicka>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 29 Dec 2026 15:10:42 -0500
X-Gm-Features: Aa3M54o0EWC-IWaXhho5LetYQYxeQALLVS6o1hGpi_tuKl5jvPjDokb8WEV0KGA
Message-ID: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:41=E2=80=AFAM Michal Hocko <mhocko@suse.com> wrot=
e:
>
> On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
> > Hi all,
> >
> > We hit a regression after upgrading high-CPU 64K page systems from 6.12=
 to
> > 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> > multi-memcg percpu charge cache").
> >
> > Environment & workload
> > ----------------------
> > - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> > - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> >
> > Before / after observations (6.12 vs. 6.18)
> > -------------------------------------------
> > 1. Higher memory.current without a matching change in memory.stat:
> >    On identical hardware and workloads, system containers reported a me=
an
> >    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> >    memory.stat remained unchanged.
> >
> > 2. OOM kills on small-limit containers:
> >    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> >      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> >    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> >      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> >      was ~29 MiB.
> >
> > Reproducer
> > ----------
> > On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> > memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> > lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> > memory.stat stays near actual usage.
> >
> > Workaround
> > ----------
> > Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.1=
6
> > behavior) eliminated the production OOM kills and brought memory.curren=
t
> > reporting back in line with 6.12. We're currently carrying this change =
in our
> > kernels to avoid this regression.
>
> This is an interesting side effect of the change. Pcp charges live
> longer because multiple cgroups can cache at the same time which is
> obviously good for performance but more caching also means more
> consumption. As Roman said in his reply we do call async drain_all_stock
> when we see a memcg over the limit. I believe the right thing to do here
> is to wait for those flushes to finish before we are getting too close
> to OOM.
>
> Something like the following should help. We need to think deeper when
> exactly to wait for those syncs. I have chosen to do that before retry
> logic. But we can certainly conclude making it sooner. Or maybe even do
> that synchronously for the try_charge path. Waiting for all cpus might
> take quite some time so I would prefer to do this in a real slow path.
> ---
>
> From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
> From: Michal Hocko <mhocko@suse.com>
> Date: Tue, 29 Dec 2026 10:16:53 +0100
> Subject: [PATCH] memcg: wait for stock draining before retrying the recla=
im
>  loop
>
> Robert has noticed that their workload with many small memcgs (~50MB
> limit) on a large CPU machines and 64kB pages has regressed after
> f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
> way more memcg OOMs.
> : Environment & workload
> : ----------------------
> : - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> : - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> :
> : Before / after observations (6.12 vs. 6.18)
> : -------------------------------------------
> : 1. Higher memory.current without a matching change in memory.stat:
> :    On identical hardware and workloads, system containers reported a me=
an
> :    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> :    memory.stat remained unchanged.
> :
> : 2. OOM kills on small-limit containers:
> :    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> :      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> :    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> :      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> :      was ~29 MiB.
> :
> : Reproducer
> : ----------
> : On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> : memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> : lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> : memory.stat stays near actual usage.
>
> Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
> reason is that we cache more as more independent memcgs are allowed to
> cache at the same time. Even though we drain pcp charges, this is an
> async operation and it might take some time and the oom might hit much
> faster. Together with the page size and the cpu count this is clearly
> visible with the above setup.
>
> Fix this by waiting for draining if the reclaim path hasn't made a
> sufficient progress.
>
> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/memcontrol.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 7e6406805f3b..2ae0c2508d5e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg=
)
>         mutex_unlock(&percpu_charge_mutex);
>  }
>
> +static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
> +{
> +       bool ret =3D false;
> +       int cpu;
> +
> +       for_each_online_cpu(cpu) {
> +               struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock=
, cpu);
> +               struct obj_stock_pcp *obj_st =3D &per_cpu(obj_stock, cpu)=
;
> +
> +               if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_=
work(&memcg_st->work))
> +                       ret =3D true;
> +               if (obj_stock_flush_required(obj_st, root_memcg) && flush=
_work(&obj_st->work))
> +                       ret =3D true;
> +       }
> +
> +       return ret;
> +}
> +
>  static int memcg_hotplug_cpu_dead(unsigned int cpu)
>  {
>         struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock, cpu);
> @@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *mem=
cg, gfp_t gfp_mask,
>         if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>                 goto retry;
>
> +       /*
> +        * pcp stock draining is async. We are failing to make a sufficie=
nt
> +        * progress through memory reclaim so wait for those workers to
> +        * flush their cached charges and retry.
> +        */
> +       if (wait_for_stock_drain(mem_over_limit))
> +               goto retry;
> +
>         if (nr_retries--)
>                 goto retry;
>
> --
> 2.98.0
>
> --
> Michal Hocko
> SUSE Labs

Thank you for looking into it! This patch helps a lot (reduced
OOM-kills by ~80% in my local testing), but the significant disparity
between memory.current and memory.stat remains (this can have impact
on Kubernetes pod eviction).

Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
resolved the OOM-kills in my local testing and also pretty much
resolved the disparity between memory.current and memory.stat.

Thanks,
-Robert
