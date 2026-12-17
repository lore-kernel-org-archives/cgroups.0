Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476257;
	b=KQYe/0zAmccoRZ93hGp8OYCWQ1C/SspbOjbMQg6jUJAxABV1EcvM4zzdhvCsjhVHIAvF
	 5ZGZDkcI7jgAu5NSrjTVTS053XO8Z6RK7lRaR/9xN/72AfCK4HuXPp5pioFoALWxs4QSa
	 WnwZhiMp1f6gwhInYXN8AO5i6pyKZ8+c9cfti/rgMIlGGz3Ks+pGvqZY/U1jS2FXmh4sg
	 ETzXJzj0kaGgpl5FPJz+BOjmkQiL6r3zbqJ9ka1Qi1KBUIZxbG9I9r6zMz1jCb3CZ9PvO
	 RHpbC8FlGw+borVQflkY/YKbnfOUImgT5z2mdMNzu6wWNVPIEepWRC2T/Z1kGnquYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476257;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=aCl8KCMrNZU/Rra9Z2rwNg8dQNdfbItJEJ7336RBfbU=;
	b=DlrtwymIrqBvYnpEOUbkZpPmlSUCuVrcAYVtHW6NsjUSj6IQCnekDQTTI5+aQxF9094s
	 jyPgjerZ+84C91Yant0o+OHIjT+iGRETRZJBrU6mCBkISWYiPDL43NOW+FQdbpGzq+4EV
	 FJX6CMwXU8EACkw7FTgXeJFhaqLpqRS0VnvS9go6TqsGCyJhW0C7gl3O1gRi57t12rT+K
	 B97lp2bCldG0z5y0liju+1t6Cp2K7srgkRqGUEbzklS3rEkpQkvnceUfpuZtUYT2JqCIa
	 fOdndxHbACGX1fmD9uVIyuGtrg0+ccOGkQeRhg58DnkX6xgyXwbhRZNJhuVtbgic+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4pFCE0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAC8606A31D;
	Thu, 17 Dec 2026 02:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4pFCE0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499891F00936;
	Thu, 17 Dec 2026 02:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476257;
	bh=aCl8KCMrNZU/Rra9Z2rwNg8dQNdfbItJEJ7336RBfbU=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=g4pFCE0g8uLw8hf0sjKrHjUHpaEs818524I7wbG9gUC74UGXIZq+FA1SQj1dQsGiW
	 SDJmJyHtgTWivyv5xMPuoMYYa2F9XIH1dl3ABU/EJ4VJOIYqLRTcaXhWkg+0+FUzLl
	 sIEljq3gMUHv0yMrBJLHixdDVN76Q/8EHkrP5e7R+NM6UpptjaM/mqSmF0oeGh10oc
	 c9HBFWfCtBix2hvsPxYA5N1DBlyGIj5FKlusK4e/uw6l/c0inZahdd48R6GnRrS7Fx
	 0hnd1TyrclTLZSFIdhrya8MXHNDVcMXWiSGlcJmNnMYE23uCmsyogc2thvnms7M7fS
	 gfPZm/L0h0PTw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id B75ADCE10D6; Wed, 16 Dec 2026 18:57:36 -0800 (PST)
Date: Wed, 16 Dec 2026 18:57:36 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <87655661-0c8f-4783-a71f-3dd1e6e71dd1@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <cover.1796614246.git.changfengnan@bytedance.com>
 <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
 <20261208092216.GC1809@lst.de>
 <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop>
 <20261211032049.455048-1-changfengnan@bytedance.com>
 <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>
 <20261215090414.1567292-1-changfengnan@bytedance.com>
 <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop>
 <20261216072454.2659889-1-changfengnan@bytedance.com>
 <38b31337-edd0-4238-ba81-931d333c09b4@paulmck-laptop>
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
In-Reply-To: <38b31337-edd0-4238-ba81-931d333c09b4@paulmck-laptop>

