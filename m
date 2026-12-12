Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046601;
	b=fFbWAJabhcRV6qTCpObdyGlOHltTbShLyQiy2LPwuS95PG8zCt31bRB7WLTY3pRkgx+T
	 3UWjDgXsHdGbk1EyG2+rjs8jk863JdvOzA3nJihWw7dw5bb0qX6bzxtIsexcfS0lijmdR
	 JJoIppnBclNK+nBwCBT/wsxprEiqLvtZ+8zCAerauaU7294ri1/PHa9VbvTUObUvXYett
	 zw4ywLM0rKBcqXJAwVOMmSn2hLioo3FIcwc4JcPp2+rbMMUzncy+tVmN5+Fg+WlMIC5Sa
	 duzOB/6lxYk8dVS9SV5R7dIyhwPbwCSeKbLczAm6/oK1+iUEqBQ3nHnixChKpS1D1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046601;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QzNlt+c6WBf7f2elhA4Bg+evMPhfmQZTHqXzPjIE4qs=;
	b=EO9dwcn+pc/k8y6joLMQfEmNmER1lHWJ9Hqi0/hVQTy+PRbjxIxBXJgZec4thPKBQQGv
	 jeC0t4i6XUPXalsMvwBS9rlCg43xz8UY3/DFHvmQQ421YxR7a3dMwAs87yAbGnSCiduea
	 J8rs0J9l2Sa4thW2yYplhysgMYtuba9qTpkSX0ILaIy9t7azn1YPlXptud67ZGWLNhVgw
	 H5TOUoghAbqpBkJTQofBywXvTu0DBOe7CuWZXMUVZCPX0oz27jioHo1w20UzxPK65t/il
	 ET/k7JyYgKLzu579CrgypMZl5brcawpWRynrljJoT9qKPsY/Xjj5cwNWZ5DZgfFUGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rwl9Emgs;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4176F606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4176F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rwl9Emgs
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wWLxtkobJjLSPjX2cQpf/Kq8Upazs64z6jtnGliAZ7o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797046598; v=1; x=1797651398;
 b=Rwl9EmgsPScSKJ3tiqCUaCWksbzpGue6JSyGuJgCs5y00sW2n3hA38AlQVuVTXSix3ttZCXA
 VGEZvXA5d1wVExpCgFkLxMw53G174hiGJQy1uqDwZOOe5ZL0hQpYcv6nwwX/wuxUmne8K4zPQHT
 7EmNz7H3c//cwl5QREbiwaXs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e621d1cf709d8252;
	Sat, 12 Dec 2026 03:36:38 +0000
X-Mizu-Trace-ID: e621d1cf709d8252
X-Migadu-Flow: FLOW_OUT
Message-ID: <4347fa9b-577f-4f5b-a958-fd5ea52a46f5@linux.dev>
Date: Sat, 12 Dec 2026 11:36:33 +0800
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
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-13-ridong.chen@linux.dev>
 <b0339373-0aa5-4dcd-911f-eef9ae4f270d@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <b0339373-0aa5-4dcd-911f-eef9ae4f270d@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/11/2026 6:39 PM, Guopeng Zhang wrote:
