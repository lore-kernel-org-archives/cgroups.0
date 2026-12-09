Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819436;
	b=hJu9opR8iXchT8/aJ2qlNAH5jF6AUuKXeNhaB+78zLWoatWd0oAi66zsWXmWVbvek9ka
	 VA7ylH/dccf87VgYyO/Q1xOIk+aQwRm24YLwk05o7W8uHqFa5uqwM/CUuRbD/A5/otwWS
	 eG7+G+z4kif+v67zpHZ4YUeMG6fc17uEXMOaCOKr30h7YcY2eebYp5ws9WtUb9DCB0PmZ
	 0SmdVDjkV7Z+V/gFGW4+utnAuer8G49oyde5McQHaMfmmkEEnlLCaY3IDseguEL3I7djF
	 hxCZfRZvlwAqb705523LpwavSEhc43PfErsqVsoCr0zxeCq5fqBNsK9Ko0zChFGXrFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2CfpM+pAEuT/KN3VViPOOhaXUpJpBQK9qNFkcZm7WVc=;
	b=2WDV/z4ZBOjozT7Naad4Iim2INa/kB3/1D9NmjtSWE12Q+yZCZ9UriN25LPSn7i5v1Hl
	 qEcsElQBfUTnB75Y1f4Bp/dI5p+H3I8nijc93+rHF4wDfuFZja8+ZkSXYXBOMCnRPmZSz
	 JWuw/GRLlgu2/w0CIypTV8CEGpdmSYrBFSFB8ES9iAhEjHRh4ohE267UA0kxbvBPyViof
	 LtNNdBZ85S07mzVumya8SRdjacXKv5UH+fWHnT12lhlTBcobacoteZtiVNgWfDxCVU7d4
	 +RfmE3XAZooIeo4JX5oZu17JGJgJN/g4gWfz7b/WS+EVfFa7OvY2JJx4qeq5Lag3xBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hxe2WKY3;
	arc=none smtp.remote-ip=91.218.175.12
Received: from mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3794606A334
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 12:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3794606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hxe2WKY3
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1tyJ07r0HiyAOovbVMM1JPuNSIDdG9b1ya+m3ELeINo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796819434; v=1; x=1797424234;
 b=hxe2WKY3hDr/nXAQzkI+8S9m3keECk1Xz7V9+Z++P97u7bnEsgUYnRAzYzhXFNjP/7IbUNY2
 Eo/xOknDhP5CrInNMaDaR/0i8ceEwjPgdjqT1bSAboWnrt5jqGBvHsgw78mBsqvF+CSwZIXjpCq
 FJ/Tbr/GBm09zo314ZRJxs04=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 604d5e7b5d08e917;
	Wed, 09 Dec 2026 12:30:33 +0000
X-Mizu-Trace-ID: 604d5e7b5d08e917
X-Migadu-Flow: FLOW_OUT
Message-ID: <eb968a3f-509a-4d92-aa2c-747ce900d01a@linux.dev>
Date: Wed, 9 Dec 2026 20:30:27 +0800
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
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-13-ridong.chen@linux.dev>
 <sashiko-outbox-256798@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-256798@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/2026 10:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] cpuset: stale HK_TYPE_DOMAIN cascades PERR_HKEEPING on
