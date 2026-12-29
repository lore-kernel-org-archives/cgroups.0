Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549593;
	b=r6Rr3JUklVkLA9fzrnIuo0IIVDHOow6pK8NqYRdsux4DuBjpgoWM5ASimgpYLlsRWoco
	 cEnxB5TXBC3sePElAAnEo8mBCesBsn9/OAJ7IZ9daveP9pm9PwR2C38JStllaNoe8O2cw
	 DtXdpYfug6wRQoYcxBll8jGKnmNnUgs6RUtwTj5i2f3Ua49pBWcaejY1ZG4ichZzjDtAW
	 g091/w6Tq9kd1Ew+S1VR7m1AVjf9V3QTCkmkus0P73jP42WYwq44aubMDmexnVvebBebD
	 wCBei9pwW4U/E6Gvxo4xc6BM6DpbbCzFT9GpcA/qOf5lPnUYgOod58bBOvtNs9f539g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549593;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sXvBFfPJHfLSSVc0S9Q9ZsWouC8GbzEB4YPYQMIqsoM=;
	b=jCUgi5nxge8qYPOBAI/vTiR/Jwk9aiqlEt0Pkrh29bAeNhEsx2lEyKKjmqTVdgbiFdIc
	 mYt+rv+vTCn1T8tg3hq2F9Wspixv6spSnD/fZGG8NvMjvY4C9Bo+B2/aF/NfkTPZCyEga
	 vrh+hTPtAkbJZqo5xARyyW2lNRg2wzTBCRr/r3OxJenuVOJQCHM2Ri6SRLdwjeJkhbggT
	 KHdT9/T35EQOQd6/cqzXVC00BrwTYYB7aOtTUyvBXe/IcCK5DewiiY7TlMKJN4UmQ0N1Q
	 Z/bH8tga+rsafIq/isORg7J1urLUzAXCtUimAVvmXHHwUHPiJzJbyNFP3MlBSPa6gGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nx4I+efc;
	arc=none smtp.remote-ip=95.215.58.180
