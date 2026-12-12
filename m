Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070639;
	b=sSwVTwMrhffO+dqZ9Z8ivaUBg3QW7mi2CinCUxiZjECmm1AMArgSxGSQXLu5lbOpavuT
	 kMo5P7tzuw1ouTKkGJuSLUoF9f4IwkWwX/tQdhkomMulshHWK9noMKDzP3GvdhyPtLPZH
	 xsbTBgnwo3ygSk30iS4jpkAihZ1nZHA9OM8usmNaNFDXH5pYADqHSDkIoa6dGRhqw45ze
	 IpYp/CEPCCPlNuQEUeJ6M0cvcGxszdOmJCFN5MHIOJpY+9QCs0lDgcTqJFsEtBsZ4k3/j
	 gTf3V3HYRICB44HhJAkM28RDPLr0BxIX7Fn5z4cKzU7p7mRW41i/VF9I6xP19kaF4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070639;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H4svd7f2gXgex2AaelalPSN9Wpilx8kxVRoz9APycKw=;
	b=zFGs9npDJGYXKkEh8U6swStibCxWJmGxogGchckAf3JvHp2XSFYOmjE4UKNkbAK2y3TX
	 tV2vxAyojyqzm8q3WA7H0jG9LfPfgmimkohjk9vixq6W/yxPj/hDroj6lFj/30sBdAM1l
	 xa+bpX9oK4aXUoBGcrN8ySvNcXPr93TFIIy2uaQsUlGkAxmwXJuv+fL/BMS+IF+jphLjQ
	 e4KCg/ljc07o+Ej4K4ffrHQRzqGx/VAKV1+HfDxD1oKWL6kgC6LseYlvmex7HBfa4fYwK
	 Aj/+qluEWUNVbKhmzf34BVGRoVF9piOc9W8TVDf7lTHFCGA1VULsszIF3Qsmxf5iH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MO8zoWZh;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D13606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MO8zoWZh
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7YEDbTu1dXhNJGIsuSW7wwBqBOafNEmtxq9o5XSGIkM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797070636; v=1; x=1797675436;
 b=MO8zoWZhzdDQkBRGH5wsn4BmLQrvi243alsdq4hMUAYq/zhBckwZvWEXPk/YohEkD6T9FV2k
 zp0K0sVWH2LVGvoHVSA/UNvJ29wG3+KlVbeuq6R1sfI/I7weH5+9y5x1UDEQsyW9m9S/vitfgSF
 4G5zxviAbAINDru1NcE3tJlM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b2848ce290d2840b;
	Sat, 12 Dec 2026 10:17:15 +0000
X-Mizu-Trace-ID: b2848ce290d2840b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e6cfd50d-d15b-4aef-b999-292e43477ac2@linux.dev>
Date: Sat, 12 Dec 2026 18:17:06 +0800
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
Subject: Re: [PATCH v9 12/13] cpuset: use local_partition_update() to update
 local partition
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
 <20261212035435.3880502-13-ridong.chen@linux.dev>
 <sashiko-outbox-265011@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265011@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 12:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] cpuset: mid-walk hotplug revival corrupts subpartitions_cpus