>    hotplug
> - [Medium] cpuset: unconditional callback_lock in
>    cpuset_hotplug_update_tasks()
> - [Medium] cpuset: redundant walks and GFP_KERNEL alloc in
>    cpuset_hotplug_update_tasks()
> - [Low] cpuset: duplicate validate_partition() call in
>    partition_cpus_change()
> --
> 
> commit e0e62b160d014ff2927a57df6c618b5833f29212
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use local_partition_update() to update local partition
> 
> This commit replaces the partcmd_update handling of
> update_parent_effective_cpumask() with local_partition_update() in
> update_cpumasks_hier() and cpuset_hotplug_update_tasks(), and with
> __local_partition_update() in partition_cpus_change().
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 46e6da07bfff7..052f0281353d5 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -2778,8 +2778,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
>>   					   trialcs->effective_xcpus, tmp);
>>   	} else {
>>   		if (!trialcs->prs_err)
>> -			update_parent_effective_cpumask(cs, partcmd_update,
>> -							trialcs->effective_xcpus, tmp);
>> +			__local_partition_update(cs, trialcs->exclusive_cpus,
>> +						 trialcs->effective_xcpus, tmp);
>>   		else if (is_partition_valid(cs))
>>   			partition_disable(cs, -cs->partition_root_state,
>>   					  trialcs->prs_err, tmp);
> 
> [Severity: Low]
> Does this call validate_partition() twice for the same local partition
> update?
> 
> partition_cpus_change() already computes tmp->delmask and calls
> validate_partition() before this branch.  __local_partition_update() then
> recomputes the same tmp->delmask and calls validate_local_partition() ->
> validate_partition() again with the same arguments, repeating the
> housekeeping check and tasks_nocpu_error() subtree walk on every successful
> write to cpuset.cpus or cpuset.cpus.exclusive.
> 

Yes, but the result is the same, as both use the same inputs. It only
costs one extra check. I'd prefer to handle it with the other cleanups
in a follow-up series, where the validation in partition_cpus_change()
will be removed.


> [ ... ]
> 
>> @@ -4231,56 +4231,62 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>>   	static nodemask_t new_mems;
>>   	bool cpus_updated;
>>   	bool mems_updated;
>> -	int partcmd = -1;
>>   	struct cpuset *parent;
>> +	int old_prs;
>>   
>>   	wait_attach_done_lock();
>>   	parent = parent_cs(cs);
>> +	old_prs = cs->partition_root_state;
>>   	compute_effective_cpumask(&new_cpus, cs, parent);
>>   	compute_effective_nodemask(&new_mems, cs, parent);
> 
> [ ... ]
> 
>> +	if (is_local_partition(cs) && parent == &top_cpuset &&
>> +	    cpumask_empty(subpartitions_cpus)) {
>> +		partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
>> +		update_partition_sd_lb(cs, old_prs);
>> +	} else if (is_partition_valid(cs) ||
>> +		   (is_partition_valid(parent) &&
>> +		    cpumask_intersects(user_xcpus(cs), cpu_active_mask))) {
>> +		/* Only try to revive an invalid partition with an active user CPU */
>> +		local_partition_update(cs, tmp);
>>   	}
> 
> [Severity: Medium]
> Can calling local_partition_update() here cascade PERR_HKEEPING to healthy
> sibling isolated partitions during CPU hotplug?
> 
> In cpuset_handle_hotplug(), hk_sd_work is only queued after the descendant
> loop finishes, so housekeeping_update() has not refreshed HK_TYPE_DOMAIN yet
> while each partition is processed.
> 
> When offlining the last active full housekeeping CPU on a system with
> nohz_full and two isolated local partitions, disabling the first partition
> with PERR_HKEEPING clears its CPU from isolated_cpus, making it an active
> housekeeping CPU again.  When the loop reaches the next isolated partition,
> prstate_housekeeping_conflict() still masks HK_TYPE_KERNEL_NOISE with the
> stale HK_TYPE_DOMAIN:
> 

This is an existing issue in prstate_housekeeping_conflict(). It uses
HK_TYPE_DOMAIN, which is only updated at the end of a cpuset operation,
while isolated_cpus is updated right away. It can be reproduced on the
baseline without hotplug. I will send a separate fix to use
HK_TYPE_DOMAIN_BOOT there.

> kernel/cgroup/cpuset.c:prstate_housekeeping_conflict() {
> ...
> 	cpumask_and(full_hk_cpus, housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
> 		    housekeeping_cpumask(HK_TYPE_DOMAIN));
> 	cpumask_andnot(full_hk_cpus, full_hk_cpus, isolated_cpus);
> 	cpumask_and(full_hk_cpus, full_hk_cpus, cpu_active_mask);
> 	if (!cpumask_weight_andnot(full_hk_cpus, new_cpus))
> 		prs_err = PERR_HKEEPING;
> ...
> }
> 
> Because the newly unisolated CPU is missing from HK_TYPE_DOMAIN,
> full_hk_cpus stays empty and every remaining isolated sibling partition is
> falsely invalidated with PERR_HKEEPING.  Using HK_TYPE_DOMAIN_BOOT here
> instead of HK_TYPE_DOMAIN would avoid this, since isolated_cpus is already
> masked out on the next line.
> 
>> +
>> +	compute_effective_cpumask(&new_cpus, cs, parent);
> 
> [Severity: Medium]
> Is the earlier compute_effective_cpumask() call dead work for local
> partitions, and can it prematurely invalidate a child partition?
> 
> On the local partition path, new_cpus is not read before this second
> compute_effective_cpumask() overwrites it.  For a valid local partition, the
> first call runs compute_partition_effective_cpumask(), repeating its
> descendant and sibling walks and potentially invalidating a valid child
> partition in place with PERR_NOCPUS even when cs itself is about to be
> disabled with PERR_HOTPLUG or PERR_HKEEPING instead of letting the child
> fail with PERR_INVPARENT.
> 
> Separately, calling local_partition_update() on every valid isolated local
> partition on every CPU or memory hotplug event reaches
> prstate_housekeeping_conflict() when nohz_full is enabled, where
> alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL) returns PERR_HKEEPING on
> allocation failure under CONFIG_CPUMASK_OFFSTACK=y and spuriously disables a
> healthy isolated partition under memory pressure.
> 

