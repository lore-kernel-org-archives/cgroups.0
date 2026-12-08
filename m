Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768854;
	b=mTE06YTsgq8wbcQ/D0BUhE/OPkM63gsShqL7bXc3A9EHLu7RADUzE1mQBUPVEfSNWg2R
	 TPHrks0qAxwTfUCwXDMQIWefKOlAiTH56s1JtsGiYWNtN4kVzU3MjJL+8r3dG0qLZmcut
	 1I9vNp4yl0eKvI6OjbAYqwmjUR3iYUhHTW5a7pmiyD+4FQwn+DNq52ek/bRodBExqqDuG
	 zkXCDwV9+6c6WHG2rCVC8/aTTpg/pibX3eUq5XxTouFgg0vHUScXyyP4/DEmV//Ks5zDU
	 wwen9WoUVJ9K6j3h2aP5ar/iFIluiD/sI5M6vijmHZfOQYd0e4wd2dIi88mCDfTmnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768854;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dGytZJNjhtDuGG6YwebXZfqY6TsNHqdmDuurK0/ffPc=;
	b=iUr+wYeBNEPs/CsIidKGnB+LDgft9t1bWlcJPaE8ReElUc69Ph4DoOubXzBiqtTVhrpe
	 XPnGAcT2p2l9PKs/BiYF84It3rQJkUeJBapE10/p9/Ph9zO+bQTHMyvhepBqwmiPIHJuz
	 dT0RG/Eyc1FAoi/P0oZ4gXW/LoRlksP9XY0QYDstmxGOfFI1smwDpAVArbR3WMDa4scGX
	 dUGGw/W0gEw5vwvqjSS8DmjBb4Z2oMASvFd5BVFGN+Qs6ZXOPHEINY9NypOgcFOkCFNMW
	 Lp3N+zVsvbQUq2Q95QORwIDKjO1+0sK0CMgKe3U3BJ+LkrGRsNB2Dbiv2ygdAvDkDaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btU1ej8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DB9606A31D;
	Tue,  8 Dec 2026 22:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btU1ej8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430501F00A04;
	Tue,  8 Dec 2026 22:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768854;
	bh=dGytZJNjhtDuGG6YwebXZfqY6TsNHqdmDuurK0/ffPc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=btU1ej8aZwIHb/jp3Y1wfJDL4vSfpOHOz66E0NIHXX+TEmdzfcbQa4UN30tMlNufP
	 VK/ik2ivSQt65ZZnU11EzrS4Zw1P8pZ8PXde+VZ4SH+QW+CfevTlTQPnS7nnyZqZ0n
	 Gpbr8Ej/xi7NKNhBnwRRflEcQBM4QBFp90XSadXIixTxwEiaBIHlPfxPgfMC7mbi/l
	 84pMM1GsBqq7DQoIWg7PrPmh/UyB1toxWrqiX7iKHMMu3NupwV8aIu7BVzTGtsezZz
	 QsQutvSp/vw6DHruaa0II7d58gIZKQiNE8LFzepH/YRmPZ7gxybhny/O1ZwXsGW6PL
	 MguqSucyYN5Rw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id ED524CE0503; Tue,  8 Dec 2026 14:27:33 -0800 (PST)
Date: Tue, 8 Dec 2026 14:27:33 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Fengnan Chang <changfengnan@bytedance.com>,
	Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	rcu@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <cover.1796614246.git.changfengnan@bytedance.com>
 <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
 <20261208092216.GC1809@lst.de>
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
In-Reply-To: <20261208092216.GC1809@lst.de>

On Tue, Dec 08, 2026 at 10:22:16AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 06:16:44AM +0000, Fengnan Chang wrote:
> >   __rcu_read_unlock            2.59 -> 1.25    2.65 -> 1.23
> >   __rcu_read_lock              1.34 -> 0.62    1.32 -> 0.51
> >   bio_associate_blkg           1.16 -> 1.10    1.17 -> 1.01
> >   bio_associate_blkg_from_css  1.11 -> -       0.97 -> -
> > 
> >                                        root cgroup
> >                                    v1              v2
> >   __rcu_read_unlock            1.57 -> 1.24    1.49 -> 1.26
> >   __rcu_read_lock              0.82 -> 0.56    0.78 -> 0.53
> >   bio_associate_blkg           0.65 -> 0.85    0.61 -> 0.95
> >   bio_associate_blkg_from_css  0.85 -> -       0.85 -> -
> 
> Somewhat tangential:  I'm surprised the rcu reader overhead shows up
> so much.  So far the party line was that an extra rcu critical section
> doesn't really matter, which is why e.g, a lot of the xarray callers
> add their own rcu critical section around xarray lookup plus grabbing
> a reference without an optimized version of xa_load that doesn't add
> an extra nested criticial section.  Maybe that's actually not a good
> assumption and we should look more into optimizing the spread of
> RCU critical sections?

