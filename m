Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539338;
	b=tZdcB298LPU6YzYyl7w7ODBqd0KTum43mGLFGtdAP+WJnBK37uANm+LhiYt7sh5GXqio
	 3mWLm6TeJglj5ixEZC55iykAR6l9Kn7/l3tMkZBQLtaQ5fM94THoBsjju8RHk3HpqBWl3
	 RNKWRK1zakb1nDKGLtLt0XZbo7/+FdAbEhMVisxa9gr3qA2wCinW0DlA7bp4GT+Zb0s21
	 LR2dvFxm3zV6T1vIiDUzGIurTxA2TwP729DH6ws2DtPI2QYxHFAths4V1aCQrobcX1T3w
	 +Q1ni38Yu3rVRBwPAaR9xth/3WRLFmuCF/e9TDSZ3iIMaO5KybbZlW0FQpuT8WC/fMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539338;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=Zjrz3M0L+6kgIudeSZVqAM/s31fDmi9cthiUiHesdzM=;
	b=f/6AdJ6BRdREj3PAgcoC69wX1vHIlXlU4TqNYjUzRB/DHZ80473QNh/mGaUijpGOrrN2
	 B00AfMl7L3PgWO32gkvQQ+PxHPJT8au1s1EI4zkAVH51Nw7071+xmFfXONEZiOQteqbng
	 ZAo6rhRkl4M2qUbKqVg8cKkxmunapMo3S513vZhs+JPxPS7I1+cwj5NzUzKDGNmyqTTde
	 4uc3W67rjObV/6zAOnA33v5WJbQQ3Xq6Irr0tUA8hesdMfPrJIcsa5yCJTINCAopiRIbf
	 7dPNWh2zIu+vRG1IAqJLepqrFBFEtZym/hb7WJ2a7C6MuSpULUL1br00h+CZuhDhnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nr9aHoyq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E2A606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nr9aHoyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797539336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zjrz3M0L+6kgIudeSZVqAM/s31fDmi9cthiUiHesdzM=;
	b=Nr9aHoyqhNVqNTOCtdsahsYKUxYoq3GoZrbwDIEbuMQdT6EiULV5fFneAKs6hXGqkOi8wp
	S9BIE6mDA9i1rMaU5lzovIPsECzRCUooWeu2LMIcE4iaxPBT9lmyUxzX6WkKf2m7ux17tX
	yHcznNKK9n7CISeypsAcf1GpJxJnFjA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-483-HC8x-niENg23T7GCyzxdVQ-1; Thu,
 17 Dec 2026 20:28:50 +0000
X-MC-Unique: HC8x-niENg23T7GCyzxdVQ-1
X-Mimecast-MFC-AGG-ID: HC8x-niENg23T7GCyzxdVQ_1797539329
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 03D1119560B8;
	Thu, 17 Dec 2026 20:28:49 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 878E3421;
	Thu, 17 Dec 2026 20:28:47 +0000 (UTC)
