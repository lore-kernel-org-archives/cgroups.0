Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557968;
	b=Y5okr4F9Mf79dfvLAWIWMY2kZ8y+80O6XiE+A5IN4ymNU/C/U32s/jGeo2F9hu3tRCui
	 gM0IMEXiGn8hd15tw8Dxe2gHb2M89qrXHQVUedQlVsz+hTBB8UdwqqattvksHSFcAWFEC
	 UfarKZ04Bpg3Zl8pccHoOLEbl4CNsQG4cV6lcOTjq33GEOlMojcLIrjn5Jzvr25uTbKj5
	 YbC/GQpIGQTog6o5I8IJe0NbmkkIwcfpoLizZdptaFSEUR7qzavSRH7ufqUD0NduWMxxC
	 hJG1YPqsVTRiSHdMyRRh49245R+PpZBqkTag66Bkq6Srff/oEPn7CeT0RKjlODEkzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557968;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WLcc7DCfEt0tAjcfhoeNaqHZcpPfOfD7GwVh6d/UsMI=;
	b=rN+4WlIYmJSATUDAVI20xsDilLoXkeRQ8D4FfNjX7xzgqgFvWirC3pVFeIvF2+ZYvN4l
	 R7OCLzYrIlSHMVaTNwrAj5Z07IVlMSpDVuWTocTv3qoFqys9ULYI9cHmKMWTqU7KPbFsF
	 pDatXTMnv/weWNK6gBf0KDEmt4+GF0dDeLtcmzWsIVtOTp2YOtsXSnyV/NxBcpqprFhU0
	 4QFZKZNLq/2zSGt/Lzom315XvCgM9jCXyla+U8u6zh3NGYKt6kk+zFuph2gtMhgZ+yKYj
	 wKRiN6XSPTewGCjTeWV1o71DuEMue3jcKiPiK3nXnYnDl7KTieuoQDZ5v8soke6q6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RLvBhfsJ;
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05983606A32C
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 01:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05983606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RLvBhfsJ
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wiSytsuWuNM6Bk2Vxb5T5p/YK+c4qUACqHjKl/6nlQY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797557965; v=1; x=1798162765;
 b=RLvBhfsJMaat9J0+pwTID34So+WQHeBzLj/1ZR56lhucy44qR6SBoSV6eWt2OrzPxSHmErpn
 WVkmVovxxSFq/aGCMlBaThJyALIMivAwQN2AbuhMA8shZGHU8qSXkWJLAXnnuPBWMbtn/EireuB
 P6ZOumM6JeSyJKwDoKlUry5U=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8874db6c5d2a78e0;
	Fri, 18 Dec 2026 01:39:24 +0000
X-Mizu-Trace-ID: 8874db6c5d2a78e0
X-Migadu-Flow: FLOW_OUT
Message-ID: <e6d4f1d0-b7b3-4430-86ba-06f43d14fbdd@linux.dev>
Date: Fri, 18 Dec 2026 09:39:16 +0800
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
Subject: Re: [PATCH v10 12/14] cpuset: introduce local_partition_update()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-13-ridong.chen@linux.dev>
 <sashiko-outbox-265572@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265572@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 9:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: duplicate validate_partition() in
>    local_partition_update()
> --
> 
> commit 9c9326c584f62be5379e60743d727f25d3048a60
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce local_partition_update()
> 
> This commit introduces local_partition_update() to validate and update,
> revive, or invalidate a local partition in place of the partcmd_update
> handling of update_parent_effective_cpumask().
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 6b7adf4e73641..5c3e74bd73fae 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2099,6 +2099,67 @@ static int local_partition_enable(struct cpuset *cs,
>>   	return 0;
>>   }
>>   
> [ ... ]
>> +static int __maybe_unused
>> +local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>> +		       struct cpumask *excpus, struct tmpmasks *tmp)
>> +{
>> +	struct cpuset *parent = parent_cs(cs);
>> +	int part_error = PERR_NONE;	/* Partition error? */
>> +	int old_prs, new_prs;
>> +
>> +	lockdep_assert_cpuset_lock_held();
>> +	/* For local partition only */
>> +	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
>> +		return PERR_NONE;
>> +
>> +	old_prs = cs->partition_root_state;
>> +	/* An invalid partition is validated with its valid state */
>> +	new_prs = old_prs < 0 ? -old_prs : old_prs;
>> +	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
>> +	/* An invalid partition owns no CPU to give back */
>> +	if (is_partition_valid(cs))
>> +		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
>> +	else
>> +		cpumask_clear(tmp->delmask);
>> +	part_error = validate_local_partition(cs, new_prs, excpus, tmp->delmask);
> 
> [Severity: Low]
> Does calling validate_local_partition() unconditionally here duplicate
> validate_partition() on the partition_cpus_change() path?
> 
> Once commit "cpuset: use local_partition_update() to update local
> partition" switches partition_cpus_change() to local_partition_update(),
> partition_cpus_change() computes tmp->delmask and calls
> validate_partition() right before calling local_partition_update().
> 
> With cpuset_mutex and cpus_read_lock held, tasks_nocpu_error() and
> prstate_housekeeping_conflict() run twice with identical inputs, reversing
> 63572eb9ab96 ("cgroup/cpuset: Drop redundant no-cpu check in
> partcmd_update with newmask").
> 
> Beyond repeating the RCU subtree walk in partition_is_populated(), the
> second prstate_housekeeping_conflict() does another alloc_cpumask_var()
> when HK_TYPE_KERNEL_NOISE is enabled, which can spuriously fail with
> PERR_HKEEPING after the first validation succeeded.
> 

Thanks for the review.

Right, partition_cpus_change() validates the partition before
local_partition_update() does it again with the same masks. The two
checks run under the same cpuset_mutex and cpus_read_lock, so they give
the same result, and an allocation failure in
prstate_housekeeping_conflict() is reported as PERR_HKEEPING on any
validation in the base as well.

local_partition_update() is meant to validate the partition itself on
all paths, so the validation in partition_cpus_change() becomes
redundant. To keep this series from growing too large, I'd like to
leave such cleanups to the follow-up series, where it will be removed.

-- 
Best regards
Ridong

