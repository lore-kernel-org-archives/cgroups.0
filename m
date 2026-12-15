Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325486;
	b=4RQXkgRYRh4dI2eXHVivYOcCq6pR6AE9hi9C5+PXY6IrzCtOLZ4aViglsv5gzcDBdtJl
	 AGkzkNFrRVPqaI3ayf09IJV/9begvqgT2Z7FEV6/JtRgSYmbLPP0DR2k6tJUgIMKtHsoV
	 txgB7YK7rPggvIHLA8QNqHUwe2a/TlHeokp5EUNFUrscL0hz0QZXvvn5PX6Qr5W/kxNj7
	 4c/u6YqTBmjiJ+OFdiu9bMGTbg4Sscnbd+Nr7WN8y5Mjk1chBSFd6vso4PBzldLAunSgJ
	 +CmqM+v013DjCbxaj1qFplorOfT32PGFgkVe7uGpaluNgh3zWhOokY9Q///Qdu4TuvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325486;
	h=DMARC-Filter:DKIM-Signature:Subject:X-Mailer:References:Content-Type:
	 Content-Transfer-Encoding:To:Message-Id:Mime-Version:From:
	 X-Original-From:X-Lms-Return-Path:Cc:Date:In-Reply-To;
	bh=99zlQjbNNfkFwKl9UYuGDlK1RZya4k/ouPrHpVDUayI=;
	b=cTr1JHfWo3Up7zakd09byXvht5nouZxcy+4D/5lazgmDUZYJZ22bXtElejdYqgXXaDZ9
	 tywiSx6Dkd0zdM67WMkMmvM/sCmgEvkWuj/pC5oQQHl+sRH5xpA0eH94fwsGYTuu6TcsY
	 ybeeiGW7j3g3WWHKNfjNdEU8GhDPJJ0jioUOEy67f+mYTirnvYmCyppJHNDyJnB5XEnOB
	 AH8TuppquRHM4ph1YlvxJWRzikAzv9FlyO7u7VEQYPeDrImFp6EbckPFSi+SeY0LegxVk
	 lmpKXRD6Js0tjqy4gefn7RcboTPsWohDiHHzBL171zxcJaUnnWiIJRnyepJ4+cMokZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XOj8NmuX;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6EE606A322
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 09:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XOj8NmuX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797325473; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=99zlQjbNNfkFwKl9UYuGDlK1RZya4k/ouPrHpVDUayI=;
 b=XOj8NmuXfbAyIoM+8xVtuCGKyAxClNGq5qipXYiVTf8A/uzjOBmpCuu41iptCbMiCR5PjC
 eHjTKnvmcJqxys9bvm8AS21pMxFoOyOGby1V+Eqn23ry1Mj3yrKJJY6CuZRrLr6MURwB/2
 8RhFcZhi7CuwW2LjKjm4hv94yZmINct8JhEi3aDB3BW2id9/c5MDa8kjD0gGxntedNbb8w
 1kOBkaQ3Z/cm68VK3N7s5Fg/rSKi+1ln4k1/h5hFykeCinVIARztnWf0nTSiOzxs9Ri4Dw
 6t+L81TCvAfZ/3CKiuQAYO9zRJmO2gHIpnn6DdeeOcpsJighCOZbJkdnwxa8vg==
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
X-Mailer: git-send-email 2.39.5
References: <cover.1796614246.git.changfengnan@bytedance.com> <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com> <20261208092216.GC1809@lst.de> <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop> <20261211032049.455048-1-changfengnan@bytedance.com> <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
To: "Paul E. McKenney" <paulmck@kernel.org>
Message-Id: <20261215090414.1567292-1-changfengnan@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b21029f+9f3ec9+vger.kernel.org+changfengnan@bytedance.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>, 
	"Tejun Heo" <tj@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, 
	"Christian Brauner" <brauner@kernel.org>, <willy@infradead.org>, 
	<linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<rcu@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Date: Tue, 15 Dec 2026 09:04:14 +0000
In-Reply-To: <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop>

Hi Paul,

On Mon, Dec 14, 2026 at 11:07:41AM -0800, Paul E. McKenney wrote:
> Fair point!  And I have been wondering whether CONFIG_PREEMPT_RCU should
> be a choice in kernels built with CONFIG_PREEMPT_DYNAMIC=y, instead of
> unconditionally forcing CONFIG_PREEMPT_RCU=y in that case.

