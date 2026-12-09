Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781653;
	b=o7lSdC0k507vOFrlKaJHJml72b7icoBR5vKZnOVPaTyUQPAxGOduE9+sZA30VPSnn6xG
	 ZFKi/1aM8phgfCLiUOtBC8bjNIx8AOWIcyUUTOds7xwSnsG/8PLTZlrbWsUWNah2kfHVk
	 lT4LpWsXLXPzIxA30AmHFViEpti3Wp0Q/3Q0XGtzsmKMrIbU9ZwyWcfX/baIsRn/epivX
	 lgn4xwv5uZBPRzLMyrmaiktTOz3STAz6WUhxyrPiq2dsf3svduoT0T5/Itj0NEC85f5rk
	 fMibEoE+byw3E6cEVqZu8ndBhN3nzgPJLTCPLDt49vUM0kMIPNILwT5Zg/8/GD+S30g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781653;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eM45+jg3KCHjzcomyYkvTw3NnRDMgbNKAe2TAMYfr1k=;
	b=ld0n9sh6Tvb+xGLbUaPZRxRC2rxOtnqCmaz4KYnLgTALrx1rz8/FcC4hlCBEpRiTjYbG
	 dRNSJPVjd+zJ1xozArjJiRkI+WGslvYXiVEIJvZf96mHhrSe0XrRXy7O7hbXNeJsZVClG
	 5dtnquuzqpX8Hqm7AyAZDd8ZrU3r07kPqb6sNAHX0otoWokXbpDleajKewzDuPcERP/qs
	 7rqiLxLB6lkXjKhfW4U8zcd9Y6ubAHLo+IG2Yrk7qmmpq7gt5N7kLR3XESfljAs/NW1Z4
	 S7c0RGrRtz4tlBtN/ydbHQXsfoX10o08iohnEm+3MIih0pS6uC3ybqDLuAkRGn29/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=turl1KQu;
	arc=none smtp.remote-ip=91.218.175.4
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCC6606A320
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 02:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=turl1KQu
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SdMHqBJnys/cGbyWN7VpGfP+qN3WpkYEBu//vVKCpSI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781650; v=1; x=1797386450;
 b=turl1KQuv322Dr0a075umpYyav2bXbJBFdId+a1talIqV2GCnKZc06nYm3ouHRZLxP+Qd1Za
 BkvcJ2zAqap6TrWiZO+6Xdf/jr3lB+LQ0Xhv4R4zPJqW6JFXOx8TtTr2lgXnYCkSl7bbzSxJcUy
 FgltQ2044tRvfxn7UFGN56wo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca2abfaa5aadb970;
	Wed, 09 Dec 2026 02:00:50 +0000
X-Mizu-Trace-ID: ca2abfaa5aadb970
X-Migadu-Flow: FLOW_OUT
Message-ID: <fff22678-635e-4dc6-8b4c-e84df33276c6@linux.dev>
Date: Wed, 9 Dec 2026 10:00:47 +0800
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
Subject: Re: [PATCH v8 05/14] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-6-ridong.chen@linux.dev>
 <sashiko-outbox-256544@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-256544@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/2026 8:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: duplicate and early notify_partition_change() in
>    partition_disable()
> --
> 
> commit 39814e1be9e67fc0dcae473a6618885725af7a1a
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and switches its callers
> to use the unified partition_disable() helper directly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index e8ce19e401313..dc675b6b1ae0b 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -3228,7 +3186,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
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
> Does calling partition_disable() here cause duplicate and premature
> notify_partition_change() notifications when disabling a remote partition?
> 
> Unlike remote_partition_disable(), partition_disable() calls
> notify_partition_change(cs, old_prs) before returning, while
> update_prstate() still calls it again at the end of the function (and
> update_cpumasks_hier() does the same via remote_cpus_update()).
> 
> Because the second cgroup_file_notify() arrives within
> CGROUP_FILE_NOTIFY_MIN_INTV, it arms cfile->notify_timer via
> timer_reduce() and delivers a spurious delayed kernfs_notify() wakeup to
> userspace pollers.
> 
> Notifying inside partition_disable() also wakes userspace before
> update_prstate() finishes running update_cpumasks_hier() and
> update_partition_sd_lb(), allowing readers to observe stale masks or
> transient prs_err.
> 

This matches the existing behavior of local partitions. In the
baseline, update_parent_effective_cpumask(partcmd_disable) already
notifies before update_prstate() notifies again at the end. This patch
makes remote partitions behave the same way.

The duplicate notification is harmless. cgroup_file_notify() rate
limits the second event, and the last notification is sent after
update_cpumasks_hier() and update_partition_sd_lb() are done, so
userspace pollers will always read the final state.

If it is preferred, I can drop the redundant notification in a
follow-up series after this series is merged.

-- 
Best regards
Ridong

