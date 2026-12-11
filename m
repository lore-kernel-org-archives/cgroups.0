Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985556;
	b=sfILQBN0Wgc2dBwRKwZU6voJZmW9BCshtejp9z4SI06tUcI/k9AeY8g9rMwmqVhns3HC
	 EmHH6HTF5iuSIjnz8KZzICMIpSm2FbS7ab9/dEX0r2CpeqL0Ue9pKQRtJxOIQLeZsUm5q
	 qj07Ycu8w88Dx+uqMIBZ8LOljfS0tsRd0k178fQGtHA3rH3cbHFAE8myFBMYw7h6A521C
	 //qficzHsXUOUVHvwtDKJFIMe8IvAxeqBrLrlfajrpIXwOyUgjX04VHP14yV9Y5VWrfKZ
	 XHgcugg/9N0Szdb6jq7GpIaS2LbqpGYQv1ZkoJQ7WnU/URiRO0aLltvvkI5jfiN2ZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985556;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s8nkpAzMnEIQPBfyoYMGbYNVuAparFSdFBvDL080JKw=;
	b=PddPo6JWPVp23YkR9x2xjDfN14bOCd632DZi0C9ZVQo+8MtDEF6ReO9bqOEL0nPGVJ0P
	 xKZEWFCj6kO3aRimAXmrvjWdcVeb8e7s3kb/lGk6IfZpW50R6LURrkbBXmSPojBngXUNy
	 aLXsTD+oO+N88mMr0OE1TvG9J68mun4YYz1BBB4CRSaOVbdBH36nJm8kBSyTMYZ1/FmBg
	 VbW2g0u2ui6xKZH8VqBZamKfaTctzGHdQyPpB4nsLuOjEFq+Sxp98PPi4vHG0P685RyF3
	 lhiE29AdLb/c28tILKd+rmO5u/WQtXJxKT/1/BommuhU4dULlMpS2Wzq7wuOYTXp27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HuZOG56g;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0189C606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 10:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0189C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HuZOG56g
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AZBMwkqUFyieVO5L7f/8EAW9I5yZPT4ZdNOHo0x/D2o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796985552; v=1; x=1797590352;
 b=HuZOG56gl7L9ZMpc+8Rtuq6VyYfmaVLUuvgJjw4NnObnl6Pn2DeMXWcRx0yXlTlrczjDzPvC
 ISYHa5VXT1QROyqhW3aaB/Qf9i2ZM5WdKwFv0zgl2sn66Qpz9fAskWEd7tZ6nO77UMzhA8NSfwg
 qkBqi9ypx3dfbaxecPuN7X1s=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d04756c01c6fbe54;
	Fri, 11 Dec 2026 10:39:12 +0000
