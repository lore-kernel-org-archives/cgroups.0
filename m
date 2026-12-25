Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166628;
	b=aFA0cmhDBLNaa7FWQkxoncu/72/i/MpHUDMqiRBp7NvH68XHr3SQbaRuy7P/aw2DGALr
	 J7g8j1TdHAcHsqMvv0TYAw2EuiHehDybZTVX+/wmcbdqSN0LN5HS12uAiMCyo15oGgHSH
	 AOQqXCxpPM+0mJlehqvqwXTxYg8eUA6qSqr4mvXFdwFBoRdeiBBJI3PR1N9K4Q8rDryh6
	 /WSldSi1IRHgXtUBFPVkfUUWdYh8iST7aL1GX9nocP9R4JMrEvuDPNbIhSYoR7mp6yDC3
	 JoTnANaoUXkaQ/bp9A4K7a64ZKH4D8oZpJBVzBCBL4ZR+TdKhEEXqXL0N5R6m6gsQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166628;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MTSun1HKwtZLoA2TVN0oZZvTK7TEjUYD0IKrqz9i9+4=;
	b=PmTmxRCG3RsjPmMcm34Yf904LTSVHXX911ZHJmMgq/35Ij9TlxOotJu9u+2+exjY3lnC
	 V13CP15dPwr/MmhkZJsFCA9i7cj6szYjMiKIb6dRdnwtA66Ex95LY/S+ZIkVg6zgHfLMg
	 MLCS1hLOv6LcBS/TT0b6aszclpwiljNGcsEaE/SlSX/j9R/BuFldTrcUHHDTTLqYMC4vl
	 gQGqDuHpNEHCxXNaNmDbrM+3z3eJ1KtQsdmYrVvphTBaj7kt3ZDv48wjIlL/50lyKKhFu
	 Uj7KBXl9KEBgUz95ySPFb8gTawHh20yJ1Rt/lGNlDmNMNiJKTmJv7v4Y1sTykoCpR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CThg5zGL;
	arc=none smtp.remote-ip=91.218.175.91
Received: from out-91.mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D44606A31A
	for <cgroups@vger.kernel.org>; Fri, 25 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CThg5zGL
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O8xNr5X83tyZS5zu4AaLjTGEf458WXtm5SvgmhsmInc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798166624; v=1; x=1798771424;
 b=CThg5zGLJEL2MgFXYOUgc7/vl/YVI4IkTN+BdmDNpcAhQm8VMjb4LCfVWjV3sRG8DQZxZ/hV
 VWrZCu/x7L5yWOKK0+p0HKjdQEO05pGo19DxW94Lc7mftJdyEbORRUeH6JIxgo5W8gHjuLJ52GE
 6qRO9rjuQ/fz375esoSBILRo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c923d7edc0fd32da;
	Fri, 25 Dec 2026 02:43:44 +0000
