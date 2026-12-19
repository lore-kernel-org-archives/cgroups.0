Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649044;
	b=xnRO43JWIG+2qfNFyYMBzqwS83oFBjSNAF7jwPU+/M4N4nFggGzyxd4+25bkXvCCctai
	 5CDwWDMOWbRTdKyIwF74oANFEWHB/3P8JpDgUwOBjO7wJ5OVcKzUCOK5Os/kC8NL6MrGT
	 rhsvg1ibidMimNJixm07Je23+i6yVTAa8sydk0E8wu9fCfCAak0fUD/CpwcfzsTuzgUdg
	 VrcBdLJe86miAgdVOJ/ud+FgyijR4UZhR2u0kwBS34xHzgtRRND0WVfCG63ULujXjCmfU
	 Mblgy9gOfWYKLctdgLGCvZxdM1PFdGzUbFgOSP1d+NwxS/mIfp/wDnCFUqhvtuLjj9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649044;
	h=DMARC-Filter:DKIM-Signature:Cc:Content-Transfer-Encoding:In-Reply-To:
	 To:Message-Id:Mime-Version:X-Mailer:References:From:Subject:Date:
	 X-Original-From:X-Lms-Return-Path:Content-Type;
	bh=fNvnxrPMCR2zae5dD7QXCbiuhGfScrdVn5lKSeIJ//o=;
	b=cVexNqbueNbs3Q6zIodahJUmfHYcsgzDdZS9c6fuEAI67kN6/mhmnWWk3WhL/tk5HdcQ
	 df+ArN0QpiaAdXDST75bwDX+KRU8PIQYWfM24NO3I1ucXk2MNYBgligNljvtDYyorRVra
	 NPjs0M9awlvVsVpM2TPssqYEwX60mNd0IjqYi3r3Uiq92gZip7gqCPhA2AU+HpcoAXC+U
	 SZY7Wq/I5/2OkwOFKoY13CXgh9mzs2VEA15DwGdKVWRzMT0vkpgrXJcqQWauhQR2HEtJ7
	 G685mKhNV6c+U4Ai+OKnZDZrsJG8EkYk96Gz4A578CQsSoc08SXeth+xZQHdQPpPcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mWr2VU0P;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F5606A331
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 02:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0F5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mWr2VU0P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797649038; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fNvnxrPMCR2zae5dD7QXCbiuhGfScrdVn5lKSeIJ//o=;
 b=mWr2VU0PWmC8tc4jqbpc/gHIoPMD9GngeVgfreaxglOOcYgZf5Ph8Z8KdmEU8+N2j2St7I
 H7A4ns/SxYOIIbKD00/F+nKgnEk5m8zOtujX7+yjUqzrysfhIyf7J8mrXgCUQ+0dA40CwH
 c0L1WQCEk/HGjo10Jq2T/gwrPDVwWrr2Ey2keLuSJ2nB8HsQVWkNchC5sbWUtl64oJ2Kn7
 liCZE3yA7CP2tvHJGyhtUVwlUePBQa39UDYf9qds7bshw4m9uK4r5O+XsW4w74XkcwSp7S
 9TS7LxLnfTBj3dzR/94KACHIp+ue9NIaApKurCozpqeyh7VATdupbVcwgJwkuw==
Cc: "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>, 
	"Tejun Heo" <tj@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, 
	"Christian Brauner" <brauner@kernel.org>, <willy@infradead.org>, 
	<linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<rcu@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: 7bit
In-Reply-To: <99f9a5a5-6359-4705-92d1-2514a733a04d@paulmck-laptop>
To: "Paul E. McKenney" <paulmck@kernel.org>
Message-Id: <20261219025700.1474945-1-changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
References: <20261208092216.GC1809@lst.de> <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop> <20261211032049.455048-1-changfengnan@bytedance.com> <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop> <20261215090414.1567292-1-changfengnan@bytedance.com> <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop> <20261216072454.2659889-1-changfengnan@bytedance.com> <38b31337-edd0-4238-ba81-931d333c09b4@paulmck-laptop> <87655661-0c8f-4783-a71f-3dd1e6e71dd1@paulmck-laptop> <20261218031459.1132752-1-changfengnan@bytedance.com> <99f9a5a5-6359-4705-92d1-2514a733a04d@paulmck-laptop>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
Date: Sat, 19 Dec 2026 02:57:00 +0000
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b25f28d+07ea10+vger.kernel.org+changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8

