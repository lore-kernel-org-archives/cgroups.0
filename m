Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537288;
	b=psGO1iITdHI5zgHRYdUR6tC185N3LAvEAubqeR+GNyxWcKqy3kPY38ej2Vd8q15eF5wW
	 Jay3onYyQuu+ByKNN/DV8o4D+hPEVmMEEep+AbM+BzETHseIXz4kJPQPo/28EgvCPVhKD
	 /did3BrXgmhEh5Guxq0Omnu8puDyly/JPMI7UL0KRO+Qc+es6NcqRXn9mxc/XElkczPXp
	 h6rnHUSd5iHYsZ14PzWPT9wL9NosZf5xfoqBgC4JOmLOrxH4AZhRsyQ62dTIt1ploIKtW
	 gUxjuVoRHzAZLw36NnYqs4nRziFm3AJSxacgtIc6acI+gj7G4nMlTHo9kh4gTqdiSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
	b=yRTrSoB1NhDMUbySdw8yddy3yvmxdbAWGqaNOFNPYweOQZytrQxRESN2Me/TiXEiwPv5
	 4UftS8e2gIUZAL147V+QGu41wkXbfT03N4LrhcWxx4GP8DHKutczQXzjs9bnCObXwQJwR
	 iMrMy+snEhxM5lIMDnW5lb8JNn2PNMLbkMyh6t9qvpnxdhmlBawLIvUxX6RO4HbBBodRX
	 7hEj+neYAjRKmDRvJiCHhHv0z8tGBHqJVgLYkJm7rY44t818Li2qSGUGG9grR/SzUtekG
	 LjHYRLmxtIxwtifF3c7oiFEKytPV0F/+n4KjYIryKgqyw+okjXqOeMuZeNiIRL2c1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LNPcLGKi;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1AE606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 09:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LNPcLGKi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so826276f8f.2
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 01:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798537286; x=1799142086; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=LNPcLGKi17JO9v/UfQRuzADQsrLIN73xntjxMYvMOcEDZbXyyFA9sRkAyd0DrqxKrC
         kfP1gmFZxyaJuQsE8XBqCATwPYMJw6EVLWbYe7R43BtXKZv3i4KTRwBci/uXIAgCXMro
         9vqTkgJJ2Ar+eop8oGgPuRomMXDsP9bz4K2j3BLa9ayouvDCmALYMP4DoPfu+CiPMuDv
         upL6JPs49ozRioUAQt6EHGII2qsX1fIReGkJ7p+BgCsOG1MrIngqo6v3KvQEWuHtZ+Wb
         8l6FGrbJIi4RFkyDKAeQk0SjAv2DRVFyp5DKfpFtW9UghdtdM5Zj5tad0hmwnKZ/l9WY
         h3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537286; x=1799142086;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=G3LIXwb9eWhnevXv93XzqaJF44Kth21Ovt80ZjxplM6RWMF8RDNZBSq7ZznAFP6KaE
         RHw81qwptJKVDmRikmO2ouRNw7Z1TxvP5sMeb7LGEzwTNgrlk4MiRaVZto77Ns8oo/ab
         k3T+hMGcpdF+YAURb5E6nOWqbwD+lQCtGSV/CXAt+RUB2EaVRMZUx4pshumm0u0meC2q
         Bf9cH4UkEjkEWLARA9WVi15khMGVuT3fmjxDIrt1XuYkrAAw8lDlIkGPuJ6KmKk5qlHq
         MSbWO2onnaJwbFESULn/t57Jy/t/TvRUrV5rkbZoNGToUFOvX6SLHQsNhPzQ0AdWP+ig
         peOA==
X-Forwarded-Encrypted: i=1; AL+hErHP3df22xXdZ8qbLm9NTH29rmqWZvJzNlLaaDEumYAcKrbTIQbNB69tBGUuG/7oqn+tU+LhdgOK@vger.kernel.org
X-Gm-Message-State: AB4q+uG78qD1NNO1EQe0QpOZWxZh42RmuB+89/PBzPxUJhOm9pp14GSL
	F7Plem6UNYrTPHGvI21L3QzHkX2FgZCsszqgrwyrBELYwknbojlwAL4tIuCt9n81WtIaU8JKJui
	M3HPy/mA=
