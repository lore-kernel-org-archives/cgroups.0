Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557138;
	b=5LEV5FYMYhVkUYUV6LtVyzyNuO1E9pZy6lobGcZOcFI5nGwNnW/4F8RzWXOlTmDNXbUD
	 anJ+C9eMC5wjHOnfG26p59Uz5HTTngYZZ8aZyOt8LUyn4KZyIDbqa96lY/FTtg9TSPIzg
	 ZFbhOfEJES8ao8hvws287kArsVtBBGkBhXQzKwk7IDrRmzK39mulg7/eZFqUW3KqVMNjT
	 Eqzxp9HsbdYNQ6ah7KgTMKANoDmKM64QeYWlSIE1CUF50qn64kzbZfrIE9hHhV6MOCd0q
	 lClUUnjz4YRcFqdtdDtFM0D2uQLSZsk2SuSb5s5erI6mszeUnXM5sUkicxj4U5+6GUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557138;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VWXwU1LiGmsgFSZKd6Li4pZhYSZoBh2IguWYOGmHCvo=;
	b=bwQZ62N4H9r0x0a+BT5PMPRq2c1vLVvkA//mb3+YhMSsfmzKukaj76uLAy+QHW4Pn/no
	 Vu6/yiYV8tuIbweKJqBDgjlSpOdaCQiD98rPN8EKDjSxQONUX4C5KQV5Mj+BGQhpx684f
	 qaCaNYqGZi6zUf8MhE3XLc98LQVnS3AXEYs76UPI/uoUlVt0enQ95IQmDffZnTaEeAFUa
	 8t1dfE7UIpYnPJG/lhYm36L/4VaToekC3NrsoKKIGVcigy4aDbiv7T8juH4EBA0kxR3Ac
	 1o0ofRhmHRN5bgUvCXO8lCMP5Lao+tJdSH/1htD16Tm5HHYE4B1Vs5VAn20j22NGMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPbfGdAe;
	arc=none smtp.remote-ip=91.218.175.72
Received: from mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F4606A31D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 01:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPbfGdAe
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JRNYf0YnutpIajYJAfSJEumIAD3XPfKbwyLApoEMKhA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797557134; v=1; x=1798161934;
 b=aPbfGdAexWUxluXRB9wZuRvZtRHKFExCcIn8ubSQ3550lwx5S4rhZNUtUvUe54zzAhL7GlgB
 Mv/HcAflDJ+vMHouZLfXT/Zzdz+3aVX02AbQh40zpBhgI+UVDR8nENusC4s5tuOxNlGCh2/WtL3
 3Zeyl7XQjjowqtcPak7xCEnw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c373c4e706bf578d;
	Fri, 18 Dec 2026 01:25:21 +0000
X-Mizu-Trace-ID: c373c4e706bf578d
X-Migadu-Flow: FLOW_OUT
Message-ID: <f597484e-fd49-47c2-bf4d-5e3adaacebd5@linux.dev>
Date: Fri, 18 Dec 2026 09:25:12 +0800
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
Subject: Re: [PATCH v10 10/14] cpuset: use partition_disable() to invalidate
 local partition
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-11-ridong.chen@linux.dev>
 <sashiko-outbox-265538@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265538@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 8:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: torn read race between partition_state_update() and
>    cpuset_partition_show()
> --
> 
> commit a438973f846d0797a3e2b7b31800b6b33e142d64
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() to invalidate local partition
> 
> This commit switches local partition invalidation in partition_cpus_change()
> to use partition_disable(), and uses partition_enable() in
> update_parent_effective_cpumask() when an invalid partition becomes valid
> again.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 0a33aef5ccbe9..a319977002363 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2366,20 +2366,28 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>>   	 * Newly added CPUs will be removed from effective_cpus and
>>   	 * newly deleted ones will be added back to effective_cpus.
>>   	 */
>> -	spin_lock_irq(&callback_lock);
>> -	if (old_prs != new_prs)
>> -		cs->partition_root_state = new_prs;
>> +	if (old_prs < 0 && new_prs > 0) {
>> +		/*
>> +		 * An invalid partition becomes valid again, its effective_xcpus
>> +		 * was cleared or recomputed when it was invalidated.
>> +		 */
>> +		partition_enable(cs, parent, new_prs, tmp->delmask);
> 
> [Severity: Low]
> Can a concurrent reader of cpuset.cpus.partition now observe a torn state
> during an invalid-to-valid partition transition?
> 
> Previously, update_parent_effective_cpumask() updated
> cs->partition_root_state before notify_partition_change() cleared
> cs->prs_err.  Now partition_enable() calls partition_state_update(), which
> clears cs->prs_err to PERR_NONE before writing cs->partition_root_state,
> while cpuset_partition_show() reads both fields without holding
> callback_lock or cpuset_mutex:
> 
> CPU0                                CPU1
> update_parent_effective_cpumask()
>    partition_enable()
>      partition_state_update()
>        WRITE_ONCE(cs->prs_err, PERR_NONE)
>                                      cpuset_partition_show()
>                                        switch (cs->partition_root_state)
>                                          /* still PRS_INVALID_* */
>                                        READ_ONCE(cs->prs_err)  <-- PERR_NONE
>        cs->partition_root_state = new_prs
> 
> In that window, cpuset_partition_show() sees perr_strings[PERR_NONE] (NULL)
> and outputs "root invalid" or "isolated invalid" without the parenthetical
> error reason.  Taking callback_lock in cpuset_partition_show() or updating
> cs->partition_root_state before clearing cs->prs_err when enabling would
> avoid the torn read.
> 

Thanks for the review.

This is the same class of issue as the one reported on patch 2/14 [1]
(and on 2/13 in v9 and v8): cpuset_partition_show() reads
partition_root_state and prs_err without any lock, so a concurrent reader
can see a transient combination of the two while a partition changes
state. In patch 2 the window is the hierarchy walk that rewrites prs_err
of the remote cs, here it is the gap between clearing prs_err and writing
partition_root_state.

The final state is always correct, and the window already exists in the
base code: before this series, the disable side wrote
partition_root_state before prs_err, so a reader could see the invalid
state without its reason, and update_prstate() fixed up prs_err after
the walk. partition_state_update() writes prs_err first, so that the
disable side is consistent, and the enable side gets the reverse window.
Swapping the two writes would just move the window back to the disable
side.

There are two ways to close it:

1. Serialize cpuset_partition_show() with the writers by taking a lock
  in it (callback_lock for this case, cpuset_mutex for the walk in
  patch 2). This puts a lock on a read path that has always been
  lockless, and it is not worth it for a transient error string.

2. Fix the root cause so the walk no longer touches the partition being
  changed, and have the state and its error published together. The
  follow-up series stops using update_sibling_cpumasks() to update
  sibling partitions and simplifies update_prstate(), which removes
  these windows.

So I'd prefer to leave it as is in this series, since the issue is
already there in the base, and clean it up in the follow-up series.

[1] 
https://sashiko.dev/#/patchset/20261212102341.44275-1-ridong.chen@linux.dev?part=2

-- 
Best regards
Ridong

