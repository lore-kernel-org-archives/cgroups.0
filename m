Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609753;
	b=hsORlGpolw8+Odez37id6e1mQoe935JmW5Vi7EUncU71xQJ+yGIR3UG1Li5NQWZIWI1O
	 eusiR7SYhSVQ5EEsmEKTElndWunfPWwYvv/2/Ixe7DMi83Y+04FKg+HMNvg++KWGeO5Gi
	 lStuYA77omdBwlbieupOuJpk/JsVJx8DfvruDjObEbSt9LrpQ/JJbBbqDUwFZYQeEYrga
	 5SmoiFjFdFOGO7XaFSNULBj/kKKz63N1ymkJBwg4eW4i/Ykd6Vocn9zvfmIHMpxZeCoGO
	 B3QFrO2kcseWFcFpeBSgtVVpv24bnHdHWZxNj2naC1FhfedACpC0gYZpvvCzmdlW8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pnUjJ7cFqgrY7hUN4w04B/E4QMKLCny2dPSvcfdTOAk=;
	b=EqU5VUrUrbqyZ4SQVJFGJL7lvR8t8DNRX0Ru8XicqOn8erkOJgOALEPP/t1+eonljjwc
	 d17J2tpI4LGgY/TFh8A/cM7uQ/yOOZaGD761JP3NRxqprhwmfjNkoClUO53vBf8a3uflL
	 BqXCRjV942zzGiHwXb9CSpRxwkZ0eqe+7b/PG+vnsvsIfJBokIX+uCegL+rB5J05+yNb4
	 wKzF4et68pcJ0CB5lBzvXRdG94mQYbr/oFdB/smy0qMLn5X4gat8TyezD8jjCOgfAMlYu
	 ZmG55yvOtVP+WsRHDt2dpDNaOrC7n/LumcwYLEQ2g8DPx9uHFtgeKmQ1XvByzk5YyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nxcWgZ8f;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB941606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 02:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB941606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nxcWgZ8f
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j1kezmWR4/rNZL97rEAUd3/WehUiN0PzN7g/bpnkRJQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796609750; v=1; x=1797214550;
 b=nxcWgZ8fc9otkdO3H97BryTzoCOHOJv4p1azBR1aTciZxKPsijjTd/t2/C7zRn/sSj1qWKjq
 1VkXfF+Wnv0TbIKnjbLhz48X91BmhI0XKT6RrRT+wLLyE0NjcCA7jMmxIVwLA+PE822fthuj2W4
 7pk3pbOW0agvB8fn09xiJU5w=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 873eb28345e280d5;
	Mon, 07 Dec 2026 02:15:50 +0000
X-Mizu-Trace-ID: 873eb28345e280d5
X-Migadu-Flow: FLOW_OUT
Message-ID: <e02fc782-bb8e-4c95-b3d7-1f6d04481a7e@linux.dev>
Date: Mon, 7 Dec 2026 10:15:43 +0800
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
Subject: Re: [PATCH v6 09/12] cpuset: use partition_disable() for local
 partition disablement
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-10-ridong.chen@linux.dev>
 <61d43e87-f788-4b84-a3fb-496c7fce02dc@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <61d43e87-f788-4b84-a3fb-496c7fce02dc@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/5/2026 3:53 PM, Guopeng Zhang wrote:
> 
> 
> 在 2026/11/29 10:44, Ridong Chen 写道:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Replace the partcmd_disable handling of update_parent_effective_cpumask()
>> with partition_disable(), the same as for remote partition disablement.
>> partition_disable() gives the CPUs of a valid partition back to its
>> parent and propagates the change of the parent's effective_cpus to
>> the tasks and the other children of the parent.
>>
>> An invalid partition has already given back its CPUs, so
>> update_prstate() only calls partition_disable() for a valid partition
>> and keeps setting the state of an invalid one itself.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 19 ++-----------------
>>   1 file changed, 2 insertions(+), 17 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index ea5fcf583444..e226d89004fe 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2188,18 +2188,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>>   		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
>>   	}
>>   
>> -	if (cmd == partcmd_disable) {
>> -		/*
>> -		 * May need to add cpus back to parent's effective_cpus
>> -		 * (and maybe removed from subpartitions_cpus/isolated_cpus)
>> -		 * for valid partition root.
>> -		 */
>> -		if (is_partition_valid(cs)) {
>> -			cpumask_copy(tmp->addmask, cs->effective_xcpus);
>> -			adding = true;
>> -		}
>> -		new_prs = PRS_MEMBER;
>> -	} else if (newmask) {
>> +	if (newmask) {
>>   		/*
>>   		 * Empty cpumask is not allowed
>>   		 */
>> @@ -3220,12 +3209,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>   	}
>>   
>>   	if (disable_partition) {
>> -		if (is_remote_partition(cs))
>> +		if (is_partition_valid(cs))
>>   			partition_disable(cs, PRS_MEMBER, PERR_NONE, &tmpmask);
>> -		else
>> -			update_parent_effective_cpumask(cs, partcmd_disable,
>> -							NULL, &tmpmask);
>> -
>>   		/*
>>   		 * Invalidation of child partitions will be done in
>>   		 * update_cpumasks_hier() below.
> 
> Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
> 
Thanks. I'll keep your tag in v7, where the only change is passing "err ? 
-new_prs : new_prs, err" to partition_disable() as Waiman suggested in patch 5.

-- 
Best regards
Ridong