> 
> 
> 在 2026/12/8 19:29, Ridong Chen 写道:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Replace the partcmd_update handling of update_parent_effective_cpumask()
>> with local_partition_update() in update_cpumasks_hier() and
>> cpuset_hotplug_update_tasks(), and with __local_partition_update() in
>> partition_cpus_change().
>>
>> In cpuset_hotplug_update_tasks(), local_partition_update() handles
>> both the invalidation and the revival of a local partition. A top level
>> partition is still disabled directly with PERR_HOTPLUG when
>> subpartitions_cpus becomes empty, and a nested one is invalidated with
>> PERR_INVPARENT by local_partition_update(). The load balance flag is
>> updated after a direct disable.
>>
>> There are a few behavior changes, so that a local partition is handled
>> the same way on all paths:
>>
>>   - A valid partition updated by its parent or by hotplug is validated
>>     with the same checks as on the other paths. So hotplug may also
>>     invalidate it for a housekeeping conflict, e.g. when an isolated
>>     partition would be left with no active housekeeping CPU outside.
>>   - A partition invalidated by hotplug clears its effective_xcpus like
>>     any other invalid partition, unless cpuset.cpus.exclusive is set.
>>     So it is revived if cpuset.cpus.exclusive, or cpuset.cpus if that
>>     is empty, has an active CPU under a valid parent, and validated as
>>     a new partition. If the revival fails, the error code is updated
>>     to the current reason.
>>   - The effective_xcpus of a cpuset that is not a valid partition is
>>     updated on hotplug as well, the same as update_cpumasks_hier()
>>     does, so it follows the parent's and is cleared for a child
>>     partition invalidated in place.
>>
>> As partition_disable() and partition_enable() may update effective_cpus
>> directly, the tasks are always updated in cpuset_hotplug_update_tasks()
>> when the partition state is changed.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 90 ++++++++++++++++++++++--------------------
>>   1 file changed, 48 insertions(+), 42 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 46e6da07bfff..052f0281353d 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2163,7 +2163,7 @@ static bool is_user_xcpus_exclusive(struct cpuset *cs)
>>   	return exclusive;
>>   }
>>   
>> -static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>> +static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>>   {
>>   	/*
>>   	 * Reviving an invalid partition without cpuset.cpus.exclusive also
>> @@ -2216,9 +2216,9 @@ static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpma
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
>> @@ -2614,12 +2614,12 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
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
>> +	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
>> +	 * Nested partitions are left to local_partition_update().
>>   	 */
>> -	if (is_local_partition(cs) &&
>> -	    (!is_partition_valid(parent) ||
>> -	     tasks_nocpu_error(parent, cs, &new_cpus) ||
>> -	     cpumask_empty(subpartitions_cpus)))
>> -		partcmd = partcmd_invalidate;
>> -	/*
>> -	 * On the other hand, an invalid partition root may be transitioned
>> -	 * back to a regular one if its effective xcpus has an active CPU.
>> -	 */
>> -	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
>> -		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
>> -		partcmd = partcmd_update;
> 
> Hi Ridong,
> 
> Before the rework, we would only try to revive an invalid partition
> if its parent was valid and its effective_xcpus contained at least
> one active CPU.
> 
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
>> +	} else if (is_partition_valid(cs) ||
>> +		   (is_partition_valid(parent) &&
>> +		    cpumask_intersects(user_xcpus(cs), cpu_active_mask))) {
> 
> Now we check user_xcpus(cs) instead. What if the active CPUs in
> user_xcpus(cs) are outside the CPUs that the parent can grant to cs?
> Could we end up reviving a partition without any active CPU again?
> 
> Sorry, I've been a bit busy with year-end work and haven't had time
> to reproduce this myself. I thought you might post the next version
> over the weekend, so I wanted to bring this up now.
> 
> But it seems we can't simply go back to checking cs->effective_xcpus
> either, since it may now be cleared when the partition becomes invalid.
> 
> One idea I had was to recompute the effective exclusive CPUs with:
> compute_excpus(cs, tmp->new_cpus);
> and then check:
> cpumask_intersects(tmp->new_cpus, cpu_active_mask)
> before trying to revive an invalid partition on hotplug.
> 
> Would that be the right approach?
> 
> Thanks,
> Guopeng


Thanks, good catch. Yes, the active CPUs in user_xcpus(cs) may be taken
exclusively by a sibling, then an invalid partition without tasks is
revived with only offline CPUs.

I reproduced it: C1 has cpuset.cpus 1-2, no cpuset.cpus.exclusive and
no task, and is invalid. Its sibling S takes CPU 2 exclusively. When
CPU 1 is offlined and the top cpuset has no CPU left, C1 is revived with
only the offline CPU 1, so the other partitions are not invalidated and
rebuild_sched_domains_locked() warns.

Your approach is right, and checking cs->effective_xcpus doesn't work
as you said. Will do it in the next version:

	  } else if (is_partition_valid(cs) || is_partition_valid(parent)) {
		compute_excpus(cs, tmp->new_cpus);
		/* Only try to revive an invalid partition with an active CPU */
		if (is_partition_valid(cs) ||
		    cpumask_intersects(tmp->new_cpus, cpu_active_mask))
			local_partition_update(cs, NULL, tmp->new_cpus, tmp);
	  }

>> +		/* Only try to revive an invalid partition with an active user CPU */
>> +		local_partition_update(cs, tmp);
>>   	}
>>   
>> +	compute_effective_cpumask(&new_cpus, cs, parent);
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

-- 
Best regards
Ridong