X-Mizu-Trace-ID: d04756c01c6fbe54
X-Migadu-Flow: FLOW_OUT
Message-ID: <b0339373-0aa5-4dcd-911f-eef9ae4f270d@linux.dev>
Date: Fri, 11 Dec 2026 18:39:08 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 12/14] cpuset: use local_partition_update() to update
 local partition
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-13-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261208112928.753766-13-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/8 19:29, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Replace the partcmd_update handling of update_parent_effective_cpumask()
> with local_partition_update() in update_cpumasks_hier() and
> cpuset_hotplug_update_tasks(), and with __local_partition_update() in
> partition_cpus_change().
> 
> In cpuset_hotplug_update_tasks(), local_partition_update() handles
> both the invalidation and the revival of a local partition. A top level
> partition is still disabled directly with PERR_HOTPLUG when
> subpartitions_cpus becomes empty, and a nested one is invalidated with
> PERR_INVPARENT by local_partition_update(). The load balance flag is
> updated after a direct disable.
> 
> There are a few behavior changes, so that a local partition is handled
> the same way on all paths:
> 
>  - A valid partition updated by its parent or by hotplug is validated
>    with the same checks as on the other paths. So hotplug may also
>    invalidate it for a housekeeping conflict, e.g. when an isolated
>    partition would be left with no active housekeeping CPU outside.
>  - A partition invalidated by hotplug clears its effective_xcpus like
>    any other invalid partition, unless cpuset.cpus.exclusive is set.
>    So it is revived if cpuset.cpus.exclusive, or cpuset.cpus if that
>    is empty, has an active CPU under a valid parent, and validated as
>    a new partition. If the revival fails, the error code is updated
>    to the current reason.
>  - The effective_xcpus of a cpuset that is not a valid partition is
>    updated on hotplug as well, the same as update_cpumasks_hier()
>    does, so it follows the parent's and is cleared for a child
>    partition invalidated in place.
> 
> As partition_disable() and partition_enable() may update effective_cpus
> directly, the tasks are always updated in cpuset_hotplug_update_tasks()
> when the partition state is changed.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 90 ++++++++++++++++++++++--------------------
>  1 file changed, 48 insertions(+), 42 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 46e6da07bfff..052f0281353d 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2163,7 +2163,7 @@ static bool is_user_xcpus_exclusive(struct cpuset *cs)
>  	return exclusive;
>  }
>  
> -static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
> +static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>  {
>  	/*
>  	 * Reviving an invalid partition without cpuset.cpus.exclusive also
> @@ -2216,9 +2216,9 @@ static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpma
>   * check for error and so partition_root_state and prs_err will be updated
>   * directly.
>   */
> -static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> -					   struct cpumask *newmask,
> -					   struct tmpmasks *tmp)
> +static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> +							  struct cpumask *newmask,
> +							  struct tmpmasks *tmp)
>  {
>  	struct cpuset *parent = parent_cs(cs);
>  	int adding;	/* Adding cpus to parent's effective_cpus	*/
> @@ -2614,12 +2614,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>  		rcu_read_unlock();
>  
>  		if (update_parent) {
> -			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
> +			local_partition_update(cp, tmp);
>  			/*
>  			 * Capture current partition_root_state as it may have
>  			 * changed. Always recompute effective cpumask as tmp->new_cpus
>  			 * may be clobbered when update_sibling_cpumasks() is called
> -			 * within update_parent_effective_cpumask().
> +			 * within local_partition_update().
>  			 */
>  			new_prs = cp->partition_root_state;
>  			compute_effective_cpumask(tmp->new_cpus, cp, parent);
> @@ -2778,8 +2778,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
>  					   trialcs->effective_xcpus, tmp);
>  	} else {
>  		if (!trialcs->prs_err)
> -			update_parent_effective_cpumask(cs, partcmd_update,
> -							trialcs->effective_xcpus, tmp);
> +			__local_partition_update(cs, trialcs->exclusive_cpus,
> +						 trialcs->effective_xcpus, tmp);
>  		else if (is_partition_valid(cs))
>  			partition_disable(cs, -cs->partition_root_state,
>  					  trialcs->prs_err, tmp);
> @@ -4231,56 +4231,62 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	static nodemask_t new_mems;
>  	bool cpus_updated;
>  	bool mems_updated;
> -	int partcmd = -1;
>  	struct cpuset *parent;
> +	int old_prs;
>  
>  	wait_attach_done_lock();
>  	parent = parent_cs(cs);
> +	old_prs = cs->partition_root_state;
>  	compute_effective_cpumask(&new_cpus, cs, parent);
>  	compute_effective_nodemask(&new_mems, cs, parent);
>  
> -	if (!tmp || !cs->partition_root_state)
> +	if (!tmp || !old_prs)
>  		goto update_tasks;
>  
> -	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
> -				       (cpumask_empty(&new_cpus) &&
> -					partition_is_populated(cs, NULL)))) {
> -		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
> -				  tmp);
> -		compute_effective_cpumask(&new_cpus, cs, parent);
> +	if (is_remote_partition(cs)) {
> +		if (cpumask_empty(subpartitions_cpus) ||
> +		    (cpumask_empty(&new_cpus) &&
> +		     partition_is_populated(cs, NULL))) {
> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
> +			update_partition_sd_lb(cs, old_prs);
> +			compute_effective_cpumask(&new_cpus, cs, parent);
> +		}
> +		goto update_tasks;
>  	}
>  
>  	/*
> -	 * Force the partition to become invalid if either one of
> -	 * the following conditions hold:
> -	 * 1) empty effective cpus but not valid empty partition.
> -	 * 2) parent is invalid or doesn't grant any cpus to child
> -	 *    partitions.
> -	 * 3) subpartitions_cpus is empty.
> +	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
> +	 * Nested partitions are left to local_partition_update().
>  	 */
> -	if (is_local_partition(cs) &&
> -	    (!is_partition_valid(parent) ||
> -	     tasks_nocpu_error(parent, cs, &new_cpus) ||
> -	     cpumask_empty(subpartitions_cpus)))
> -		partcmd = partcmd_invalidate;
> -	/*
> -	 * On the other hand, an invalid partition root may be transitioned
> -	 * back to a regular one if its effective xcpus has an active CPU.
> -	 */
> -	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
> -		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
> -		partcmd = partcmd_update;

