Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610503;
	b=zI7Snl5dYVjsrQbFunzh4wXQuoOCRyTERMA6IV/qTJWMrtp7RJbfp2RPMBOIdRtwxv03
	 X5xYMrDGtru0d81TZ1PAlUdVBd17udnGzXtVJIMStBn/QGbuKVYuaJoFThKKGYvIAfX9e
	 UCPl8gOc3pi1dO7fOlGmxszlZxDKRtfk4Q0OASAvmyawlBOpuCDc+Vnk1DVL/+Qy4Lqr4
	 y10XYNbsLiKyHOIKqBOITuGLfVRdL34g812QolSgRrXSAuff5D4SaeaN05fs5zvxxj8Yu
	 22JU4BTQj8ZNs8Eip2vKNAS7YcNr7Rp5/aVE2eA/1mqAaBJ2Jxj7iwvY8354mBq98TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hmrw7yRtp2Zfs95Y86O4t4ysR7/7A4wFGzAqrIGl+M0=;
	b=M9Ag07ejiB+MS3ilvCcZqxWp9W+xWSNVETRDeQwmflAcNBWSV03tKAHE646tiyEaVYrl
	 F733/olz+2xhEJ+y/RHzXbXYUX1kGhjJhuKc8kkp5vC2qgqpwywKN8nGzieRwW6PQQEiQ
	 2LCGNltPpkeO4pcdp5eQ0ymtB2JWQ17+ablIh3p9FwwZZZ6znWEcTMDobc8du93sqN25/
	 +ck9yiPghEigCcb6kM54dlpgx/BARbZK1WEsC5amIfU+ZsNhqgI/bwVCVP/bUJhnvEVIe
	 m6JyIkH+CHOnn2xHOSDw2KNTicC43Fo8dhMPNO3+F1SG8cIuHdCL4fquGYRKg4vouBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wf8s7zJT;
	arc=none smtp.remote-ip=95.215.58.141
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A33606A321
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 02:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wf8s7zJT
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kMFA0CqeAdjtWIiGjGFT32frSEDKcIaRIw+bIj2qR4Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796610500; v=1; x=1797215300;
 b=wf8s7zJTGNNoACL21HgHncDgQG0XVQgZXvX9jgvvsIOCPToUMVJhGd6Ad4vfUWBjjSKIyxUq
 R853rKNA7NcWtZ1+4139M1nSNkAZK+M2DGT7pwwmZNgYQ7oXlz+puqLVo8XA0FBeREkHcfP6J7O
 2JoUr6vOtitm9huSFDHLFVHU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7bbf82c95ef7be79;
	Mon, 07 Dec 2026 02:28:20 +0000
X-Mizu-Trace-ID: 7bbf82c95ef7be79
X-Migadu-Flow: FLOW_OUT
Message-ID: <d22079d4-08b2-4b21-a511-52c90d0c52bb@linux.dev>
Date: Mon, 7 Dec 2026 10:28:12 +0800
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
Subject: Re: [PATCH v6 11/12] cpuset: introduce local_partition_update()
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-12-ridong.chen@linux.dev>
 <a167ef82-e354-46bb-9b9c-8fd6839b992a@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <a167ef82-e354-46bb-9b9c-8fd6839b992a@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


[...]
> Hi Ridong,
> 
> This seems to be the most complex patch in the series. I went through Sashiko's review carefully because I noticed that some of my previous review comments on other patches overlapped with Sashiko's findings. To avoid repeating the same feedback, I'm only raising the following points that I didn't see covered in Sashiko's review.

Thanks for the careful review. Yes, this patch is indeed a bit complex.
In v7 I split it into two patches, one adding local_partition_update()
and one switching the callers over to it, which should make it easier
to review.

