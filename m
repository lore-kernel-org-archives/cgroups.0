Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625060;
	b=RjuudA0fmuYqVlecQ9qolI98E8N93XptTPGc2baobWsmiFCu0LXTWVATX3HJJbTvEGG7
	 QCUMI0d93ULzmA27K7MuFcBMPvM53JiUOFgu2WVmK1KIwJptnHz7Xbtn8CEooUVKTP6aS
	 uLGIa4l+bRb1LPHcLEr2Vl8/ro+KbON9VJrt/GBMi3ztdB1RLcr5mnw16GtivL/yMGK3/
	 VLnoqFS2FmOg5FTkPCoD49NSmnoVUvLAKpNWMnP5zoCOGUjJTCf/OuWCiqKWifFjby65q
	 LJkAnSqu8/m02HkQJb+E19ohEYJBO5UwoIeU8SP9GEl8sLA4E93qUt1unF6sYT706Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625060;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nbo6nXNFU5w++MMsL+erkcRVdFcLGP5lMlMsE9FARoU=;
	b=WsrDEfTxw5yrE37+bWumjkYc4ZpU6IWqswoW+p4ybl0b6GUI74Htb/RkUMfBb6ALxi9h
	 8sXDupq0RnkdMS5UA+xlwv7DAnCix2HFyPrERaD+BhLgA0ODCa+uo700LK2CrSJkbxmFJ
	 znbPweA4ix/3A1QCsCIC1GRqTHcApzy8MGaJNKPXSmEXUKAEDFDoFcJ3GQFC0UokYUFp9
	 v+IrIFGUAemywZqN80eQIOVG0bALemx1t6cvmfegJyu7utk1bkV5EM4JiZrnfi1jIHE+l
	 Y5+eD8p4P/NglvkIdElbxTuYZi26AYU1zOVKK/8j1rBs30qGI/C/oYa5QsYjomdUZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wpNoGtJh;
	arc=none smtp.remote-ip=91.218.175.60
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9519A606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9519A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wpNoGtJh
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OFtxkia+WcQVsEjucPm5x1qjKKrbAlY0X8oBdQ0k+Wc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796625056; v=1; x=1797229856;
 b=wpNoGtJhs5Pyp8hFd2ZSR+TK1EUTv9SMh0kI/BZwHbsva+18xiFJSQTS30VP4zI59G5BFcaM
 lhhTiXMvF27Pr2povjR0R/ErOJX52iSJLcW9583vvd2wHiXhvgopIRhQSx9GoX+76ZM5GJL5Lat
 b99hRheN48sGnfNLnS2krL/g=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eb01cf054fbe8565;
	Mon, 07 Dec 2026 06:30:56 +0000
X-Mizu-Trace-ID: eb01cf054fbe8565
X-Migadu-Flow: FLOW_OUT
Message-ID: <63b710b7-5550-488c-8165-846b83f15437@linux.dev>
Date: Mon, 7 Dec 2026 14:30:49 +0800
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
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-12-ridong.chen@linux.dev>
 <1aa549ee-cd0a-45e6-805a-47f1050c587d@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <1aa549ee-cd0a-45e6-805a-47f1050c587d@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


[...]

Hi Longman,

Thank you for your review,