Hi Ridong,

Before the rework, we would only try to revive an invalid partition
if its parent was valid and its effective_xcpus contained at least
one active CPU.

> -
> -	if (partcmd >= 0) {
> -		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
> -		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
> -			compute_effective_cpumask(&new_cpus, cs, parent);
> -			cpuset_force_rebuild();
> -		}
> +	if (is_local_partition(cs) && parent == &top_cpuset &&
> +	    cpumask_empty(subpartitions_cpus)) {
> +		partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
> +		update_partition_sd_lb(cs, old_prs);
> +	} else if (is_partition_valid(cs) ||
> +		   (is_partition_valid(parent) &&
> +		    cpumask_intersects(user_xcpus(cs), cpu_active_mask))) {

Now we check user_xcpus(cs) instead. What if the active CPUs in
user_xcpus(cs) are outside the CPUs that the parent can grant to cs?
Could we end up reviving a partition without any active CPU again?

Sorry, I've been a bit busy with year-end work and haven't had time
to reproduce this myself. I thought you might post the next version
over the weekend, so I wanted to bring this up now.

But it seems we can't simply go back to checking cs->effective_xcpus
either, since it may now be cleared when the partition becomes invalid.

One idea I had was to recompute the effective exclusive CPUs with:
compute_excpus(cs, tmp->new_cpus);
and then check:
cpumask_intersects(tmp->new_cpus, cpu_active_mask)
before trying to revive an invalid partition on hotplug.

Would that be the right approach?

Thanks,
Guopeng
> +		/* Only try to revive an invalid partition with an active user CPU */
> +		local_partition_update(cs, tmp);
>  	}
>  
> +	compute_effective_cpumask(&new_cpus, cs, parent);
> +
>  update_tasks:
> -	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
> +	/*
> +	 * The parent may have cleared its effective_xcpus or invalidated cs
> +	 * in place, update it as update_cpumasks_hier() does.
> +	 */
> +	if (cpuset_v2() && !is_partition_valid(cs)) {
> +		spin_lock_irq(&callback_lock);
> +		if (!cpumask_empty(cs->exclusive_cpus))
> +			compute_excpus(cs, cs->effective_xcpus);
> +		else
> +			cpumask_clear(cs->effective_xcpus);
> +		spin_unlock_irq(&callback_lock);
> +	}
> +	/* A partition state change may have updated effective_cpus already */
> +	cpus_updated = cs->partition_root_state != old_prs ||
> +		       !cpumask_equal(&new_cpus, cs->effective_cpus);
>  	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
>  	if (!cpus_updated && !mems_updated)
>  		goto unlock;	/* Hotplug doesn't affect this cpuset */

