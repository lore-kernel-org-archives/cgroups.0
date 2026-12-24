Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107187;
	b=ovcXn44e38MooCTvOSy5ijTj/UXySKAV47XoNQrZc1PLiUyBF3Bdm024HD3OJld1nA7Z
	 jwqW+gl5DdrhsmhLK0guoXQse48QeS9jmO8qX6vuGFd6FnOnLnPKDVOTHRx8N2DuIPHin
	 fDO8ky+f5VTxD/i6/MgC3S97zrecvIc+CMP44yAQGqvdmrvHafNLnoqGpd3frt8rFP7hE
	 ipdqpn8cpUK2x2PRALTn7mvh95GGhe/npHMcN7rkLuFbJWMyuLzXFQUQCmkl+2qwlfJWu
	 hb5LUAVGKx/vKNCE5mxZMLhBoQHzAZNBwE1nRnaedUi9HDaRSWRFVQzNOu1Hcz9GnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107187;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yJzplgAg/ehxzs2Epqf8kGwUM8gnMCNKG4UpguqVe7o=;
	b=q/+zjNio46f1bkofVQLku2MIkF8eymRk/nX1wXM+R1poglpWrMyih/dDVnMSJ8yh+LLX
	 6kbYyNMFOxlPZBVeG6uqCiKXoRjxqclwoFM4lIV18EsIJsSBMLnaVdeW6wzPT2buLUrKt
	 m9z/tPalMiiR5gNhKXIaVUB+tcD0bY4tx8klBqm4Xl71tbQ7EZGJoJ59qrQiQaT0CXMo6
	 dVSgas9K4EQbkcF3RGuSegXdfy++Skl+WWybWc29VvCeN+u7oNUAtZCsji+dnvDtlZrH6
	 ik0u6epfkTzTarmtYrSPWkZDaWUKLNP5XD4VwOAhNQPk8xfTRpXW1dz78cwsbmYWLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NB8tntkn;
	arc=none smtp.remote-ip=91.218.175.120
Received: from out-120.mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF5606A31F
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 10:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NB8tntkn
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RFD4+QFlckADoFiDgQQVkiFM2EuPP6iMMaUVnwIalu8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798107183; v=1; x=1798711983;
 b=NB8tntknk1AQLIRnNXnUFzwUK0Z/zkPoskMo+XUrQdvPvNDGxd5NN+mBG7uvZDURSRDLA7Kx
 2wSdLheDljzCSzp5syF7/McQ2fCCXhgvcPoqx7EXDGT0mtqfpopaP5hUHPDAUTrFn2CBqOYeGE1
 UibwVFux32aac9RKCC2dmSxo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d4653bc633046fe3;
	Thu, 24 Dec 2026 10:13:02 +0000
