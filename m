Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049875;
	b=I9Mn6jWSeAq1FYpBHUyTNODaMKAgwhwLLMAUxR1wKqKFb34yEnzaNDklnExNHgIY3sJS
	 vjh+nnvLZTeVuJNPrm9m8edgO0ghrjxlOMegXQsOgNTl9rVyldxFsFx9QjScAnjNj7617
	 oQ9d5s7BEe1vDHzaTgQHfBNFw8R+Ix+FJfaNav2IM3vZ16SalEI8djmW5yz32Q2qbQBJh
	 U5AWSi1B0TH8qxqzPMWjG4cqFd5ZdAtXgC10tbn6ljQbF6EUKuBaXQ8hnF76q1hfNQFDc
	 e/SHDPb0H0Q3WpkdVkqc4paYK0kLI3drLmwOB/MizQ8ul60kEaPsKMqKAVFyTmW0xRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049875;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QC8/yQwYqNEyI1vpOWnPFdcfS5mtKSb8bGyCAW4CZg=;
	b=CO/x1ToSRG+f+iezztiUBZO2kpDmjx0fO2mpa+PqpaG3gdqhgwQ8/gNNz7TD5r6Ui2gA
	 f4IbHRBO6mlSrLF9zXCLwGIagZ8w1w8dY2J1+LK7HEzSwA1ZpwFqy5hvT/hlTle1uIsX8
	 oU+jjeuobphOOZpf0Iu9kgrPSbE5UPFN0DTaAkTQb5uPBJLbe9nVYTR4Xs7PZNKA1hNBA
	 NCgcmUKVEmFEBzD0M0CUTd1NbrSrcOT/AMCJeESIj3aEjltem6uAxAl153sc/aBESsRdX
	 Uoqbsbwucfgpw+B9MriQlKLTxri9SaD6jie/sT7y8rgJiPTVCQxxq4OgQy6wfBeTkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JS60ndaX;
	arc=none smtp.remote-ip=95.215.58.96
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EC3606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 04:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JS60ndaX
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wDphdW3UI0GJDmC3+/p4q0CX8QPzWDJKQXtfLHwGahA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797049872; v=1; x=1797654672;
 b=JS60ndaXK5/6VwpTGgNhvnLCzEPo+1IHTXahHny4BCZ7iuowmEZk0RKuYNQ+mVOKT63QXt/0
 nPjzSvsVD5KgjETHdIsx1+lhUqDsSlOZNeZ/iGqlt0hGWqGjR+dfMIqk7Quq9VU57wYUpoNuJv3
 NR1lEZuGPKXrB5VzV4Jtzr7Q=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e991ddb56b9f798;
	Sat, 12 Dec 2026 04:31:11 +0000
X-Mizu-Trace-ID: 0e991ddb56b9f798
X-Migadu-Flow: FLOW_OUT
Message-ID: <129a7afb-d768-4208-829e-3bcbead886d5@linux.dev>
Date: Sat, 12 Dec 2026 12:31:07 +0800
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
Subject: Re: [PATCH v9 05/13] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
 <20261212035435.3880502-6-ridong.chen@linux.dev>
 <sashiko-outbox-264989@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-264989@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

This was reported on v8 as well, see my reply there [1].

