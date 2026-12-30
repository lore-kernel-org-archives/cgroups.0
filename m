Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629356;
	b=M0xMLpAoL9jaUuwT54KJvPMqFWSu1YnKZ1my3+AzKCZoKv34BbonBb7KX97dlNFyzF59
	 OqMldkbaiL4O0uumSSx7aNljPS+XmulrFhYNR6jY2udPY4WlH3ohxI9ccx5Ds0dU8I18s
	 +GR3ZLSuY9soFZW1xedbiQoitKiw+O4dU/G7uxuJ2VPt/paeRZSN1OH6PMCQFBHa7ge9H
	 gIFZP4IXjvxRmY4z3bcijtxpEmngFlfJA0WokYchCIyoJz5WsF/puoOonAj0tM9/No/+K
	 QILRiAW7c+Ji43juTg8koSvyxSK6RNnalve7IO1BXl3vnZ4w/9s4sxmBFG1gGK1nZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
	b=yPTeS0RHG2V2DnFx19x6AF/Um8y2y7I9DWT7xNOksuMXTfn2Uo0N7JOjd9Fw4/0zXRVF
	 Mt8Ds2fGLDItn09X41TEStSLxPcL8c3zaCuSz6AuO+6Bmel1EObu21S6hCIGbuh7aQQb+
	 3dUQJrCtP7i8u7VNyTpgyt0Pv0L4zWfYwYwiQMf4wuIqIJz6MnmI2zg0DKV4rmBgVym/F
	 PhHY6L5vcz7ItkofOp6h5A3r+jw5ZjLkiCwVI4R7rlLQCKVeDBDV6g4l4hW4Q6wNkIVoB
	 evDRNM5Xrq1XtPj74Zl2faWh98AB86bBBXg2Z9dM40d9n5lrRTVH8kYuOu3eiB6tjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GGvRclJK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6121B606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 11:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6121B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GGvRclJK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4341269f8f.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 03:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798629354; x=1799234154; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=GGvRclJK4FnVDDylG9uUdB27n95nUui/QW5oFLyRzQ/cRNb329f9lYxmyCN1DKaKdh
         dOFo7bfsUo1wjcwkTdnS1RNOIublLTiMdlCINLb3JnNoKA53+Xpej0q/3+E6IOMocDLn
         yLttwVUw2CL21W5qA4fhSApUX6POZaeDF176OgqE7nmQUoE7OlBaoUBkMeuj40zuMTMM
         ZAP0S4TZLXJeYyDje5QFnQFHKzSmXeFiSBJrAmQoaK+kwYqyFry9wxIkWbQXGXc06fcf
         V3sLURHrhCi0w1r3XkJr3c40nCFx7tdivI5DFyIOMy1r7XBTaHnrlUTBuuq3kIj59QT7
         Wl8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629354; x=1799234154;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=VSDtsBXsKY1gyqQpKtvbtuqSHWmPZl9Gh1htkS1aT28prmc3GWjb/+79UKOHTMSD50
         cP2t1PDj4ZRvIX89T0HBBoZK4hA4e0zLpxiP5bh/IYV6CVMecrThbEdfYVHncU9L+Ko2
         RphsYVvr88YkKZ8KatGNXhFv6jj5c53Y27FfOQZSUn9I1Fx1OlLTjfxDggK4ZW+/P25D
         /T03gWXgKcWR9B7rlrMme3AdGdPlB0i6kOVtkESR/Rx2bA11GZF/yrkSVzOceSXVo7qI
         fhqCdmE2jP2v7egHpdxEcmrucVpJDjHc3A8b4oXB0jRuZ95PN7HG9Zhc/qNpLVkV0hgl
         APPA==
X-Forwarded-Encrypted: i=1; AL+hErFlvo+xmfoiK1HQBGr7FxBkYdVG822OHgMS4YzC9PEN1Nv393f7k2zcvAoy3C40JCmRuSVfeXhE@vger.kernel.org
X-Gm-Message-State: AB4q+uGYEPNOCsdAUTrWCyI0Fx2l6LFTh1nOJoFIkEMLvRFM2PblVUBd
	WO2M0AZrb8bQ1XtGsh69xJ1hUN01XN+3MUMUOJHYi506lMJSsETwLMFFH9PR/v7b+RY=