On Wed, Dec 16, 2026 at 10:03:32AM -0800, Paul E. McKenney wrote:
> On Wed, Dec 16, 2026 at 07:24:54AM +0000, Fengnan Chang wrote:
> > Hi Paul,
> > 
> > On Tue, Dec 15, 2026 at 02:35:04PM -0800, Paul E. McKenney wrote:
> > > On Tue, Dec 15, 2026 at 09:04:14AM +0000, Fengnan Chang wrote:
> > > > That makes sense to me.  Since PREEMPT_LAZY=y with PREEMPT_DYNAMIC=n
> > > > already works with CONFIG_PREEMPT_RCU=n, allowing CONFIG_PREEMPT_RCU to
> > > > be optional under CONFIG_PREEMPT_DYNAMIC=y (while keeping it required
> > > > for PREEMPT_RT) looks like a low-risk, small change with a direct win
> > > > for server deployments that are fine with non-preemptible RCU.
> > >
> > > Fair enough, and please see below for an alleged (untested) patch.
> > > As you say, the actual patch is straightforward, but it does increase
> > > RCU's Kconfig space and is also provides another way for users to mess
> > > up their kernel builds.
> > >
> > > But if this change helps real users running real workloads, and the
> > > inlining we discuss below (which does not increase RCU's Kconfig space)
> > > does not suffice, we definitely need to look into this.
> > 
> > Agreed -- improving the default PREEMPT_RCU fast path via inlining
> > avoids adding another Kconfig combination, so it makes sense to look
> > at that first.
> > 
> > One small note on the Kconfig diff below in case it is needed later:
> > since PREEMPT_RT does not currently "select PREEMPT_RCU", exposing
> > PREEMPT_RCU with just "if RCU_EXPERT" would allow disabling it under
> > PREEMPT_RT=y && RCU_EXPERT=y.  It would likely need
> > "if RCU_EXPERT && !PREEMPT_RT" (or having PREEMPT_RT select
> > PREEMPT_RCU).
> 
> Good catch, thank you!
> 
> In addition, PREEMPT_LAZY needs special handling, so please see the
> updated patch below.  I am getting a bit concerned about the amount of
> hair on this simple change.  ;-)
> 
> > > > On storage servers with multiple NVMe drives using blk-mq per-CPU queues
> > > > and per-core io_uring workers, cross-CPU sharing on the I/O hot path is
> > > > relatively low, so a few percent of per-core CPU overhead may still
> > > > matter under multi-core load.  If helpful, I can also try to get
> > > > multi-core CPU-bound SMP numbers using multiple drives or null_blk.
> > >
> > > Here also, the big question is "will this matter to a real workload
> > > that people actually run?"  Which means that we do need measurements
> > > from real workloads.
> > >
> > > So, do people do single-core runs of these NVMe SSD workloads in real
> > > life?  If not, then we need measurements from a real-world setup.
> > 
> > Yes, we do run that pattern in production: a common setup in our
> > storage servers is one dedicated I/O thread per NVMe drive, pinned to
> > a single CPU core.  So the per-core I/O hot path overhead directly
> > translates to per-drive IOPS / CPU efficiency in real deployments,
> > even though the overall server is an SMP system with multiple drives.
> 
> OK, so this is real.  I was afraid of that.  ;-)
> 
> > > Assuming we get (or already have) hard data justifying this change from
> > > real-world workloads, would you like to implement this?  Or would you
> > > prefer that I do so?
> > 
> > I'm not familiar enough with RCU internals and I have other work on my
> > plate at the moment, so I would prefer that you implement it.  If you
> > put together a patch (or prototype) for inlining __rcu_read_lock() and
> > __rcu_read_unlock(), I'd be happy to test it on our NVMe storage
> > workloads and report back the end-to-end numbers.  If needed, I can
> > also run tests closer to real-world storage workloads rather than just
> > raw t/io_uring.
> 
> I will put something together, and I thank you very much in advance
> for the testing.  I am thinking of using __no_caller_saved_registers
> for any called functions in order to reduce code size due to inlining.
> Or do the barrier() calls make that pointless?

And here is a lightly tested patch that inlines preemptible RCU readers.

Thoughts?

							Thanx, Paul

------------------------------------------------------------------------

