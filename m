Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619846;
	b=PAgMPzKW+Y4B9Ijqwf8iXeppswxDAuzjDimqxyAawd4OWZknPnrc3waC8FKYphXxTQCp
	 NT3WRkMniwFwviNUUFm2BrBoX7HAliPpKsHChhMg2RRYwR1P+gyaUbJWsOH3DwGc0nHe0
	 C3mOJ0L5K1rgJDBjM9Mr52kgUdUKISjZLDVXe69PaH2Y5AoR/Oe4gEz786s6olKldi6xW
	 mpVTYWz4RMziSht64a0WGDS3rdLzhMSXF5z+EV49kxp55Lqjmhr/wecIEuCqSAOz4O76Q
	 0GOxOsLegWHR4CFS4tVTf8wOEdIliFZVWIZJvvcrKVSx3TZQnZSMu9UmI4f36t5tTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619846;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1oIvegtGdM/ivmUtIhngKR1kjRYmAihtggW75XOZUGo=;
	b=OG+w1mzm7TPdecMOwe5cpYGUMky8liSY5Oc5gPHdJwDS0G76GDcBXxa33AN4PXlNjme4
	 fXn5G7WzxkrS9ZVtlB8xpT+HIS/+3BrQlmjEP3pi7dDoVDoyHtWOZPfHWZCk0BqUR5eJ+
	 Z9bcMHyiaAyqj1pI0GhxnLB+7iQUtWSZCiUbJmetiCKCHZ2SWwk1nZnB7YbkPB8b5vYvJ
	 3iHFz5aj+UbKoqGsBcbuJK7QCB+7BtboQyy3vquUffTk7Xf3XdrHDtEFIMsk/yXF5E80U
	 qBBuUl7c3oK3e8DVrZ71XU8tIFwt8VjItTUAQGiUKTANCn2L/6B1pdKSt5p3DrrabVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZWHJjin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00315606A32D;
	Fri, 18 Dec 2026 18:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZWHJjin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9867E1F000D9;
	Fri, 18 Dec 2026 18:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619845;
	bh=1oIvegtGdM/ivmUtIhngKR1kjRYmAihtggW75XOZUGo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=NZWHJjinPeOzaFt8erT5KKSygQRSo/65bQ7RTaa0nG1G/kN6A+C9Qrzs//8kmX8qv
	 oz7iZZeYJ+uLYYTsv4Jt5wwe897ZkwPcUQAnW0Qsn4Sx8yYiTux4f//SgzRh0ynIrf
	 srqmpMzPkaHZnLfJHOwIUS+1St6L/0HprCd2tF0MfV3VgcomlUNnatNfz/jXaaQavC
	 lstf5b6tZBfNRCEOb6ppBGT7UvECHRGyFjJ17TPcvM4xEXHJwJyoYXe6c3q/szswSd
	 tlIIoZqkjLHjPhoq7/qvyoC1pAq20yRnfz4M/gAaG89mEWt/pOnmM6jMzrxQE2bQgy
	 Zaih/K5/uSZSQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 462EBCE1207; Fri, 18 Dec 2026 10:50:45 -0800 (PST)
Date: Fri, 18 Dec 2026 10:50:45 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <99f9a5a5-6359-4705-92d1-2514a733a04d@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208092216.GC1809@lst.de>
 <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop>
 <20261211032049.455048-1-changfengnan@bytedance.com>
 <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>
 <20261215090414.1567292-1-changfengnan@bytedance.com>
 <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop>
 <20261216072454.2659889-1-changfengnan@bytedance.com>
 <38b31337-edd0-4238-ba81-931d333c09b4@paulmck-laptop>
 <87655661-0c8f-4783-a71f-3dd1e6e71dd1@paulmck-laptop>
 <20261218031459.1132752-1-changfengnan@bytedance.com>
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
In-Reply-To: <20261218031459.1132752-1-changfengnan@bytedance.com>

