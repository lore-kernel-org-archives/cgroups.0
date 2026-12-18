Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558476;
	b=4mDjqMglBAgLrpHetqYOecT8F2FTlTngh+7eS089p2tYxFhAiTCcSxAXe4uiHDT+9h4A
	 pMynpm8/zd/ar5dGrjoaN6OVi1XZl4v6tAQIEAftsrMsO1GRksKwOMIOrMb9WfdYjY/Ym
	 mzR6k29vEoFF0Uk9XJyRyVnlljTowUYcS9YzNZBYcavixv+yKhX/VERyKMSuS6YjTxiwo
	 jRRpC3F82jvflZ3ZUcZmLE4vVW+ALk3/J0mR/08pZRTckEVisv6clUle5mNYsgaqMcsw1
	 fJDzL16RH2yaVHkxVinehPhnOgqYuAWIY4U7JOqeILVsB7xhStAFeMY+0V4OxzeU7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CajsTjS8oIU48RP5YPUyXlw3fXdwgW6w06qx5AiqweM=;
	b=4++bgc+uHfd4GgeUjYG6ojXeAt1y6PNtXkX5roDFzKQ7cctjxyB1F0QJu2gwRxyZvDzX
	 HHOE4EjWk6hwI0MdzyIJaWdbBhfbFniKQKmAPr6e7bn+t2D5Gh3ePbhezCZYaPytWkiJU
	 6dBoxj1FDrwWhBb0ZR/DPp+HZi7suOWpnrVseznguuSQ71hil5YysqxL/NekUKFadqcU8
	 6gA9bkqc6aI62NsUTWqIvSK8dIYPFgEJ9sKxASW+vi1eOe7RmWZtUSrlNfd+vheoT++2k
	 q0UNhnlqjqlpAi5WVNHhDUGLAHMVNlwSivzVB6gu9sWEdNp9iMOxtilt4vAPQ65H3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hrPzcYoT;
	arc=none smtp.remote-ip=91.218.175.32
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA89606A32C
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 01:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA89606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hrPzcYoT
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=umpuv/S1rTlW6IkKyJZMwGJsfzCotpA3VX0BRIQ7p4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797558473; v=1; x=1798163273;
 b=hrPzcYoToZea2R1K9KLIdPKPQJrO/XZqpXCvljuxziMq9FfZt4OEySW17IvB8wv139kZGWCR
 rNyKFgI92Ey2c4fYUdyQAyR7nB2gDk8NKCawM5YTtvLe8GjLde0sdpDRXca/GGeNyOYlfhO6r/G
 AO+QIoETsErPeWEv0MXtHYDY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d5fa422e257d748;
	Fri, 18 Dec 2026 01:47:53 +0000
X-Mizu-Trace-ID: 8d5fa422e257d748
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee76d398-4729-40dc-9946-5074f5d90c72@linux.dev>
Date: Fri, 18 Dec 2026 09:47:46 +0800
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
Subject: Re: [PATCH v10 13/14] cpuset: use local_partition_update() to update
 local partition
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-14-ridong.chen@linux.dev>
 <sashiko-outbox-265587@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265587@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 9:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpuset: hotplug OOM in prstate_housekeeping_conflict()
>    disables partition
> --
> 
> commit 1876c60f2bff09a81aca0123d9c771b73a509942
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use local_partition_update() to update local partition
> 
> This commit replaces the partcmd_update handling in
> update_parent_effective_cpumask() with local_partition_update() in
> update_cpumasks_hier(), partition_cpus_change(), and
> cpuset_hotplug_update_tasks(). It also updates cpuset_hotplug_update_tasks()
> to disable valid partitions directly when subpartitions_cleared is set and
> to update effective_xcpus for non-valid partitions.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 5c3e74bd73fae..26946216e1d1d 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -4212,59 +4212,65 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
> 
> [ ... ]
> 
>> +	if (subpartitions_cleared) {
>> +		if (is_partition_valid(cs)) {
>> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
>> +			update_partition_sd_lb(cs, old_prs);
>>   		}
>> +	} else {
>> +		compute_excpus(cs, tmp->new_cpus);
>> +		local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>>   	}
> 
> [Severity: Medium]
> Can a transient cpumask allocation failure during hotplug spuriously disable
> a healthy isolated local partition here?
> 
> When subpartitions_cleared is false, cpuset_hotplug_update_tasks() now calls
> local_partition_update() for every local partition on hotplug, even if its
> CPUs did not change. This reaches prstate_housekeeping_conflict() via
> validate_local_partition() -> validate_partition().
> 
> With CONFIG_CPUMASK_OFFSTACK=y and nohz_full (HK_TYPE_KERNEL_NOISE) enabled,
> prstate_housekeeping_conflict() returns PERR_HKEEPING if
> alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL) fails. local_partition_update()
> then calls partition_disable(), tearing down the isolated partition.
> 
> Since callers of prstate_housekeeping_conflict() hold cpuset_mutex, using a
> preallocated scratch cpumask would avoid disabling healthy partitions on
> allocation failure.
> 

Thanks for the review.

This validation is the same as before, this series only reuses it on
hotplug. The mask is a small GFP_KERNEL allocation, which is very
unlikely to fail, and only matters with CONFIG_CPUMASK_OFFSTACK=y,
nohz_full and an isolated partition under a root parent. If it fails,
the partition just becomes invalid with PERR_HKEEPING, and the user can
make it a partition again. I'll leave it as is in this series.

-- 
Best regards
Ridong