Hi Paul,

On Fri, Dec 18, 2026 at 10:50:45AM -0800, Paul E. McKenney wrote:
> On Fri, Dec 18, 2026 at 03:14:59AM +0000, Fengnan Chang wrote:
> > Thanks for putting this patch together so quickly!  [...]
>
> Thank you for the speedy testing!  (And if you didn't know better, you
> might think that I wrote my first line of code back in 1973 or something.
> Plus this was an easy change.)

To be honest, the fast turnaround is mostly because I'm using AI tools
to run the builds and tests, and I review and double-check the results
afterward.

> > -- GCC 8.3.0 (same compiler as my earlier v7.4-rc4 email) --
[...]
> Is rcunp paying the price for the sub-word increment and decrement of the
> preempt_count per-CPU variable?  Or is there some other rcunp penalty,
> for example, the preempt_enable() macro's testing of scheduler state?

Neither on this x86_64 config (CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS=y):
checking the rcunp disassembly, rcu_read_lock() compiles to a single
full-width 64-bit "incq %gs:__preempt_count", and rcu_read_unlock() to
"decq %gs:__preempt_count; jne ...; call preempt_schedule_thunk" (since
PREEMPT_NEED_RESCHED is folded inverted into the MSB of __preempt_count,
there is no separate read of scheduler state).

In fact, rcunp still retired fewer instructions/IO than rcuinline on 8/9
cases with gcc 8.3 and 9/9 with gcc 12.2.  On gcc 8.3, rcuinline came out
ahead on IOPS mostly because of code layout / L1i misses (rcunp happened
to take more L1i misses there, whereas on gcc 12.2 it flipped the other
way on raw/SMP).

> > *Per-drive numbers on raw-2c2d-irq-qd256 (nonroot, gcc 8.3):
> >   ssd1 (CPU 30, CPU-bound):  1.519 -> 1.594 (+4.88%) -> 1.572 (+3.48%)
> >   ssd3 (CPU 31, near cap):   1.717 -> 1.740 (+1.29%) -> 1.739 (+1.24%)
>
> Just to make sure that I understand this one, on each line, baseline
> precedes the first "->", rcuinline is between the two instances of "->",
> and rcunp is after the final "->", correct?  If so, the performance
> increase is most notable when CPU is the bottleneck, as one would expect.

Yes, exactly: baseline (c0) -> rcuinline -> rcunp.

> >    One more small thing: on gcc 12.2 x86_64, rcu_preempt_read_enter()
> >    (WRITE_ONCE(..., READ_ONCE(...) + 1)) turns into 3 instructions /
> >    17 bytes (mov; add; mov), while rcu_preempt_read_exit() folds into
> >    one 8-byte "subl $1, 0x4fc(%reg)".  Tightening that up might also
> >    shave off part of the ~160 KiB .text growth.
>
> Huh.  Saving the intermediate result for the return value results in
> smaller code???  Not the strangest thing I have seen, but...
>
> Any specific suggestions for tightening this at the source-code level?
> Or are you instead suggesting that the compilers more aggressively
> optimize this case?

I dug into gcc 12.2's RTL dumps (-fdump-rtl-all) to see what was going
on.  It turns out saving the intermediate variable isn't what makes
rcu_preempt_read_exit() fold -- without the "== 0" check, exit also
emits 3 instructions (mov; sub; mov), and every pure-C READ_ONCE/
WRITE_ONCE variant of enter (temp var, volatile ++, marking only one
side) emits mov; add; mov.

What actually happens in gcc 12.2:
1. READ_ONCE()/WRITE_ONCE() lower to volatile mem/v, so gcc's combine
   pass refuses to fold load+add/sub+store into a memory RMW for both
   enter and exit.
