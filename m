Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554886;
	b=BfhvA7x2GWVOWAcIe9XgLJjVQpUfAQgybW7lNN0rGSDXpMwWZ8O8PvUHd5f0f2voX88y
	 98Jdk2+1sSoGJ70okHLvzQP5xkL/dMKD3RzzpGqbl72/9LKOxT2J+YqwoVf2WyJ2vgM5a
	 sB5BxQJrTzo2lgFq1c865W6+Rp68b6h5R7X9Df0flERjVg3FiRgRpkGNoP9nAV/oIb8VZ
	 3OyULWQzRB/12oNIqfVBj+TyTnOdSNxL5taNx/JYcyPLgGcVplXT+GRmbRt/XI53dNPGv
	 6ETmo+t2WB+vDxYu6zl2UdAN5eTlN5qUjcSKjYszCUcK7hunym1BV/IXX1FLJWy/gCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8E3946HTqVSHxyg321gs4w8c7NeiNEiokmPYencTDNY=;
	b=AUwveGH7QKdFa6WWbueGcVwf3A10+M14E6VPSlmmATyZHbNwM4K+Kmrg1W2JAgoet0HM
	 WZokhhrsjpz1tfgwUje8wpmoOwJy7MN/ZhO8Pfr6URzL9VwEcpSDPbpdNuw6XjZpfyArr
	 Foh1kzaxNjRScWZ5wysECq5+9+NM9CN7HfEcJBXBmfigrNn68Wjk4mis+AJpX2qcWONs4
	 kVWOEqU+amXgk2utCjuQREeNMySVnrHBXd+RW0XBY9EyKhU9atil7eFLDT0+JQ/aNnTug
	 8osz7suKHZcexDEVXe2lFuf0aYTcTQCgpjHRMcGsfjV4zD7DGDx418Hj4xT/rbQlIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RjoMsZ8y;
	arc=none smtp.remote-ip=91.218.175.84
Received: from out-84.mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCF606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 14:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RjoMsZ8y
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+zykQ1dbJ4Tqzxuje1E3T4NcU9RudsHPuiSZ8JEIRgg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798554882; v=1; x=1799159682;
 b=RjoMsZ8yVwGwkBn6blUQY9o/yUvBerqfIKpy8NHg3gh2AqYyf6Ux0zny/Rc/uWMofB9XogtV
 AvNUbiOfR+OL73542h/SxtSZsdXj6fW7QHM+gHsY7VsfuKi+S0F068XCftgAZey8cVk+7a0JHbd
 RCjzAOp2lRFBqvJlr6rPPLhs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 842c45e86e841339;
	Tue, 29 Dec 2026 14:34:42 +0000
X-Mizu-Trace-ID: 842c45e86e841339
X-Migadu-Flow: FLOW_OUT
Message-ID: <5f8ed77f-10b5-45a5-b1dc-ae000b41f999@linux.dev>
Date: Tue, 29 Dec 2026 22:34:34 +0800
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
Subject: Re: [PATCH 4/6] cgroup/cpuset: use static scratch masks in hotplug
 path
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-5-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-5-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset_handle_hotplug() allocates its own tmpmasks for the default
> hierarchy and silently skips partition updates if the allocation fails.
> Use the shared partition tmpmasks instead, getting them in
> cpuset_hotplug_update_tasks() after cpuset_mutex is acquired since the
> lock is dropped between descendants.
> 

Hi Ridong,

This removes the allocation failure path involved in the scenario
we discussed in v10 [1].

Previously, an allocation failure could cause necessary partition
state updates to be silently skipped. With the preallocated tmpmasks,
partition invalidation is no longer skipped due to allocation failure.

Would it be worth adding an appropriate Fixes tag?

Otherwise, looks good to me.

[1] https://lore.kernel.org/all/e75a93b6-9c83-4473-8aff-d2d8794443a6@linux.dev/

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng

> free_tmpmasks() now has no callers, remove it.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 29 ++++++-----------------------
>  1 file changed, 6 insertions(+), 23 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 51231f0d595c..3d0a3c518ac3 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -606,20 +606,6 @@ static inline int alloc_tmpmasks(struct tmpmasks *tmp)
>  	return alloc_cpumasks(pmask, ARRAY_SIZE(pmask));
>  }
>  
> -/**
> - * free_tmpmasks - free cpumasks in a tmpmasks structure
> - * @tmp: the tmpmasks structure pointer
> - */
> -static inline void free_tmpmasks(struct tmpmasks *tmp)
> -{
> -	if (!tmp)
> -		return;
> -
> -	free_cpumask_var(tmp->new_cpus);
> -	free_cpumask_var(tmp->addmask);
> -	free_cpumask_var(tmp->delmask);
> -}
> -
>  static struct tmpmasks *get_partition_tmpmasks(void)
>  {
>  	struct tmpmasks *tmp = &partition_tmpmasks;
> @@ -3970,13 +3956,12 @@ void cpuset_force_rebuild(void)
>  /**
>   * cpuset_hotplug_update_tasks - update tasks in a cpuset for hotunplug
>   * @cs: cpuset in interest
> - * @tmp: the tmpmasks structure pointer
>   *
>   * Compare @cs's cpu and mem masks against top_cpuset and if some have gone
>   * offline, update @cs accordingly.  If @cs ends up with no CPU or memory,
>   * all its tasks are moved to the nearest ancestor with both resources.
>   */
> -static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
> +static void cpuset_hotplug_update_tasks(struct cpuset *cs)
>  {
>  	static cpumask_t new_cpus;
>  	static nodemask_t new_mems;
> @@ -3984,6 +3969,7 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	bool mems_updated;
>  	int partcmd = -1;
>  	struct cpuset *parent;
> +	struct tmpmasks *tmp;
>  
>  	wait_attach_done_lock();
>  	if (!is_cpuset_online(cs))
> @@ -3993,9 +3979,11 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	compute_effective_cpumask(&new_cpus, cs, parent);
>  	compute_effective_nodemask(&new_mems, cs, parent);
>  
> -	if (!tmp || !cs->partition_root_state)
> +	if (!cs->partition_root_state)
>  		goto update_tasks;
>  
> +	tmp = get_partition_tmpmasks();
> +
>  	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
>  				       (cpumask_empty(&new_cpus) &&
>  					partition_is_populated(cs, NULL)))) {
> @@ -4078,14 +4066,11 @@ static void cpuset_handle_hotplug(void)
>  	static nodemask_t new_mems;
>  	bool cpus_updated, mems_updated;
>  	bool on_dfl;
> -	struct tmpmasks tmp, *ptmp = NULL;
>  
>  	lockdep_assert_cpus_held();
>  	mutex_lock(&cpuset_mutex);
>  
>  	on_dfl = is_in_v2_mode();
> -	if (on_dfl && !alloc_tmpmasks(&tmp))
> -		ptmp = &tmp;
>  
>  	/* fetch the available cpus/mems and find out which changed how */
>  	cpumask_copy(&new_cpus, cpu_active_mask);
> @@ -4148,7 +4133,7 @@ static void cpuset_handle_hotplug(void)
>  				continue;
>  			rcu_read_unlock();
>  
> -			cpuset_hotplug_update_tasks(cs, ptmp);
> +			cpuset_hotplug_update_tasks(cs);
>  
>  			rcu_read_lock();
>  			css_put(&cs->css);
> @@ -4175,8 +4160,6 @@ static void cpuset_handle_hotplug(void)
>  		rebuild_sched_domains_cpuslocked();
>  	if (update_housekeeping)
>  		queue_work(system_dfl_wq, &hk_sd_work);
> -
> -	free_tmpmasks(ptmp);
>  }
>  
>  void cpuset_update_active_cpus(void)