>>   }
>> +/**
>> + * __local_partition_update - Update local partition configuration
>> + * @cs: Target cpuset to update
>> + * @xcpus: New exclusive CPU mask
> I believe you should use the same description of @xcpus in partition_update() 

Will do.

> here to make clear that xcpus can be NULL.
>> + * @excpus: New effective exclusive CPU mask
>> + * @tmp: Temporary mask storage for intermediate calculations
>> + * @excl_check: Flag to enable exclusivity validation
> The optional excl_check() is making the code more complicated and it can be hard 
> to for people to figure out where it is turned on or off. I think we should 
> separate this optional part out of here and validate_local_partition() as a 
> separate helper or open code it at local_partition_update(). It will simplify 
> the code a bit.

Agreed. local_partition_update() is the only caller that needs it, so
I'll open code the check there and drop excl_check from both
validate_local_partition() and __local_partition_update().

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
>> +                    struct cpumask *excpus, struct tmpmasks *tmp,
>> +                    bool excl_check)
>> +{
>> +    struct cpuset *parent = parent_cs(cs);
>> +    int part_error = PERR_NONE;    /* Partition error? */
>> +    int old_prs, new_prs;
>> +
>> +    lockdep_assert_cpuset_lock_held();
>> +    /* For local partition only */
>> +    if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
>> +        return PERR_NONE;
>> +
>> +    old_prs = cs->partition_root_state;
>> +    /*
>> +     * If new_prs < 0, it might transition to valid partition state.
>> +     * Use absolute value for validation checks.
>> +     */
>> +    new_prs = old_prs < 0 ? -old_prs : old_prs;
>> +    cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
>> +    /*
>> +     * An invalid partition doesn't own any CPU, so it gives nothing back
>> +     * and the housekeeping check must not count any CPU as released.
>> +     */
>> +    if (is_partition_valid(cs))
>> +        cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
>> +    else
>> +        cpumask_clear(tmp->delmask);
>> +    part_error = validate_local_partition(cs, new_prs, excpus,
>> +                          excl_check, tmp);
>> +    if (part_error) {
>> +        /*
>> +         * An invalid partition only needs to update its error code.
>> +         * Keep the error code if the parent is not a valid partition
>> +         * root, e.g. for an invalidated remote partition, as the
>> +         * cpuset can't become a valid local partition anyway.
>> +         */
>> +        if (is_partition_valid(cs)) {
>> +            partition_disable(cs, -new_prs, part_error, tmp);
>> +            update_partition_sd_lb(cs, old_prs);
>> +        } else if (is_partition_valid(parent)) {
>> +            WRITE_ONCE(cs->prs_err, part_error);
>> +        }
>> +        return part_error;
>> +    }
>> +
>> +    /* Nothing changes, return PERR_NONE */
>> +    if (new_prs == old_prs &&
>> +        (cpumask_empty(tmp->addmask) && cpumask_empty(tmp->delmask)))
>> +        return PERR_NONE;
> 
> The original code use addmask and delmask to compute the addition and 
> subtraction to the parent effective_cpus for a valid partition. However, your 
> new code doesn't use them as similar computation is done within the helpers 
> themselves. So you can skip the computation here and just check if excpus == cs- 
>  >effective_xcpus.
> 

The masks are still needed: tmp->delmask is used by the housekeeping
check in validate_local_partition(), and partition_update() takes
tmp->addmask/delmask as input. But you are right about the check. As
partition_update() now returns false when nothing changes, the early
return is not needed, and I'll remove it.

