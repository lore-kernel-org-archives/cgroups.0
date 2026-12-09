Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819840;
	b=NVqdTgc2AvwDhhtsIk+tiKsrTD1FXTttRgpX2F6V291Y9GhXiC6GzVVyIfZWTc1pEaVJ
	 tSLI1WVIkfqkPyGsmaQK8sDLmkvSktQt6q2N4zq5ycrbuVXEY2FMEzcobg6gH0E3LmPbr
	 cxBqH6eGyF+iwueUntiP6WFXfmBVS4pY+mLfho2qBGl9XFRdqR/dceDKX1DsG4YLpp+Ch
	 +67v9jv9mNwqrz70N94BNhTrKGz7Dz1AE24Xn/TEVue2z71Jye/OK6yifLP6s1D7aXVYl
	 pg6atUb0LmltVAU2wBZ9IGYkeQuvpqIp//e2JOCqW0jknGC0s6uPKfKSwsTOjadCtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819840;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0y1bC70hC4yMGA5YhOriMQ3dJTFg/eEX+vojaAGSHWc=;
	b=zZTgPGMF7MvD/pBOQu3dXyprq3qr+ORgl5xTTUzCoN2keYeTHFbYnQus0suoOaOh9U3Q
	 VLDWx9oCmqJkn4rtxAUqvqEgHioRxTXbE0z1uWOQU/mMU+0UoSgQG3jJErE8IN6SdIS0t
	 mDrp7J/0CUjtWywYWDStwto1wLAAPXCAdNw3DkMwUhNtwMC2anL2HE4xJG4WTcEK9qeaq
	 +mMebDFjNCATVsUYBnp6PMMMdWXUfCaqhEBy0mAOoY4djYK3ybMopm9JovFToM29iMC5j
	 OMM7z6CotRGDtmFug1wf06M5Q/5WUFjgxLFF9VZdDgsw0T7LXESuewmmDPo2IZMYZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ftFOMU9y;
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F4E606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 12:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ftFOMU9y
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Zwuh3UaCAgYKpPB4VxsGzGmWtyeH7dCLNSaHjQTnxs4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796819837; v=1; x=1797424637;
 b=ftFOMU9yqgN6dNA2vPNXnqpjlHl/Pi+lvGAeU8gFSLJjT+MSIYT6Yrl9GtG4exO941S7Tpy/
 /35ooy5j6S19gEiCa36jJ0iNhpC28qybO0qtvLjrMYNi32XmKrjIHWiQnWfTUEPhh8OXL/9MeVk
 vElRHpLwoI38eYjN7TC9iNTE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2f28a6044203f92b;
	Wed, 09 Dec 2026 12:37:17 +0000
X-Mizu-Trace-ID: 2f28a6044203f92b
X-Migadu-Flow: FLOW_OUT
Message-ID: <75e0d5b1-180d-4838-8135-008730794126@linux.dev>
Date: Wed, 9 Dec 2026 20:37:08 +0800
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
Subject: Re: [PATCH v8 02/14] cpuset: introduce partition_disable()
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-3-ridong.chen@linux.dev>
 <3d12d89c-48c9-4473-90da-2fad1b065efd@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <3d12d89c-48c9-4473-90da-2fad1b065efd@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/9/2026 12:27 PM, Waiman Long wrote:
> 
> On 12/8/26 6:29 AM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Add partition_disable() to consolidate updates to key cpuset structures
>> during partition disablement, including:
>> 1. remote_partition
>> 2. effective_xcpus
>> 3. partition_root_state
>> 4. prs_err
>>
>> Key operations performed:
>> 1. Cleaning up remote_partition
>> 2. Removing exclusive CPUs via partition_xcpus_del()
>> 3. Recomputing effective exclusive CPUs mask
>> 4. Updating partition state and error status
>> 5. Triggering scheduler domain rebuilds for a valid partition
>> 6. Sending partition change notifications
>> 7. Propagating the change of the parent's effective_cpus
>>
>> Only the CPUs actually granted by the parent are given back, as the
>> parent may have shrunk. An invalid partition, or a partition under an
>> invalid parent, has already given back its exclusive CPUs, so there is
>> nothing to delete. A remote partition gets its CPUs from top_cpuset,
>> which owns all the CPUs.
>>
>> effective_xcpus is only recomputed when exclusive_cpus is set. With an
>> empty exclusive_cpus, it is cleared by reset_partition_data() right
>> after, so the sibling scan in compute_excpus() would be wasted work
>> under callback_lock.
>>
>> The parent is derived from @cs, top_cpuset for a remote partition.
>> When CPUs are given back, the change of the parent's effective_cpus is
>> propagated to the tasks of the parent and to its other children. A
>> member or an invalid partition only has its state updated, so that all
>> the callers can call partition_disable() directly.
>>
>> The walk from top_cpuset may reach a remote partition being disabled
>> and reset its prs_err, so prs_err is set again after the propagation,
>> and the change is notified at the end with the final state.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 65 ++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 65 insertions(+)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 503a8fdb32f5..c217520c0a90 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1775,6 +1775,71 @@ static void __maybe_unused partition_enable(struct 
>> cpuset *cs, struct cpuset *pa
>>       notify_partition_change(cs, old_prs);
>>   }
>> +/**
>> + * partition_disable - Disable partition root state for a cpuset
>> + * @cs: The cpuset to disable partition for
>> + * @new_prs: New partition root state (should be non-positive)
>> + * @prs_err: Error code to set if disabling due to validation failure
>> + * @tmp: Temporary masks
>> + *
>> + * A valid partition gives its CPUs back to its parent (top_cpuset for a
>> + * remote partition), and the change is propagated down the hierarchy.
>> + */
>> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
>> +                         enum prs_errcode prs_err,
>> +                         struct tmpmasks *tmp)
>> +{
>> +    struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
>> +    int old_prs = cs->partition_root_state;
>> +    bool changed = false;
>> +
>> +    lockdep_assert_cpuset_lock_held();
>> +    WARN_ON_ONCE(new_prs > 0);
>> +    WARN_ON_ONCE(!cpuset_v2());
>> +    /*
>> +     * When a CPU is offlined, top_cpuset may end up with no available CPUs,
>> +     * which should clear subpartitions_cpus. We should not emit a warning 
>> for this
>> +     * scenario: the hierarchy is updated from top to bottom, so 
>> subpartitions_cpus
>> +     * may already be cleared when disabling a remote partition.
>> +     */
>> +    if (!parent)
>> +        WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
>> +                 !cpumask_empty(subpartitions_cpus));
> To properly address this unexpected warning problem, we can set a special flag 
> when the subpartitions_cpus is cleared in this case. This special flag can be 
> checked as a condition within the WARN() and the flag will be cleared at the end 
> of cpuset_handle_hotplug(). That can be done as a follow up patch.

Thanks, that sounds good. I will do it in a follow-up patch after this
series is merged.

>> +
>> +    spin_lock_irq(&callback_lock);
>> +    cs->remote_partition = false;
>> +    /* Only give back the CPUs granted by a valid parent, it may have shrunk */
>> +    if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
>> +        if (parent)
>> +            cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
>> +                    parent->effective_xcpus);
>> +        changed = !cpumask_empty(cs->effective_xcpus);
> 
> The variable name "changed" is a bit ambiguous about its true purpose. Maybe you 
> can change it to a more meaningful name like "parent_changed".
> 
Will rename it to parent_changed in the next version. partition_update()
uses "changed" for the same meaning, so I will rename it there as well.

-- 
Best regards
Ridong

