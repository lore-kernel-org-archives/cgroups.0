Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444212;
	b=bG/oL8iGcWT/lJ0Zwws91hI0AFxd+DJ0lWvg6EDw8C48nK0AnVo+03hWSNeQbJkUfCdH
	 85caYmMiF1F9qF0JTtJXq5R3e0zn4d3Gk8GPsTw6b4rUvDorvJHcXaHOUUC2xVJJMUKGq
	 6ZYWptCI1bK9jj4uRJ8IoZ5CuOC1fBt0ytCsQz6ImVFmiCmCJ81MIlvN8RUAMmAUTi44u
	 QoAeTrViDWdzv15Msa8HZJP1S+SZmtGTb5A7tLQCOsnmBIFORrmPX1D1CeJmlyye6rgBT
	 OC8POMcb6l6pNEnryggSmLdtNxw4NgrNeNNbPAddVvOmoYEnQEj9LA/lZ+aVhYK7AbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444212;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=r3zJAa7XyqIt5ThvaMyC7XNzxGB1zxddiKAj5il1Vlo=;
	b=keFJ9pt93rje4PVt/Y9GPEWdeuk5mfhnhGLaLGnTXNg98LEK+qQruH10YosUyvND79AQ
	 o2wQRLQEtnayK/dRHUwBrMtS5seDCjoUSI9YOncJeY+gPbaC53yOJxTHIMXo3pw3CyP7z
	 onzEoAMbXYe2k4Zy1xrYQc9a/G73w9qud5uxJWpwU1OEkwa5MATvA6v3LdRrP79EJcfSm
	 iSsY8dM1u9ztBbTPGPT6TyrJmoIkRErk92UdnSf+n/AEFwkHIppOsjeJ/oWUcMRbT04O0
	 W+QfnvipVs7DXDFv3I+AWajA7Ge4ikdQ9d9uVSPTAcgwNJNT2sfKdcIbX2XFVpFijEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl6h8Wc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5FE606A333;
	Wed, 16 Dec 2026 18:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl6h8Wc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7701F01562;
	Wed, 16 Dec 2026 18:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444212;
	bh=r3zJAa7XyqIt5ThvaMyC7XNzxGB1zxddiKAj5il1Vlo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Jl6h8Wc6MtxZP/j7zCo49Z26RvHG5j20TRb+u4GSlBYzSnzUktEO2/JMD6rgbeP1q
	 NJlRNjxxm/aI+6b9TwFWDqXQWsTclWljiRaZpIy3TCZg4V0Ic7QqRwIty8hQdqGv5e
	 TK+2no2Pth1fvyMyYxZDYpRX4fk7f63C8QX8PSaVlqmVYhGRxlS64+D0RIWHPEOcep
	 /6txDQm0LKLGGntoKbV8hoCHXiqeRBrQCr5zgEykWHawReq6twkyKUPiXWv1rBH0tc
	 tBq5eKIXanJN7M35anzuj+cTCFFEi+U24oHD+x+NCQ4ALEnLcL2Eup9W73N3CGx8Jx
	 XWgBgBy2uM6Vg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 5AB29CE0B4D; Wed, 16 Dec 2026 10:03:32 -0800 (PST)
Date: Wed, 16 Dec 2026 10:03:32 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <38b31337-edd0-4238-ba81-931d333c09b4@paulmck-laptop>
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
In-Reply-To: <20261216072454.2659889-1-changfengnan@bytedance.com>