X-Mizu-Trace-ID: c923d7edc0fd32da
X-Migadu-Flow: FLOW_OUT
Message-ID: <7e3ae109-ae7c-45bf-9a70-e7c9c73d480f@linux.dev>
Date: Fri, 25 Dec 2026 10:43:37 +0800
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
Subject: Re: [PATCH v3 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>, gregory.herrero@oracle.com,
 cgroups@vger.kernel.org, Guopeng Zhang <guopeng.zhang@linux.dev>
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
References: <cover.1797322208.git.gregory.herrero@oracle.com>
 <cover.1797540207.git.gregory.herrero@oracle.com>
 <20261217204753.53696-1-gregory.herrero@oracle.com>
 <3fad734d-16f0-43df-bdff-24b09859441f@linux.dev>
 <5c0f0d04-08cc-44d9-b50a-fee279b4774d@redhat.com>
 <db05451f-3dbf-417b-9a71-03f66801a3ef@linux.dev>
In-Reply-To: <db05451f-3dbf-417b-9a71-03f66801a3ef@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/19/2026 4:55 PM, Ridong Chen wrote:
> 
> 
> On 12/19/2026 1:30 AM, Waiman Long wrote:
>> On 12/17/26 10:01 PM, Ridong Chen wrote:
>>>
>>>
>>> On 12/18/2026 4:47 AM, gregory.herrero@oracle.com wrote:
>>>> From: Gregory Herrero <gregory.herrero@oracle.com>
>>>>
>>>> Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
>>>> added a partition reset to cpuset_css_offline() through
>>>> update_prstate(). If allocating its scratch cpumasks fails, the reset
>>>> returns without releasing the partition's exclusive CPUs. The offline
>>>> callback ignores the error.
>>>>
>>>> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
>>>> partition and dying one") moved the reset to cpuset_css_killed(),
>>>> which also ignores the error. With failslab targeting the first
>>>> scratch allocation, rmdir() succeeds but the parent's effective CPU
>>>> mask still excludes the removed partition's CPU.
>>>>
>>>> Allocate the scratch masks once in cpuset_init() using alloc_tmpmasks().
>>>> Reuse them under cpuset_mutex and clear them before each use. With the
>>>> allocation out of the reset path, make update_prstate() return void.
>>>> Partition state errors are still reported through prs_err.
>>>>
>>>> OpenAI Codex assisted with the patch, changelog and failslab test.
>>>> Sashiko suggested using alloc_tmpmasks() at boot and returning void.
>>>>
>>>> Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
>>>> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
>>>> ---
>>>>   kernel/cgroup/cpuset.c | 42 ++++++++++++++++++++++++------------------
>>>>   1 file changed, 24 insertions(+), 18 deletions(-)
>>>>
>>>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>>>> index 089f22e4a71a..3396aaba7e30 100644
>>>> --- a/kernel/cgroup/cpuset.c
>>>> +++ b/kernel/cgroup/cpuset.c
>>>> @@ -225,6 +225,9 @@ struct tmpmasks {
>>>>       cpumask_var_t new_cpus;        /* For update_cpumasks_hier() */
>>>>   };
>>>>   +/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
>>>> +static struct tmpmasks partition_tmpmasks;
>>>> +
>>>>   void inc_dl_tasks_cs(struct task_struct *p)
>>>>   {
>>>>       struct cpuset *cs = task_cs(p);
>>>> @@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
>>>>    * update_prstate - update partition_root_state
>>>>    * @cs: the cpuset to update
>>>>    * @new_prs: new partition root state
>>>> - * Return: 0 if successful, != 0 if error
>>>>    *
>>>>    * Call with cpuset_mutex held.
>>>>    */
>>>> -static int update_prstate(struct cpuset *cs, int new_prs)
>>>> +static void update_prstate(struct cpuset *cs, int new_prs)
>>>>   {
>>>> +    struct tmpmasks *tmp = &partition_tmpmasks;
>>>>       int err = PERR_NONE, old_prs = cs->partition_root_state;
>>>>       struct cpuset *parent = parent_cs(cs);
>>>> -    struct tmpmasks tmpmask;
>>>>       int parent_prs = parent->partition_root_state;
>>>>       bool isolcpus_updated = false;
>>>>       bool disable_partition = false;
>>>>   +    lockdep_assert_held(&cpuset_mutex);
>>>> +
>>>
>>> Nit: lockdep_assert_cpuset_lock_held() is used elsewhere in this file.
>>>
>>>>       if (old_prs == new_prs)
>>>> -        return 0;
>>>> +        return;
>>>>         /*
>>>>        * Treat a previously invalid partition root as if it is a "member".
>>>> @@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>>>       if (new_prs && is_partition_invalid(cs))
>>>>           old_prs = PRS_MEMBER;
>>>>   -    if (alloc_tmpmasks(&tmpmask))
>>>> -        return -ENOMEM;
>>>> +    cpumask_clear(tmp->new_cpus);
>>>> +    cpumask_clear(tmp->addmask);
>>>> +    cpumask_clear(tmp->delmask);
>>>>         if (!old_prs) {
>>>>           /*
>>>> @@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>>>                   err = PERR_ISOPARENT;
>>>>                   goto out;
>>>>               }
>>>> -            err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
>>>> +            err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
>>>>           } else {
>>>> -            err = remote_partition_enable(cs, new_prs, &tmpmask);
>>>> +            err = remote_partition_enable(cs, new_prs, tmp);
>>>>           }
>>>>       } else if (old_prs && new_prs) {
>>>>           int parent_prs = is_remote_partition(cs)
>>>> @@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int 
>>>> new_prs)
>>>>                * invalidated in update_cpumasks_hier().
>>>>                */
>>>>               isolcpus_updated = true;
>>>> -            cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
>>>> +            cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
>>>>               rcu_read_lock();
>>>>               cpuset_for_each_child(child, css, cs) {
>>>>                   if (!is_partition_valid(child))
>>>>                       continue;
>>>> -                cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
>>>> +                cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
>>>>                              child->effective_xcpus);
>>>>               }
>>>>               rcu_read_unlock();
>>>> @@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int 
>>>> new_prs)
>>>>         if (disable_partition) {
>>>>           if (is_remote_partition(cs))
>>>> -            remote_partition_disable(cs, &tmpmask);
>>>> +            remote_partition_disable(cs, tmp);
>>>>           else
>>>>               update_parent_effective_cpumask(cs, partcmd_disable,
>>>> -                            NULL, &tmpmask);
>>>> +                            NULL, tmp);
>>>>             /*
>>>>            * Invalidation of child partitions will be done in
>>>> @@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int 
>>>> new_prs)
>>>>       if (!is_partition_valid(cs))
>>>>           reset_partition_data(cs);
>>>>       else if (isolcpus_updated)
>>>> -        isolated_cpus_update(new_prs, tmpmask.new_cpus);
>>>> +        isolated_cpus_update(new_prs, tmp->new_cpus);
>>>>       spin_unlock_irq(&callback_lock);
>>>>         /* Force update if partition is disabled & update effective_xcpus */
>>>> -    update_cpumasks_hier(cs, &tmpmask, disable_partition);
>>>> +    update_cpumasks_hier(cs, tmp, disable_partition);
>>>>         /* A newly created partition must have effective_xcpus set */
>>>>       WARN_ON_ONCE(!old_prs && (new_prs > 0)
>>>> @@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>>>       update_partition_sd_lb(cs, old_prs);
>>>>         notify_partition_change(cs, old_prs);
>>>> -    free_tmpmasks(&tmpmask);
>>>> -    return 0;
>>>>   }
>>>>     /*
>>>> @@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct 
>>>> kernfs_open_file *of, char *buf,
>>>>       cpus_read_lock();
>>>>       wait_attach_done_lock();
>>>>   -    if (is_cpuset_online(cs))
>>>> -        retval = update_prstate(cs, val);
>>>> +    if (is_cpuset_online(cs)) {
>>>> +        update_prstate(cs, val);
>>>> +        retval = 0;
>>>> +    }
>>>>       cpuset_update_sd_hk_unlock();
>>>>       return retval ?: nbytes;
>>>>   }
>>>> @@ -3923,6 +3928,7 @@ int __init cpuset_init(void)
>>>>       BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
>>>>       BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
>>>>       BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
>>>> +    BUG_ON(alloc_tmpmasks(&partition_tmpmasks));
>>>>         cpumask_setall(top_cpuset.cpus_allowed);
>>>>       nodes_setall(top_cpuset.mems_allowed);
>>>
>>>
>>> Longman, this patch makes me wonder whether we should go further and
>>> avoid these allocations elsewhere too:
>>>
>>> 1. prstate_housekeeping_conflict() allocates full_hk_cpus with
>>>  alloc_cpumask_var() and returns PERR_HKEEPING on failure, which may
>>>  invalidate a valid partition. Sashiko reported it on my series [1].
>>>  All its callers hold cpuset_mutex, and it does not call any other
>>>  user of cpuset_scratch_mask, so it could use cpuset_scratch_mask
>>>  instead. The mask would need a more general name, as it is
>>>  described as being for task attachment and sched domain generation
>>>  only.
>>>
>>> 2. update_cpumask(), update_exclusive_cpumask() and the hotplug path
>>>  also allocate tmpmasks under cpuset_mutex. They could share the
>>>  masks preallocated here, so that none of them fails on memory
>>>  allocation. The hotplug path drops cpuset_mutex while walking the
>>>  descendants, so it needs a closer look, but each use of the masks
>>>  there is under the mutex.
>>>
>>> [1] https://sashiko.dev/#/patchset/20261212102341.44275-1- 
>>> ridong.chen@linux.dev?part=13
>>>
>> I am thinking about that too. However, I don't want to burden Gregory to do 
>> additional cleanup work for us. We can build on top of his patch to eliminate 
>> temp masks allocation elsewhere as follow-on patches.
>>
> 
> Alright. Let's do the remaining tmpmasks cleanup as follow-up patches once this 
> series lands.
> 
I will take this cleanup once Gregory's patch lands. My local partition
rework series has two places that depend on the preallocated tmpmasks:
the hotplug path, where cpuset_hotplug_update_tasks() relies on the
descendants always being updated (the regression Guopeng reported when
alloc_tmpmasks() fails), and the cpuset.cpus / cpuset.cpus.exclusive
update paths, which route through the same tmpmasks.

-- 
Best regards
Ridong

