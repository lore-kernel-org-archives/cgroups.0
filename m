Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275262;
	b=sxHetBf1eaRTZ6aynZuK6a+EYeHcJi1o/ecljQbsy+pxH0P5+7B6z4wQ1L3hT2CN9gld
	 P+EaiJQJAvyt+QRnD1iJogGY33ssC4sEpPKjbFttyVAkqQPpFGgPxRecgog6VD4mFkFqm
	 PkvIVGmawiaTUTYSqOq/AiVKFoTRUCahSjYGksV/sQ7sG6aCyXNPacEeVe4RQih6A1wfp
	 3kL2Vqovh1Udst+rjw9iJjdOP564Zndt08j6/aCklf1bH2YGhTNDACioY2VILcAcviHFF
	 4pohn12gX3zFmGw8sOoq3URlOkWG0BwSBQ9wrMD+s18zNeQHsMcuwa8u07KU2AXyKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275262;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=008Zsu6NB25X8IutEsNy7e0sqNRA/Mn3MIMIaI6eAdI=;
	b=oG/H0qkmLRHudKwotfYLNLFCRcSsTJO2561ipdTLqjlFoPfq5fTOLYDYpdcwyez8BRgT
	 XmYhFA9bQArWP0mIeyiqy1+/KOHfwWDQXIiuoL+E8j/RhmU3oHsR5BWmeIHmm7B3GQrkW
	 t1QqqXb07Bp1BKmFNxLoncR0bns1MaqSqYeM4rTzWWrUDRUc/8ndM7GCEijAPFlC7ymkW
	 bn9sWwm+YKk1hXiDruFIl2WK3Pktr/QqhC5HB4MHOyCBFR5ru/uyySuMbg4gkHEF83xdZ
	 q132SErHKOwtFfcir34/M94hCob09pMKylkDaHZxSaO8ezedRGFJsgibxHWYGowj+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVuMmtTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40468606A31D;
	Mon, 14 Dec 2026 19:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVuMmtTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185B41F01564;
	Mon, 14 Dec 2026 19:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275262;
	bh=008Zsu6NB25X8IutEsNy7e0sqNRA/Mn3MIMIaI6eAdI=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=TVuMmtTm6Q0cJnN7TkccjUyn7OHl7U63c4T+8u57XLBB8zNRUfGso2LQlkFlWwstD
	 iQfU8PoyJYYyNikK/LhJWbeK1IKL3LrvB5jCRaaox+oWU1vT982DfrkYrkQN2EgC9y
	 jVuN0kXK34WRXnRh3DQu/wwf6QuV6P+bGa0YP8K53OjOOXA+y+2E30qctT8z4KWRVG
	 V/NNbY91Z4rZqJHWpa6uvvWhQ7k20m4F1LO+yoAU4JTQhQeJhkA41CkxwG0IGjwmEH
	 UmE1JOEK9BNuBaTqnpDM+rrGvaiwC09z8NLIPP/kdvxWD3LaQlMBdPzxPsB6mtGEca
	 fD01+wMORcBPA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id C5E7ECE08E8; Mon, 14 Dec 2026 11:07:41 -0800 (PST)
Date: Mon, 14 Dec 2026 11:07:41 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <cover.1796614246.git.changfengnan@bytedance.com>
 <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
 <20261208092216.GC1809@lst.de>
 <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop>
 <20261211032049.455048-1-changfengnan@bytedance.com>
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
In-Reply-To: <20261211032049.455048-1-changfengnan@bytedance.com>

On Fri, Dec 11, 2026 at 03:20:49AM +0000, Fengnan Chang wrote:
> Hi Paul, Christoph,
> 
> On Tue, Dec 08, 2026 at 02:27:33PM -0800, Paul E. McKenney wrote:
> > This appears to be preemptible RCU, and non-preemptible RCU, for example,
> > that used in a CONFIG_PREEMPT_LAZY=y kernel, should be significantly
> > cheaper.  (It would be even cheaper in a CONFIG_PREEMPT_NONE=y kernel,
> > but these are not quite as readily available as they used to be.)
> 
> One detail worth pointing out: the v7.4-rc4 baseline kernel already had
> CONFIG_PREEMPT_LAZY=y enabled.  However, because CONFIG_PREEMPT_DYNAMIC=y
> is enabled by default on x86_64, kernel/rcu/Kconfig still selects
> CONFIG_PREEMPT_RCU=y ("default y if (PREEMPT || PREEMPT_RT ||
> PREEMPT_DYNAMIC)").  So a default PREEMPT_LAZY + PREEMPT_DYNAMIC build
> still pays the out-of-line __rcu_read_lock() / __rcu_read_unlock() cost.

