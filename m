Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555266;
	b=tOA7feN2fHzVYWh7vTS6vDBWuHYmlzvHiBE8QfBSUxA2MpknlJvGJ6JHnKmeG4Vzn2FG
	 1Akm3sl7GXiuV2GXrpaHrK/t2fZ2zYWZUoLtJuNkA8d4yfptsLNt7yK3DK/VQfAspaLp+
	 O/ca/qWkN9u8OQcz7yBzMcwiuhnVvbfgEJgYVU6k4cE6FsBt6bMHybRhuFab1oBfRgR7I
	 uc8CJjyGC4iByVj4rUIvsRHvP2qL2bd7/PRcruyn4naOr7B4wQaPTLMV8O4NNb2aMYHZs
	 uF+DERsst5arjE2E8uLXahdDUbfmkCZ3f6ntzXQIMXxu6uWLAjOde0nAPJhM20ReMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555266;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wxxRV931J0koVleNKytce+z7Sym6DSwK2HLc2uB60lU=;
	b=OiRVAa6WL0m0BzqVd0/aYE2EArNK1nYISzPHOsE4S72gOIXhZ6kpByKb/Ed7wg9lm9rH
	 1OQXMRlaB9fsEjqKpheWXGCzFBh5E+RwiAuKfUcn0Afmd8Vz9I8UZksTCVieupdecBumF
	 da/94Pis8o7C1wai/85yjIeHRZy1Cz9GA7NYFzjrXywwQ9bNH1luFDqxojc8cTP2JoEwT
	 TRW1HwUXYI3Qx7FgJ1cUmTIzWB/45WDwRncHsjFBRivEEiexAt/c3jnk15tCTmAUZuBie
	 xZ/maLGhWzwhfs+fteDQB86Fx1El+OOx+BOLc518D1dQk+4WVf5QtT3Ip5eMui/Ty1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="OG/1l/+K";
	arc=none smtp.remote-ip=95.215.58.179
Received: from out-179.mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688B6606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 14:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OG/1l/+K
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D+rbiFJeC3/BrvXBms/lHegjq1fLrrFS/MoJeIdey2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798555263; v=1; x=1799160063;
 b=OG/1l/+Klv9Yx8ZY9ciQabHNdEt2huDwE38/X01mpRLcj10OySZ1DkGnxgSpL/rPpk2kdFUo
 Y/YLjzwOKlQ+IdcU5WwN+mLIN3/26e4dvbspGOYaxg/OiXoLGwL81pK4zAY8U2I6zBhM3n1dFbQ
 zE9RKmFtgClNcoMl75jD1u3Y=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 02b2ed21cd50e552;
	Tue, 29 Dec 2026 14:41:03 +0000
X-Mizu-Trace-ID: 02b2ed21cd50e552
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2b2e994-9361-460a-9337-7d327a2186ae@linux.dev>
Date: Tue, 29 Dec 2026 22:40:56 +0800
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
Subject: Re: [PATCH 5/6] cgroup/cpuset: reuse cpuset_scratch_mask in
 housekeeping check
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-6-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-6-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> prstate_housekeeping_conflict() allocates and frees a cpumask on every
> call. Reuse the existing static cpuset_scratch_mask instead, which is
> protected by the same cpuset_mutex and is not used by any nested path.
> An allocation failure no longer turns into PERR_HKEEPING.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 17 ++++++++++-------
>  1 file changed, 10 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 3d0a3c518ac3..d7077be909f9 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -121,8 +121,9 @@ static DEFINE_MUTEX(cpuset_top_mutex);
>  static DEFINE_MUTEX(cpuset_mutex);
>  
>  /*
> - * Scratch mask for task attachment and sched domain generation. Each user
> - * must initialize the mask and hold cpuset_mutex for its entire use.
> + * Scratch mask for task attachment, sched domain generation and partition
> + * housekeeping checks. Each user must initialize the mask and hold
> + * cpuset_mutex for its entire use.
>   */
>  static cpumask_var_t cpuset_scratch_mask;
>  
> @@ -606,6 +607,12 @@ static inline int alloc_tmpmasks(struct tmpmasks *tmp)
>  	return alloc_cpumasks(pmask, ARRAY_SIZE(pmask));
>  }
>  
> +static struct cpumask *get_cpuset_scratch_mask(void)
> +{
> +	lockdep_assert_cpuset_lock_held();
> +	return cpuset_scratch_mask;
> +}
> +
>  static struct tmpmasks *get_partition_tmpmasks(void)
>  {
>  	struct tmpmasks *tmp = &partition_tmpmasks;
> @@ -1330,7 +1337,7 @@ static void partition_xcpus_del(int old_prs, struct cpuset *parent,
>  static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_prs,
>  				struct cpumask *new_cpus, struct cpumask *del_cpus)
>  {
> -	cpumask_var_t full_hk_cpus;
> +	struct cpumask *full_hk_cpus = get_cpuset_scratch_mask();
>  	int prs_err = PERR_NONE;
>  
>  	WARN_ON_ONCE(parent_prs <= 0);
> @@ -1380,9 +1387,6 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
>  	if (parent_prs == PRS_ISOLATED)
>  		swap(new_cpus, del_cpus);
>  
> -	if (!alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL))
> -		return PERR_HKEEPING;
> -
>  	/*
>  	 * Check if del_cpus may contain a CPU that can become an active
>  	 * housekeeping CPU again.
> @@ -1406,7 +1410,6 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
>  	if (!cpumask_weight_andnot(full_hk_cpus, new_cpus))
>  		prs_err = PERR_HKEEPING;
>  out:
> -	free_cpumask_var(full_hk_cpus);
>  	return prs_err;

Now that there's nothing to free, can we just return PERR_NONE
instead of jumping to out and drop the label?

Otherwise, looks good to me.

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng

>  }
>  

