Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562949;
	b=5I0VzDi69v7OeAB2o+9dOTuX0VjPawJ4RstKFp8iBAjt3ekHZkO1xb/Bc1rTSdCXixQw
	 81ZNT0Mf4zKjJVQ0bO2Qre4rsYk9eT7YiSh5b4wecbgX348KHDRxipeAFrzEGcitO970/
	 UTSGS6Y4Tk0CSxKSWOY78/eA1vX48rkHaDqHDXvcVddsbAIbYAjTZpJe3+tMD0R4i/BQF
	 q2LO5/sf+HUrsxUt943vZaJH72a43XlEzZ3eyxIei8mLYtJ3bRn7OtbQghShyUdWsaZTi
	 HklOBW83p+2qf6SHWcpKiQw4FJDyhOXFi7HJIRlwV2IgIvxir6wMN4MEUtKOjWgokQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UQHacXcE3JNAr5rojm2jX5BlNDSzrKbq5HEHUYA7d/A=;
	b=Dmp/BRffCFDxnfiqq/g5q1G6BIP7JCtAr7S2+WGR8f0H7yXh1tKg2NunPXICHmWah0WV
	 ZjGMqOflwCi+TMQ7cAaAroLkqf6VGZAXwY5dTf64mTEDK8k2QZ/XLGW5+m3qkS3DZnQ1t
	 nD08kNvtswYnaImCaWObD91P/+MQ4flPyDuTizR2OFGKupZXarwPB5qlRlFKdWm1C4Dft
	 RxaOAq1GYRfZtKclQLHay/pQ1u0Ywx2tutyLh0MmGDAnuEI+VuJHGbZR63nsoKLbwVIxU
	 WPK33Oh6odclCpXN8MKkhMcWhwm2NA7jvyELKGqMMTCo0EcWaFeVA0HhtZFzbWNIsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNtT0wfi;
	arc=none smtp.remote-ip=91.218.175.68
Received: from mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34372606A31D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 03:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34372606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNtT0wfi
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7IE3+EtM5LyI54P/mQ9YLWto1vJG5uELe9SsNjAPo6E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797562946; v=1; x=1798167746;
 b=VNtT0wfiDHFTSs3ob+MTCfFAj1mbImo2lwxW036au4zQShJ2JTx/qiZyJQjLus82oUwCEV2h
 TK1PvAlJRRe/17OB9mhAX5DacHr6MOKOU5OTluCgGK5SQZp756Kxtw48IDhuuGUup0bm4wNdZ7O
 J4wOCM2C+5QZ4A7CTN9Zdp18=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a705c86dffc3263;
	Fri, 18 Dec 2026 03:02:26 +0000
X-Mizu-Trace-ID: 1a705c86dffc3263
X-Migadu-Flow: FLOW_OUT
Message-ID: <606b10b0-02d0-4e96-aae0-b35081d2927d@linux.dev>
Date: Fri, 18 Dec 2026 11:02:19 +0800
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
Subject: Re: [PATCH v2 2/2] cgroup/cpuset: Serialize partition reset against
 writers
To: Waiman Long <longman@redhat.com>, gregory.herrero@oracle.com,
 cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
 <cover.1797322208.git.gregory.herrero@oracle.com>
 <0c7868472c0434928baa08f637a0819dad83498c.1797322208.git.gregory.herrero@oracle.com>
 <9f8d902c-cd9f-46f1-a376-71e161c771cf@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <9f8d902c-cd9f-46f1-a376-71e161c771cf@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/18/2026 4:39 AM, Waiman Long wrote:
> On 12/15/26 3:11 AM, gregory.herrero@oracle.com wrote:
>> From: Gregory Herrero <gregory.herrero@oracle.com>
>>
>> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
>> partition and dying one") moved partition cleanup to css_killed().
>> cpuset_css_killed() resets the partition and releases cpuset_mutex
>> before cgroup core sets CSS_DYING.
>>
>> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
>> window and promote the dying cpuset back to a partition root. The
>> offline callback no longer resets the partition, so its CPUs can
>> remain reserved after rmdir() returns.
>>
>> Set a cpuset-private CS_DYING bit after the reset and before releasing
>> cpuset_mutex. Writers check it under the same mutex through
>> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
>> the traversal can select a cpuset before teardown and acquire the
>> mutex afterward.
>>
>> OpenAI Codex assisted with the patch, changelog and race test.
>> Sashiko suggested tracking the dying state in cpuset's own flags.
>>
>> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition 
>> and dying one")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
>> ---
>>   kernel/cgroup/cpuset-internal.h | 3 ++-
>>   kernel/cgroup/cpuset.c          | 5 +++++
>>   2 files changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
>> index 1ba94ffaff9d..8e3f7b69897f 100644
>> --- a/kernel/cgroup/cpuset-internal.h
>> +++ b/kernel/cgroup/cpuset-internal.h
>> @@ -47,6 +47,7 @@ typedef enum {
>>       CS_SCHED_LOAD_BALANCE,
>>       CS_SPREAD_PAGE,
>>       CS_SPREAD_SLAB,
>> +    CS_DYING,

The other bits here are features configured by the user, while
CS_DYING is a state of the cpuset. I agree cpuset needs its own dying
state, as CSS_DYING is only set after css_killed() returns, but it
looks a bit odd among these bits.

>>   } cpuset_flagbits_t;
>>   /* The various types of files and directories in a cpuset file system */
>> @@ -218,7 +219,7 @@ static inline struct cpuset *parent_cs(struct cpuset *cs)
>>   /* convenient tests for these bits */
>>   static inline bool is_cpuset_online(struct cpuset *cs)
>>   {
>> -    return css_is_online(&cs->css) && !css_is_dying(&cs->css);
>> +    return !test_bit(CS_DYING, &cs->flags) && css_is_online(&cs->css);
>>   }
>>   static inline int is_cpu_exclusive(const struct cpuset *cs)
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 2ebc1b38cc0c..e4b1b010d252 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -3754,6 +3754,8 @@ static void cpuset_css_killed(struct cgroup_subsys_state 
>> *css)
>>       /* Reset valid partition back to member */
>>       if (is_partition_valid(cs))
>>           update_prstate(cs, PRS_MEMBER);
>> +
>> +    set_bit(CS_DYING, &cs->flags);
>>       cpuset_update_sd_hk_unlock();
>>   }
>> @@ -3996,6 +3998,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset 
>> *cs, struct tmpmasks *tmp)
>>       struct cpuset *parent;
>>       wait_attach_done_lock();
>> +    if (!is_cpuset_online(cs))
>> +        goto unlock;
>> +
>>       parent = parent_cs(cs);
>>       compute_effective_cpumask(&new_cpus, cs, parent);
>>       compute_effective_nodemask(&new_mems, cs, parent);
> Reviewed-by: Waiman Long <longman@redhat.com>

-- 
Best regards
Ridong