Fair point!  And I have been wondering whether CONFIG_PREEMPT_RCU should
be a choice in kernels built with CONFIG_PREEMPT_DYNAMIC=y, instead of
unconditionally forcing CONFIG_PREEMPT_RCU=y in that case.

> > According to the parent post [1], the above numbers are percentages
> > of cycles according to perf.  In the past, perf measurements showing
> > large overheads in __rcu_read_lock() and __rcu_read_unlock() have been
> > false positives.  But things might be different this time, and the ratios
> > between the __rcu_read_lock() and __rcu_read_unlock() percent-cycles are
> > not implausible.  Especially given that this appears to be a UP benchmark.
> >
> > So I put together a macro version of rcu_read_lock() in the patch
> > below, which is imaginatively named rcu_read_lock_inlined().  The
> > include/linux/sched.h header file must be included in any file that
> > invokes this macro, so this is just an experiment, not something that
> > could reasonably be upstreamed.
> >
> > But if using rcu_read_lock_inlined() shows system-level performance
> > improvement (not just perf percentages!), especially if it does so in an
> > SMP benchmark, it might be worth looking into the contortions that have
> > been posted in the past to reduce the overhead of both __rcu_read_lock()
> > and __rcu_read_unlock().
> 
> I tested this on unmodified v7.4-rc4 with four kernels to check the
> end-to-end impact:
> 
> - c0 (baseline): v7.4-rc4 with CONFIG_PREEMPT_LAZY=y and
>   CONFIG_PREEMPT_DYNAMIC=y (CONFIG_PREEMPT_RCU=y).
> - rculock: c0 + your rcu_read_lock_inlined() macro wired into the hot I/O
>   call sites (block/blk-cgroup.c, block/blk-core.c, block/blk.h,
>   block/blk-mq.h, include/linux/percpu-refcount.h, include/linux/cgroup.h,
>   io_uring/{io_uring.h,io_uring.c,tw.c,wait.c}, and lib/xarray.c).  Exact
>   same .config as c0.
> - rcuboth: rculock + a symmetric rcu_read_unlock_inlined() macro (inline
>   decrement of current->rcu_read_lock_nesting, calling an exported
>   rcu_read_unlock_special() only when nesting hits 0 and
>   unlikely(current->rcu_read_unlock_special.s) is non-zero) wired into the
>   same call sites.  Exact same .config as c0.
> - rcunp (non-preemptible RCU control): unmodified v7.4-rc4 with only
>   CONFIG_PREEMPT_DYNAMIC disabled while keeping CONFIG_PREEMPT_LAZY=y
>   (the only .config delta vs c0 is -CONFIG_PREEMPT_DYNAMIC and
>   -CONFIG_PREEMPT_RCU).
> 
> Test setup: 2x Xeon Platinum 8457C, gcc 8.3, single raw Solidigm NVMe SSD
> (NUMA node 0), t/io_uring 4K random reads (fixed files/buffers, cgroup
> v2).  All four kernels were booted twice in forward and reverse order
> (8 kexec boots total), with 3 x 8s IOPS runs and a 4s perf stat window
> per case per boot, plus perf record -F 4999 on the forward pass.
> 
> Single-core CPU-bound IOPS (average of 2 boots, vs c0; boot-to-boot
> variance between forward and reverse passes was 0.0-0.7%):
> 
> Case                    c0 (MIOPS)   rculock         rcuboth         rcunp
> 1c-poll-qd512 root        2.674      2.685 (+0.44%)  2.710 (+1.37%)  2.728 (+2.02%)
> 1c-poll-qd512 nonroot     2.590      2.618 (+1.06%)  2.669 (+3.02%)  2.694 (+4.00%)
> 1c-irq-qd256  root        1.320      1.320 (+0.00%)  1.340 (+1.52%)  1.350 (+2.27%)
> 1c-irq-qd256  nonroot     1.278      1.285 (+0.55%)  1.310 (+2.50%)  1.320 (+3.31%)
> 
> perf stat per-I/O counters (average of 2 boots; bm/IO = branch-misses/IO,
> ic-miss/IO = L1-icache-load-misses/IO):
> 
> Case                  kernel   cyc/IO (d)   insn/IO (d)  IPC   br/IO (d)  bm/IO ic-miss/IO (d)
> 1c-poll-qd512 root    c0       1146         4066         3.55   808       2.24   6.62
>                       rculock  1138 ( -8)   4048 ( -18)  3.56   801 ( -6) 2.18   6.08 (-0.54)
>                       rcuboth  1128 (-18)   3984 ( -82)  3.53   794 (-14) 2.24   6.03 (-0.59)
>                       rcunp    1121 (-25)   3934 (-132)  3.51   786 (-21) 2.34   5.85 (-0.77)
> 
> 1c-poll-qd512 nonroot c0       1186         4284         3.61   852       1.92   6.24
>                       rculock  1164 (-22)   4236 ( -48)  3.64   838 (-14) 1.98   5.87 (-0.37)
>                       rcuboth  1144 (-41)   4126 (-158)  3.60   826 (-26) 2.13   6.12 (-0.12)
>                       rcunp    1135 (-50)   4062 (-222)  3.58   817 (-36) 2.23   5.69 (-0.55)
> 
> 1c-irq-qd256 root     c0       2344         4610         1.97   902       1.92  23.40
>                       rculock  2344 (  0)   4576 ( -34)  1.95   892 (-10) 2.00  27.29 (+3.89)
>                       rcuboth  2318 (-27)   4492 (-118)  1.94   884 (-18) 2.02  22.98 (-0.42)
>                       rcunp    2292 (-52)   4428 (-182)  1.93   873 (-29) 2.01  20.80 (-2.59)
> 
> 1c-irq-qd256 nonroot  c0       2420         4818         1.99   945       1.92  25.80
>                       rculock  2406 (-14)   4772 ( -47)  1.98   931 (-14) 1.99  28.53 (+2.73)
>                       rcuboth  2362 (-58)   4643 (-176)  1.97   917 (-28) 2.02  24.07 (-1.73)
>                       rcunp    2344 (-76)   4572 (-246)  1.95   906 (-38) 2.01  22.21 (-3.59)
> 
> 2c-irq-qd256 nonroot* c0       2712         4887         1.80   958       2.00  27.41
>                       rculock  2726 (+14)   4828 ( -58)  1.77   942 (-16) 2.05  30.95 (+3.54)
>                       rcuboth  2740 (+27)   4690 (-197)  1.71   926 (-32) 2.06  25.50 (-1.91)
>                       rcunp    2672 (-41)   4622 (-264)  1.73   916 (-42) 2.06  23.76 (-3.66)
> 
> 4c-irq-qd128 nonroot* c0       4236         5604         1.32  1110       3.09  65.42
>                       rculock  4232 ( -4)   5548 ( -55)  1.31  1096 (-15) 3.10  65.18 (-0.24)
>                       rcuboth  4230 ( -6)   5412 (-192)  1.28  1080 (-30) 3.12  61.91 (-3.51)
>                       rcunp    4222 (-15)   5338 (-266)  1.26  1069 (-42) 3.12  63.43 (-1.99)
> 
> perf report symbol breakdown (nonroot, self % of cycles, forward boot):
> 
> 1c-poll-qd512 nonroot             c0      rculock  rcuboth  rcunp
>   __rcu_read_lock                 1.24%   0.15%    0.25%      -
>   __rcu_read_unlock               2.39%   2.39%    0.21%      -
>   blk_mq_submit_bio               4.61%   4.73%    4.59%    4.89%
>   blk_mq_end_request_batch        4.26%   4.53%    4.73%    4.70%
>   blkdev_direct_IO                2.34%   2.47%    2.49%    2.64%
>   bio_associate_blkg              1.27%   1.11%    1.08%    1.11%
>   bio_associate_blkg_from_css     1.04%   1.04%    1.00%    0.98%
> 
> 1c-irq-qd256 nonroot              c0      rculock  rcuboth  rcunp
>   __rcu_read_lock                 2.07%   0.16%    0.15%      -
>   __rcu_read_unlock               2.25%   2.11%    0.10%      -
>   io_req_local_work_add           3.50%   4.77%    4.53%    5.02%
>   blk_mq_submit_bio               4.18%   3.84%    3.87%    3.98%
>   blk_mq_end_request_batch        2.94%   3.04%    3.17%    3.21%
>   bio_associate_blkg              1.24%   1.06%    0.96%    1.14%
>   bio_associate_blkg_from_css     0.79%   1.04%    0.72%    0.92%
> 
> Observations:
> 
> - Inlining rcu_read_lock() alone (rculock) yields modest end-to-end
>   gains: +0.4% to +1.1% on polled, and +0.0% to +0.6% on IRQ.  Even
>   though ~90% of __rcu_read_lock samples disappeared and instructions/IO
>   dropped by 18-48 (branches/IO by 6-14), L1-icache-load-misses/IO on the
>   IRQ path increased (+3.89 root / +2.73 nonroot on 1c, +3.54 on 2c),
>   offsetting much of the win.  Also, io_req_local_work_add rose from
>   3.50% to 4.77%, showing that part of the nesting update cost simply
>   moved into the caller.

