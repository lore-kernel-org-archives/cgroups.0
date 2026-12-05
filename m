Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457145;
	b=iCNXlJ/MEWtXIbLHN3eEI+2BuKbUSW07iDYpGQhC/iKzKQ111U7Fg1hJt3reiIn38uiQ
	 L1x3Xr+YfIrq4NobatJBhw9Fv3+OqiT5O3+x4mTIsxWSW3pcKOEj8rHZbwgRRY7w5s4XL
	 IouySO8sfjsrFt9+6mN8utULaV/vaqE1b+HhHs+ARdJR4TwBcaUgD6rU6p3kygUw/xOoE
	 7GyhIN5DZhtgNE54PCICG8osM3YWwmsSAxfq4IvR8RObzuLZwc9h8/XrKKpVvUSkcwwVf
	 6UDkkwSwXhP0KFNlv64zfaHhrP6rT49gNvlIKNemiDmi4jGGCd3bnaNqY58iCs7fbdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457145;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TskmUnpYr8d0r6Bi1YZoeeKU8DUH2eWMWBhNvgVQMAE=;
	b=Bm5iln9Uj8h9aUxNa6EuwspH6Iul7kg4LEQq8rYB6AJKAZg+jQQFyfa6EfNVR/3Gbnzq
	 rmHBswHof2cM3pVwLk2EmVa0EiAjG62qfS06W1lD6KrWQ12jQGnbyAuTIvqRiz4uPYUQb
	 9M8hbMUy3GSLcRICMZz7u+Zwp2TTraDLwK2jBE4gcZY0b0PPyHgOwGphXRLya4m6d8WWM
	 mcf0kjpYyaQknLP7nupCNk/XrkLHEK7uvVAqlnRQGuGChIu1C+ft1XFQYiYb8YmdRYGnx
	 zFaOKlNFydYMwgP324lqJjeZTwTlLzX6zh75bP4SHqp8jslAF0EExBAul33mxJj7Apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EXzTVAaT;
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4376A606A32F
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 07:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4376A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EXzTVAaT
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=61I7ugG3fqzTy41u/CKK3Rr9a6H5jUYQ0Nh7hyKAMKs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796457142; v=1; x=1797061942;
 b=EXzTVAaTey9QJAZC5GUcBtegQHarcJy2gwyz6jLtS+A7m6b2njcbWz2uzMcu7HKdcZiwUyfM
 p81YZf4FVXuXB0w0osMCUZxBIW6dtJL4dYdV21WCu89jALnKyFpYaJI9qjJvkKUaBb0rX8oxzxw
 iOTBVNM49nbWxANEObVrKcpE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 588d4f936464bfd4;
	Sat, 05 Dec 2026 07:52:22 +0000
