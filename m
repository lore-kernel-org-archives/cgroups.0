Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616855;
	b=zMYjasX/013tDvKN0ISOW+mxFsD5nfyJUTQwFNXsMfw07NVAS35Ud7074CZSNVsJkzLB
	 IUTPx8n26/EPUrBI2QWXVZwmyd75Sjet3IjDgBLISfSiRJ9Nt+fiw6OdSy2YGDeR+mxfD
	 RUzt0qPRMAn2zeUs/mTjyvOcRU1A01ENQ/2+LLZVCI8QdMm/puZKZcpkTud6RH/3kI/jx
	 fMq4GEO4nR1bjncjKrBRTjc+OiMqDIcaezhu5HFnIogPygFh/RZRWZ/Ao2Km94hHrHFkb
	 bSJtMZMiVzlxeqHdC4wuh10KTrGVMkuMq4E/CZvIQ7invCnQqPEYqR1s1QEBLlXt2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616855;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=rXT2XP5c69is9p2keyJNKCxBj+maIXPrTTgR3YJAaE4=;
	b=YpQXzYrbUVSzrNAsrRr+m6G/C9Ey6kiryz/VHvGEXWq6U5wDRj1lsWOxXR6K6gBdehos
	 13jG1b4xBB7Sxi81yR4h1tTdxu3yjh24PbGDyEgl7OOhQdPlYps3YqEMtg0uYzf2496vs
	 mP7RcvS8UantFGepdkBHlNDnnOaQyuhdm1WP67+aHS3X6wvOTwoc+Cl9TN9xVegKRJlSq
	 aAqnY7El9XCD1OQKgc0K+DKQmj03MUU/ktEiRJKyOw7g4FzL3QEhkTX4QxGlJvvvoem3p
	 bhMkhYH4a4bp5CBFDxUpMqYVZjJp88F4tbUeF11Bthsmu4UZmHkJZEGDDKXslb+tDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TG2oK8oL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AAA606A333
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 04:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TG2oK8oL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796616854;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rXT2XP5c69is9p2keyJNKCxBj+maIXPrTTgR3YJAaE4=;
	b=TG2oK8oLdedzyXh8PHTU5mrB+aaIeru7/mSz8+4dguZrpi7D6o30DLsSNDdmxqc7I75zIy
	TbhSwO2LQP5y63d+q7E7CUaUKGoVeEPRgHfUpWv1Al3jECY2FHr0GzpSYBR07D2LOeARuf
	2zq70MMc/lUAMxyrNF746tT00QvdX+4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-295-T75uJ94nPjS6wYsJ7GhnTg-1; Mon,
 7 Dec 2026 04:14:09 +0000
X-MC-Unique: T75uJ94nPjS6wYsJ7GhnTg-1
X-Mimecast-MFC-AGG-ID: T75uJ94nPjS6wYsJ7GhnTg_1796616848
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AC7C819540DC;
	Mon,  7 Dec 2026 04:14:07 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 15B9818011EC;
	Mon,  7 Dec 2026 04:14:05 +0000 (UTC)