On Wed, Dec 16, 2026 at 07:24:54AM +0000, Fengnan Chang wrote:
> Hi Paul,
> 
> On Tue, Dec 15, 2026 at 02:35:04PM -0800, Paul E. McKenney wrote:
> > On Tue, Dec 15, 2026 at 09:04:14AM +0000, Fengnan Chang wrote:
> > > That makes sense to me.  Since PREEMPT_LAZY=y with PREEMPT_DYNAMIC=n
> > > already works with CONFIG_PREEMPT_RCU=n, allowing CONFIG_PREEMPT_RCU to
> > > be optional under CONFIG_PREEMPT_DYNAMIC=y (while keeping it required
> > > for PREEMPT_RT) looks like a low-risk, small change with a direct win
> > > for server deployments that are fine with non-preemptible RCU.
> >
> > Fair enough, and please see below for an alleged (untested) patch.
> > As you say, the actual patch is straightforward, but it does increase
> > RCU's Kconfig space and is also provides another way for users to mess
> > up their kernel builds.
> >
> > But if this change helps real users running real workloads, and the
> > inlining we discuss below (which does not increase RCU's Kconfig space)
> > does not suffice, we definitely need to look into this.
> 
> Agreed -- improving the default PREEMPT_RCU fast path via inlining
> avoids adding another Kconfig combination, so it makes sense to look
> at that first.
> 
> One small note on the Kconfig diff below in case it is needed later:
> since PREEMPT_RT does not currently "select PREEMPT_RCU", exposing
> PREEMPT_RCU with just "if RCU_EXPERT" would allow disabling it under
> PREEMPT_RT=y && RCU_EXPERT=y.  It would likely need
> "if RCU_EXPERT && !PREEMPT_RT" (or having PREEMPT_RT select
> PREEMPT_RCU).

Good catch, thank you!

In addition, PREEMPT_LAZY needs special handling, so please see the
updated patch below.  I am getting a bit concerned about the amount of
hair on this simple change.  ;-)

> > > On storage servers with multiple NVMe drives using blk-mq per-CPU queues
> > > and per-core io_uring workers, cross-CPU sharing on the I/O hot path is
> > > relatively low, so a few percent of per-core CPU overhead may still
> > > matter under multi-core load.  If helpful, I can also try to get
> > > multi-core CPU-bound SMP numbers using multiple drives or null_blk.
> >
> > Here also, the big question is "will this matter to a real workload
> > that people actually run?"  Which means that we do need measurements
> > from real workloads.
> >
> > So, do people do single-core runs of these NVMe SSD workloads in real
> > life?  If not, then we need measurements from a real-world setup.
> 
> Yes, we do run that pattern in production: a common setup in our
> storage servers is one dedicated I/O thread per NVMe drive, pinned to
> a single CPU core.  So the per-core I/O hot path overhead directly
> translates to per-drive IOPS / CPU efficiency in real deployments,
> even though the overall server is an SMP system with multiple drives.

OK, so this is real.  I was afraid of that.  ;-)

> > Assuming we get (or already have) hard data justifying this change from
> > real-world workloads, would you like to implement this?  Or would you
> > prefer that I do so?
> 
> I'm not familiar enough with RCU internals and I have other work on my
> plate at the moment, so I would prefer that you implement it.  If you
> put together a patch (or prototype) for inlining __rcu_read_lock() and
> __rcu_read_unlock(), I'd be happy to test it on our NVMe storage
> workloads and report back the end-to-end numbers.  If needed, I can
> also run tests closer to real-world storage workloads rather than just
> raw t/io_uring.

I will put something together, and I thank you very much in advance
for the testing.  I am thinking of using __no_caller_saved_registers
for any called functions in order to reduce code size due to inlining.
Or do the barrier() calls make that pointless?

							Thanx, Paul

------------------------------------------------------------------------

diff --git a/kernel/rcu/Kconfig b/kernel/rcu/Kconfig
index b413ac69f3125..79cdf53060f58 100644
--- a/kernel/rcu/Kconfig
+++ b/kernel/rcu/Kconfig
@@ -17,8 +17,8 @@ config TREE_RCU
 	  smaller systems.
 
 config PREEMPT_RCU
-	bool
-	default y if (PREEMPT || PREEMPT_RT || PREEMPT_DYNAMIC)
+	bool "Force preemptible RCU" if RCU_EXPERT && !PREEMPT_RT && !PREEMPT_LAZY
+	default y if (PREEMPT || PREEMPT_RT || PREEMPT_DYNAMIC) && !PREEMPT_LAZY
 	select TREE_RCU
 	help
 	  This option selects the RCU implementation that is
@@ -27,7 +27,11 @@ config PREEMPT_RCU
 	  is also required.  It also scales down nicely to
 	  smaller systems.
 
-	  Select this option if you are unsure.
+	  Manual control of this Kconfig option allows users to build
+	  kernels with PREEMPT_DYNAMIC, but also with the lower-cost
+	  (but higher-latency) RCU readers from !PREEMPT_RCU.
+
+	  Take the default if you are unsure.
 
 config TINY_RCU
 	bool