On Fri, Dec 18, 2026 at 03:14:59AM +0000, Fengnan Chang wrote:
> Hi Paul,
> 
> Thanks for putting this patch together so quickly!  I tried it out on
> v7.4-rc5 (just needed a one-line context tweak on
> rcu_read_unlock_special(), since v7.4-rc5 doesn't have notrace there
> yet) with both gcc 8.3 (same compiler as my earlier v7.4-rc4 email) and
> gcc 12.2.

Thank you for the speedy testing!  (And if you didn't know better, you
might think that I wrote my first line of code back in 1973 or something.
Plus this was an easy change.)

> Just to be clear up front: this is only one NVMe I/O-heavy benchmark on
> a single x86_64 box, so we'll definitely need more testing across other
> workloads, configs, and architectures before drawing broad conclusions.

Partial information earlier is a good thing.  Especially given that I
may be a bit slow to respond over the next two weeks.

> === Test setup and numbers ===
> 
> For both gcc 8.3.0 and gcc 12.2.0 (x86_64, CONFIG_DEBUG_INFO_NONE=y,
> CONFIG_FRAME_POINTER=y, CONFIG_PREEMPT_LAZY=y,
> CONFIG_PREEMPT_DYNAMIC=y), I compared three kernels:
> 
> - c0: stock v7.4-rc5 (CONFIG_PREEMPT_RCU=y)
> - rcuinline: c0 + your inline patch (exact same .config)
> - rcunp: stock v7.4-rc5 with CONFIG_PREEMPT_DYNAMIC=n while keeping
>   CONFIG_PREEMPT_LAZY=y (only difference vs c0 is -PREEMPT_DYNAMIC and
>   -PREEMPT_RCU)
> 
> Machine & workload: 2x Xeon Platinum 8457C, cgroup v2 (+io on),
> t/io_uring 4K random reads (fixed files/buffers) on NUMA node 0 NVMe
> drives:
> - ssd1: raw polled/IRQ and XFS polled/IRQ (CPU 30)
> - ssd2: same Solidigm SSD as in my earlier email, raw IRQ (CPU 30)
> - raw-2c2d-irq: 2 pinned cores x 2 drives running together (ssd1 on
>   CPU 30 + ssd3 on CPU 31, matching our 1-thread-per-drive setup)
> 
> I booted each kernel twice via kexec in forward and reverse order (6
> boots per compiler, 3 x 5s runs + a 5s perf stat window per case per
> boot, plus perf record on the first pass; 0 dmesg errors).  I computed
> IOPS directly from /sys/block/<dev>/stat so we don't lose precision to
> t/io_uring's 0.01M rounding (all single-drive numbers stayed within
> 0.005M of t/io_uring's output).
> 
> -- GCC 8.3.0 (same compiler as my earlier v7.4-rc4 email) --
> 
> IOPS (2-boot average, vs c0; boot-to-boot variation 0.00-0.96% on 8/9
> cases, 1.76% on xfs-irq rcunp):
> 
> Case                           c0 (MIOPS)   rcuinline         rcunp
> ssd1-raw-1c-poll-qd512 root      2.667      2.874 ( +7.77%)   2.828 (+6.06%)
> ssd1-raw-1c-poll-qd512 nonroot   2.503      2.773 (+10.80%)   2.681 (+7.12%)
> ssd1-raw-1c-irq-qd256 root       1.624      1.661 ( +2.25%)   1.651 (+1.60%)
> ssd1-raw-1c-irq-qd256 nonroot    1.563      1.629 ( +4.21%)   1.608 (+2.87%)
> ssd2-raw-1c-irq-qd256 root       1.321      1.345 ( +1.81%)   1.342 (+1.59%)
> ssd2-raw-1c-irq-qd256 nonroot    1.277      1.321 ( +3.45%)   1.317 (+3.15%)
> raw-2c2d-irq-qd256 nonroot*      3.237      3.333 ( +2.98%)   3.311 (+2.29%)
> xfs-1c-poll-qd512 nonroot        1.828      1.933 ( +5.70%)   1.934 (+5.79%)
> xfs-1c-irq-qd256 nonroot         1.127      1.185 ( +5.07%)   1.175 (+4.23%)