Message-ID: <1aa549ee-cd0a-45e6-805a-47f1050c587d@redhat.com>
Date: Sun, 6 Dec 2026 23:14:05 -0500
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
To: Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-12-ridong.chen@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261129024431.2485721-12-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 11/28/26 9:44 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
>
> Factor the partcmd_update handling without a new cpumask out of
> update_parent_effective_cpumask() into local_partition_update(), and
> the one with a new cpumask, used by partition_cpus_change(), into
> __local_partition_update().
>
> __local_partition_update() validates the new effective exclusive CPUs
> with validate_local_partition(), then:
>
>   - if the validation fails, a valid partition is invalidated with
>     partition_disable() and its load balance flag is updated, while an
>     invalid partition only has its error code updated. The error code
>     is kept if the parent is not a valid partition root, e.g. for a
>     remote partition invalidated by hotplug, as the cpuset can't become
>     a valid local partition anyway.
>   - if the validation passes, an invalid partition becomes valid again
>     with partition_enable(), and a valid partition has its CPUs updated
>     with partition_update().
>
> An invalid partition owns no CPU, so tmp->delmask is cleared for it.
> Otherwise the housekeeping check would count its CPUs as released and
> skip the check for the remaining housekeeping CPUs, as the old
> partcmd_update path did not pass a delmask for an invalid partition
> either.
>
> local_partition_update() computes the new effective exclusive CPUs
> with compute_excpus() as before. As in the old partcmd_update path, the
> sibling exclusivity check is only done for an invalid partition with an
> empty cpuset.cpus.exclusive, as a valid partition has passed it
> already.
>
> cpuset_hotplug_update_tasks() now calls local_partition_update() for
> both the invalidation and the revival of a local partition, instead of
> open coding the invalidation conditions. The only exception is when
> subpartitions_cpus becomes empty because no CPU is left for
> top_cpuset, in which case the local partition is disabled directly
> with PERR_HOTPLUG. As before, an invalid partition is only revived if
> it has an active CPU in its exclusive CPUs, so it doesn't take CPUs
> back right after top_cpuset runs out of non-partition CPUs. A remote
> partition only needs the hotplug invalidation check, so jump to
> update_tasks right after it. As partition_disable() gives the CPUs
> back to the parent and updates effective_cpus of the cpuset directly,
> effective_cpus is saved before any partition state change and the new
> effective cpumask is compared against it. Otherwise the tasks of a
> partition invalidated by hotplug may be left with only the offlined
> CPUs.
>
> In update_cpumasks_hier(), the effective cpumask is always recomputed
> after local_partition_update(), as tmp->new_cpus may be reused by it.
> effective_cpus of the child is only updated after that, so an
> unvalidated cpumask is never exposed to its readers.
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>   kernel/cgroup/cpuset.c | 205 ++++++++++++++++++++++++++++++-----------
>   1 file changed, 149 insertions(+), 56 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index a32bf85e48ad..26061bb44798 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2090,6 +2090,109 @@ static int local_partition_enable(struct cpuset *cs,
>   	return 0;
>   }
>   
> +/**
> + * __local_partition_update - Update local partition configuration
> + * @cs: Target cpuset to update
> + * @xcpus: New exclusive CPU mask
I believe you should use the same description of @xcpus in 
partition_update() here to make clear that xcpus can be NULL.
> + * @excpus: New effective exclusive CPU mask
> + * @tmp: Temporary mask storage for intermediate calculations
> + * @excl_check: Flag to enable exclusivity validation
The optional excl_check() is making the code more complicated and it can 
be hard to for people to figure out where it is turned on or off. I 
think we should separate this optional part out of here and 
validate_local_partition() as a separate helper or open code it at 
local_partition_update(). It will simplify the code a bit.
> + *
> + * Handles updates to local CPU partition configurations by validating
> + * changes, managing state transitions, and propagating updates through
> + * the cpuset hierarchy.
> + *
> + * Note on exclusivity checking: Exclusivity validation is required when
> + * transitioning from an invalid to valid partition state. However, when
> + * updating cpus_allowed or exclusive_cpus, exclusivity should have already
> + * been verified by validate_change(). In such cases, excl_check must be
> + * false since the cs cpumasks are not yet updated.
> + *
> + * Return: Partition error code (PERR_NONE indicates success)
> + */
> +static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
> +				    struct cpumask *excpus, struct tmpmasks *tmp,
> +				    bool excl_check)
> +{
> +	struct cpuset *parent = parent_cs(cs);
> +	int part_error = PERR_NONE;	/* Partition error? */
> +	int old_prs, new_prs;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	/* For local partition only */
> +	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
> +		return PERR_NONE;
> +
> +	old_prs = cs->partition_root_state;
> +	/*
> +	 * If new_prs < 0, it might transition to valid partition state.
> +	 * Use absolute value for validation checks.
> +	 */
> +	new_prs = old_prs < 0 ? -old_prs : old_prs;
> +	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
> +	/*
> +	 * An invalid partition doesn't own any CPU, so it gives nothing back
> +	 * and the housekeeping check must not count any CPU as released.
> +	 */
> +	if (is_partition_valid(cs))
> +		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
> +	else
> +		cpumask_clear(tmp->delmask);
> +	part_error = validate_local_partition(cs, new_prs, excpus,
> +					      excl_check, tmp);
> +	if (part_error) {
> +		/*
> +		 * An invalid partition only needs to update its error code.
> +		 * Keep the error code if the parent is not a valid partition
> +		 * root, e.g. for an invalidated remote partition, as the
> +		 * cpuset can't become a valid local partition anyway.
> +		 */
> +		if (is_partition_valid(cs)) {
> +			partition_disable(cs, -new_prs, part_error, tmp);
> +			update_partition_sd_lb(cs, old_prs);
> +		} else if (is_partition_valid(parent)) {
> +			WRITE_ONCE(cs->prs_err, part_error);
> +		}
> +		return part_error;
> +	}
> +
> +	/* Nothing changes, return PERR_NONE */
> +	if (new_prs == old_prs &&
> +	    (cpumask_empty(tmp->addmask) && cpumask_empty(tmp->delmask)))
> +		return PERR_NONE;

The original code use addmask and delmask to compute the addition and 
subtraction to the parent effective_cpus for a valid partition. However, 
your new code doesn't use them as similar computation is done within the 
helpers themselves. So you can skip the computation here and just check 
if excpus == cs->effective_xcpus.

> +
> +	/*
> +	 * If partition was previously invalid but now passes checks,
> +	 * re-enable it and update related flags.
> +	 * Otherwise, partition state doesn't change, only cpumasks change.
> +	 */
> +	if (is_partition_invalid(cs)) {
> +		partition_enable(cs, parent, new_prs, excpus);
> +		update_partition_sd_lb(cs, old_prs);
> +	} else {
> +		partition_update(cs, new_prs, xcpus, excpus, tmp);
> +	}
> +
> +	cpuset_update_tasks_cpumask(parent, tmp->addmask);
> +	update_sibling_cpumasks(parent, cs, tmp);
> +	return PERR_NONE;
> +}
> +
> +static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
> +{
> +	/*
> +	 * A valid partition has passed the exclusivity check already. An
> +	 * invalid partition has to pass it before becoming valid again when
> +	 * cpuset.cpus.exclusive is empty.
> +	 */
> +	bool excl_check = is_partition_invalid(cs) &&
> +			  cpumask_empty(cs->exclusive_cpus);
> +
> +	compute_excpus(cs, tmp->new_cpus);
> +	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp,
> +					excl_check);
> +}
> +
>   /**
>    * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>    * @cs:      The cpuset that requests change in partition root state
> @@ -2127,9 +2230,9 @@ static int local_partition_enable(struct cpuset *cs,
>    * check for error and so partition_root_state and prs_err will be updated
>    * directly.
>    */
> -static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> -					   struct cpumask *newmask,
> -					   struct tmpmasks *tmp)
> +static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> +							  struct cpumask *newmask,
> +							  struct tmpmasks *tmp)
>   {
>   	struct cpuset *parent = parent_cs(cs);
>   	int adding;	/* Adding cpus to parent's effective_cpus	*/
> @@ -2149,23 +2252,6 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>   	adding = deleting = false;
>   	old_prs = new_prs = cs->partition_root_state;
>   
> -	if (cmd == partcmd_invalidate) {
> -		if (is_partition_invalid(cs))
> -			return 0;
> -
> -		/*
> -		 * Make the current partition invalid.
> -		 */
> -		if (is_partition_valid(parent))
> -			adding = cpumask_and(tmp->addmask,
> -					     cs->effective_xcpus,
> -					     parent->effective_xcpus);
> -		if (old_prs > 0)
> -			new_prs = -old_prs;
> -
> -		goto write_error;
> -	}
> -
>   	/*
>   	 * The parent must be a partition root.
>   	 * The new cpumask, if present, or the current cpus_allowed must
> @@ -2525,12 +2611,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>   		rcu_read_unlock();
>   
>   		if (update_parent) {
> -			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
> +			local_partition_update(cp, tmp);
>   			/*
>   			 * Capture current partition_root_state as it may have
>   			 * changed. Always recompute effective cpumask as tmp->new_cpus
>   			 * may be clobbered when update_sibling_cpumasks() is called
> -			 * within update_parent_effective_cpumask().
> +			 * within local_partition_update().
>   			 */
>   			new_prs = cp->partition_root_state;
>   			compute_effective_cpumask(tmp->new_cpus, cp, parent);
> @@ -2689,8 +2775,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
>   					   trialcs->effective_xcpus, tmp);
>   	} else {
>   		if (!trialcs->prs_err)
> -			update_parent_effective_cpumask(cs, partcmd_update,
> -							trialcs->effective_xcpus, tmp);
> +			__local_partition_update(cs, trialcs->exclusive_cpus,
> +						 trialcs->effective_xcpus, tmp, false);
>   		else if (is_partition_valid(cs))
>   			partition_disable(cs, -cs->partition_root_state,
>   					  trialcs->prs_err, tmp);
> @@ -4144,60 +4230,67 @@ void cpuset_force_rebuild(void)
>    */
>   static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>   {
> -	static cpumask_t new_cpus;
> +	static cpumask_t new_cpus, old_cpus;

Try not to create too many static cpumask_t variables. Depending on the 
distros, NODES_SHIFT can be up to 10. This means a cpumask_t variable 
can occupy up to 256 bytes in size. I would prefer to create more 
cpumask_var_t variables at boot time and use them here.

Cheers,
Longman

