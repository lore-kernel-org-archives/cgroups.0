Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374105;
	b=vfY+jFIUHcQ4Y5JwOKxUlnMgw0qc0SUeZTvdqjU6zmq8WGhUWfg5R8AUJdrlsdTq08ZO
	 8WKYpGpmnB0UDsyd/mJ0C5/R5SYt1Yk4BpXoGtda+eV8IAOEsmN3kBGsAYYY1Qyv+tuE/
	 wHmXzAuMu09qKVBOrNEXFe6vC62BI0Ckj8h3c4LRhM+rrJbnIsZzgSdHKNZ86iL+MjUwJ
	 gfne9yqIJ+zBtccdDggGWBdCVL3IV0hSaq/3s+PKLriNzo9Qw2lId35mkW0bQfPqrqIRS
	 0htf1D8SWdaxXmrzX1moSMyxcf53ySX/gmgByrmhCiEViIE5az+qgKwE1n4qZ1n9Mzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374105;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sw99p3xhZMCpAd8jmyoY+sdcDA9ab+t8DlZYMPA2Jms=;
	b=LlQ9VOH5Zbfum/8FkO9LK5OCqQDXC857PiBGUiUZwRHkYA58yAyCRPcvjjMGQbYNw2fG
	 9VV+aCva0laiXrRB7Aha0uE6B1a1oIdt0DQ6tEgKD6qUat/A2Jfu6O032gm47YSZMR9Kz
	 9dCeZyzeTaDsAfAFOdE1taWcFVI9+zQ0l1vZXXhjYrBJI71WDy2tYSYhao/3+onJtA97a
	 dR9AbDnm5y8EvShwjwXtsP1Wahxu6JKOgvWqtOYUKRFjeO+Dr4AWzkK0T2gjNJe8RaVUI
	 0NW2FA8sSm+6YzKyP+Dz6cidXBbmKQXOnAo3rAQ5Du5L6yfQ49amRYyMw0g51hjQMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMui3Wei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557C5606A31D;
	Tue, 15 Dec 2026 22:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMui3Wei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E851F00936;
	Tue, 15 Dec 2026 22:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374105;
	bh=sw99p3xhZMCpAd8jmyoY+sdcDA9ab+t8DlZYMPA2Jms=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=IMui3Weilr1FBWdDHFVoPix6VVZKzIOgDU1H8DTkXy1ovTUuczRDROToiPJrwoElU
	 nZQNlgOBWcijZvnBLafqJWfMpnvNLuDPojRgXNsXz59F13NlBc0hgZf3vNK5ojJnhi
	 4BlD6YNklDDNjESxtNMvzzjaxC8wA2FiOBZKmNC/4oyFQbUxG8JSB3iJMioJgvvhdu
	 nfb73QL7x3U1Y//EEntHw7XIGyGghWAZwT4m7FMXpXHFvtk39eODOH+BfeMGOXJjgr
	 AeiE5PHKvo1B7dqdBnsRVvUW04M8QLjcDkUGmB8Zvz1SV72N5Dn5ZkZarusHQfL7UQ
	 /JfjYroVyx6tg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id D15ABCE09D8; Tue, 15 Dec 2026 14:35:04 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:04 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <cover.1796614246.git.changfengnan@bytedance.com>
 <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com>
 <20261208092216.GC1809@lst.de>
 <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop>
 <20261211032049.455048-1-changfengnan@bytedance.com>
 <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>
 <20261215090414.1567292-1-changfengnan@bytedance.com>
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
In-Reply-To: <20261215090414.1567292-1-changfengnan@bytedance.com>

On Tue, Dec 15, 2026 at 09:04:14AM +0000, Fengnan Chang wrote:
> Hi Paul,
> 
> On Mon, Dec 14, 2026 at 11:07:41AM -0800, Paul E. McKenney wrote:
> > Fair point!  And I have been wondering whether CONFIG_PREEMPT_RCU should
> > be a choice in kernels built with CONFIG_PREEMPT_DYNAMIC=y, instead of
> > unconditionally forcing CONFIG_PREEMPT_RCU=y in that case.
> 
> That makes sense to me.  Since PREEMPT_LAZY=y with PREEMPT_DYNAMIC=n
> already works with CONFIG_PREEMPT_RCU=n, allowing CONFIG_PREEMPT_RCU to
> be optional under CONFIG_PREEMPT_DYNAMIC=y (while keeping it required
> for PREEMPT_RT) looks like a low-risk, small change with a direct win
> for server deployments that are fine with non-preemptible RCU.

Fair enough, and please see below for an alleged (untested) patch.
As you say, the actual patch is straightforward, but it does increase
RCU's Kconfig space and is also provides another way for users to mess
up their kernel builds.