2. In __rcu_read_unlock(), the immediately following "== 0" test lets
   the cmpelim pass attach a CCZ compare to the sub, and x86's
   peephole2 pass then folds that CC-setting load+sub+store (even on
   mem/v) into a single "subl $1, 0x4fc(%reg)".
3. rcu_preempt_read_enter() has no compare on the result, so cmpelim
   doesn't attach CC output and peephole2 never fires.  (Even on exit,
   the fold is somewhat fragile: in vmlinux, ~314 of ~3,450 inlined
   unlock sites still stayed as mov/sub/mov, mostly when gcc
   rematerialized %gs:current_task into two different registers for the
   load and store.)

So at the source level, keeping the marked accesses from commit
5fcb3a5f04ee ("rcu: Mark accesses to ->rcu_read_lock_nesting") rules out
plain C "++" (or data_race(++)).  The only clean source-level way I
found to fold enter on x86 without losing single-CPU atomicity /
tearing protection is an optional arch override using inline asm, e.g.
on x86 (falling back to READ_ONCE/WRITE_ONCE under KCSAN/KASAN/KMSAN):

    asm_inline volatile("incl %0" : "+m" (current->rcu_read_lock_nesting));

(similar to arch/x86/include/asm/atomic.h's arch_atomic_inc() without
LOCK_PREFIX, and matching local_inc() / percpu_add_op() using inc).

To see whether it is actually worth the arch glue, I tested it on the
same v7.4-rc5 gcc 12.2 config (together with dropping
__no_caller_saved_registers, which is 0 B on .text; 0 compiler/objtool
warnings):

  vmlinux (gcc 12.2)     .text (bytes)    delta vs c0        vmlinux Total
  c0                     17,521,544       -                  32,144,589
  rcuinline              17,685,512       +163,968 (+0.94%)  32,291,943
  rcuinline + x86 incl   17,656,840       +135,296 (+0.77%)  32,263,103

That saves 28,672 B (-28.0 KiB, ~17.5% of the inline .text growth;
-28.2 KiB total), turning all 2,832 inlined rcu_preempt_read_enter()
sites in vmlinux from 15-19 B (mov; add; mov, clobbering a scratch reg)
into a single 6-8 B "incl 0x4fc(%reg)" (e.g., bio_associate_blkg drops
from 462 B to 428 B vs 390 B baseline, and bio_associate_blkg_from_css
from 1,261 B to 1,193 B).

Interestingly, trying the same idea on rcu_preempt_read_exit() with
"decl" + "=@cce" actually made code size worse on an 8-object test
(-950 B vs -1,676 B for incl-only, with mm/memory.o growing +144 B):
because the single asm_inline lowered the estimated cost of the unlock
block in GIMPLE, gcc's jump-threading (threadfull1) duplicated a single
unlock across incoming paths (e.g., 5 decl copies vs 3 subl copies in
bio_associate_blkg), and on identical unlock tails the asm volatile also
inhibits cross-jumping/tail-merging.  So leaving exit in C is better.

Whether ~28 KiB on x86_64 is worth an optional arch hook vs keeping
rcupdate.h 100% arch-independent (since RISC archs need load-add-store
anyway) is up to you -- I'm fine either way.

> > 3) static inline vs static __always_inline on __rcu_read_unlock():
[...]
> Very well, I am making both __rcu_read_lock() and __rcu_read_unlock()
> __always_inline.

One catch I noticed when testing this: the outer rcu_read_unlock()
wrapper in include/linux/rcupdate.h is still plain "static inline"
(unlike rcu_read_lock(), which is already "static __always_inline").
With only __rcu_read_unlock() marked __always_inline, gcc 12.2 just
moved the same 8 duplicate 47 B out-of-line copies up to
rcu_read_unlock() (still leaving 64 out-of-line calls in vmlinux,
including hot fault paths like do_wp_page / do_anonymous_page /
do_swap_page).  So rcu_read_unlock() will need __always_inline too.

Happy to test your updated patch whenever you're ready.  Enjoy your
holidays, and no rush at all!

Thanks,
Fengnan