X-Gm-Gg: AZFdTZe01mpPotccf7ec/zXM22EQCPpPBhtWISwhjdN0ZY/zmNq1F1xWhwyLpqsZ8a0
	6GnPBAkGFDCGFnBWypFe8oCxDxuzcWKoIwrCGgEY3VpiVLoDO7Ojs7RKkzz6pScnQ+x4oK0lc/H
	echcQ1q/Pe424sxiICXKQXz4NmppZi6X8Z0tJg2zLNGf7L33vHPiKtWtYM1mjs7URsG/1yimCLG
	9SrC0rHksh5rzpFMak8SNO1HoghPv2SxxD/ygWQ++luKTPbsS7NrY24nGtZKyWfC7hkz0jfmdxD
	nZd3rSIKS6JM0kjkBZFMEDcizyW6GKJ9JeP0BaPYbjT1wmmE3V9ktmt+kDzD3asW21qA4nqjZH/
	3Eei/hhQkRUF+49/33UuITMmSQTmXUpJDfeddxEnf4Fn1lWEcuu0bNal3mfhmRJXc/SfrDsb88i
	bIfe+0OZPrz9jT3kVsYRt4QwaufHY+m6BFmXiW/c4XwDA4xN1UX9xNv+sJpcWQNlkrJ2BU4vz1K
	5B93USECcgCFaUifTQ5yWnZZb5EUecU2BieKU35Z0DpJzkzTsdtyWmx0EHHPNkChG18HKdWOeAQ
	mJGwUXm5poln+vSdZMxVuQ7oTW9bIpOyLfMsTbkSZVQij+3WL36g8D2ZuzeX6g==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr437467185e9.13.1798629353637;
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm840131785e9.14.2026.12.30.03.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Date: Wed, 30 Dec 2026 12:15:52 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	vvs@virtuozzo.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azTn6LM9GN9YkXrs@tiehlicka>
References: <20261230082309.51723-1-aloutndoye.an@gmail.com>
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
In-Reply-To: <20261230082309.51723-1-aloutndoye.an@gmail.com>

On Wed 30-12-26 08:23:09, Alassane Ndoye wrote:
> A task that the OOM killer may not kill, for example one with
> oom_score_adj set to -1000, can spin when its memory cgroup reaches
> memory.max. The charge finds no eligible victim and fails, the fault
> returns VM_FAULT_OOM, and pagefault_out_of_memory() returns to
> userspace, which takes the same fault again. The task uses a full CPU
> and fills the log with
> 
>   python3 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=-1000
>   ...
>   Out of memory and no killable processes...
> 
> until the limit is raised or something else frees memory.
> 
> Before commit a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the
> limit of dying tasks"), such a charge was forced over the limit when the
> OOM killer found no victim. That commit made it fail instead. Failing the
> charge respects the limit, but nothing slows down the retry.
> 
> A task gets to the end of pagefault_out_of_memory() when an allocation
> failed, it is not waiting for a cgroup v1 OOM and it has no fatal signal
> pending. No locks are held there, and an immediate retry is unlikely to
> do better. Sleep for 100 ms first, so that other tasks can free memory or
> raise the limit. Account the sleep as a memory stall, as
> __mem_cgroup_handle_over_high() does, to keep the task visible in
> memory.pressure.
> 
> With one such task on a 2 CPU arm64 VM (medians of 5 runs):
> 
>                                      before      after
>   CPU usage of the task              100.0%       0.5%
>   oom events per second                8566         10
>   raised limit to task exit           11 ms     116 ms
> 
> and with 8 such tasks:
> 
>   CPU usage of all tasks             102.1%       2.6%
>   oom events per second                7553         80
>   raised limit to last task exit      85 ms     157 ms
> 
> The cost is that a task can notice about 100 ms late that memory has
> become available. Shorter sleeps scale poorly with the number of tasks:
> with 8 tasks, a 10 ms sleep still used 23% of a CPU. Fatal signals end
> the sleep early.
> 
> Fixes: a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the limit of dying tasks")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2086198
> Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>

There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
currently waiting to be merged later this release cycle. Ratelimit should
somehow help to reduce the kernel log footprint. It will not reduce busy
wait cpu cycles

The fundamental problem of an unkillable task being an active memory
consumer and hitting the limit is something that we do not deal with
otherwise. As you are correctly pointing out there is not much we can do
actually in this (hopefully rather unusual) situation. Throttling is
certainly an option. The real question is whether this represents any
sensible workload and thus whether this is really worth fixing.