OK, so CONFIG_PREEMPT_RCU=y rcu_read_{,un}lock() is as fast or maybe
even a bit faster than that of CONFIG_PREEMPT_RCU=n on your setup.
Which suggests that we don't really need my experimental commit
allowing CONFIG_PREEMPT_RCU to be set manually for kernels built with
CONFIG_PREEMPT_LAZY=y.  So I will drop it.  Happy to avoid documenting
that one!

So why not just get rid of CONFIG_PREEMPT_RCU=n?  Because there is
great benefit to having non-preemptible RCU readers on systems that have
sufficient memory, but are not well-endowed with it.  Which covers more
systems than it used to, given recent increases in memory prices.

Is rcunp paying the price for the sub-word increment and decrement of the
preempt_count per-CPU variable?  Or is there some other rcunp penalty,
for example, the preempt_enable() macro's testing of scheduler state?

> *Per-drive numbers on raw-2c2d-irq-qd256 (nonroot, gcc 8.3):
>   ssd1 (CPU 30, CPU-bound):  1.519 -> 1.594 (+4.88%) -> 1.572 (+3.48%)
>   ssd3 (CPU 31, near cap):   1.717 -> 1.740 (+1.29%) -> 1.739 (+1.24%)

Just to make sure that I understand this one, on each line, baseline
precedes the first "->", rcuinline is between the two instances of "->",
and rcunp is after the final "->", correct?  If so, the performance
increase is most notable when CPU is the bottleneck, as one would expect.