On 12/12/2026 12:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] cpuset: transient prs_err clobber in partition_disable() visible
>    locklessly
> - [Low] cpuset: duplicate and early notify_partition_change() in
>    partition_disable()
> --
> 
> commit 2a0bf803723fddab68cd92a3a5fd03c85975e1dc
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and converts its callers
> to use partition_disable() directly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 5fc666dcd5539..2bed7500aebd0 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -2073,7 +2030,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
>>   	return;
>>   
>>   invalidate:
>> -	remote_partition_disable(cs, tmp);
>> +	partition_disable(cs, -prs, cs->prs_err, tmp);
>>   }
> 
> [Severity: Low]
> Does calling partition_disable() here emit an early and duplicate
> partition notification?
> 
> partition_disable() calls notify_partition_change(), whereas
> remote_partition_disable() did not.  When update_cpumasks_hier()
> invalidates a remote partition via remote_cpus_update() (or when
> update_prstate() disables one), notify_partition_change() now runs
> inside partition_disable() and then a second time in the caller.
> 
> The immediate second cgroup_file_notify() call is not dropped: because it
> falls within the rate-limit window, it arms cfile->notify_timer via
> timer_reduce() and delivers a spurious second kernfs_notify() wakeup
> about 10ms later.
> 
> Notifying inside partition_disable() also wakes userspace pollers before
> callers finish updating cs->effective_cpus, cs->prs_err, or load-balance
> state (and before update_cpumask() or update_exclusive_cpumask() copies
> trialcs masks into cs after partition_cpus_change()), allowing concurrent
> readers to see stale masks or error codes.
> 
> Note that commit "cpuset: use partition_enable() for remote partition
> enablement" mentioned removing the redundant notification in
> update_prstate() later, but both trailing notify_partition_change() calls
> remain at the end of the series.
> 
> [ ... ]
> 

Yes, the remote partition is notified once more in partition_disable(),
the same as a local partition, whose old partcmd_disable and
partcmd_invalidate paths also notify inside
update_parent_effective_cpumask() before the caller notifies again.
cgroup_file_notify() is rate limited, so the second call is delayed by
the timer but not lost, and the last notification is always sent after
the final state is written.

The duplicate notification in update_prstate() will be removed in the
follow-up series that simplifies update_prstate().


>> @@ -3238,7 +3196,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>   
>>   	if (disable_partition) {
>>   		if (is_remote_partition(cs))
>> -			remote_partition_disable(cs, &tmpmask);
>> +			partition_disable(cs, err ? -new_prs : new_prs, err,
>> +					  &tmpmask);
>>   		else
>>   			update_parent_effective_cpumask(cs, partcmd_disable,
>>   							NULL, &tmpmask);
> 
> [Severity: Low]
> Can concurrent readers of cpuset.cpus.partition observe a transiently
> clobbered cs->prs_err during partition_disable()?
> 
> CPU0                                  CPU1
> update_prstate()
>    partition_disable(cs, -new_prs, err, ...)
>      spin_lock_irq(&callback_lock)
>      cs->remote_partition = false
>      partition_state_update(cs, -new_prs, err)
>      spin_unlock_irq(&callback_lock)
>      update_sibling_cpumasks(&top_cpuset, cs, ...)
>        update_cpumasks_hier()
>          WRITE_ONCE(cs->prs_err, PERR_NOTPART)
>                                        cpuset_partition_show()
>                                          READ_ONCE(cs->prs_err)
>                                            <-- reads wrong error
>          ... (sleeping task updates)
>      WRITE_ONCE(cs->prs_err, err)
> 
> Passing a negative new_prs publishes the invalid partition state and
> clears cs->remote_partition before update_sibling_cpumasks() walks down
> from top_cpuset.  When update_cpumasks_hier() reaches cs, it overwrites
> cs->prs_err with PERR_NOTPART or PERR_INVPARENT until partition_disable()
> restores err after the sleeping task updates complete.
> 
> Because cpuset_partition_show() reads cs->partition_root_state and
> cs->prs_err without cpuset_mutex or callback_lock, userspace can see the
> invalid partition paired with the wrong error string instead of the real
> error (such as PERR_HKEEPING).  Previously, remote_partition_disable()
> saw cs->prs_err == 0 here and set PRS_MEMBER, so update_cpumasks_hier()
> skipped that overwrite.
> 

This is the same issue as the one reported on patch 2. It is an existing
issue, the baseline remote_partition_disable() does the same walk from
top_cpuset, and the final value is correct. It will go away in the
follow-up series, where update_sibling_cpumasks() will no longer be used
to update sibling partitions.

[1] 
https://lore.kernel.org/cgroups/20261208112928.753766-1-ridong.chen@linux.dev/T/#m4594491364b12f15c6459d1d8f3fa8a54901a9ef

-- 
Best regards
Ridong