>> +
>> +    /*
>> +     * If partition was previously invalid but now passes checks,
>> +     * re-enable it and update related flags.
>> +     * Otherwise, partition state doesn't change, only cpumasks change.
>> +     */
>> +    if (is_partition_invalid(cs)) {
>> +        partition_enable(cs, parent, new_prs, excpus);
>> +        update_partition_sd_lb(cs, old_prs);
>> +    } else {
>> +        partition_update(cs, new_prs, xcpus, excpus, tmp);
>> +    }
>> +
>> +    cpuset_update_tasks_cpumask(parent, tmp->addmask);
>> +    update_sibling_cpumasks(parent, cs, tmp);
>> +    return PERR_NONE;
>> +}
>> +
>> +static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>> +{
>> +    /*
>> +     * A valid partition has passed the exclusivity check already. An
>> +     * invalid partition has to pass it before becoming valid again when
>> +     * cpuset.cpus.exclusive is empty.
>> +     */
>> +    bool excl_check = is_partition_invalid(cs) &&
>> +              cpumask_empty(cs->exclusive_cpus);
>> +
>> +    compute_excpus(cs, tmp->new_cpus);
>> +    return __local_partition_update(cs, NULL, tmp->new_cpus, tmp,
>> +                    excl_check);
>> +}
>> +
>>   /**
>>    * update_parent_effective_cpumask - update effective_cpus mask of parent 
>> cpuset
>>    * @cs:      The cpuset that requests change in partition root state
>> @@ -2127,9 +2230,9 @@ static int local_partition_enable(struct cpuset *cs,
>>    * check for error and so partition_root_state and prs_err will be updated
>>    * directly.
>>    */
>> -static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>> -                       struct cpumask *newmask,
>> -                       struct tmpmasks *tmp)
>> +static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, 
>> int cmd,
>> +                              struct cpumask *newmask,
>> +                              struct tmpmasks *tmp)
>>   {
>>       struct cpuset *parent = parent_cs(cs);
>>       int adding;    /* Adding cpus to parent's effective_cpus    */
>> @@ -2149,23 +2252,6 @@ static int update_parent_effective_cpumask(struct 
>> cpuset *cs, int cmd,
>>       adding = deleting = false;
>>       old_prs = new_prs = cs->partition_root_state;
>> -    if (cmd == partcmd_invalidate) {
>> -        if (is_partition_invalid(cs))
>> -            return 0;
>> -
>> -        /*
>> -         * Make the current partition invalid.
>> -         */
>> -        if (is_partition_valid(parent))
>> -            adding = cpumask_and(tmp->addmask,
>> -                         cs->effective_xcpus,
>> -                         parent->effective_xcpus);
>> -        if (old_prs > 0)
>> -            new_prs = -old_prs;
>> -
>> -        goto write_error;
>> -    }
>> -
>>       /*
>>        * The parent must be a partition root.
>>        * The new cpumask, if present, or the current cpus_allowed must
>> @@ -2525,12 +2611,12 @@ static void update_cpumasks_hier(struct cpuset *cs, 
>> struct tmpmasks *tmp,
>>           rcu_read_unlock();
>>           if (update_parent) {
>> -            update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
>> +            local_partition_update(cp, tmp);
>>               /*
>>                * Capture current partition_root_state as it may have
>>                * changed. Always recompute effective cpumask as tmp->new_cpus
>>                * may be clobbered when update_sibling_cpumasks() is called
>> -             * within update_parent_effective_cpumask().
>> +             * within local_partition_update().
>>                */
>>               new_prs = cp->partition_root_state;
>>               compute_effective_cpumask(tmp->new_cpus, cp, parent);
>> @@ -2689,8 +2775,8 @@ static void partition_cpus_change(struct cpuset *cs, 
>> struct cpuset *trialcs,
>>                          trialcs->effective_xcpus, tmp);
>>       } else {
>>           if (!trialcs->prs_err)
>> -            update_parent_effective_cpumask(cs, partcmd_update,
>> -                            trialcs->effective_xcpus, tmp);
>> +            __local_partition_update(cs, trialcs->exclusive_cpus,
>> +                         trialcs->effective_xcpus, tmp, false);
>>           else if (is_partition_valid(cs))
>>               partition_disable(cs, -cs->partition_root_state,
>>                         trialcs->prs_err, tmp);
>> @@ -4144,60 +4230,67 @@ void cpuset_force_rebuild(void)
>>    */
>>   static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks 
>> *tmp)
>>   {
>> -    static cpumask_t new_cpus;
>> +    static cpumask_t new_cpus, old_cpus;
> 
> Try not to create too many static cpumask_t variables. Depending on the distros, 
> NODES_SHIFT can be up to 10. This means a cpumask_t variable can occupy up to 
> 256 bytes in size. I would prefer to create more cpumask_var_t variables at boot 
> time and use them here.
> 
Good point. I'll drop old_cpus instead of allocating another cpumask.
cs->effective_cpus can only be changed by the partition updates in
cpuset_hotplug_update_tasks() when the partition state changes, e.g.
by reset_partition_data() when the partition is invalidated. If the
state is unchanged, partition_update() only changes the parent's
effective_cpus and cs->effective_xcpus. So I'll update the tasks when
either the partition state or the effective cpumask changes:

cpus_updated = cs->partition_root_state != old_prs ||
		!cpumask_equal(&new_cpus, cs->effective_cpus);

v7 was sent before your reply, so these will be in v8.

v7: 
https://lore.kernel.org/cgroups/20261207030509.3673785-1-ridong.chen@linux.dev/T/#t

-- 
Best regards
Ridong