> perf stat per-I/O counters (gcc 8.3, 2-boot average; ic-miss =
> L1-icache-load-misses):
> 
> Case                           kernel     cyc/IO (d)      insn/IO (d)     IPC   br/IO (d)     ic-miss (d)
> ssd1-raw-1c-poll-qd512 root    c0         1151.3          4371.7          3.80   857.8         7.86
>                                rcuinline  1079.4 ( -71.9) 4185.4 (-186.3) 3.88   822.7 (-35.1) 5.72 ( -2.14)
>                                rcunp      1097.4 ( -53.9) 4227.8 (-143.9) 3.85   834.4 (-23.4) 4.84 ( -3.02)
> 
> ssd1-raw-1c-poll-qd512 nonroot c0         1237.5          4606.1          3.72   905.2        13.45
>                                rcuinline  1119.6 (-117.9) 4417.2 (-188.9) 3.95   871.7 (-33.5) 6.21 ( -7.24)
>                                rcunp      1160.1 ( -77.4) 4377.6 (-228.5) 3.77   868.7 (-36.5) 10.18 ( -3.27)
> 
> ssd1-raw-1c-irq-qd256 root     c0         1906.8          4598.0          2.41   893.5        26.71
>                                rcuinline  1862.1 ( -44.7) 4468.9 (-129.1) 2.40   869.9 (-23.6) 28.65 ( +1.94)
>                                rcunp      1874.2 ( -32.6) 4419.2 (-178.8) 2.36   865.3 (-28.2) 32.93 ( +6.22)
> 
> ssd1-raw-1c-irq-qd256 nonroot  c0         1981.4          4803.1          2.42   935.8        34.07
>                                rcuinline  1899.3 ( -82.1) 4610.1 (-193.0) 2.43   902.0 (-33.8) 30.89 ( -3.18)
>                                rcunp      1923.9 ( -57.5) 4549.9 (-253.2) 2.36   896.2 (-39.6) 41.39 ( +7.32)
> 
> ssd2-raw-1c-irq-qd256 root     c0         2341.6          4617.0          1.97   903.7        19.30
>                                rcuinline  2302.0 ( -39.6) 4484.4 (-132.6) 1.95   879.4 (-24.3) 22.96 ( +3.66)
>                                rcunp      2303.4 ( -38.2) 4432.3 (-184.7) 1.92   874.3 (-29.4) 22.69 ( +3.39)
> 
> ssd2-raw-1c-irq-qd256 nonroot  c0         2423.4          4833.1          1.99   948.0        21.70
>                                rcuinline  2345.4 ( -78.0) 4629.6 (-203.5) 1.97   912.1 (-35.9) 24.48 ( +2.78)
>                                rcunp      2351.3 ( -72.1) 4569.2 (-263.9) 1.94   906.4 (-41.6) 25.80 ( +4.10)
> 
> raw-2c2d-irq-qd256 nonroot     c0         1915.7          4143.9          2.16   803.5        32.37
>                                rcuinline  1851.4 ( -64.3) 4026.2 (-117.7) 2.17   783.7 (-19.8) 30.52 ( -1.85)
>                                rcunp      1863.7 ( -52.0) 3981.4 (-162.5) 2.14   779.4 (-24.1) 37.75 ( +5.38)
> 
> xfs-1c-poll-qd512 nonroot      c0         1693.2          5694.2          3.36  1102.6        37.56
>                                rcuinline  1601.8 ( -91.4) 5507.7 (-186.5) 3.44  1069.4 (-33.2) 12.75 (-24.81)
>                                rcunp      1601.7 ( -91.5) 5456.2 (-238.0) 3.41  1064.3 (-38.3) 23.97 (-13.59)
> 
> xfs-1c-irq-qd256 nonroot       c0         2746.3          6030.3          2.20  1160.2       100.97
>                                rcuinline  2615.6 (-130.7) 5818.0 (-212.3) 2.22  1122.7 (-37.5) 89.92 (-11.05)
>                                rcunp      2637.1 (-109.2) 5758.3 (-272.0) 2.18  1117.1 (-43.1) 95.52 ( -5.45)
> 
> -- GCC 12.2.0 comparison (same box, same 6-boot test) --
> 
> GCC 12.2 generates tighter code for out-of-line __rcu_read_unlock()
> (shrink-wrapping the frame pointer and folding the decrement into one
> subl/jne), so baseline PREEMPT_RCU costs less to begin with (~2.4-2.8%
> in perf report vs ~3.4-5.0% on gcc 8.3).  Boot-to-boot variation was
> 0.01-0.97% across all 9 cases (one caveat on the gcc 12.2 run: perf stat
> counters had a uniform ~2.1% offset from ~105 ms of perf startup/exit
> time, which I fixed in the gcc 8.3 run above using perf's time_running):
> 
> Case                           c0 (MIOPS)   rcuinline        rcunp           insn/IO (in/np)   ic-miss (in/np)
> ssd1-raw-1c-poll-qd512 root      2.719      +1.62%           +3.71%          -44.7 /  -91.8    +3.99 / -0.86
> ssd1-raw-1c-poll-qd512 nonroot   2.582      +4.18%           +6.60%          -85.4 / -152.3    +4.03 / -0.65
> ssd1-raw-1c-irq-qd256 root       1.614      +1.82%           +2.64%          -59.8 / -112.8    +2.24 / -9.83
> ssd1-raw-1c-irq-qd256 nonroot    1.563      +3.03%           +4.06%          -90.4 / -159.5    +2.27 / -9.15
> ssd2-raw-1c-irq-qd256 root       1.333      +0.43%           +1.55%          -59.6 / -113.4    +6.82 / -5.30
> ssd2-raw-1c-irq-qd256 nonroot    1.288      +1.80%           +3.42%          -99.5 / -171.2    +7.51 / -4.75
> raw-2c2d-irq-qd256 nonroot*      3.247      +1.85%           +2.20%          -51.5 /  -97.4    +7.13 / -2.85
> xfs-1c-poll-qd512 nonroot        1.849      +6.44%           +5.94%          -97.9 / -155.1    -5.06 / -4.97
> xfs-1c-irq-qd256 nonroot         1.141      +4.27%           +4.09%         -101.8 / -170.5    -5.76 / -3.62
> 
> (*gcc 12.2 2c2d per-drive: ssd1 1.517 -> 1.564 [+3.14%] -> 1.573 [+3.75%];
>  ssd3 1.731 -> 1.743 [+0.72%] -> 1.745 [+0.83%].)

And here, rcunp to wins compared to rcuinline, but XFS goes the other way.

> In perf report (nonroot), __rcu_read_lock() and __rcu_read_unlock()
> dropped to 0% in every case on both compilers.
> 
> What stood out from these runs:
> 
> - Both compilers show steady wins: rcuinline sped up all 9 cases on
>   both gcc 8.3 and gcc 12.2 (including the 2-core/2-drive run).  On the
>   non-polled IRQ cases, it gets back ~72-78% of !PREEMPT_RCU's
>   instruction savings on gcc 8.3 (118-212 vs 163-272 insn/IO) and
>   ~53-60% on gcc 12.2 (52-102 vs 97-171 insn/IO).
> 
> - End-to-end IOPS vs !PREEMPT_RCU moves around quite a bit with code
>   layout and L1 icache misses:
>   - On gcc 8.3, rcuinline actually matched or beat rcunp on 8/9 cases,
>     mostly because its L1 icache misses were lower than rcunp on most
>     cases (even hitting +10.8% on ssd1-poll nonroot where icache misses
>     dropped -7.2/IO, well above the ~3.8% direct RCU share in perf).
>   - On gcc 12.2, the opposite happened on raw/SMP: rcuinline bumped up
>     L1 icache misses (+2.2 to +7.5/IO) while rcunp lowered them (-0.7
>     to -9.8/IO), so rcunp stayed ahead on raw/SMP while rcuinline
>     matched or edged past rcunp on XFS (where icache misses went down).
>   - So the solid, compiler-independent part is the instruction drop
>     (~50-78% of !PREEMPT_RCU depending on compiler), and keeping the
>     inlined code small really helps avoid L1i/layout swings.

Very good, still suggests removing __no_caller_saved_registers and
dropping the Kconfig patch.

> === Code size and a few things I noticed in the patch ===
> 
> vmlinux ELF sizes (size -A; x86_64, 0 warnings on both compilers):
> 
>   gcc 8.3.0                 .text (bytes)      delta vs base        __bug_table      vmlinux Total
>   c0                        17,370,120         -                    160,080          32,110,061
>   rcuinline                 17,529,992         +159,872 (+0.92%)    160,000          32,254,329 (+140.9 KiB vs c0)
>   rcuinline (no nocsr)      17,529,992         +159,872 (0 B vs in) 160,000          32,254,337 (+8 B vs in)
>   rcunp                     17,398,856          +28,736 (+0.17%)    159,568          32,117,986 (+7.7 KiB vs c0)
>   c0 (PROVE_LOCKING=y)      19,160,616         -                    255,072          46,143,048
>   rcuinline (PROVE_LOCKING) 19,398,248         +237,632 (+1.24%)    341,920 (+34.0%) 46,442,207 (+292.1 KiB vs c0)
> 
>   gcc 12.2.0                .text (bytes)      delta vs base        __bug_table      vmlinux Total
>   c0                        17,521,544         -                    170,528          32,144,589
>   rcuinline                 17,685,512         +163,968 (+0.94%)    170,512          32,291,943 (+143.9 KiB vs c0)
>   rcuinline (no nocsr)      17,685,512         +163,968 (0 B vs in) 170,512          32,291,951 (+8 B vs in)
>   rcunp                     17,550,280          +28,736 (+0.16%)    169,936          32,158,342 (+13.4 KiB vs c0)
>   c0 (PROVE_LOCKING=y)      19,193,512         -                    268,896          46,025,907
>   rcuinline (PROVE_LOCKING) 19,447,464         +253,952 (+1.32%)    349,328 (+29.9%) 46,346,814 (+313.4 KiB vs c0)
> 
> A few things that jumped out when looking at the generated code (same
> on both gcc 8.3 and gcc 12.2):
> 
> 1) __no_caller_saved_registers vs barrier():
>    barrier() only tells the compiler about memory, not registers, so
>    barrier() isn't what's getting in the way.  The real catch is that
>    gcc (both 8.3 and 12.2) only uses __no_caller_saved_registers on the
>    callee side (rcu_read_unlock_special); callers still follow the
>    normal C ABI and spill registers just like a regular call.
> 
>    When I rebuilt without __no_caller_saved_registers, vmlinux .text
>    didn't change by a single byte on either compiler: 2,720 of 2,721 .o
>    files on gcc 8.3 (and 2,661 of 2,662 on gcc 12.2) had bit-identical
>    .text, and only kernel/rcu/tree.o changed (rcu_read_unlock_special
>    418 B vs 457 B on gcc 8.3, 407 B vs 417 B on gcc 12.2, plus +8 B in
>    .return_sites).  To actually avoid caller spills and shrink the
>    inlined unlock path on x86 under gcc, we'd probably need an inline
>    asm call to a callee-saved thunk (taking void and reading current
>    inside the slow path), like preempt_schedule_thunk in
>    arch/x86/include/asm/preempt.h or
>    scripts/gcc-plugins/stackleak_plugin.c.