> 
>> ---
>>   kernel/cgroup/cpuset.c | 205 ++++++++++++++++++++++++++++++-----------
>>   1 file changed, 149 insertions(+), 56 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index a32bf85e48ad..26061bb44798 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2090,6 +2090,109 @@ static int local_partition_enable(struct cpuset *cs,
>>   	return 0;
>>   }
>>   
>> +/**
>> + * __local_partition_update - Update local partition configuration
>> + * @cs: Target cpuset to update
>> + * @xcpus: New exclusive CPU mask
>> + * @excpus: New effective exclusive CPU mask
>> + * @tmp: Temporary mask storage for intermediate calculations
>> + * @excl_check: Flag to enable exclusivity validation
>> + *
>> + * Handles updates to local CPU partition configurations by validating
>> + * changes, managing state transitions, and propagating updates through
>> + * the cpuset hierarchy.
>> + *
>> + * Note on exclusivity checking: Exclusivity validation is required when
>> + * transitioning from an invalid to valid partition state. However, when
>> + * updating cpus_allowed or exclusive_cpus, exclusivity should have already
>> + * been verified by validate_change(). In such cases, excl_check must be
>> + * false since the cs cpumasks are not yet updated.
>> + *
>> + * Return: Partition error code (PERR_NONE indicates success)
>> + */
>> +static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>> +				    struct cpumask *excpus, struct tmpmasks *tmp,
>> +				    bool excl_check)
>> +{
>> +	struct cpuset *parent = parent_cs(cs);
>> +	int part_error = PERR_NONE;	/* Partition error? */
>> +	int old_prs, new_prs;
>> +
>> +	lockdep_assert_cpuset_lock_held();
>> +	/* For local partition only */
>> +	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
>> +		return PERR_NONE;
>> +
>> +	old_prs = cs->partition_root_state;
>> +	/*
>> +	 * If new_prs < 0, it might transition to valid partition state.
> 
> Should the comment refer to old_prs instead of new_prs?
> 

Right, the comment was confusing. It is reworded in v7 as:

	/* An invalid partition is validated with its valid state */

>> +	 * Use absolute value for validation checks.
>> +	 */
>> +	new_prs = old_prs < 0 ? -old_prs : old_prs;
>> +	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
>> +	/*
>> +	 * An invalid partition doesn't own any CPU, so it gives nothing back
>> +	 * and the housekeeping check must not count any CPU as released.
>> +	 */
>> +	if (is_partition_valid(cs))
>> +		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
>> +	else
>> +		cpumask_clear(tmp->delmask);
>> +	part_error = validate_local_partition(cs, new_prs, excpus,
>> +					      excl_check, tmp);
> 
> I noticed that the partition invalidation reason changes in the following case. I think the original PERR_NOCPUS describes this situation more accurately.
> I tested this on both the baseline kernel and the complete v6 series on a 32-vCPU x86-64 VM, with CPUs 0-31 online and no isolcpus or nohz_full boot parameters.
> 
> cd /sys/fs/cgroup
> echo +cpuset > cgroup.subtree_control
> 
> mkdir A
> echo 0-7 > A/cpuset.cpus
> echo 0-7 > A/cpuset.cpus.exclusive
> echo +cpuset > A/cgroup.subtree_control
> echo root > A/cpuset.cpus.partition
> 
> mkdir A/B
> echo 4-7 > A/B/cpuset.cpus
> echo 4-7 > A/B/cpuset.cpus.exclusive
> echo root > A/B/cpuset.cpus.partition
> 
> echo 0-3 > A/cpuset.cpus.exclusive
> cat A/B/cpuset.cpus.partition
> 
> Before the patch:
> root invalid (Parent unable to distribute cpu downstream)
> With v6:
> root invalid (Invalid cpu list in cpuset.cpus.exclusive)
> 
> The child's configured masks remain unchanged and nonempty,its parent simply no longer grants it any of those CPUs.
> Since the partition becomes invalid because the parent has withdrawn its CPU allocation,I think PERR_NOCPUS is more descriptive here. Do you think this path should retain the original reason?
> 

Agreed. In v7, validate_local_partition() returns PERR_NOCPUS when the
effective exclusive CPUs are empty while cpuset.cpus.exclusive (or
cpuset.cpus) is not, so your test case reports "Parent unable to
distribute cpu downstream" again. PERR_CPUSEMPTY is only reported when
the user cpumasks themselves are empty.

> 
>> +	if (part_error) {
>> +		/*
>> +		 * An invalid partition only needs to update its error code.
>> +		 * Keep the error code if the parent is not a valid partition
>> +		 * root, e.g. for an invalidated remote partition, as the
>> +		 * cpuset can't become a valid local partition anyway.
>> +		 */
>> +		if (is_partition_valid(cs)) {
>> +			partition_disable(cs, -new_prs, part_error, tmp);
>> +			update_partition_sd_lb(cs, old_prs);
>> +		} else if (is_partition_valid(parent)) {
>> +			WRITE_ONCE(cs->prs_err, part_error);
>> +		}
>> +		return part_error;
>> +	}
>> +
>> +	/* Nothing changes, return PERR_NONE */
>> +	if (new_prs == old_prs &&
>> +	    (cpumask_empty(tmp->addmask) && cpumask_empty(tmp->delmask)))
>> +		return PERR_NONE;
>> +
>> +	/*
>> +	 * If partition was previously invalid but now passes checks,
>> +	 * re-enable it and update related flags.
>> +	 * Otherwise, partition state doesn't change, only cpumasks change.
>> +	 */
>> +	if (is_partition_invalid(cs)) {
>> +		partition_enable(cs, parent, new_prs, excpus);
>> +		update_partition_sd_lb(cs, old_prs);
>> +	} else {
>> +		partition_update(cs, new_prs, xcpus, excpus, tmp);
>> +	}
>> +
>> +	cpuset_update_tasks_cpumask(parent, tmp->addmask);
>> +	update_sibling_cpumasks(parent, cs, tmp);
>> +	return PERR_NONE;
>> +}
>> +
>> +static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>> +{
>> +	/*
>> +	 * A valid partition has passed the exclusivity check already. An
>> +	 * invalid partition has to pass it before becoming valid again when
>> +	 * cpuset.cpus.exclusive is empty.
>> +	 */
>> +	bool excl_check = is_partition_invalid(cs) &&
>> +			  cpumask_empty(cs->exclusive_cpus);
>> +
>> +	compute_excpus(cs, tmp->new_cpus);
>> +	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp,
>> +					excl_check);
>> +}
>> +
>>   /**
>>    * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>>    * @cs:      The cpuset that requests change in partition root state
>> @@ -2127,9 +2230,9 @@ static int local_partition_enable(struct cpuset *cs,
>>    * check for error and so partition_root_state and prs_err will be updated
>>    * directly.
>>    */
>> -static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>> -					   struct cpumask *newmask,
>> -					   struct tmpmasks *tmp)
>> +static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>> +							  struct cpumask *newmask,
>> +							  struct tmpmasks *tmp)
>>   {
>>   	struct cpuset *parent = parent_cs(cs);
>>   	int adding;	/* Adding cpus to parent's effective_cpus	*/
>> @@ -2149,23 +2252,6 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>>   	adding = deleting = false;
>>   	old_prs = new_prs = cs->partition_root_state;
>>   
>> -	if (cmd == partcmd_invalidate) {
>> -		if (is_partition_invalid(cs))
>> -			return 0;
>> -
>> -		/*
>> -		 * Make the current partition invalid.
>> -		 */
>> -		if (is_partition_valid(parent))
>> -			adding = cpumask_and(tmp->addmask,
>> -					     cs->effective_xcpus,
>> -					     parent->effective_xcpus);
>> -		if (old_prs > 0)
>> -			new_prs = -old_prs;
>> -
>> -		goto write_error;
>> -	}
>> -
>>   	/*
>>   	 * The parent must be a partition root.
>>   	 * The new cpumask, if present, or the current cpus_allowed must
>> @@ -2525,12 +2611,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>>   		rcu_read_unlock();
>>   
>>   		if (update_parent) {
>> -			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
>> +			local_partition_update(cp, tmp);
>>   			/*
>>   			 * Capture current partition_root_state as it may have
>>   			 * changed. Always recompute effective cpumask as tmp->new_cpus
>>   			 * may be clobbered when update_sibling_cpumasks() is called
>> -			 * within update_parent_effective_cpumask().
>> +			 * within local_partition_update().
>>   			 */
>>   			new_prs = cp->partition_root_state;
>>   			compute_effective_cpumask(tmp->new_cpus, cp, parent);
>> @@ -2689,8 +2775,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
>>   					   trialcs->effective_xcpus, tmp);
>>   	} else {
>>   		if (!trialcs->prs_err)
>> -			update_parent_effective_cpumask(cs, partcmd_update,
>> -							trialcs->effective_xcpus, tmp);
>> +			__local_partition_update(cs, trialcs->exclusive_cpus,
>> +						 trialcs->effective_xcpus, tmp, false);
>>   		else if (is_partition_valid(cs))
>>   			partition_disable(cs, -cs->partition_root_state,
>>   					  trialcs->prs_err, tmp);
>> @@ -4144,60 +4230,67 @@ void cpuset_force_rebuild(void)
>>    */
>>   static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>>   {
>> -	static cpumask_t new_cpus;
>> +	static cpumask_t new_cpus, old_cpus;
>>   	static nodemask_t new_mems;
>>   	bool cpus_updated;
>>   	bool mems_updated;
>> -	int partcmd = -1;
>>   	struct cpuset *parent;
>>   
>>   	wait_attach_done_lock();
>>   	parent = parent_cs(cs);
>> +	/*
>> +	 * Partition state changes below may update effective_cpus directly,
>> +	 * save it to check if tasks need to be updated.
>> +	 */
>> +	cpumask_copy(&old_cpus, cs->effective_cpus);
>>   	compute_effective_cpumask(&new_cpus, cs, parent);
>>   	compute_effective_nodemask(&new_mems, cs, parent);
>>   
>>   	if (!tmp || !cs->partition_root_state)
>>   		goto update_tasks;
>>   
>> -	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
>> -				       (cpumask_empty(&new_cpus) &&
>> -					partition_is_populated(cs, NULL)))) {
>> -		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>> -				  tmp);
>> -		compute_effective_cpumask(&new_cpus, cs, parent);
>> +	/*
>> +	 * Compute effective_cpus for valid partition root, may invalidate
>> +	 * child partition roots if necessary.
>> +	 */
>> +	if (is_remote_partition(cs)) {
>> +		if (cpumask_empty(subpartitions_cpus) ||
>> +		    (cpumask_empty(&new_cpus) &&
>> +		     partition_is_populated(cs, NULL))) {
>> +			partition_disable(cs, -cs->partition_root_state,
>> +					  PERR_HOTPLUG, tmp);
>> +			compute_effective_cpumask(&new_cpus, cs, parent);
>> +		}
>> +		goto update_tasks;
>>   	}
>>   
>>   	/*
>> -	 * Force the partition to become invalid if either one of
>> -	 * the following conditions hold:
>> -	 * 1) empty effective cpus but not valid empty partition.
>> -	 * 2) parent is invalid or doesn't grant any cpus to child
>> -	 *    partitions.
>> -	 * 3) subpartitions_cpus is empty.
>> +	 * The subpartitions_cpus may be cleared if no CPUs remain available for
>> +	 * the top_cpuset. In this case, disable the local partition directly.
>> +	 * Otherwise, local_partition_update() will handle the automatic
>> +	 * transition between valid and invalid partition states.
>>   	 */
>> -	if (is_local_partition(cs) &&
>> -	    (!is_partition_valid(parent) ||
>> -	     tasks_nocpu_error(parent, cs, &new_cpus) ||
>> -	     cpumask_empty(subpartitions_cpus)))
>> -		partcmd = partcmd_invalidate;
>> +	if (is_local_partition(cs) && cpumask_empty(subpartitions_cpus))
>> +		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>> +				  tmp);
>>   	/*
>> -	 * On the other hand, an invalid partition root may be transitioned
>> -	 * back to a regular one if its effective xcpus has an active CPU.
>> +	 * Only try to revive an invalid partition if it has an active CPU,
>> +	 * or it may take back CPUs that other partitions need when top_cpuset
>> +	 * has just run out of non-partition CPUs.
>>   	 */
>> -	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
>> -		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
>> -		partcmd = partcmd_update;
>> +	else if (is_partition_valid(cs) ||
>> +		 cpumask_intersects(user_xcpus(cs), cpu_active_mask))
>> +		local_partition_update(cs, tmp);
>>   
>> -	if (partcmd >= 0) {
>> -		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
>> -		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
>> -			compute_effective_cpumask(&new_cpus, cs, parent);
>> -			cpuset_force_rebuild();
>> -		}
>> -	}
>> +	/*
>> +	 * Recompute effective CPU mask after partition state update:
>> +	 * - For valid partitions: calculate partition-specific effective CPUs
>> +	 * - For invalid partitions: compute member effective CPU mask
>> +	 */
>> +	compute_effective_cpumask(&new_cpus, cs, parent);
>>   
>>   update_tasks:
>> -	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
>> +	cpus_updated = !cpumask_equal(&new_cpus, &old_cpus);
>>   	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
>>   	if (!cpus_updated && !mems_updated)
>>   		goto unlock;	/* Hotplug doesn't affect this cpuset */
> 

-- 
Best regards
Ridong