X-Gm-Gg: AZFdTZfmiVWUpGA6JRKzhwlrkCtW+mdzd3ze2fe2buRXgKM7By67vVLe44iQyF1rBrU
	RkoKVc4z89O2AqEcihM5XiMh6DqN0JDfDUZHw8WzGYL8vNSXP2Yn8ES0+1QO4a+Z5bK+hMdK8vy
	glxuzhrBj+k5L5df4+VVes+iDQFQWbGqOOHgLilYmgVah8dXHhgzH1xceFkGozb7aQ090t496Dj
	GbCHxR0b1eygz0+/WVVvaYovaU0EMj46EGOwDyZ2pQhcG2229WTbZDd1JscphFCuUtbq3tGsyo7
	mPnqba1ReMhjXUF7ZSbIEP0J9BN/U3MHc7MJVqnVlLUrSq/BbNn1Jks/OgkBrn+R46yEoIBjIlc
	cQKexO9xo97O+e+CLRs1/3qGvn/gV9S6qZblAFakleQW6RXf0xmOml4NU8EZ+5z/RIJLRZFcEF3
	pVbc83Jqo4IGD6x6NAIwe52RSOwCJn53hMuN+AMBO/M+8Y7q9n26T/ZB2XrzzkB4GCmA3GP9I6r
	/qGgJQfJQFmqMle6kaPZttrz4dueAJEsyR2ZTM9926g6f98ktuow8tFcrc3ZnkfP0U8NFlcW5l7
	kdECzxwxl6zMc/a9qLJ2evNd7+GFup6F+TFh3pwbwEkRnCMyEZIao3FnVD8ph2EcnXg0ACofkey
	HFTeP6Hw=
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4effe7bd1edmr33677635f8f.41.1798537286112;
        Tue, 29 Dec 2026 01:41:26 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm43963747f8f.15.2026.12.29.01.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:41:25 -0800 (PST)
Date: Tue, 29 Dec 2026 10:41:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azOARAprF9M7BUnp@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>

On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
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

This is an interesting side effect of the change. Pcp charges live
longer because multiple cgroups can cache at the same time which is
obviously good for performance but more caching also means more
consumption. As Roman said in his reply we do call async drain_all_stock
when we see a memcg over the limit. I believe the right thing to do here
is to wait for those flushes to finish before we are getting too close
to OOM.

Something like the following should help. We need to think deeper when
exactly to wait for those syncs. I have chosen to do that before retry
logic. But we can certainly conclude making it sooner. Or maybe even do
that synchronously for the try_charge path. Waiting for all cpus might
take quite some time so I would prefer to do this in a real slow path.
---

From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.
: Environment & workload
: ----------------------
: - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
: - Standard Kubernetes containers under cgroup v2 with small memory limits
:
: Before / after observations (6.12 vs. 6.18)
: -------------------------------------------
: 1. Higher memory.current without a matching change in memory.stat:
:    On identical hardware and workloads, system containers reported a mean
:    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
:    memory.stat remained unchanged.
:
: 2. OOM kills on small-limit containers:
:    - In production, a container with memory.max=50M was OOM-killed on ~96% of
:      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
:    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
:      container with memory.max=50M was OOM-killed while actual memory usage
:      was ~29 MiB.
:
: Reproducer
: ----------
: On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
: memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
: lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
: memory.stat stays near actual usage.

Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
reason is that we cache more as more independent memcgs are allowed to
cache at the same time. Even though we drain pcp charges, this is an
async operation and it might take some time and the oom might hit much
faster. Together with the page size and the cpu count this is clearly
visible with the above setup.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress.

Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..2ae0c2508d5e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	mutex_unlock(&percpu_charge_mutex);
 }
 
+static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
+{
+	bool ret = false;
+	int cpu;
+
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
+		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
+
+		if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_work(&memcg_st->work))
+			ret = true;
+		if (obj_stock_flush_required(obj_st, root_memcg) && flush_work(&obj_st->work))
+			ret = true;
+	}
+
+	return ret;
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
+	/*
+	 * pcp stock draining is async. We are failing to make a sufficient
+	 * progress through memory reclaim so wait for those workers to
+	 * flush their cached charges and retry.
+	 */
+	if (wait_for_stock_drain(mem_over_limit))
+		goto retry;
+
 	if (nr_retries--)
 		goto retry;
 
-- 
2.98.0

-- 
Michal Hocko
SUSE Labs