That makes sense to me.  Since PREEMPT_LAZY=y with PREEMPT_DYNAMIC=n
already works with CONFIG_PREEMPT_RCU=n, allowing CONFIG_PREEMPT_RCU to
be optional under CONFIG_PREEMPT_DYNAMIC=y (while keeping it required
for PREEMPT_RT) looks like a low-risk, small change with a direct win
for server deployments that are fine with non-preemptible RCU.

> I am surprised that inlining __rcu_read_unlock() would reduce icache
> misses.

I haven't compared the disassembly yet, so I'm not sure about the exact
cause.  One guess is that inlining only lock still leaves out-of-line
calls to __rcu_read_unlock(), whereas inlining both avoids calling out
to either function on the fast path and may also reduce some
caller-saved register spills/reloads around those calls.

> These numbers are again for single-CPU kernels, correct?  Do you also get
> system-level benefits when running your tests in SMP kernels?  Or, for
> that matter, are you running single-CPU kernels in performance-sensitive
> production environments?  If so, it might be worth working on inlining
> preemptible-RCU __rcu_read_lock() and __rcu_read_unlock().  But please
> see below.

Sorry for the ambiguity -- all of the tests above were run on SMP
kernels (CONFIG_SMP=y on a dual-socket Xeon 8457C), and our production
environments are all SMP as well.  I focused on single-core runs mainly
because the single NVMe SSD saturates around ~2.62M IOPS, making it hard
to isolate CPU-side differences with multiple cores on one drive.

On storage servers with multiple NVMe drives using blk-mq per-CPU queues
and per-core io_uring workers, cross-CPU sharing on the I/O hot path is
relatively low, so a few percent of per-core CPU overhead may still
matter under multi-core load.  If helpful, I can also try to get
multi-core CPU-bound SMP numbers using multiple drives or null_blk.

> Inlining rcu_read_lock() and rcu_read_unlock() for real has proven
> unattractive in the past due to circular #include dependencies.
> Failed approaches taken in the past include:
>
> 1.	Compute the needed task_struct field offsets at build
> 	time, and supplying those offsets to __rcu_read_lock() and
> 	__rcu_read_unlock(), thus avoiding the problematic #include
> 	of include/linux/sched.h.
>
> 2.	Split sched.h into data-structure definitions and other
> 	definitions, allowing include/linux/rcupdate.h to pull in
> 	the needed task_struct field definitions without the other
> 	problematic definitions.
>
> 3.	Copy the needed task_struct fields to per-CPU variables, and add
> 	copying these fields in and out of the task_struct structure to
> 	the context-switch path.  In some architectures, access to
> 	per-CPU variables is faster than access to task_struct fields.
> 	https://lore.kernel.org/all/20191102124559.1135-1-laijs@linux.alibaba.com/
>
> 4.	Your ideas here!
>
> Thoughts?

I'm not very familiar with RCU internals or low-level arch details, so
just a few rough thoughts from looking at the current code:

- Making CONFIG_PREEMPT_RCU optional under CONFIG_PREEMPT_DYNAMIC=y (as
  mentioned above) seems like the simplest and safest option for server
  workloads.

- For direct inlining, I noticed that include/linux/rcupdate.h already
  includes <linux/sched.h> since commit 88a90315a99a9 ("rcu: Replace
  preempt.h with sched.h in include/linux/rcupdate.h"), and
  migrate_disable()/migrate_enable() also inline their fast paths while
  keeping the slow path out of line.  I'm not sure if there are still
  header dependency issues on some architectures, but if direct
  inlining is viable again (falling back to out-of-line under
  PROVE_LOCKING, etc.), perhaps wrapping the slow path
  rcu_read_unlock_special() in a callee-saved thunk similar to
  preempt_schedule_thunk could also help limit register pressure and
  code growth on the fast path.

- As for approach #3, putting the counter in per-CPU (e.g. alongside
  x86's PER_CPU_CACHE_HOT) looks promising from a fast-path perspective,
  though I don't know enough about the arch-specific and context-switch
  trade-offs to judge whether it's worth the complexity -- I'll leave
  that to the RCU and x86 maintainers.

Thanks,
Fengnan
