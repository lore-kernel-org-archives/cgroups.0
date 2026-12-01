Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127390;
	b=RXXU5Y2mqEMjMx2Y5GG2vEFUzhSF5LfUZpmN+XVFU9Mf3Pow9c1504IxMzf/HsZWqTPs
	 /4gmd5hoe+Qiiu0Ie3mOLahcpxwrw7XXsbpA61jb21LaYwyf7VzNEPcH8Ipth5ynTFZio
	 pQ+0hSJykN/pHSJ95O+xdT6gzMZpALUKOH51u4TbcRnhrq3Qcs4Yve9wMy+NmDoYm4Aoq
	 LzuN4Ly+zb6mrOCloy15NY1KUkoKFe5XbRNNe4prMJYWqwhWW9fQaWqijstH73JqqYRuB
	 KpL1TPItDlXs3Qy9Vb9cpdNq+3DYmz5qeE+qS1AvVl5zT9rEoiZc8p+bPuD0ihjaRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127390;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eHsOEvWzaDnhAQMPXADt5R38AEe6BJM4ssa8mJsKaxw=;
	b=fg9JHKCOpJm8DJg3qN6KRVVQMWcEMgS+L/XHu+Wv2LrTRqbCSi5T7XmbHYeLG12RJITb
	 k5v69P0aFmOJYh82mjrQNsWZGcdKrMLLhVjv7uO3cKiv/Wyx4nxerYIkySWKKne7KXR6v
	 nq/zYFp22nNKRmCn6cO59QA9CyByFCbvIMSBudPztsckKTNsSctwuhPZ2aJoOZfLNISct
	 PGQipqz867+KLPYBBraqXtp3J6qB9QBEIZSwgJzaW8Hq1wVstVI2gBDX5Q739CagzR9mg
	 32BqZzY2Hqcke0Yuqz1SVhXp2qm8pIsSYGESNsz3qo4hmdzLyiVrYgKTMnbaqNyt0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dT4cn5qo;
	arc=none smtp.remote-ip=95.215.58.66
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF31606A31A
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 12:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dT4cn5qo
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JHOfaKZmW4NfPvc0PtZwgDOqA8PshhPBdRwKb0tdFH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796127387; v=1; x=1796732187;
 b=dT4cn5qosmCvJlQdasV19C/qrY3vH0DZmM/+XDGEEHCZEB8F2Khx4VIRWEbbF+mvDK6WO7IX
 w5aLjuhQ8/iI04O7UPxgBFa6i2kSrzukfDgV+8kbbshCgm+Rlk+b+hXXilfhPoWEX9PCuYegIOB
 25mveD1CCJBNMi750RbyXhXs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6dd35cfb75b2f49d;
	Tue, 01 Dec 2026 12:16:27 +0000
X-Mizu-Trace-ID: 6dd35cfb75b2f49d
X-Migadu-Flow: FLOW_OUT
Message-ID: <426e0dfd-358b-4931-91bb-d75bcf212c24@linux.dev>
Date: Tue, 1 Dec 2026 20:16:22 +0800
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
Subject: Re: [PATCH v6 05/12] cpuset: use partition_disable() for remote
 partition disablement
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-6-ridong.chen@linux.dev>
 <abfd2add-4391-4de5-96ae-30c2a61e2f04@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <abfd2add-4391-4de5-96ae-30c2a61e2f04@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/1/2026 11:16 AM, Waiman Long wrote:
