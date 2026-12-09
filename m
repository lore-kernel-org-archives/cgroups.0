Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784026;
	b=aYHEcQZbnIt2C29zr4ic0KDfSPeAlqDLVueyzgv5/nUEcZsKTHiq2iFbNpt2CZ8K0Qh3
	 3IVAGO4hvjab9mOj5zwOn83EpwL7/dFkB42Xmsc8qDSnizIQE1cpfY2iAbXyTzXwpzSvI
	 GJOEjyZRCP7UNvDUQMI/L4NAHdv7cBjgpZEgiNuihnRZch978HMCXMJjrqAogPsO0y81u
	 RrC3u9iUMN7kfbzbadL/GlaafGKmlPBaJ70ufFsGpq/IIGifMXliK88YJy4zaKLFTnSCk
	 6aBWrGlkEnUncv0SfKY2jm6sXyvg5Rk/TzZnOGlWlASFRNuwraBaqTy3NzpqQRH6kog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784026;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L4Kv4JCAgmkADmLfPvE+1VQVpmf06KJtU6/0SudRikk=;
	b=DaGxIk/CfCEyP9fW1iG62Q/hAT5hVET+R1KaVsPn5MHx9J7x5/OpmBWO9PQR0VZ/xZz5
	 gavQ2G2C372A7GHWsoBBB/38za9Wa+OtHhj0DtVQR3glHYnnvqy9T0xuyETeeN+09fIMy
	 /Gr2LmSJwk+S0g/OSm8S4FGt63TE/iGdUlYIR3q7bjXGoMkNcdYIaCIH8Re9Yyh3NHels
	 Jms8AGiCzBCE9rF/swDtjwT51j01i8hWvsjbCauzfSH5IaaGnBcuC0Kg95dDsYAEh5VMC
	 H9ruPaXeHyQ2MRrPmTRhWtCGqqmJZ7PfSPeLDOttxLQKCRnETumZD3SBTdi/1mp1bhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pa15rC+n;
	arc=none smtp.remote-ip=91.218.175.111
Received: from mta0.migadu.com (out-111.mta0.migadu.com [91.218.175.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79478606A32F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 02:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79478606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pa15rC+n
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T3BBgBxNmBIvSAecZ+/eC2nSEu56WaBEBhHN/0bEVWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796784023; v=1; x=1797388823;
 b=Pa15rC+nO5dpCFZSlt7F9HCEpCYzghYgq+Vy1tNyayHusBKstgE6GT8aSLXcincUW09gxLJJ
 sr5QcY8+dAx3WKq3/8v1SAdtAFg2Km0h2kUxi2A9zzchCtgSyI1R3tGraAA5CadzXAVdHnfM3M3
 BZ4bQivuhlAkcyFlNbpiCIaQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 727d988c073c4b73;
	Wed, 09 Dec 2026 02:40:22 +0000
X-Mizu-Trace-ID: 727d988c073c4b73
X-Migadu-Flow: FLOW_OUT
Message-ID: <c2e2eba0-75d7-41a8-a3a7-65bd41c473cc@linux.dev>
Date: Wed, 9 Dec 2026 10:40:18 +0800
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
Subject: Re: [PATCH v8 11/14] cpuset: introduce local_partition_update()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-12-ridong.chen@linux.dev>
 <sashiko-outbox-256746@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-256746@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/2026 10:24 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] cpuset: duplicate validate_partition() in
>    __local_partition_update()
> - [Low] cpuset: inaccurate sibling exclusivity claims in commit message
> --
> 
> commit 2874d6f22117f346cb22c4372c57a27a0b9a81a0
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce local_partition_update()
> 
> This commit adds local_partition_update() and __local_partition_update() to
> replace the partcmd_update handling in update_parent_effective_cpumask() in
> subsequent patches.
> 
>> local_partition_update() computes the new effective exclusive CPUs
>> with compute_excpus() as before. As in the old partcmd_update path, the
>> sibling exclusivity check is only done for an invalid partition with an
>> empty cpuset.cpus.exclusive under a valid parent, as a valid partition
>> has passed it already. The check is done in local_partition_update()
>> itself, as __local_partition_update() is also called for a cpuset.cpus
>> change, where validate_change() has done it.
> 
> [Severity: Low]
> Are these two claims about the sibling exclusivity check accurate?
> 
> On cgroup v2, a cpuset.cpus change leaves exclusive_cpus unchanged
> (xcpus_changed is false), so validate_change() -> cpus_excl_conflict() only
> checks exclusive_cpus intersection.  When exclusive_cpus is empty, it never
> checks sibling cpuset.cpus overlap.
> 
> Likewise, local_partition_enable() does not call is_user_xcpus_exclusive()
> or cpusets_are_exclusive(), so a valid partition has not already passed it.
> Commit "cpuset: revive invalid local partitions like new ones" later drops
> this check from local_partition_update(), leaving the changelog inaccurate.
> 

You are right, the reasons are wrong. A new partition does not do this
check, and validate_change() does not check cpuset.cpus overlap on v2.
The code just keeps the old behavior: only reviving an invalid partition
without a new cpumask had this check.

I will fix the changelog in the next version.

> [ ... ]
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 01bb93c7a2b37..46e6da07bfff7 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2083,6 +2083,102 @@ static int local_partition_enable(struct cpuset *cs,
> 
> [ ... ]
> 
>> +static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>> +				    struct cpumask *excpus, struct tmpmasks *tmp)
>> +{
> 
> [ ... ]
> 
>> +	/* An invalid partition owns no CPU to give back */
>> +	if (is_partition_valid(cs))
>> +		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
>> +	else
>> +		cpumask_clear(tmp->delmask);
>> +	part_error = validate_local_partition(cs, new_prs, excpus, tmp->delmask);
> 
> [Severity: Low]
> Does __local_partition_update() run validate_partition() a second time when
> called from partition_cpus_change()?
> 
> Once commit "cpuset: use local_partition_update() to update local
> partition" wires partition_cpus_change() to __local_partition_update(),
> partition_cpus_change() already computes tmp->delmask and runs
> validate_partition() under cpuset_mutex and cpus_read_lock.
> 
> Calling validate_local_partition() -> validate_partition() unconditionally
> here repeats tasks_nocpu_error() and prstate_housekeeping_conflict() with
> identical inputs, reversing commit 63572eb9ab96 ("cgroup/cpuset: Drop
> redundant no-cpu check in partcmd_update with newmask").
> 
> When HK_TYPE_KERNEL_NOISE is enabled and the partition state differs from
> its parent, the second prstate_housekeeping_conflict() also performs an
> extra GFP_KERNEL cpumask allocation that could fail and spuriously return
> PERR_HKEEPING after the first validation succeeded.
> 

Yes, it is validated twice for a cpuset.cpus change, but the result is
the same, as both use the same inputs. It only costs one extra check.

To keep this series easier to review, I'd prefer not to change it here.
I will handle it together with the other cleanups in a follow-up series,
where the validation in partition_cpus_change() will be removed.

-- 
Best regards
Ridong