Of course, RCU readers are low cost, but they are not free.  ;-)

This appears to be preemptible RCU, and non-preemptible RCU, for example,
that used in a CONFIG_PREEMPT_LAZY=y kernel, should be significantly
cheaper.  (It would be even cheaper in a CONFIG_PREEMPT_NONE=y kernel,
but these are not quite as readily available as they used to be.)

According to the parent post [1], the above numbers are percentages
of cycles according to perf.  In the past, perf measurements showing
large overheads in __rcu_read_lock() and __rcu_read_unlock() have been
false positives.  But things might be different this time, and the ratios
between the __rcu_read_lock() and __rcu_read_unlock() percent-cycles are
not implausible.  Especially given that this appears to be a UP benchmark.

So I put together a macro version of rcu_read_lock() in the patch
below, which is imaginatively named rcu_read_lock_inlined().  The
include/linux/sched.h header file must be included in any file that
invokes this macro, so this is just an experiment, not something that
could reasonably be upstreamed.

But if using rcu_read_lock_inlined() shows system-level performance
improvement (not just perf percentages!), especially if it does so in an
SMP benchmark, it might be worth looking into the contortions that have
been posted in the past to reduce the overhead of both __rcu_read_lock()
and __rcu_read_unlock().

Or, as you say, to be a bit less aggressive about using rcu_read_lock()
and rcu_read_unlock() where they are not absolutely needed.  Especially
given that there are lockdep checks for being in an RCU reader.

							Thanx, Paul

[1] https://lore.kernel.org/all/7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com/

------------------------------------------------------------------------

commit 917f477cef461568d0db63674d43cb41a65c2b7c
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Tue Dec 8 14:13:52 2026 -0800

    EXP rcu: Create inline rcu_read_lock_inlined() macro
    
    Not for mainline, only to assess overhead of function call in
    rcu_read_lock().
    
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index e498e21172da5..b925602b66d8d 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -88,6 +88,18 @@ static inline bool same_state_synchronize_rcu(unsigned long oldstate1, unsigned
 
 #ifdef CONFIG_PREEMPT_RCU
 
+// Experimental inlineable variant of rcu_read_lock().
+// Use only where the task_struct structure definition is visible.
+#define rcu_read_lock_inlined() do { \
+	WRITE_ONCE(current->rcu_read_lock_nesting, READ_ONCE(current->rcu_read_lock_nesting) + 1); \
+	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) \
+		WARN_ON_ONCE(rcu_preempt_depth() > (INT_MAX / 2)); /* @@@ */ \
+	barrier();	/* critical section after entry code. */ \
+	__acquire_shared(RCU); \
+	rcu_lock_acquire(&rcu_lock_map); \
+	RCU_LOCKDEP_WARN(!rcu_is_watching(), "rcu_read_lock() used illegally while idle"); \
+} while (0)
+
 void __rcu_read_lock(void);
 void __rcu_read_unlock(void);
 
@@ -107,6 +119,9 @@ void __rcu_read_unlock(void);
 void rcu_read_unlock_strict(void);
 #endif
 
+/* Experimental inlineable variant of rcu_read_lock(). */
+#define rcu_read_lock_inlined() rcu_read_lock()
+
 static inline void __rcu_read_lock(void)
 {
 	preempt_disable();
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 68565d2ba6a0e..c27d13222f383 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -481,7 +481,7 @@ static int torture_readlock_not_held(void)
 
 static int rcu_torture_read_lock(void)
 {
-	rcu_read_lock();
+	rcu_read_lock_inlined();
 	return 0;
 }
 
