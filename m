Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577663;
	b=osKwpqa+QCuTVvxI8WyEvp7H5OdTFh9sJZKV7Y+bDqUu8zZaNXuKXpB5ujHMw29C4z1N
	 xclLY2a9oCBB57QpVcYVxN6fbD90Vl5iiHWDMzY7O6kUsnL+PIgR2keS8yEEcSX3+gJop
	 WF1nMSotzTODJAUdeZ36ugkRX/5UZu0dnw/0UxHgqbOgbrKgsslcttpuprUuiiMAMT4PN
	 i7ykbCsK3H1KVlrPYew+ahFNY+xDDOsjqvKxJtV2yKKut2b4j6zCcOnUu+K8x2QfHCSrE
	 OJwBOtMBDIWrhESytvCHcUaxUqQX0Z/t9ZXgJGU9DmUGrazl0iFCntxoZodBWtul44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SHS2HAjBOvMjn245xtqe/2ElqDd8DEWG3jz7+TWPLKA=;
	b=l/3AI26QqMLkRpFzGbEehnSiHVd3T0+bt07ZMe32h59aPbPcTtX/Z8AbnbR62UJCVbRq
	 E9hJBsnb9C1znmABr+W9ePmtZM8ZP19tj9EpxrmIfd+jh1CtijxyEcI3EqIC9Wd6MlUYB
	 BvF6xRmtX90q6kt5B/UDqosBQ4FFalxa5Pr50g1HIlUzfWicugcE5R/hcu585tuUCQs/f
	 VO/Ec9bYNhAvxUW5jfy70sm8k/++vC2YtrvIks1cAxJ2kwbtoAZowxn2HSr4JDWUHARcg
	 y5/n+SxbNummOn6Ub533Teg2E8QqLv/3lxuZ9GqcYVbBtUyA1OkO3XzuulZb6wrb34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JulvOeR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95554606A31F;
	Tue, 29 Dec 2026 20:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JulvOeR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534CF1F000DA;
	Tue, 29 Dec 2026 20:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577663;
	bh=SHS2HAjBOvMjn245xtqe/2ElqDd8DEWG3jz7+TWPLKA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JulvOeR23u6KyDfKtT6MUpFSQr5Ko7qerKtcSbWXGlqG8QAFQqSBmi+AmCX8lbSam
	 dLVXnl32JB970gx9cfUERfCYdE8kNZa8ySE3S5ePq8K23EdaA8qWtJsL1XnVoeLXRi
	 rFu4h7M38cR/4bpZkNTqNO2HIX9slmzCm7g5qVb0gdCxHbhjUH3FdQ3IslPIcrlBmv
	 /u3mHwzYBCejqqbCHHkqCX8vr3IHKVZFeWKVhY0yz13GSvHmoNCcLm26r2Dnnh1lX8
	 pHAzj1iNrnTCmPfPpRESW0IeI59/lAGcHR6XKHBK7mYf02PkdxqPBp8PJILgXsY8JP
	 UFRVdjqVdfd1w==
From: Roman Gushchin <roman@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Michal Hocko <mhocko@suse.com>,  linux-mm@kvack.org,
  cgroups@vger.kernel.org,  Shakeel Butt <shakeel.butt@linux.dev>,  Andrew
 Morton <akpm@linux-foundation.org>,  Johannes Weiner <hannes@cmpxchg.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun Song
 <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
	(Robert Kolchmeyer's message of "Tue, 29 Dec 2026 15:10:42 -0500")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 20:54:23 +0000
Message-ID: <7ia4qzezreo0.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Robert Kolchmeyer <rkolchmeyer@google.com> writes:

> On Tue, Dec 29, 2026 at 4:41=E2=80=AFAM Michal Hocko <mhocko@suse.com> wr=
ote:
>>
>> On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
>> > Hi all,
>> >
>> > We hit a regression after upgrading high-CPU 64K page systems from 6.1=
2 to
>> > 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
>> > multi-memcg percpu charge cache").
>> >
>> > Environment & workload
>> > ----------------------
>> > - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
>> > - Standard Kubernetes containers under cgroup v2 with small memory lim=
its
>> >
>> > Before / after observations (6.12 vs. 6.18)
>> > -------------------------------------------
>> > 1. Higher memory.current without a matching change in memory.stat:
>> >    On identical hardware and workloads, system containers reported a m=
ean
>> >    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>> >    memory.stat remained unchanged.
>> >
>> > 2. OOM kills on small-limit containers:
>> >    - In production, a container with memory.max=3D50M was OOM-killed o=
n ~96% of
>> >      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>> >    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18,=
 a
>> >      container with memory.max=3D50M was OOM-killed while actual memor=
y usage
>> >      was ~29 MiB.
>> >
>> > Reproducer
>> > ----------
>> > On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wi=
th
>> > memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPU=
s on a
>> > lightly loaded system. memory.current climbs to 50 MiB and triggers OO=
M while
>> > memory.stat stays near actual usage.
>> >
>> > Workaround
>> > ----------
>> > Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.=
16
>> > behavior) eliminated the production OOM kills and brought memory.curre=
nt
>> > reporting back in line with 6.12. We're currently carrying this change=
 in our