The baseline does the same: it computes the effective CPUs first and
invalidates cs after, so a child partition may already be invalidated 

with PERR_NOCPUS there. This patch does not change the order. The child
is invalidated either way, only the error code may differ.


>> +
>>   update_tasks:
>> -	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
>> +	/*
>> +	 * The parent may have cleared its effective_xcpus or invalidated cs
>> +	 * in place, update it as update_cpumasks_hier() does.
>> +	 */
>> +	if (cpuset_v2() && !is_partition_valid(cs)) {
>> +		spin_lock_irq(&callback_lock);
>> +		if (!cpumask_empty(cs->exclusive_cpus))
>> +			compute_excpus(cs, cs->effective_xcpus);
>> +		else
>> +			cpumask_clear(cs->effective_xcpus);
>> +		spin_unlock_irq(&callback_lock);
>> +	}
>> +	/* A partition state change may have updated effective_cpus already */
>> +	cpus_updated = cs->partition_root_state != old_prs ||
>> +		       !cpumask_equal(&new_cpus, cs->effective_cpus);
>>   	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
>>   	if (!cpus_updated && !mems_updated)
>>   		goto unlock;	/* Hotplug doesn't affect this cpuset */
> 
> [Severity: Medium]
> Why acquire callback_lock unconditionally for every non-partition cgroup on
> every hotplug event?
> 
> cpuset_handle_hotplug() calls cpuset_hotplug_update_tasks() on every
> descendant cgroup under top_cpuset.  On cgroup v2, this takes the global
> IRQ-disabling callback_lock (contended by cpuset_cpus_allowed() and
> cpuset_mems_allowed()) and zeroes cs->effective_xcpus even for unaffected
> cgroups where both exclusive_cpus and effective_xcpus are already empty, and
> takes callback_lock twice back-to-back for affected cgroups (here and again
> in hotplug_update_tasks()).
> 
> Since cpuset_mutex is already held, checking whether effective_xcpus
> actually changes before taking callback_lock would avoid the lock contention
> and cacheline dirtying across all member cgroups.
> 

Right, a member without cpuset.cpus.exclusive has nothing to update. 

I will skip it in the next version:

	  if (cpuset_v2() && !is_partition_valid(cs) &&
		  (!cs_is_member(cs) || !cpumask_empty(cs->exclusive_cpus))) {

-- 
Best regards
Ridong