X-Mizu-Trace-ID: 588d4f936464bfd4
X-Migadu-Flow: FLOW_OUT
Message-ID: <5c67959e-2bd4-4e3b-9ba2-9c9237655f2a@linux.dev>
Date: Sat, 5 Dec 2026 15:52:10 +0800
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
Subject: Re: [PATCH v6 08/12] cpuset: introduce local_partition_enable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-9-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261129024431.2485721-9-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/11/29 10:44, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Factor the local partition enablement out of
> update_parent_effective_cpumask() into local_partition_enable(). It
> computes the effective exclusive CPUs of the cpuset, validates them
> with validate_local_partition() and then calls partition_enable() to
> set up the partition, the same way as remote_partition_enable() does
> for a remote partition.
> 
> As validate_local_partition() already rejects a root partition under an
> isolated parent, the PERR_ISOPARENT check in update_prstate() is no
> longer needed and is removed.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 84 +++++++++++++++++++++++-------------------
>  1 file changed, 46 insertions(+), 38 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index a3b3a3fe63ff..ea5fcf583444 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2022,10 +2022,9 @@ static bool is_user_xcpus_exclusive(struct cpuset *cs)
>   * Important: The caller must ensure that @cs's cpu mask is updated before
>   * invoking this function when exclusive CPU validation is required.
>   */
> -static enum prs_errcode __maybe_unused
> -validate_local_partition(struct cpuset *cs, int new_prs,
> -			 struct cpumask *excpus, bool excl_check,
> -			 struct tmpmasks *tmp)
> +static enum prs_errcode validate_local_partition(struct cpuset *cs, int new_prs,
> +						 struct cpumask *excpus, bool excl_check,
> +						 struct tmpmasks *tmp)
>  {
>  	struct cpuset *parent = parent_cs(cs);
>  
> @@ -2050,6 +2049,47 @@ validate_local_partition(struct cpuset *cs, int new_prs,
>  				  tmp ? tmp->delmask : NULL);
>  }
>  
> +/**
> + * local_partition_enable - Enable local partition for a cpuset
> + * @cs: Target cpuset to become a local partition root
> + * @new_prs: New partition root state to apply
> + * @tmp: Temporary masks for CPU calculations
> + *
> + * Return: 0 on success, error code on failure
> + */
> +static int local_partition_enable(struct cpuset *cs,
> +				  int new_prs, struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent = parent_cs(cs);
> +	enum prs_errcode err;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(is_remote_partition(cs));	/* For local partition only */
> +
> +	compute_excpus(cs, tmp->new_cpus);
> +	err = validate_local_partition(cs, new_prs, tmp->new_cpus, false, NULL);
> +	if (err)
> +		return err;
> +
> +	/*
> +	 * This function will only be called when all the preliminary
> +	 * checks have passed. At this point, the following condition
> +	 * should hold.
> +	 *
> +	 * (new effective_xcpus & cpu_active_mask) ⊆ parent->effective_cpus
> +	 *
> +	 * Warn if it is not the case.
> +	 */
> +	cpumask_and(tmp->addmask, tmp->new_cpus, cpu_active_mask);
> +	WARN_ON_ONCE(!cpumask_subset(tmp->addmask, parent->effective_cpus));
> +
> +	partition_enable(cs, parent, new_prs, tmp->new_cpus);
> +
> +	cpuset_update_tasks_cpumask(parent, tmp->addmask);
> +	update_sibling_cpumasks(parent, cs, tmp);
> +	return 0;
> +}
> +
>  /**
>   * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>   * @cs:      The cpuset that requests change in partition root state
> @@ -2148,27 +2188,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>  		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
>  	}
>  
> -	if ((cmd == partcmd_enable) || (cmd == partcmd_enablei)) {
> -		new_prs = (cmd == partcmd_enable) ? PRS_ROOT : PRS_ISOLATED;
> -
> -		part_error = validate_partition(cs, parent, new_prs,
> -						tmp->delmask, NULL);
> -		if (part_error)
> -			return part_error;
> -
> -		/*
> -		 * This function will only be called when all the preliminary
> -		 * checks have passed. At this point, the following condition
> -		 * should hold.
> -		 *
> -		 * (cs->effective_xcpus & cpu_active_mask) ⊆ parent->effective_cpus
> -		 *
> -		 * Warn if it is not the case.
> -		 */
> -		cpumask_and(tmp->new_cpus, tmp->delmask, cpu_active_mask);
> -		WARN_ON_ONCE(!cpumask_subset(tmp->new_cpus, parent->effective_cpus));
> -		deleting = true;
> -	} else if (cmd == partcmd_disable) {
> +	if (cmd == partcmd_disable) {
>  		/*
>  		 * May need to add cpus back to parent's effective_cpus
>  		 * (and maybe removed from subpartitions_cpus/isolated_cpus)
> @@ -3108,7 +3128,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  	int err = PERR_NONE, old_prs = cs->partition_root_state;
>  	struct cpuset *parent = parent_cs(cs);
>  	struct tmpmasks tmpmask;
> -	int parent_prs = parent->partition_root_state;
>  	bool isolcpus_updated = false;
>  	bool disable_partition = false;
>  
> @@ -3151,18 +3170,7 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  		 * Otherwise, enable a remote partition.
>  		 */
>  		if (is_partition_valid(parent)) {
> -			enum partition_cmd cmd = (new_prs == PRS_ROOT)
> -					       ? partcmd_enable : partcmd_enablei;
> -
> -			/*
> -			 * It is not allowed to create a root partition under
> -			 * an isolated parent partition.
> -			 */
> -			if ((new_prs == PRS_ROOT) && (parent_prs == PRS_ISOLATED)) {
> -				err = PERR_ISOPARENT;
> -				goto out;
> -			}
> -			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
> +			err = local_partition_enable(cs, new_prs, &tmpmask);
>  		} else {
>  			err = remote_partition_enable(cs, new_prs, &tmpmask);
>  		}

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