Message-ID: <cd0009fc-d47d-418c-84ac-57bbcbafae75@redhat.com>
Date: Thu, 17 Dec 2026 15:28:46 -0500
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
Subject: Re: [PATCH v2 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 ridong.chen@linux.dev, peterz@infradead.org
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
 <cover.1797322208.git.gregory.herrero@oracle.com>
 <86d0c5bbfd2f8387810dc063d40220e854d1fe0b.1797322208.git.gregory.herrero@oracle.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <86d0c5bbfd2f8387810dc063d40220e854d1fe0b.1797322208.git.gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/15/26 3:11 AM, gregory.herrero@oracle.com wrote:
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
> Partition state errors are still reported through prs_err.\
This basically just makes sure that update_prstate() will never fail 
because of memory shortage.
>
> OpenAI Codex assisted with the patch, changelog and failslab test.
> Sashiko suggested using alloc_tmpmasks() at boot and returning void.
>
> Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> ---
>   kernel/cgroup/cpuset.c | 43 ++++++++++++++++++++++++------------------
>   1 file changed, 25 insertions(+), 18 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 089f22e4a71a..2ebc1b38cc0c 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -225,6 +225,9 @@ struct tmpmasks {
>   	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
>   };
>   
> +/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
> +static struct tmpmasks partition_tmpmasks;
> +
>   void inc_dl_tasks_cs(struct task_struct *p)
>   {
>   	struct cpuset *cs = task_cs(p);
> @@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
>    * update_prstate - update partition_root_state
>    * @cs: the cpuset to update
>    * @new_prs: new partition root state
> - * Return: 0 if successful, != 0 if error
>    *
>    * Call with cpuset_mutex held.
>    */
> -static int update_prstate(struct cpuset *cs, int new_prs)
> +static void update_prstate(struct cpuset *cs, int new_prs)
>   {
> +	struct tmpmasks *tmp = &partition_tmpmasks;
>   	int err = PERR_NONE, old_prs = cs->partition_root_state;
>   	struct cpuset *parent = parent_cs(cs);
> -	struct tmpmasks tmpmask;
>   	int parent_prs = parent->partition_root_state;
>   	bool isolcpus_updated = false;
>   	bool disable_partition = false;
>   
> +	lockdep_assert_held(&cpuset_mutex);
> +
>   	if (old_prs == new_prs)
> -		return 0;
> +		return;
>   
>   	/*
>   	 * Treat a previously invalid partition root as if it is a "member".
> @@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   	if (new_prs && is_partition_invalid(cs))
>   		old_prs = PRS_MEMBER;
>   
> -	if (alloc_tmpmasks(&tmpmask))
> -		return -ENOMEM;
> +	cpumask_clear(tmp->new_cpus);
> +	cpumask_clear(tmp->addmask);
> +	cpumask_clear(tmp->delmask);
>   
>   	if (!old_prs) {
>   		/*
> @@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   				err = PERR_ISOPARENT;
>   				goto out;
>   			}
> -			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
> +			err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
>   		} else {
> -			err = remote_partition_enable(cs, new_prs, &tmpmask);
> +			err = remote_partition_enable(cs, new_prs, tmp);
>   		}
>   	} else if (old_prs && new_prs) {
>   		int parent_prs = is_remote_partition(cs)
> @@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   			 * invalidated in update_cpumasks_hier().
>   			 */
>   			isolcpus_updated = true;
> -			cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
> +			cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
>   			rcu_read_lock();
>   			cpuset_for_each_child(child, css, cs) {
>   				if (!is_partition_valid(child))
>   					continue;
> -				cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
> +				cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
>   					       child->effective_xcpus);
>   			}
>   			rcu_read_unlock();
> @@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   
>   	if (disable_partition) {
>   		if (is_remote_partition(cs))
> -			remote_partition_disable(cs, &tmpmask);
> +			remote_partition_disable(cs, tmp);
>   		else
>   			update_parent_effective_cpumask(cs, partcmd_disable,
> -							NULL, &tmpmask);
> +							NULL, tmp);
>   
>   		/*
>   		 * Invalidation of child partitions will be done in
> @@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   	if (!is_partition_valid(cs))
>   		reset_partition_data(cs);
>   	else if (isolcpus_updated)
> -		isolated_cpus_update(new_prs, tmpmask.new_cpus);
> +		isolated_cpus_update(new_prs, tmp->new_cpus);
>   	spin_unlock_irq(&callback_lock);
>   
>   	/* Force update if partition is disabled & update effective_xcpus */
> -	update_cpumasks_hier(cs, &tmpmask, disable_partition);
> +	update_cpumasks_hier(cs, tmp, disable_partition);
>   
>   	/* A newly created partition must have effective_xcpus set */
>   	WARN_ON_ONCE(!old_prs && (new_prs > 0)
> @@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>   	update_partition_sd_lb(cs, old_prs);
>   
>   	notify_partition_change(cs, old_prs);
> -	free_tmpmasks(&tmpmask);
> -	return 0;
>   }
>   
>   /*
> @@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
>   	cpus_read_lock();
>   	wait_attach_done_lock();
>   
> -	if (is_cpuset_online(cs))
> -		retval = update_prstate(cs, val);
> +	if (is_cpuset_online(cs)) {
> +		update_prstate(cs, val);
> +		retval = 0;
> +	}
>   	cpuset_update_sd_hk_unlock();
>   	return retval ?: nbytes;
>   }
> @@ -3923,6 +3928,8 @@ int __init cpuset_init(void)
>   	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
>   	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
>   	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
> +	if (alloc_tmpmasks(&partition_tmpmasks))
> +		panic("cpuset: Failed to allocate partition scratch masks");

Could you just use a "BUG_ON(alloc_tmpmasks(&partition_tmpmasks));" like 
the statements above? The BUG_ON() will cause a panic anyway and it is 
better to make it consistent with the others instead of doing it 
differently.

Other than that, the patch looks good to me.

Cheers,
Longman

>   
>   	cpumask_setall(top_cpuset.cpus_allowed);
>   	nodes_setall(top_cpuset.mems_allowed);