>    and domains
> - [Medium] cpuset: redundant cpumask and sibling scans in
>    cpuset_hotplug_update_tasks()
> - [Medium] cpuset: dead cpumask walk and OOM disable in
>    cpuset_hotplug_update_tasks()
> --
> 
> commit 041be5c4396ea279ce1619b10e47a37122ad362f
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use local_partition_update() to update local partition
> 
> This commit replaces the partcmd_update handling of
> update_parent_effective_cpumask() with local_partition_update() in
> update_cpumasks_hier(), partition_cpus_change(), and
> cpuset_hotplug_update_tasks().
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 543a8d696f05c..510c7dcf355f7 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -4206,56 +4206,64 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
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
>>
>> -	if (!tmp || !cs->partition_root_state)
>> +	if (!tmp || !old_prs)
>>   		goto update_tasks;
>>
>> -	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
>> -				       (cpumask_empty(&new_cpus) &&
>> -					partition_is_populated(cs, NULL)))) {
>> -		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>> -				  tmp);
>> -		compute_effective_cpumask(&new_cpus, cs, parent);
>> +	if (is_remote_partition(cs)) {
>> +		if (cpumask_empty(subpartitions_cpus) ||
>> +		    (cpumask_empty(&new_cpus) &&
>> +		     partition_is_populated(cs, NULL))) {
>> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
>> +			update_partition_sd_lb(cs, old_prs);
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
>> -	 */
>> -	if (is_local_partition(cs) &&
>> -	    (!is_partition_valid(parent) ||
>> -	     tasks_nocpu_error(parent, cs, &new_cpus) ||
>> -	     cpumask_empty(subpartitions_cpus)))
>> -		partcmd = partcmd_invalidate;
>> -	/*
>> -	 * On the other hand, an invalid partition root may be transitioned
>> -	 * back to a regular one if its effective xcpus has an active CPU.
>> +	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
>> +	 * Nested partitions are left to local_partition_update().
>>   	 */
>> -	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
>> -		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
>> -		partcmd = partcmd_update;
>> -
>> -	if (partcmd >= 0) {
>> -		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
>> -		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
>> -			compute_effective_cpumask(&new_cpus, cs, parent);
>> -			cpuset_force_rebuild();
>> -		}
>> +	if (is_local_partition(cs) && parent == &top_cpuset &&
>> +	    cpumask_empty(subpartitions_cpus)) {
>> +		partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
>> +		update_partition_sd_lb(cs, old_prs);
>> +	} else if (is_partition_valid(cs) || is_partition_valid(parent)) {
>> +		compute_excpus(cs, tmp->new_cpus);
>> +		/* Only try to revive an invalid partition with an active CPU */
>> +		if (is_partition_valid(cs) ||
>> +		    cpumask_intersects(tmp->new_cpus, cpu_active_mask))
>> +			local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>>   	}
> 
> [Severity: High]
> Can reviving an invalid sibling mid-walk repopulate subpartitions_cpus and
> leave later partitions enabled with overlapping sched domains?
> 
> When hot-unplug leaves top_cpuset with no active CPUs outside
> subpartitions_cpus, cpuset_handle_hotplug() clears subpartitions_cpus and
> relies on it staying empty during the descendant walk to disable all
> top-level local and remote partitions.
> 
> Disabling a valid top-level local partition P1 without exclusive_cpus now
> clears P1->effective_xcpus.  An overlapping invalid sibling P2 visited next
> then enters the else-if branch and revives via local_partition_update() ->
> partition_enable(), repopulating subpartitions_cpus mid-walk.
> 
> Later valid partitions then see cpumask_empty(subpartitions_cpus) as false:
> remote partitions skip partition_disable(), and local partitions return
> early from partition_update() with unchanged effective_xcpus, leaving their
> CPUs in top_cpuset.effective_cpus.
> 
> This triggers WARN_ON_ONCE(cpumask_intersects(seen, cpus)) in
> generate_sched_domains().  Passing a boolean flag from
> cpuset_handle_hotplug() indicating that subpartitions_cpus was cleared
> avoids testing the mutable mask mid-walk.
> 

Thanks, this is a real issue. A partition revived in the walk may put its
CPUs back to subpartitions_cpus, so the partitions visited later are not
invalidated.

As Waiman suggested in v8, I'll add a flag that is set when
subpartitions_cpus is cleared in cpuset_handle_hotplug() and reset after
the walk, and check it instead of an empty subpartitions_cpus. While it
is set, all the partitions are disabled and none is revived. The flag is
also used in the WARN() of partition_disable(). Will fix it in v10.


> [Severity: Medium]
> Can calling local_partition_update() on every hotplug event disable a
> healthy isolated partition on an allocation failure?
> 
> Because cpuset_handle_hotplug() walks descendants on both CPU and memory
> hotplug whenever subpartitions_cpus is non-empty, every valid isolated
> local partition under a root parent now calls local_partition_update() ->
> validate_partition() -> prstate_housekeeping_conflict().
> 
> Under nohz_full with CONFIG_CPUMASK_OFFSTACK=y, a GFP_KERNEL failure in
> alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL) returns PERR_HKEEPING and
> causes local_partition_update() to disable the healthy partition.
> 
> Separately, the earlier compute_effective_cpumask(&new_cpus, cs, parent)
> result is dead for local partitions, yet compute_partition_effective_cpumask()
> can still invalidate a child in place with PERR_NOCPUS before cs itself is
> checked for disablement.
> 

The revalidation is intended, so that a local partition is checked with
the same rules on all paths. An allocation failure in
prstate_housekeeping_conflict() is reported as PERR_HKEEPING as before.
The unused compute_effective_cpumask() at the entry will be dropped in
v10.

>>
>> +	compute_effective_cpumask(&new_cpus, cs, parent);
> 
> [Severity: Medium]
> Should the first compute_effective_cpumask(&new_cpus, cs, parent) be skipped
> for local partitions to avoid redundant tree walks during hotplug?
> 
> On the local partition path, new_cpus from the entry call is never read
> before this second call overwrites it.  For every valid local partition
> under a valid parent, this runs compute_partition_effective_cpumask() twice
> and compute_excpus() three times under cpu_hotplug_lock.
> 
> In addition, invalid local partitions without exclusive_cpus now call
> compute_excpus() unconditionally before checking cpu_active_mask, scanning
> all siblings in rm_siblings_excl_cpus() on every CPU or memory hotplug even
> when their configured CPUs stay offline.
> 
> Computing new_cpus only on the non-partition and remote-partition paths
> before this point, and checking cpumask_intersects(user_xcpus(cs),
> cpu_active_mask) before compute_excpus() for invalid partitions, avoids the
> extra traversals.
> 

Agreed, v10 will compute new_cpus only once. The active CPU check will
also be dropped, as an invalid partition will be revived with the same
checks as a new one.

-- 
Best regards
Ridong