I am going to take the lazy way out and suggest that this is a job that
the compiler should be doing, perhaps with some attribute as a hint.
If there is a strong need for it, I am happy to consider a patch.
But this cannot be the only section of inlined code that would benefit
from this sort of compiler support!

>    One more small thing: on gcc 12.2 x86_64, rcu_preempt_read_enter()
>    (WRITE_ONCE(..., READ_ONCE(...) + 1)) turns into 3 instructions /
>    17 bytes (mov; add; mov), while rcu_preempt_read_exit() folds into
>    one 8-byte "subl $1, 0x4fc(%reg)".  Tightening that up might also
>    shave off part of the ~160 KiB .text growth.

Huh.  Saving the intermediate result for the return value results in
smaller code???  Not the strangest thing I have seen, but...

Any specific suggestions for tightening this at the source-code level?
Or are you instead suggesting that the compilers more aggressively
optimize this case?

> 2) CONFIG_PROVE_LOCKING=y bloat:
>    Inlining the two WARN_ON_ONCE() checks adds +232 to +248 KiB to
>    .text and +78.5 to +84.8 KiB (+30-34%) to __bug_table (+292 to
>    +313 KiB total).  It's probably better to keep __rcu_read_lock() and
>    __rcu_read_unlock() out of line when CONFIG_PROVE_LOCKING (or
>    CONFIG_RCU_STRICT_GRACE_PERIOD) is turned on.