> On 11/28/26 9:44 PM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Now that the partition_disable() helper is available, replace the
>> existing implementation for remote partition disablement with this
>> centralized function to unify the disablement logic.
>>
>> remote_partition_disable() is removed and its callers call
>> partition_disable() directly. The new partition root state is passed
>> in by the caller instead of being derived from cs->prs_err, as only the
>> caller knows which state the partition is going to.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 58 ++++++------------------------------------
>>   1 file changed, 8 insertions(+), 50 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 895e8aa455c1..f31512de9667 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1774,9 +1774,8 @@ static void partition_enable(struct cpuset *cs, struct 
>> cpuset *parent,
>>    * A valid partition gives its CPUs back to its parent (top_cpuset for a
>>    * remote partition), and the change is propagated down the hierarchy.
>>    */
>> -static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
>> -                         enum prs_errcode prs_err,
>> -                         struct tmpmasks *tmp)
>> +static void partition_disable(struct cpuset *cs, int new_prs,
>> +                  enum prs_errcode prs_err, struct tmpmasks *tmp)
>>   {
>>       struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
>>       int old_prs = cs->partition_root_state;
>> @@ -1928,48 +1927,6 @@ static int remote_partition_enable(struct cpuset *cs, 
>> int new_prs,
>>       return 0;
>>   }
>> -/*
>> - * remote_partition_disable - Remove current cpuset from remote partition list
>> - * @cs: the cpuset to update
>> - * @tmp: temporary masks
>> - *
>> - * The effective_cpus is also updated.
>> - *
>> - * cpuset_mutex must be held by the caller.
>> - */
>> -static void remote_partition_disable(struct cpuset *cs, struct tmpmasks *tmp)
>> -{
>> -    WARN_ON_ONCE(!is_remote_partition(cs));
>> -    /*
>> -     * When a CPU is offlined, top_cpuset may end up with no available CPUs,
>> -     * which should clear subpartitions_cpus. We should not emit a warning 
>> for this
>> -     * scenario: the hierarchy is updated from top to bottom, so 
>> subpartitions_cpus
>> -     * may already be cleared when disabling the partition.
>> -     */
>> -    WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
>> -             !cpumask_empty(subpartitions_cpus));
>> -
>> -    spin_lock_irq(&callback_lock);
>> -    cs->remote_partition = false;
>> -    partition_xcpus_del(cs->partition_root_state, NULL, cs->effective_xcpus);
>> -    if (cs->prs_err)
>> -        cs->partition_root_state = -cs->partition_root_state;
>> -    else
>> -        cs->partition_root_state = PRS_MEMBER;
>> -
>> -    /* effective_xcpus may need to be changed */
>> -    compute_excpus(cs, cs->effective_xcpus);
>> -    reset_partition_data(cs);
>> -    spin_unlock_irq(&callback_lock);
>> -    cpuset_force_rebuild();
>> -
>> -    /*
>> -     * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
>> -     */
>> -    cpuset_update_tasks_cpumask(&top_cpuset, tmp->new_cpus);
>> -    update_sibling_cpumasks(&top_cpuset, NULL, tmp);
>> -}
>> -
>>   /*
>>    * remote_cpus_update - cpus_exclusive change of remote partition
>>    * @cs: the cpuset to be updated
>> @@ -2045,7 +2002,7 @@ static void remote_cpus_update(struct cpuset *cs, struct 
>> cpumask *xcpus,
>>       return;
>>   invalidate:
>> -    remote_partition_disable(cs, tmp);
>> +    partition_disable(cs, -prs, cs->prs_err, tmp);
>>   }
>>   /**
>> @@ -2663,7 +2620,8 @@ static void partition_cpus_change(struct cpuset *cs, 
>> struct cpuset *trialcs,
>>       if (is_remote_partition(cs)) {
>>           if (trialcs->prs_err)
>> -            remote_partition_disable(cs, tmp);
>> +            partition_disable(cs, -cs->partition_root_state,
>> +                      cs->prs_err, tmp);
>>           else
>>               remote_cpus_update(cs, trialcs->exclusive_cpus,
>>                          trialcs->effective_xcpus, tmp);
>> @@ -3210,7 +3168,7 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>       if (disable_partition) {
>>           if (is_remote_partition(cs))
>> -            remote_partition_disable(cs, &tmpmask);
>> +            partition_disable(cs, PRS_MEMBER, PERR_NONE, &tmpmask);
> 
> As noted by sashiko, this code path can be reached either when changing 
> partition state to PRS_MEMBER or failing a partition state switch. So the call 
> should be
> 
>      partition_disable(cs, new_prs, err, &tmpmask);
> 
> In the case of failed of partition state change, we have to negate new_prs too.
> 

Hi Longman,

Thanks, you are right. When a root <-> isolated switch fails, the
partition should become invalid. With PRS_MEMBER/PERR_NONE, it is
set to member first and only becomes invalid later in
update_prstate(), so userspace may see "member" in between.

I will change it in the next version to:

	  partition_disable(cs, err ? -new_prs : new_prs, err, &tmpmask);

The same call is added for local partitions in "cpuset: use
partition_disable() for local partition disablement", so I will
update it there as well.

> 
>>           else
>>               update_parent_effective_cpumask(cs, partcmd_disable,
>>                               NULL, &tmpmask);
>> @@ -4158,8 +4116,8 @@ static void cpuset_hotplug_update_tasks(struct cpuset 
>> *cs, struct tmpmasks *tmp)
>>       if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
>>                          (cpumask_empty(&new_cpus) &&
>>                       partition_is_populated(cs, NULL)))) {
>> -        WRITE_ONCE(cs->prs_err, PERR_HOTPLUG);
>> -        remote_partition_disable(cs, tmp);
>> +        partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>> +                  tmp);
>>           compute_effective_cpumask(&new_cpus, cs, parent);
>>       }
> 

-- 
Best regards
Ridong