Received: from out-180.mta1.migadu.com (out-180.mta1.migadu.com [95.215.58.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16CA606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nx4I+efc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sPGYqePCwgX+Md/qakgvvhqI8nuY9M13QpSRPpBc7gg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798549589; v=1; x=1799154389;
 b=nx4I+efcA/vw9rOhrQo/LxG3FXqp1+QpwoVeCGGIvIrNIl3MSygdfl/iG5KeILcu95fAbtd4
 wEqULowAsTG5IFj60qNBalPqTB8mA9E7/5n8ZqsEbEw94AC070RObjVXyCnkCnUGhLLar97Pznx
 eF6w3mH0kVcpMGYHRR7pRez8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 25daec4884fa49f2;
	Tue, 29 Dec 2026 13:06:28 +0000
X-Mizu-Trace-ID: 25daec4884fa49f2
X-Migadu-Flow: FLOW_OUT
Message-ID: <2560bf7d-a595-4b26-8e5f-e7b636940c84@linux.dev>
Date: Tue, 29 Dec 2026 21:06:16 +0800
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
Subject: Re: [PATCH v4 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
 ridong.chen@linux.dev, peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-1-gregory.herrero@oracle.com>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261218194531.43814-1-gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/19 03:45, gregory.herrero@oracle.com 写道:
> From: Gregory Herrero <gregory.herrero@oracle.com>
> 
> Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
> added a partition reset to cpuset_css_offline() through
> update_prstate(). If allocating its scratch cpumasks fails, the reset
> returns without releasing the partition's exclusive CPUs. The offline
> callback ignores the error.
> 
> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
> partition and dying one") moved the reset to cpuset_css_killed(),
> which also ignores the error. With failslab targeting the first
> scratch allocation, rmdir() succeeds but the parent's effective CPU
> mask still excludes the removed partition's CPU.
> 
> Allocate the scratch masks once in cpuset_init() using alloc_tmpmasks().
> Reuse them under cpuset_mutex and clear them before each use. With the
> allocation out of the reset path, make update_prstate() return void.
> Partition state errors are still reported through prs_err.
> 
> OpenAI Codex assisted with the patch, changelog and failslab test.
> Sashiko suggested using alloc_tmpmasks() at boot and returning void.
> 
> Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> ---
>  kernel/cgroup/cpuset.c | 42 ++++++++++++++++++++++++------------------
>  1 file changed, 24 insertions(+), 18 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 089f22e4a71a..3fb2f267af00 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -225,6 +225,9 @@ struct tmpmasks {
>  	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
>  };
>  
> +/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
> +static struct tmpmasks partition_tmpmasks;
> +
>  void inc_dl_tasks_cs(struct task_struct *p)
>  {
>  	struct cpuset *cs = task_cs(p);
> @@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
>   * update_prstate - update partition_root_state
>   * @cs: the cpuset to update
>   * @new_prs: new partition root state
> - * Return: 0 if successful, != 0 if error
>   *
>   * Call with cpuset_mutex held.
>   */
> -static int update_prstate(struct cpuset *cs, int new_prs)
> +static void update_prstate(struct cpuset *cs, int new_prs)
>  {
> +	struct tmpmasks *tmp = &partition_tmpmasks;
>  	int err = PERR_NONE, old_prs = cs->partition_root_state;
>  	struct cpuset *parent = parent_cs(cs);
> -	struct tmpmasks tmpmask;
>  	int parent_prs = parent->partition_root_state;
>  	bool isolcpus_updated = false;
>  	bool disable_partition = false;
>  
> +	lockdep_assert_cpuset_lock_held();
> +
>  	if (old_prs == new_prs)
> -		return 0;
> +		return;
>  
>  	/*
>  	 * Treat a previously invalid partition root as if it is a "member".
> @@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  	if (new_prs && is_partition_invalid(cs))
>  		old_prs = PRS_MEMBER;
>  
> -	if (alloc_tmpmasks(&tmpmask))
> -		return -ENOMEM;
> +	cpumask_clear(tmp->new_cpus);
> +	cpumask_clear(tmp->addmask);
> +	cpumask_clear(tmp->delmask);
>  
>  	if (!old_prs) {
>  		/*
> @@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  				err = PERR_ISOPARENT;
>  				goto out;
>  			}
> -			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
> +			err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
>  		} else {
> -			err = remote_partition_enable(cs, new_prs, &tmpmask);
> +			err = remote_partition_enable(cs, new_prs, tmp);
>  		}
>  	} else if (old_prs && new_prs) {
>  		int parent_prs = is_remote_partition(cs)
> @@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  			 * invalidated in update_cpumasks_hier().
>  			 */
>  			isolcpus_updated = true;
> -			cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
> +			cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
>  			rcu_read_lock();
>  			cpuset_for_each_child(child, css, cs) {
>  				if (!is_partition_valid(child))
>  					continue;
> -				cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
> +				cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
>  					       child->effective_xcpus);
>  			}
>  			rcu_read_unlock();
> @@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  
>  	if (disable_partition) {
>  		if (is_remote_partition(cs))
> -			remote_partition_disable(cs, &tmpmask);
> +			remote_partition_disable(cs, tmp);
>  		else
>  			update_parent_effective_cpumask(cs, partcmd_disable,
> -							NULL, &tmpmask);
> +							NULL, tmp);
>  
>  		/*
>  		 * Invalidation of child partitions will be done in
> @@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  	if (!is_partition_valid(cs))
>  		reset_partition_data(cs);
>  	else if (isolcpus_updated)
> -		isolated_cpus_update(new_prs, tmpmask.new_cpus);
> +		isolated_cpus_update(new_prs, tmp->new_cpus);
>  	spin_unlock_irq(&callback_lock);
>  
>  	/* Force update if partition is disabled & update effective_xcpus */
> -	update_cpumasks_hier(cs, &tmpmask, disable_partition);
> +	update_cpumasks_hier(cs, tmp, disable_partition);
>  
>  	/* A newly created partition must have effective_xcpus set */
>  	WARN_ON_ONCE(!old_prs && (new_prs > 0)
> @@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>  	update_partition_sd_lb(cs, old_prs);
>  
>  	notify_partition_change(cs, old_prs);
> -	free_tmpmasks(&tmpmask);
> -	return 0;
>  }
>  
>  /*
> @@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
>  	cpus_read_lock();
>  	wait_attach_done_lock();
>  
> -	if (is_cpuset_online(cs))
> -		retval = update_prstate(cs, val);
> +	if (is_cpuset_online(cs)) {
> +		update_prstate(cs, val);
> +		retval = 0;
> +	}
>  	cpuset_update_sd_hk_unlock();
>  	return retval ?: nbytes;
>  }
> @@ -3923,6 +3928,7 @@ int __init cpuset_init(void)
>  	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
>  	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
>  	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
> +	BUG_ON(alloc_tmpmasks(&partition_tmpmasks));
>  
>  	cpumask_setall(top_cpuset.cpus_allowed);
>  	nodes_setall(top_cpuset.mems_allowed);

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