>> > kernels to avoid this regression.
>>
>> This is an interesting side effect of the change. Pcp charges live
>> longer because multiple cgroups can cache at the same time which is
>> obviously good for performance but more caching also means more
>> consumption. As Roman said in his reply we do call async drain_all_stock
>> when we see a memcg over the limit. I believe the right thing to do here
>> is to wait for those flushes to finish before we are getting too close
>> to OOM.
>>
>> Something like the following should help. We need to think deeper when
>> exactly to wait for those syncs. I have chosen to do that before retry
>> logic. But we can certainly conclude making it sooner. Or maybe even do
>> that synchronously for the try_charge path. Waiting for all cpus might
>> take quite some time so I would prefer to do this in a real slow path.
>> ---
>>
>> From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
>> From: Michal Hocko <mhocko@suse.com>
>> Date: Tue, 29 Dec 2026 10:16:53 +0100
>> Subject: [PATCH] memcg: wait for stock draining before retrying the recl=
aim
>>  loop
>>
>> Robert has noticed that their workload with many small memcgs (~50MB
>> limit) on a large CPU machines and 64kB pages has regressed after
>> f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
>> way more memcg OOMs.
>> : Environment & workload
>> : ----------------------
>> : - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
>> : - Standard Kubernetes containers under cgroup v2 with small memory lim=
its
>> :
>> : Before / after observations (6.12 vs. 6.18)
>> : -------------------------------------------
>> : 1. Higher memory.current without a matching change in memory.stat:
>> :    On identical hardware and workloads, system containers reported a m=
ean
>> :    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>> :    memory.stat remained unchanged.
>> :
>> : 2. OOM kills on small-limit containers:
>> :    - In production, a container with memory.max=3D50M was OOM-killed o=
n ~96% of
>> :      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>> :    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18,=
 a
>> :      container with memory.max=3D50M was OOM-killed while actual memor=
y usage
>> :      was ~29 MiB.
>> :
>> : Reproducer
>> : ----------
>> : On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wi=
th
>> : memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPU=
s on a
>> : lightly loaded system. memory.current climbs to 50 MiB and triggers OO=
M while
>> : memory.stat stays near actual usage.
>>
>> Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
>> reason is that we cache more as more independent memcgs are allowed to
>> cache at the same time. Even though we drain pcp charges, this is an
>> async operation and it might take some time and the oom might hit much
>> faster. Together with the page size and the cpu count this is clearly
>> visible with the above setup.
>>
>> Fix this by waiting for draining if the reclaim path hasn't made a
>> sufficient progress.
>>
>> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
>> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
>> Signed-off-by: Michal Hocko <mhocko@suse.com>
>> ---
>>  mm/memcontrol.c | 26 ++++++++++++++++++++++++++
>>  1 file changed, 26 insertions(+)
>>
>> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
>> index 7e6406805f3b..2ae0c2508d5e 100644
>> --- a/mm/memcontrol.c
>> +++ b/mm/memcontrol.c
>> @@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memc=
g)
>>         mutex_unlock(&percpu_charge_mutex);
>>  }
>>
>> +static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
>> +{
>> +       bool ret =3D false;
>> +       int cpu;
>> +
>> +       for_each_online_cpu(cpu) {
>> +               struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stoc=
k, cpu);
>> +               struct obj_stock_pcp *obj_st =3D &per_cpu(obj_stock, cpu=
);
>> +
>> +               if (is_memcg_drain_needed(memcg_st, root_memcg) && flush=
_work(&memcg_st->work))
>> +                       ret =3D true;
>> +               if (obj_stock_flush_required(obj_st, root_memcg) && flus=
h_work(&obj_st->work))
>> +                       ret =3D true;
>> +       }
>> +
>> +       return ret;
>> +}
>> +
>>  static int memcg_hotplug_cpu_dead(unsigned int cpu)
>>  {
>>         struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock, cpu);
>> @@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *me=
mcg, gfp_t gfp_mask,
>>         if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>>                 goto retry;
>>
>> +       /*
>> +        * pcp stock draining is async. We are failing to make a suffici=
ent
>> +        * progress through memory reclaim so wait for those workers to
>> +        * flush their cached charges and retry.
>> +        */
>> +       if (wait_for_stock_drain(mem_over_limit))
>> +               goto retry;
>> +
>>         if (nr_retries--)
>>                 goto retry;
>>
>> --
>> 2.98.0
>>
>> --
>> Michal Hocko
>> SUSE Labs
>
> Thank you for looking into it! This patch helps a lot (reduced
> OOM-kills by ~80% in my local testing), but the significant disparity
> between memory.current and memory.stat remains (this can have impact
> on Kubernetes pod eviction).
>
> Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
> resolved the OOM-kills in my local testing and also pretty much
> resolved the disparity between memory.current and memory.stat.

Thanks for the confirmation!

Michal, wdyt about redefining MEMCG_CHARGE_BATCH in bytes rather than
pages?
