Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576534;
	b=TzY90nc+5owyG+K25GSX/jbTAYCP8YaZCb737mbxsGYYD0ekuJn0zxjyag3mC79nHXQl
	 n98AQD0gw3NoUeusAImGttG7gF2NzHNflu6TzeJvGCMcpW/gWI3S8Hk5U3kwW01wb32Jn
	 leNpf9plRjLfAc4SIvsGqdXYNXWU1SO4gSoepQr5PEkWf6x6NGxj0ICCEo8gYcUx7/hxb
	 loyBF3euD0y3Q4JduMGidVUzaquCRaZgucA6HnAt4PPRC2maYxKBOHLnssxYg5kIbUbY+
	 o5b4GLX8RbxQjcZw1yLDS+x8cE65icdqZtP12W7rSjN/jm/pqnj1qzoAdVQsT+ouXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gH1/peVXnwBp8ooMHcE00HJoFVguNHh5PfHBqn6LZsY=;
	b=XUpO1Sr6eI6W3+3xvYKGVRfkuQ59szhghgwdVJnNFz1uKAlwJvm4ZVs3xORCqCyuUzl+
	 hy5I3QyFxyKSfwwME/7P6emYFoxPz8dhKqDPHTq5zMa5J7zEFZJlWYPlDUvF6Pcl+qdMS
	 gIA+IxKiGJNl9JPc+sDG3c+VDfDq5FX73B0M3rErmse2ZpRdFo19y6DeLNiRAa7Az371X
	 XeCQ0Ta41x4qbEw784JXXkrudnmQ/xjUl33nO9sfW02kZJYAlfnQr5+/sL/asc3pYwujC
	 XQ5CgevnI4fRNifCGTncdT/tHmM+X9K9NmqUisRiLnUxJU9TwSDkRcWQKZNeL7eq5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Za0FYblu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23FA606A31F;
	Tue, 29 Dec 2026 20:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Za0FYblu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED041F000D9;
	Tue, 29 Dec 2026 20:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798576533;
	bh=gH1/peVXnwBp8ooMHcE00HJoFVguNHh5PfHBqn6LZsY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Za0FYblujgKkKAbMIqB6Tn+rIjwmSdaYIO37Y5fowqoRcd+G1JL/zzkB4HhlbWW5M
	 9s7TY/4yKRueE/TkFD97t/hKG5hpOenGTZngOBTDjfHnnegl8oRIyTL9/Mn/TkVPDd
	 X4klCQeXhZlT/mOvEM6n9rZI1K6qzgGZ0Gvf/QmI=
Date: Tue, 29 Dec 2026 12:35:32 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, Johannes
 Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
In-Reply-To: <azOARAprF9M7BUnp@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:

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

$LLM got upset at this change:

: I'm concerned that drain_all_stock() can simply return if its
: mutex_trylock(&percpu_charge_mutex) fails because some unrelated
: memcg is being drained.  The caller sets drained=true anyway, so
: wait_for_stock_drain() can end up waiting for work which was never
: queued.  Particularly relevant with lots of small memcgs running
: into their limits simultaneously.
: 
: Similarly, schedule_drain_work() skips isolated CPUs.
: 
: Also, wait_for_stock_drain() can perform 17 additional scans of all
: online CPUs and both sets of stocks per unsuccessful charge, even
: when there's no outstanding drain work.  And a successful flush_work()
: doesn't necessarily mean that any useful progress was made, yet we
: retry without consuming a retry.
: 
: memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
: synchronous dependency on that workqueue from the charging path,
: particularly when charging from a WQ_MEM_RECLAIM worker?
: 
: More generally, this leaves us with inflated memory.current, potentially
: premature memory.high throttling and unnecessary reclaim, as well as
: the separate OOM path in memory_max_write().
: 
: I wonder whether we should be looking at the amount of caching itself.
: With 64k pages we're permitting up to 4MB of unused charges per CPU
: for a container with a 50MB limit.  That's rather a lot.

One problem is that try_charge_memcg doesn't handle 64k pages well,
mainly because MEMCG_CHARGE_BATCH assumes 4k pages.  A batch is 256 KiB
with 4K pages but 4 MiB with 64K pages.  This affects charge caching,
memory accounting accuracy and premature reclaim and OOM kills.

I reproduced Robert's oom-killage and when looking for a minimal
backportable fix I came up with the below patch.

Problem is, it has "reduce oom-killings", not "fix".

There are two interacting problems:

1. Excessive charge caching.  Unused per-CPU charges consume too much
   of the memcg's memory allowance.  The below patch reduces the
   maximum cached charge sixteenfold on 64K-page kernels.

2. Asynchronous stock draining.  The charging task can exhaust its
   reclaim retries and invoke the OOM killer before the remote CPUs
   return their unused charges.  Your patch seeks to address this.


And that's as far as I've got.  I'll have a poke at 2: today.


There's also this:

: Potential performance degradation on large machines.
: 
: On 64K-page kernels, the frequency of page counter updates during
: sustained charging could increase sixteenfold.
: 
: The concern is cacheline contention on the shared page counters,
: particularly with many CPUs charging into the same memcg or its
: descendants.  Emulated guest testing cannot adequately establish the
: magnitude of this cost.

