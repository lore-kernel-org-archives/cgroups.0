Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874500;
	b=3oGNntyusNDNsj6tcAmNnur51yVqQ2YDs7Ru4qpTXb86HvtPKqhM13PfeR8EO3w2mgxJ
	 XmJrPf7IczUeu3vtttbzWNdSdkYMnC7hxB5WRcDC91cj1CADkhYWPxNOdkFF0+Ve9pMBz
	 uVG7OXdENX2uau194GPTuicBFE9ixa4q4Cphp/eiiD6oHO4iWfwOcfX98wwC77yRt7YLu
	 sRNjfynzcNJY/xYN05Qs651bTx6+NS74QT2RDd6QO0vSxNJeJkBrlneoUb4zZugxVvYlR
	 XRzgbRbDTSQr7jGYadEX8VsieXJns0CIFA1yUFJklvrJ1MIkJlCbccMEL+xE00F+UJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874500;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mpmcnoQAUd5gLl/LeG9iYTD0EYywu3xTDOh/eY9JXcs=;
	b=Je3jpeEyizL2rPwk78kJfd1zBIoHKZSS/5SKHbgP/tSJVkw349ElFz0QOL9OlsymXpMT
	 H29LnwhFSSfyyvqF/dZ/pOXbOvMaTUqVOtuzJqNifaKIi/Wb5Fu3gfx+I5naNSPyVwEt/
	 PlIo9+rVH6OEmkoJMDNadS+4ZBK1eI59dYxsB+uKlZPHwkORtc8fZbRYkPXNAGdJYDvU7
	 MkQyrddrJega4A+Ylj9yQZ9Jdk1BZs8gGrhZgGzeJwfvYXhHr0nSla2DTXgZ6gmLsq3ny
	 MPDb7K7qXqjDDCfxO3RbCcp1WMzgDPrI4G0onbOp7nTQO2YhmK52DIYJ9fqKngIarvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="xC0j/3O/";
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E0606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 03:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xC0j/3O/
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oXF4KKDp1MbAg3hGJKgzy90tgoIBX3kEwjZ3knKIxOY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796874496; v=1; x=1797479296;
 b=xC0j/3O/YtvpcZIQwLW0GMOiPYfDeTiH56pjy05R4v7bjMBLKZm3tKcjYUBd9rmfY7qPJAI8
 fZyL4Ef21MIwb+RqxKLkPg/2v4JHClvxNyusSBOoPnkEd/hN3ITluVPcVRh5H1KU9k2N3CMehN+
 jqFXbQu0mcxCJVreKjCfAXVw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2127081b1882f23c;
	Thu, 10 Dec 2026 03:48:16 +0000
X-Mizu-Trace-ID: 2127081b1882f23c
X-Migadu-Flow: FLOW_OUT
Message-ID: <6c7674f9-6bcf-47ba-a3b7-99f58c407c7e@linux.dev>
Date: Thu, 10 Dec 2026 11:48:11 +0800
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
Subject: Re: [PATCH v8 14/14] cpuset: revive invalid local partitions like new
 ones
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-15-ridong.chen@linux.dev>
 <6644d6ff-467a-47f9-aec4-1ba910934b3a@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <6644d6ff-467a-47f9-aec4-1ba910934b3a@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 5:31 AM, Waiman Long wrote:
