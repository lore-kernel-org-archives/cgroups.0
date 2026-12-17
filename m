Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540868;
	b=ONTD1vYEUAEc71Kmk7QN7QcTZFZqUYRGVLdT/Fx0EJ86jku62aBVvkrjApPlLTmg8oBU
	 DUWLTa343avS/Y7uCu1rSuAo0Mv+az3SBk+8/hHjMlTzsBA2gqzCswBbquFqcKkbQxI0H
	 g22GeHTcN+U/cMxsf2JYK8+hc8Az1zGtyRoIOitHszfv8J6kS2hScQdDBkHtdJDNDzaU/
	 4ZM83wDs2Ao+pGR5qsXOwdiXCCTQNb3dprhi6RJRE4LMnn8Xwnm2+phvAm6cAXip50ao0
	 RwJ+mb3XaitBC97DL+DZU0TFpExbf1AUzSi0nS7p1QN/wL9WZLxwlG2GM4YY9EJJMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540868;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=z4Oq1pC8AyvYRFjoZMnPZ59R5ANz3BgHXtqUwnYpFrk=;
	b=twWibnfk6bZf0+1Y8JHSgkqvzlZDns098jPYOx33KarzVxWw54Kzbl92VpXbkOFxpo0i
	 uM3FvSBKf0MAaeVdJaGLuDsxSD5t6UF4pTKVFZwpzrZDNcS3cftBJ8UhRj/p+TK2yjqsU
	 386Z3Xv1B5oMTjBKA5kEkgzKjvlovgrgG3EgAltyah55FuSJK2I9O11VnbXsSaskogsdL
	 DU1hEQKLCDVcccT9LSnmPYQMoGM/Rq2h7aDqe2kbVU8bg8vCnvwFb8DLHxdHBwaJpOzAw
	 54LI5u68+SN+aWyb4Imvk0o3BJUUaqBoF6468+qUUhCDXvWr4f8lH/s54CUPe0JMUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8SZkSb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE518606A31D;
	Thu, 17 Dec 2026 20:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8SZkSb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786D31F000D9;
	Thu, 17 Dec 2026 20:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540868;
	bh=z4Oq1pC8AyvYRFjoZMnPZ59R5ANz3BgHXtqUwnYpFrk=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=m8SZkSb2eGgSQy1xdBT98jTWRKw6kPcii9aVrFZ1JtnX6t5IXLLjVxfbpcqoNUXd0
	 gv5WTDo1bhY+UGXIfGF35ui5rf4u0iBNHTCYzSOFvEOOPkxsb8EnWlCJiUh/mBnmgf
	 DHxD3j3qGucyeeIJgt7jtzl+hgcXkx42t6ApSDCI7xgYs0FHIqqsXFcBmqZtFuZBkp
	 BOe1Pqa8fYkIAuevjpa2W5qGwlEyuw4ubIHTz/WLVqU/KHgoA270QZdJd7Ohb+y3SY
	 WKBOQeeQ60yqPpnH/OpZ43NZdpxHCokbo8eVs8a0ARCmUYz2SPgIxFb2Zt7MikiHvr
	 QHfXWKFSOg9Fw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 2FF49CE0421; Thu, 17 Dec 2026 12:54:28 -0800 (PST)
Date: Thu, 17 Dec 2026 12:54:28 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>, willy@infradead.org,
	linux-block@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an
 RCU-only fast path to bio_associate_blkg()
Message-ID: <6c6ddd3a-e3f5-4127-9b34-01e39a4bd052@paulmck-laptop>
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

And a bit of testing confirmed my concerns with the previous patch.
Please see below for an allegedly improved (but still experimental) patch.

							Thanx, Paul

------------------------------------------------------------------------

commit f4d00e4ecaca55a85a89ee4fe6b474d84f933c90
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Tue Dec 15 21:26:10 2026 -0800

    EXP rcu: Allow kernels with PREEMPT_DYNAMIC and !PREEMPT_RCU
    
    This commit permits manual control of the preemptible-RCU
    (CONFIG_PREEMPT_RCU=y) Kconfig option in kernels built without
    full preemption (CONFIG_PREEMPT_RT=n) and with lazy preemption
    (CONFIG_PREEMPT_LAZY=y), independent of the setting of dynamic preemption
    (CONFIG_PREEMPT_DYNAMIC).  Building a kernel with lazy preemption,
    but also with dynamic preemption, still defaults to a kernel that uses
    preemptible RCU, even when lazy preemption is dynamically selected.
    The difference is that you can now manually override the preemptible-RCU
    Kconfig option at kernel-build time.
    
    Building kernels with CONFIG_PREEMPT_RCU=n combination permits measurably
    reduced RCU-reader overhead for some situations, albeit with longer
    latencies that are not necessarily compatible with real-time use (and
    hence the special treatment of CONFIG_PREEMPT_RT).
    
    [ paulmck: Apply Fengnan Chang feedback. ]
    
    Link: https://lore.kernel.org/all/cover.1796614246.git.changfengnan@bytedance.com/
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/kernel/rcu/Kconfig b/kernel/rcu/Kconfig
index b413ac69f3125..adeba20423822 100644
--- a/kernel/rcu/Kconfig
+++ b/kernel/rcu/Kconfig
@@ -17,7 +17,7 @@ config TREE_RCU
 	  smaller systems.
 
 config PREEMPT_RCU
-	bool
+	bool "Force preemptible RCU" if RCU_EXPERT && !PREEMPT_RT && PREEMPT_LAZY
 	default y if (PREEMPT || PREEMPT_RT || PREEMPT_DYNAMIC)
 	select TREE_RCU
 	help
@@ -27,7 +27,13 @@ config PREEMPT_RCU
 	  is also required.  It also scales down nicely to
 	  smaller systems.
 
-	  Select this option if you are unsure.
+	  Manual control of this Kconfig option is permitted for
+	  kernels built with lazy preemption but not full preemption.
+	  This permits users to build kernels with PREEMPT_DYNAMIC,
+	  but also with the lower-cost (but higher-latency) RCU readers
+	  from !PREEMPT_RCU.
+
+	  Take the default if you are unsure.
 
 config TINY_RCU
 	bool