Or put those checks into an unconditionally external function, sort of
like __rcu_read_lock_strict() in the current patch's __rcu_read_lock().
Except that I am not all that worried about code size when
CONFIG_PROVE_LOCKING or CONFIG_RCU_STRICT_GRACE_PERIOD are enabled.

> 3) static inline vs static __always_inline on __rcu_read_unlock():
>    With plain static inline, gcc didn't always inline
>    __rcu_read_unlock(): it emitted duplicate 47-48 B out-of-line
>    static copies in 15 built-in .o files on gcc 8.3 (including hot ones
>    like kernel/sched/fair.o, kernel/bpf/hashtab.o, mm/memory.o,
>    mm/huge_memory.o, net/ipv6/route.o, lib/iov_iter.o) and 8 built-in
>    .o files on gcc 12.2, plus modules (btrfs.ko with 7-8 copies,
>    bnxt_en, nf_tables).  Switching it to static __always_inline (when
>    not out of line for PROVE_LOCKING) would match rcu_read_lock().

Very well, I am making both __rcu_read_lock() and __rcu_read_unlock()
__always_inline.

> 4) Your updated Kconfig patch in the follow-up email
>    (<6c6ddd3a-e3f5-4127-9b34-01e39a4bd052@paulmck-laptop>):
>    "if RCU_EXPERT && !PREEMPT_RT && PREEMPT_LAZY" with the original
>    "default y if (PREEMPT || PREEMPT_RT || PREEMPT_DYNAMIC)" fixes the
>    default-off issue and looks clean to me.  Looking at both gcc 8.3
>    and gcc 12.2, polishing the inline path feels cleaner than adding
>    another Kconfig knob, though again this is just one NVMe test and
>    we'll need more testing on other workloads too.

I have this one marked "EXP", as in "experimental" and will drop it
unless someone comes up with a good reason for it.

Again, thank you for your testing!

							Thanx, Paul