Understood, more inlining means larger code size, which (usually) turns
into higher icache misses.

> - Most of the PREEMPT_RCU reader overhead is in __rcu_read_unlock().
>   Inlining both lock and unlock (rcuboth) roughly triples the gain to
>   +1.4% to +3.0% IOPS (-82 to -176 insn/IO, -18 to -58 cycles/IO), with
>   L1 icache misses returning slightly below baseline (-0.1 to -1.7/IO).
>   So the perf percentages on this workload reflect real end-to-end cost
>   rather than a false positive, with unlock accounting for roughly
>   two-thirds of it.

I am surprised that inlining __rcu_read_unlock() would reduce icache
misses.

> - Disabling PREEMPT_RCU (rcunp) gives the largest improvement: +2.0% to
>   +4.0% IOPS (-132 to -246 insn/IO) and the lowest L1 icache misses on
>   the IRQ path (-2.6 to -3.6/IO).  It covers the remaining kernel-wide
>   call sites and avoids loading current or checking
>   rcu_read_unlock_special via smaller per-CPU preempt_count operations.

Agreed, non-preemptible RCU readers are going to be faster.  The cost is
of course degraded real-time latencies, and this cost is happily paid
in most datacenter installations.  Not so much in latency-sensitive
deployments.

> - Regarding SMP (* above): on this single Solidigm SSD, 2c-irq-qd256
>   (~2.3M IOPS) and 4c-irq-qd128 (~2.62M IOPS) show the same per-I/O
>   instruction reductions as single-core (2c nonroot: -58 / -197 / -264;
>   4c nonroot: -55 / -192 / -266), but because the single drive saturates
>   around ~2.62M IOPS (and 2c already saw 2-3% boot-to-boot variance on
>   c0 itself near the drive ceiling), these single-disk runs cannot
>   isolate CPU-bound SMP IOPS scaling.

