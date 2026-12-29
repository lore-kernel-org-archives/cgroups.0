Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550194;
	b=tLXTRXknJL/TC+JG8QU9EPIpbxsDZcnsbpjGCAOIEF8yaAWXZDp6dtneFnNVKNFc7HWR
	 ZOSpdhPLT8Wyu6541NzqPoopq2VpDVldJ1lL242G2ZVePXHqLVJJ57w4kd0LQ+Kn/EP2o
	 Eo3b9eYToL4gQnu/J2rSQchwIp4wAI4eka6xdVaSo/RBRZWVLDZ81F59+FypL34pTwgub
	 3OQzR4als3k7IOdKZCk5e1uIzlxNn5a3qtlRVTFQlCIPeSnVVCfCcWvwnNG65Su2ND99Z
	 EYcgDhS2vUlq1O48ZrGT7Um1gAO2winHCVX+BVnXCDHi5mXYTQtHJUsieARWNU7Hz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550194;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=N5oZEvOBTZSGaeVyPkydvZlEiZhrhQuMgKM0vnnZbUk=;
	b=g99zKjqZ2X9cIoOuXWM+PzxkoVYAjJ4Ne/cAh1onK5HQ9Q9oWXaaakkWGvysFEyT6CeS
	 mvoRxOzfOvFtbQFabzb0B6q6/8CD16L3FGPtBU9r3dfOVu63Y8+ut8AJoyMnhwi21ch7d
	 ZjJZDqn6VViPInVItBNAhOVMq/VJ/NK31eMkpxh+3LLzhkXhjVVAZYzLmUGwCo0hA2SK6
	 cxNaDvKmwNWFnt72snqt7dUragKp9A5TqNl9rjjLzwHGvis/e77WnyWZvfpezke/HFSlz
	 OaX6DU+b3RcUfP2nY/FnlnWvHmIlIO/x0G/WTy1xqy6Pc4KmEodaBUB+22c2mPtNPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="lw/rItuy";
	arc=none smtp.remote-ip=91.218.175.99
Received: from out-99.mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432AB606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lw/rItuy
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GARq4cXe3tdlCC1sCXXgV2PteG8Vov87vNmwGZM/vq8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798550191; v=1; x=1799154991;
 b=lw/rItuyX0KY0hqE7ljNicIk890maCAx4oRRWnNtej8KIhmeQ9XsqLmLJPJZEurzOFBRRhZd
 o6BjLY0+y1FTttLa0x4ou9aG1UX0TAgilv2tutL12OWt4o2VkHXsrjVGaNJ3mLlysYX4jypk7M6
 68RKv/AVAydAiycGSWeRzuys=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 58e75931216dc4c0;
	Tue, 29 Dec 2026 13:16:30 +0000
X-Mizu-Trace-ID: 58e75931216dc4c0
X-Migadu-Flow: FLOW_OUT
Message-ID: <e41583a1-00a4-43af-9ebc-10072a95b265@linux.dev>
Date: Tue, 29 Dec 2026 21:16:19 +0800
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
Subject: Re: [PATCH 2/6] cgroup/cpuset: use static scratch masks in
 update_cpumask()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-3-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-3-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> update_cpumask() allocates and frees its own tmpmasks on every write to
> cpuset.cpus. Use the shared partition tmpmasks instead, avoiding the
> runtime allocation and the -ENOMEM path.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index e32f4bee62b0..ae3b92baf9dd 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2535,7 +2535,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  			  const char *buf)
>  {
>  	int retval;
> -	struct tmpmasks tmp;
> +	struct tmpmasks *tmp;
>  	bool force = false;
>  	int old_prs = cs->partition_root_state;
>  
> @@ -2554,8 +2554,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  	if (retval < 0)
>  		return retval;
>  
> -	if (alloc_tmpmasks(&tmp))
> -		return -ENOMEM;
> +	tmp = get_partition_tmpmasks();
>  
>  	/*
>  	 * Check all the descendants in update_cpumasks_hier() if
> @@ -2563,7 +2562,7 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  	 */
>  	force = !cpumask_equal(cs->effective_xcpus, trialcs->effective_xcpus);
>  
> -	partition_cpus_change(cs, trialcs, &tmp);
> +	partition_cpus_change(cs, trialcs, tmp);
>  
>  	spin_lock_irq(&callback_lock);
>  	cpumask_copy(cs->cpus_allowed, trialcs->cpus_allowed);
> @@ -2576,13 +2575,12 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  	spin_unlock_irq(&callback_lock);
>  
>  	/* effective_cpus/effective_xcpus will be updated here */
> -	update_cpumasks_hier(cs, &tmp, force);
> +	update_cpumasks_hier(cs, tmp, force);
>  
>  	/* Update CS_SCHED_LOAD_BALANCE and/or sched_domains, if necessary */
>  	if (cs->partition_root_state)
>  		update_partition_sd_lb(cs, old_prs);
>  
> -	free_tmpmasks(&tmp);
>  	return retval;
>  }
>  
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