> On 12/8/26 6:29 AM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> An invalid local partition with an empty cpuset.cpus.exclusive has to
>> pass an exclusivity check to become valid again: its cpuset.cpus must
>> not overlap with the cpuset.cpus or cpuset.cpus.exclusive of any
>> sibling. Creating a new local partition has no such check.
>> local_partition_enable() just takes the CPUs not used exclusively by
>> its siblings, as computed by compute_excpus(), and fails only if none
>> is left.
>>
>> The check came with the CS_CPU_EXCLUSIVE flag, which used to be set on
>> a partition root and required its cpuset.cpus not to overlap with any
>> sibling, both when it was created and when it was revived. The flag was
>> removed from v2 by commit 85ad3963de96 ("cgroup/cpuset: Remove
>> CS_CPU_EXCLUSIVE handling code from v2"), so a new partition no longer
>> has the check, but the revival path kept it.
>>
>> So a partition invalidated by CPU hotplug can stay invalid after its
>> CPUs come back, while the same configuration could be created anew.
>> For example, A1 and A2 are siblings under the root cgroup. A1 is a
>> root partition with cpuset.cpus 4-5, an empty cpuset.cpus.exclusive
>> and a task in it, and A2 is a member with cpuset.cpus 6:
>>
>>    # echo 0 > /sys/devices/system/cpu/cpu4/online
>>    # echo 0 > /sys/devices/system/cpu/cpu5/online
>>    A1: root invalid, cpuset.cpus.exclusive.effective is empty
>>    # echo 4 > A2/cpuset.cpus.exclusive
>>    # echo 1 > /sys/devices/system/cpu/cpu4/online
>>    # echo 1 > /sys/devices/system/cpu/cpu5/online
>>    A1: root invalid (Cpu list in cpuset.cpus not exclusive)
>>
>> A1 can't be revived, as its cpuset.cpus overlaps with the
>> cpuset.cpus.exclusive of A2, though a new partition with the same
>> cpuset.cpus would be created with CPU 5.
>>
>> The check is also done before the other checks, so it may report
>> PERR_NOTEXCL while the partition can't be revived for another reason,
>> e.g. PERR_NOCPUS.
>>
>> Drop the exclusivity check, so that an invalid partition is revived
>> with the same rule as a new one, with the CPUs not used exclusively by
>> its siblings. In the example, A1 becomes a valid partition of CPU 5
>> when the CPUs come back, and A2 keeps CPU 4.
>>
>> With no check left, remove is_user_xcpus_exclusive() and
>> cpusets_are_exclusive(). PERR_NOTEXCL is no longer reported, but is
>> kept as its string is part of the user interface.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 45 ------------------------------------------
>>   1 file changed, 45 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 0fb08ad3eb9b..92eb276c8e32 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -690,21 +690,6 @@ static inline bool xcpus_empty(struct cpuset *cs)
>>              cpumask_empty(cs->exclusive_cpus);
>>   }
>> -/*
>> - * cpusets_are_exclusive() - check if two cpusets are exclusive
>> - *
>> - * Return true if exclusive, false if not
>> - */
>> -static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
>> -{
>> -    struct cpumask *xcpus1 = user_xcpus(cs1);
>> -    struct cpumask *xcpus2 = user_xcpus(cs2);
>> -
>> -    if (cpumask_intersects(xcpus1, xcpus2))
>> -        return false;
>> -    return true;
>> -}
>> -
>>   /**
>>    * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
>>    * @trial:    the trial cpuset to be checked
>> @@ -2132,38 +2117,8 @@ static int __local_partition_update(struct cpuset *cs, 
>> struct cpumask *xcpus,
>>       return PERR_NONE;
>>   }
>> -static bool is_user_xcpus_exclusive(struct cpuset *cs)
>> -{
>> -    struct cpuset *parent = parent_cs(cs);
>> -    struct cgroup_subsys_state *css;
>> -    struct cpuset *child;
>> -    bool exclusive = true;
>> -
>> -    rcu_read_lock();
>> -    cpuset_for_each_child(child, css, parent) {
>> -        if (child == cs)
>> -            continue;
>> -        if (!cpusets_are_exclusive(cs, child)) {
>> -            exclusive = false;
>> -            break;
>> -        }
>> -    }
>> -    rcu_read_unlock();
>> -    return exclusive;
>> -}
>> -
>>   static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>>   {
>> -    /*
>> -     * Reviving an invalid partition without cpuset.cpus.exclusive also
>> -     * requires its cpuset.cpus not to overlap with any sibling.
>> -     */
>> -    if (is_partition_invalid(cs) && cpumask_empty(cs->exclusive_cpus) &&
>> -        is_partition_valid(parent_cs(cs)) && !is_user_xcpus_exclusive(cs)) {
>> -        WRITE_ONCE(cs->prs_err, PERR_NOTEXCL);
>> -        return PERR_NOTEXCL;
>> -    }
>> -
>>       compute_excpus(cs, tmp->new_cpus);
>>       return __local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>>   }
> 
> I have no objection to remove the exclusivity check. While at it, could you also 
> remove the now  obsolete PERR_NOTEXCL error code and message?
> 
Thanks, will remove PERR_NOTEXCL and its message in the next version.

-- 
Best regards
Ridong