But if this change helps real users running real workloads, and the
inlining we discuss below (which does not increase RCU's Kconfig space)
does not suffice, we definitely need to look into this.

> > I am surprised that inlining __rcu_read_unlock() would reduce icache
> > misses.
> 
> I haven't compared the disassembly yet, so I'm not sure about the exact
> cause.  One guess is that inlining only lock still leaves out-of-line
> calls to __rcu_read_unlock(), whereas inlining both avoids calling out
> to either function on the fast path and may also reduce some
> caller-saved register spills/reloads around those calls.

Good point on the spills/reloads.

> > These numbers are again for single-CPU kernels, correct?  Do you also get
> > system-level benefits when running your tests in SMP kernels?  Or, for
> > that matter, are you running single-CPU kernels in performance-sensitive
> > production environments?  If so, it might be worth working on inlining
> > preemptible-RCU __rcu_read_lock() and __rcu_read_unlock().  But please
> > see below.
> 
> Sorry for the ambiguity -- all of the tests above were run on SMP
> kernels (CONFIG_SMP=y on a dual-socket Xeon 8457C), and our production
> environments are all SMP as well.  I focused on single-core runs mainly
> because the single NVMe SSD saturates around ~2.62M IOPS, making it hard
> to isolate CPU-side differences with multiple cores on one drive.
> 
> On storage servers with multiple NVMe drives using blk-mq per-CPU queues
> and per-core io_uring workers, cross-CPU sharing on the I/O hot path is
> relatively low, so a few percent of per-core CPU overhead may still
> matter under multi-core load.  If helpful, I can also try to get
> multi-core CPU-bound SMP numbers using multiple drives or null_blk.

Here also, the big question is "will this matter to a real workload
that people actually run?"  Which means that we do need measurements
from real workloads.

So, do people do single-core runs of these NVMe SSD workloads in real
life?  If not, then we need measurements from a real-world setup.

> > Inlining rcu_read_lock() and rcu_read_unlock() for real has proven
> > unattractive in the past due to circular #include dependencies.
> > Failed approaches taken in the past include:
> >
> > 1.	Compute the needed task_struct field offsets at build
> > 	time, and supplying those offsets to __rcu_read_lock() and
> > 	__rcu_read_unlock(), thus avoiding the problematic #include
> > 	of include/linux/sched.h.
> >
> > 2.	Split sched.h into data-structure definitions and other
> > 	definitions, allowing include/linux/rcupdate.h to pull in
> > 	the needed task_struct field definitions without the other
> > 	problematic definitions.
> >
> > 3.	Copy the needed task_struct fields to per-CPU variables, and add
> > 	copying these fields in and out of the task_struct structure to
> > 	the context-switch path.  In some architectures, access to
> > 	per-CPU variables is faster than access to task_struct fields.
> > 	https://lore.kernel.org/all/20191102124559.1135-1-laijs@linux.alibaba.com/
> >
> > 4.	Your ideas here!
> >
> > Thoughts?
> 
> I'm not very familiar with RCU internals or low-level arch details, so
> just a few rough thoughts from looking at the current code:
> 
> - Making CONFIG_PREEMPT_RCU optional under CONFIG_PREEMPT_DYNAMIC=y (as
>   mentioned above) seems like the simplest and safest option for server
>   workloads.
> 
> - For direct inlining, I noticed that include/linux/rcupdate.h already
>   includes <linux/sched.h> since commit 88a90315a99a9 ("rcu: Replace
>   preempt.h with sched.h in include/linux/rcupdate.h"), and
>   migrate_disable()/migrate_enable() also inline their fast paths while
>   keeping the slow path out of line.  I'm not sure if there are still
>   header dependency issues on some architectures, but if direct
>   inlining is viable again (falling back to out-of-line under
>   PROVE_LOCKING, etc.), perhaps wrapping the slow path
>   rcu_read_unlock_special() in a callee-saved thunk similar to
>   preempt_schedule_thunk could also help limit register pressure and
>   code growth on the fast path.

Ah, thank you!  I had missed that change.  This of course allows
__rcu_read_lock() and __rcu_read_unlock() to be implemented as static
inline functions in rcupdate.h, though non-common-case pieces of both
functions must remain in tree_preempt.h:

o	The rcu_state.gp_kthread check in __rcu_read_lock().

o	The rcu_read_unlock_special() function invoked from
	__rcu_read_unlock().

A few other functions would also need to be pulled from tree_preempt.h to
rcupdate.h, including rcu_preempt_read_enter(), rcu_preempt_read_exit(),
and optionally rcu_preempt_depth().  (We don't care so much about
function-call overhead in kernels built with CONFIG_PROVE_LOCKING=y.)

Assuming we get (or already have) hard data justifying this change from
real-world workloads, would you like to implement this?  Or would you
prefer that I do so?

> - As for approach #3, putting the counter in per-CPU (e.g. alongside
>   x86's PER_CPU_CACHE_HOT) looks promising from a fast-path perspective,
>   though I don't know enough about the arch-specific and context-switch
>   trade-offs to judge whether it's worth the complexity -- I'll leave
>   that to the RCU and x86 maintainers.

It would certainly need serious hard data justifying this change.

							Thanx, Paul

> Thanks,
> Fengnan

------------------------------------------------------------------------

diff --git a/kernel/rcu/Kconfig b/kernel/rcu/Kconfig
index b413ac69f3125..870c4bc5ad281 100644
--- a/kernel/rcu/Kconfig
+++ b/kernel/rcu/Kconfig
@@ -17,7 +17,7 @@ config TREE_RCU
 	  smaller systems.
 
 config PREEMPT_RCU
-	bool
+	bool "Force preemptible RCU" if RCU_EXPERT
 	default y if (PREEMPT || PREEMPT_RT || PREEMPT_DYNAMIC)
 	select TREE_RCU
 	help
@@ -27,7 +27,11 @@ config PREEMPT_RCU
 	  is also required.  It also scales down nicely to
 	  smaller systems.
 
-	  Select this option if you are unsure.
+	  Manual control of this Kconfig option allows users to build
+	  kernels with PREEMPT_DYNAMIC, but also with the low-cost RCU
+	  readers from !PREEMPT_RCU.
+
+	  Take the default if you are unsure.
 
 config TINY_RCU
 	bool