Which I've yet to get my head around.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/memcontrol: reduce premature OOM kills on 64K-page kernels with many CPUs
Date: Mon, 28 Dec 2026 13:25:00 -0800

Small containers on 64K-page machines with many CPUs are OOM-killed while
using little more than half of their memory.max.  Robert Kolchmeyer
reports that after moving 72 to 352 CPU arm64 nodes from 6.12 to 6.18, a
container with memory.max=50M was killed on 96% of the nodes within 24
hours while using about 29MB.  memory.current averaged 282MB where 6.12
showed 78MB, with memory.stat unchanged.  Anton Kuchin reports the same
for small Kubernetes containers [1].

try_charge_memcg() charges MEMCG_CHARGE_BATCH (64) pages and
refill_stock() leaves the unused ones in that CPU's struct
memcg_stock_pcp.  They are counted in memory.current but nothing uses
them.  With 64K pages that is up to 4MB per CPU for one memcg, or 288MB
on 72 CPUs.  Before f735eebe55f8 a CPU cached charge for one memcg, and
the next memcg to charge on that CPU took it over.  Now each CPU has seven
slots, so the charge left behind by a task which moved to another CPU
stays much longer.

Size a slot in bytes.  MEMCG_STOCK_HIGH becomes 256KB, which is what
4K-page kernels have always had: 16 pages with 16K pages, 4 pages with 64K
pages.  try_charge_memcg() charges that many pages and refill_stock()
caches no more than that.  72 CPUs can then hold 18MB for one memcg.
Nothing changes with 4K pages.

A 64K-page kernel now updates the page counters once for each 256KB
charged instead of once for each 4MB, the same as a 4K-page kernel.  Page
fault, file and TCP tests showed no measurable slowdown, but they ran in an
emulated guest, which would only show a large one.

In a 32-CPU powerpc64 guest with 64K pages, the unused charge for one memcg
dropped from 126MB to 6MB.

The test also hit a different problem, with and without this patch: since
1aa43598c03b ("mm: remove unnecessary calls to lru_add_drain"), pages freed
by MADV_DONTNEED can stay charged in the per-CPU lru_add batches, which led
to OOM kills.  With MADV_COLD added to drain those, OOM kills only
reproduced when the drain_all_stock() work was delayed.  This is the number
of runs with an OOM kill, out of six, with memory.max=50M, 40MB in use and
32 threads faulting in and freeing one page each:

	delay		before	after
	none		0	0
	1ms		1	0
	10ms		4	1
	30ms		6	3
	100ms		6	3

MEMCG_CHARGE_BATCH is left alone, unlike in Waiman Long's patch [2].  It
also sets how often memcg_rstat_updated() and memcg_vmstats_needs_flush()
flush the stats and how calculate_high_delay() scales the memory.high
penalty, and those should not change here.

Not fixed: try_charge_memcg() calls drain_all_stock() once, which only
queues work on the other CPUs, and it can reach mem_cgroup_oom() before
that work has run.  The kills in the "after" column are from this.  352
CPUs can still hold 88MB for one memcg.

Link: https://lore.kernel.org/427fc2b7-34d0-487e-b72c-d5182c6ac6c8@nebius.com [1]
Link: https://lore.kernel.org/20260320204241.1613861-3-longman@redhat.com [2]
Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Closes: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Harry Yoo <harry@kernel.org>
Cc: Waiman Long <longman@redhat.com>
Cc: Anton Kuchin <antonkuchin@nebius.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
---
Testing details
The tests used an emulated 32-CPU powerpc64 guest with 64KB base pages.
The unused charge for one memcg was 126MB before the patch and 6MB
afterwards (a reduction of about 95%).  The theoretical per-memcg
maximum on this guest is 128MB before and 8MB after.
The OOM test used memory.max=50M, with 40MB in use and 32 threads
repeatedly faulting in and freeing one page each.  MADV_COLD was added
to drain the LRU addition batches, to separate the charge stock problem
from the delayed freeing of pages after MADV_DONTNEED.
Six runs were made for each drain delay on each kernel.  The number
of runs with at least one OOM kill was:
        Drain delay     Unpatched       Patched
        none            0/6             0/6
        1ms             1/6             0/6
        10ms            4/6             1/6
        30ms            6/6             3/6
        100ms           6/6             3/6
Page fault, file and TCP performance tests showed no measurable
slowdown in the emulated guest.  These results do not establish the
cost of increased page counter updates on large physical machines.

 mm/memcontrol.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~mm-memcontrol-reduce-premature-oom-kills-on-64k-page-kernels-with-many-cpus
+++ a/mm/memcontrol.c
@@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
  * Watermarks for a charge stock slot, in the spirit of pcp->high and
  * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
  * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
+ *
+ * A slot's charge is in memory.current but is not in use, and every CPU can
+ * hold one for the same memcg. So size the slot in bytes: 256KB, which is
+ * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
+ * zero.
  */
-#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
-#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
+#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
+#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
 
 #define FLUSHING_CACHED_CHARGE	0
 struct memcg_stock_pcp {
@@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
 
 	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock))) {
 		/*
 		 * In case of larger than batch refill or unlikely failure to
@@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
 static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 			    unsigned int nr_pages)
 {
-	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
+	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
 	int nr_retries = MAX_RECLAIM_RETRIES;
 	struct mem_cgroup *mem_over_limit;
 	struct page_counter *counter;
_