X-Mizu-Trace-ID: d4653bc633046fe3
X-Migadu-Flow: FLOW_OUT
Message-ID: <e75a93b6-9c83-4473-8aff-d2d8794443a6@linux.dev>
Date: Thu, 24 Dec 2026 18:12:58 +0800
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
Subject: Re: [PATCH v10 11/14] cpuset: track subpartitions_cpus clearing in
 hotplug
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-12-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261212102341.44275-12-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/12 18:23, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> When top_cpuset runs out of CPUs on hotplug, cpuset_handle_hotplug()
> clears subpartitions_cpus, and the partitions under top_cpuset are
> invalidated as cpuset_hotplug_update_tasks() finds subpartitions_cpus
> empty. partition_disable() also skips its warning for a remote
> partition in this case.
> 
> subpartitions_cpus may not stay empty during the walk, as a partition
> revived in the walk puts its CPUs back. Add a subpartitions_cleared
> flag, set when subpartitions_cpus is cleared and reset after all the
> descendants are updated, and check it instead of an empty
> subpartitions_cpus. While it is set, an invalid partition is not
> revived.
> 
> The warning in partition_disable() is also only skipped while the flag
> is set, instead of whenever subpartitions_cpus is empty.
> 
> Suggested-by: Waiman Long <longman@redhat.com>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 29 ++++++++++++++++++++++-------
>  1 file changed, 22 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index a31997700236..6b7adf4e7364 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -150,6 +150,12 @@ static cpumask_var_t cpuset_scratch_mask;
>   */
>  static cpumask_var_t	subpartitions_cpus;	/* RWCS */
>  
> +/*
> + * Set if subpartitions_cpus is cleared in cpuset_handle_hotplug() as
> + * top_cpuset runs out of CPUs, until all the descendants are updated.
> + */
> +static bool		subpartitions_cleared;	/* RWCS */
> +
>  /*
>   * Exclusive CPUs in isolated partitions (shown in cpuset.cpus.isolated)
>   */
> @@ -1810,8 +1816,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
>  	 * may already be cleared when disabling a remote partition.
>  	 */
>  	if (!parent)
> -		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
> -			     !cpumask_empty(subpartitions_cpus));
> +		WARN_ON_ONCE(!subpartitions_cleared &&
> +			     !cpumask_subset(cs->effective_xcpus, subpartitions_cpus));
>  
>  	spin_lock_irq(&callback_lock);
>  	cs->remote_partition = false;
> @@ -4156,9 +4162,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	if (!tmp || !cs->partition_root_state)
>  		goto update_tasks;
>  
> -	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
> -				       (cpumask_empty(&new_cpus) &&
> -					partition_is_populated(cs, NULL)))) {
> +	if (is_remote_partition(cs) && (subpartitions_cleared ||
> +					(cpumask_empty(&new_cpus) &&
> +					 partition_is_populated(cs, NULL)))) {
>  		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>  				  tmp);
>  		compute_effective_cpumask(&new_cpus, cs, parent);
> @@ -4170,18 +4176,21 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	 * 1) empty effective cpus but not valid empty partition.
>  	 * 2) parent is invalid or doesn't grant any cpus to child
>  	 *    partitions.
> -	 * 3) subpartitions_cpus is empty.
> +	 * 3) subpartitions_cpus has been cleared.
>  	 */
>  	if (is_local_partition(cs) &&
>  	    (!is_partition_valid(parent) ||
>  	     tasks_nocpu_error(parent, cs, &new_cpus) ||
> -	     cpumask_empty(subpartitions_cpus)))
> +	     subpartitions_cleared))
>  		partcmd = partcmd_invalidate;
>  	/*
>  	 * On the other hand, an invalid partition root may be transitioned
>  	 * back to a regular one if its effective xcpus has an active CPU.
> +	 * No partition is revived after subpartitions_cpus is cleared, or
> +	 * the partitions visited later would not be invalidated.
>  	 */
>  	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
> +		 !subpartitions_cleared &&
>  		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
>  		partcmd = partcmd_update;
>  
> @@ -4275,6 +4284,7 @@ static void cpuset_handle_hotplug(void)
>  		if (!cpumask_empty(subpartitions_cpus)) {
>  			if (cpumask_subset(&new_cpus, subpartitions_cpus)) {
>  				cpumask_clear(subpartitions_cpus);
> +				subpartitions_cleared = true;
>  			} else {
>  				cpumask_andnot(&new_cpus, &new_cpus,
>  					       subpartitions_cpus);
> @@ -4315,6 +4325,11 @@ static void cpuset_handle_hotplug(void)
>  		}
>  		rcu_read_unlock();
>  	}
> +	if (subpartitions_cleared) {
> +		mutex_lock(&cpuset_mutex);
> +		subpartitions_cleared = false;
> +		mutex_unlock(&cpuset_mutex);
> +	}
>  

Hi Ridong,

I saw your discussion with Longman in [1] about preallocating the
scratch masks.

There is a regression here if alloc_tmpmasks() fails. When tmp is
NULL, we skip partition invalidation but still clear
subpartitions_cleared. On the next hotplug event, subpartitions_cpus
is already empty, so the guard around cpumask_clear() in
cpuset_handle_hotplug() prevents the flag from being set again.

I simulated this in a 6-vCPU QEMU guest with cgroup v2. A was a
member and A/B a remote root. Both had cpuset.cpus and
cpuset.cpus.exclusive set to 0,2-5 and no tasks. CPU 1 was the last
CPU left in the top cpuset.

I forced ptmp to be NULL when offlining CPU 1 and let the allocation
succeed when bringing it back. After offlining CPU 1, both the top
cpuset and B had effective CPUs 0,2-5 on both kernels. After bringing
CPU 1 back:

    Kernel             top effective  B effective  B state
    base kernel        0-5            0,2-5        root invalid
    with v10           0-5            0,2-5        root

The old empty-mask check invalidates B on the second hotplug event.
With this series, B remains a valid partition even though its
effective CPUs overlap with those of the top cpuset.

[1] https://lore.kernel.org/all/0b05e3e2-475a-46d1-84c9-75cbe4938d54@redhat.com/

Thanks,
Guopeng

>  	/*
>  	 * rebuild_sched_domains() will always be called directly if needed