commit c834e2ed6918efd5fca0f780aa8b255e3f20f65e
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Wed Dec 16 11:16:35 2026 -0800

    rcu: Inline PREEMPT_RCU __rcu_read_lock() and __rcu_read_unlock()
    
    This commit moves __rcu_read_lock() and __rcu_read_unlock() and related
    functions from kernel/rcu/tree_plugin.h to include/linux/rcupdate.h so
    that they can be static inline functions.  This also entails creation
    of a __rcu_read_lock_strict() function that is called in kernels built
    with CONFIG_RCU_STRICT_GRACE_PERIOD=y to check the private gp_kthread
    field in the rcu_state structure.
    
    The rcu_read_unlock_special() is now exported, and, to minimize
    size of the now-inlined __rcu_read_unlock() function, marked
    __no_caller_saved_registers.
    
    Many thanks to Lai Jiangshan and Fengnan Chang for paving the way towards
    this destination.
    
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
    Cc: Lai Jiangshan <jiangshanlai@gmail.com>
    Cc: Fengnan Chang <changfengnan@bytedance.com>

diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index f715f7d276c88..92b63ef8d1b83 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -88,16 +88,74 @@ static inline bool same_state_synchronize_rcu(unsigned long oldstate1, unsigned
 
 #ifdef CONFIG_PREEMPT_RCU
 
-void __rcu_read_lock(void);
-void __rcu_read_unlock(void);
+/* limit value for ->rcu_read_lock_nesting. */
+#define RCU_NEST_PMAX (INT_MAX / 2)
+
+static inline void rcu_preempt_read_enter(void)
+{
+	WRITE_ONCE(current->rcu_read_lock_nesting, READ_ONCE(current->rcu_read_lock_nesting) + 1);
+}
+
+static inline int rcu_preempt_read_exit(void)
+{
+	int ret = READ_ONCE(current->rcu_read_lock_nesting) - 1;
+
+	WRITE_ONCE(current->rcu_read_lock_nesting, ret);
+	return ret;
+}
 
 /*
- * Defined as a macro as it is a very low level header included from
- * areas that don't even know about current.  This gives the rcu_read_lock()
- * nesting depth, but makes sense only if CONFIG_PREEMPT_RCU -- in other
- * types of kernel builds, the rcu_read_lock() nesting depth is unknowable.
+ * This gives the rcu_read_lock() nesting depth, but makes sense
+ * only if CONFIG_PREEMPT_RCU -- in other types of kernel builds, the
+ * rcu_read_lock() nesting depth is unknowable.
  */
-#define rcu_preempt_depth() READ_ONCE(current->rcu_read_lock_nesting)
+static inline int rcu_preempt_depth(void)
+{
+	return READ_ONCE(current->rcu_read_lock_nesting);
+}
+
+void __rcu_read_lock_strict(void);
+
+/*
+ * Preemptible RCU implementation for rcu_read_lock().
+ * Just increment ->rcu_read_lock_nesting, shared state will be updated
+ * if we block.
+ */
+static inline void __rcu_read_lock(void)
+{
+	rcu_preempt_read_enter();
+	if (IS_ENABLED(CONFIG_PROVE_LOCKING))
+		WARN_ON_ONCE(rcu_preempt_depth() > RCU_NEST_PMAX);
+	if (IS_ENABLED(CONFIG_RCU_STRICT_GRACE_PERIOD))
+		__rcu_read_lock_strict();
+	barrier();  /* critical section after entry code. */
+}
+
+void __no_caller_saved_registers rcu_read_unlock_special(struct task_struct *t);
+
+/*
+ * Preemptible RCU implementation for rcu_read_unlock().
+ * Decrement ->rcu_read_lock_nesting.  If the result is zero (outermost
+ * rcu_read_unlock()) and ->rcu_read_unlock_special is non-zero, then
+ * invoke rcu_read_unlock_special() to clean up after a context switch
+ * in an RCU read-side critical section and other special cases.
+ */
+static inline void __rcu_read_unlock(void)
+{
+	struct task_struct *t = current;
+
+	barrier();  // critical section before exit code.
+	if (rcu_preempt_read_exit() == 0) {
+		barrier();  // critical-section exit before .s check.
+		if (unlikely(READ_ONCE(t->rcu_read_unlock_special.s)))
+			rcu_read_unlock_special(t);
+	}
+	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) {
+		int rrln = rcu_preempt_depth();
+
+		WARN_ON_ONCE(rrln < 0 || rrln > RCU_NEST_PMAX);
+	}
+}
 
 #else /* #ifdef CONFIG_PREEMPT_RCU */
 
diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
index 4f3acbf080c4d..472bdd0ccecde 100644
--- a/kernel/rcu/tree_plugin.h
+++ b/kernel/rcu/tree_plugin.h
@@ -112,7 +112,6 @@ static void __init rcu_bootup_announce_oddness(void)
 #ifdef CONFIG_PREEMPT_RCU
 
 static void rcu_report_exp_rnp(struct rcu_node *rnp, bool wake);
-static void rcu_read_unlock_special(struct task_struct *t);
 
 /*
  * Tell them what RCU they are running.
@@ -381,67 +380,17 @@ static int rcu_preempt_blocked_readers_cgp(struct rcu_node *rnp)
 	return READ_ONCE(rnp->gp_tasks) != NULL;
 }
 
-/* limit value for ->rcu_read_lock_nesting. */
-#define RCU_NEST_PMAX (INT_MAX / 2)
-
-static void rcu_preempt_read_enter(void)
-{
-	WRITE_ONCE(current->rcu_read_lock_nesting, READ_ONCE(current->rcu_read_lock_nesting) + 1);
-}
-
-static int rcu_preempt_read_exit(void)
-{
-	int ret = READ_ONCE(current->rcu_read_lock_nesting) - 1;
-
-	WRITE_ONCE(current->rcu_read_lock_nesting, ret);
-	return ret;
-}
-
 static void rcu_preempt_depth_set(int val)
 {
 	WRITE_ONCE(current->rcu_read_lock_nesting, val);
 }
 
-/*
- * Preemptible RCU implementation for rcu_read_lock().
- * Just increment ->rcu_read_lock_nesting, shared state will be updated
- * if we block.
- */
-void __rcu_read_lock(void)
+void __rcu_read_lock_strict(void)
 {
-	rcu_preempt_read_enter();
-	if (IS_ENABLED(CONFIG_PROVE_LOCKING))
-		WARN_ON_ONCE(rcu_preempt_depth() > RCU_NEST_PMAX);
-	if (IS_ENABLED(CONFIG_RCU_STRICT_GRACE_PERIOD) && rcu_state.gp_kthread)
+	if (rcu_state.gp_kthread)
 		WRITE_ONCE(current->rcu_read_unlock_special.b.need_qs, true);
-	barrier();  /* critical section after entry code. */
-}
-EXPORT_SYMBOL_GPL(__rcu_read_lock);
-
-/*
- * Preemptible RCU implementation for rcu_read_unlock().
- * Decrement ->rcu_read_lock_nesting.  If the result is zero (outermost
- * rcu_read_unlock()) and ->rcu_read_unlock_special is non-zero, then
- * invoke rcu_read_unlock_special() to clean up after a context switch
- * in an RCU read-side critical section and other special cases.
- */
-void __rcu_read_unlock(void)
-{
-	struct task_struct *t = current;
-
-	barrier();  // critical section before exit code.
-	if (rcu_preempt_read_exit() == 0) {
-		barrier();  // critical-section exit before .s check.
-		if (unlikely(READ_ONCE(t->rcu_read_unlock_special.s)))
-			rcu_read_unlock_special(t);
-	}
-	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) {
-		int rrln = rcu_preempt_depth();
-
-		WARN_ON_ONCE(rrln < 0 || rrln > RCU_NEST_PMAX);
-	}
 }
-EXPORT_SYMBOL_GPL(__rcu_read_unlock);
+EXPORT_SYMBOL_GPL(__rcu_read_lock_strict);
 
 /*
  * Advance a ->blkd_tasks-list pointer to the next entry, instead
@@ -746,7 +695,7 @@ static notrace bool rcu_unlock_needs_exp_handling(struct task_struct *t,
  * notify RCU core processing or task having blocked during the RCU
  * read-side critical section.
  */
-static notrace void rcu_read_unlock_special(struct task_struct *t)
+notrace void __no_caller_saved_registers rcu_read_unlock_special(struct task_struct *t)
 {
 	unsigned long flags;
 	bool irqs_were_disabled;
@@ -795,6 +744,7 @@ static notrace void rcu_read_unlock_special(struct task_struct *t)
 	}
 	rcu_preempt_deferred_qs_irqrestore(t, flags);
 }
+EXPORT_SYMBOL_GPL(rcu_read_unlock_special);
 
 /*
  * Check that the list of blocked tasks for the newly completed grace