And SMP workloads are usually much less sensitive to instruction overhead
for other reasons, perhaps most notably communications cache misses.

> > Or, as you say, to be a bit less aggressive about using rcu_read_lock()
> > and rcu_read_unlock() where they are not absolutely needed.  Especially
> > given that there are lockdep checks for being in an RCU reader.
> 
> Agreed.  As long as PREEMPT_DYNAMIC=y remains the default and pulls in
> PREEMPT_RCU=y, the real system-level cost of RCU readers on a hot
> single-core I/O path is around 2-4%, mostly in __rcu_read_unlock().  Any
> effort to reduce PREEMPT_RCU reader call overhead would need to cover
> both __rcu_read_lock() and __rcu_read_unlock() to see meaningful
> end-to-end gains; in the meantime, avoiding unnecessary nested RCU read
> sections in per-I/O hot paths remains directly worthwhile.

These numbers are again for single-CPU kernels, correct?  Do you also get
system-level benefits when running your tests in SMP kernels?  Or, for
that matter, are you running single-CPU kernels in performance-sensitive
production environments?  If so, it might be worth working on inlining
preemptible-RCU __rcu_read_lock() and __rcu_read_unlock().  But please
see below.

There was a time when rcu_read_lock() and rcu_read_unlock() really were
zero cost, but that time ended once there were enough device drivers
using RCU that we had to worry about the compiler re-ordering faulting
accesses into RCU read-side critical sections.

In the short term, agreed, removing unnecessary layers of rcu_read_lock()
could be beneficial.  Keeping in mind that some situations are not
unnecessary due to shared code.

Inlining rcu_read_lock() and rcu_read_unlock() for real has proven
unattractive in the past due to circular #include dependencies.
Failed approaches taken in the past include:

1.	Compute the needed task_struct field offsets at build
	time, and supplying those offsets to __rcu_read_lock() and
	__rcu_read_unlock(), thus avoiding the problematic #include
	of include/linux/sched.h.

2.	Split sched.h into data-structure definitions and other
	definitions, allowing include/linux/rcupdate.h to pull in
	the needed task_struct field definitions without the other
	problematic definitions.

3.	Copy the needed task_struct fields to per-CPU variables, and add
	copying these fields in and out of the task_struct structure to
	the context-switch path.  In some architectures, access to
	per-CPU variables is faster than access to task_struct fields.
	https://lore.kernel.org/all/20191102124559.1135-1-laijs@linux.alibaba.com/

4.	Your ideas here!

Thoughts?

							Thanx, Paul