> ---
> 
> Notes:
>     This is my first kernel patch, so please point out anything I got wrong
>     in the process as well as in the code.

Good work! The problem description was very useful and the proposal
sensible even if we decide this is not really worth fixing.

>     I am sending it as an RFC because of these questions:
>     
>      - Is pagefault_out_of_memory() the right place to throttle? It needs no
>        new state and also covers cgroup v1. I first tried a flag in
>        task_struct that was set only when the OOM scan found no victim. It
>        touched six files, and that version slept outside psi_memstall, which
>        hid the stuck task from memory.pressure.

Yes this is not a bad choice. Most notably because this is a well
defined place to sleep without other locks involved. So there is no risk
of blocking other tasks through shared locks. Slight dowside is that
this will only capture ooms triggered through #PF.

Normally we just assume that the memory reclaim will take some time but
with a very small limit there might be simply no opportunity to sleep
and this will turn into a busy loop effectivelly.

All that being said I would rather move the sleep to out_of_memory to
catch all callers. As long as we conclude that we really need to have
this fixed...

>      - Is HZ / 10 acceptable? Medians of 5 runs, CPU of all tasks:

Quite honestly, there is no great value to use. HZ/10 is as good as any.
Considering there is no other way other than external userspace
intervention to resolve the situation even a longer sleep should be
acceptable.

>     
>          sleep       1 task    8 tasks
>          none        100.0%     102.1%
>          1 jiffy       4.5%      40.0%   (HZ=250)
>          10 ms         2.5%      23.2%
>          100 ms        0.5%       2.6%
>     
>      - The "Huh VM_FAULT_OOM leaked out" warning also fires in this case. I
>        left it alone. Should it stay for a memcg with no eligible victim?

The warning is not particularly useful here. I think we should drop it
or make it more targetted to exclude unkillable tasks (oom_unkillable_task
is unfortunatelly not capturing oom disabled tasks because dump_task
has historically shown OOM_SCORE_ADJ_MIN - not sure anybody depends on
that)..

>      - Should this go to stable? The commit in the Fixes tag was backported,
>        for example to 5.10.80 and 5.15.3.

I am not really sure. This is a very odd setup and I would even call it
a configuration bug as there is nothing kernel can actual do to resolve
the situation. As already said I would leave this alone unless this is
a practical problem to solve.

>     I checked the Fixes tag by running the reproducer with a fixed limit of
>     10M on v5.15 plus the first two patches of that series, with and without
>     a4ebf1b6ca1e. Without it, the task finished in 3 of 3 runs and peaked at
>     28-29M. With it, the task was still stuck after 5 seconds in 3 of 3 runs.

        case OOM_FAILED:
                goto force;

removed by a4ebf1b6ca1e. This is exactly to prevent oom disabled tasks
to runaway without any bounds.
 
Thanks!

>  mm/oom_kill.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35..80630fbe6 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -45,6 +45,7 @@
>  #include <linux/mmu_notifier.h>
>  #include <linux/cred.h>
>  #include <linux/nmi.h>
> +#include <linux/psi.h>
>  
>  #include <asm/tlb.h>
>  #include "internal.h"
> @@ -1218,6 +1219,7 @@ void pagefault_out_of_memory(void)
>  {
>  	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
>  				      DEFAULT_RATELIMIT_BURST);
> +	unsigned long pflags;
>  
>  	if (mem_cgroup_oom_synchronize(true))
>  		return;
> @@ -1227,6 +1229,16 @@ void pagefault_out_of_memory(void)
>  
>  	if (__ratelimit(&pfoom_rs))
>  		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
> +
> +	/*
> +	 * Returning retries the fault. If the OOM killer found no eligible
> +	 * victim in a memcg at its limit, nothing has freed any memory and
> +	 * the retry fails the same way. No locks are held here, so give other
> +	 * tasks some time to free memory or to raise the limit.
> +	 */
> +	psi_memstall_enter(&pflags);
> +	schedule_timeout_killable(HZ / 10);
> +	psi_memstall_leave(&pflags);
>  }
>  
>  #ifdef CONFIG_MMU
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.54.0 (Apple Git-157)

-- 
Michal Hocko
SUSE Labs
