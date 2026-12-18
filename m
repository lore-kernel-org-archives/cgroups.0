Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625272;
	b=L+pOgsgrKO7gBX0EAFYXM3B3YOGOUhPHXs3Hn3ryUtIfIMk/CnXf9+U4ua8fmZR/Cs5N
	 Oz5i4riYPEJXN3+OjNiXZV23N2jJSg2rZIsl2O3bRNQCenakr3ykoYbX1+/ortGTkK+Lq
	 WZYxJd+CX81oHwS/7LnyIZ/q43vE295afH5QOsXCDtTgKt5xRJjo2v23ZZCHkqHaqfuKg
	 mZX7m0/wdjpaR9oEuZUzpX+KKpPWEXp+3Oj+yEXUv71DRAZpgqBWcjcwl1kgz5AbAJzXB
	 ezWBKpvEMxpGe2hzCj4zOw1CkNFCzYV4l/VHqwTaCVgH2PTTQA9JQLq/m9BuS2t76jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625272;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=bnuWMF9Le+5rbMgGaREq/U59zmo6wgjPbYmhsg8aFUQ=;
	b=Xg+tTyyHx01DIaDV0SLaUEcgtjIi25JGZdhNjMd/0YMIu71mICPk7YZDxlGisW1pD16A
	 hdBGMKZCHLrS5yShjx8SqnfqXn0INpe8nlN5aRL7FkxZHZ1T/QORbiZBEW0dOLqh7mPzQ
	 IihQHDLBvn5a3DLXn7drrkr4i1P9JZCdZtVkHTzescLeuLS2EoC2wfAikuG9WQIiIcp4y
	 rOPY6FW+UixRyyxeqfUPt54YdWnfKYuR7jKtqYxdy93OgUlbR4xV3ed9PhR7S3MznfS2a
	 xbm8o78l3Y2+IJ7nTRe2sUbKulLQpZsoBuXbQE9VgKR3UZ6CHSUAuNPXRrY9eJzubVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="EUvft1/e";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB52606A332
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 20:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB52606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EUvft1/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797625270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bnuWMF9Le+5rbMgGaREq/U59zmo6wgjPbYmhsg8aFUQ=;
	b=EUvft1/el/9FX5ArYdynzL1+ZfRlKE1/upRsAmbOZyaoNOGYCBovJzieNG4XCCqoaXVjBC
	FhWN+jSsXL2zzKepctkNO/hSytA0bHSK2MZcT2LAmhjPIgfcWTdrDgQNprVsVoySwjUt4U
	uv9qvfQM1zNiuFXvXHpMWu6KekMTFRA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-73-UcWmEmZ6PFiY1gUTidScwA-1; Fri,
 18 Dec 2026 20:21:04 +0000
X-MC-Unique: UcWmEmZ6PFiY1gUTidScwA-1
X-Mimecast-MFC-AGG-ID: UcWmEmZ6PFiY1gUTidScwA_1797625263
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8F9E11800365;
	Fri, 18 Dec 2026 20:21:02 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 176463000F09;
	Fri, 18 Dec 2026 20:21:00 +0000 (UTC)
Message-ID: <c9e1d99a-f6b1-46d2-8aa8-87ec0e66320b@redhat.com>
Date: Fri, 18 Dec 2026 15:21:00 -0500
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
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 ridong.chen@linux.dev, peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-1-gregory.herrero@oracle.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261218194531.43814-1-gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/18/26 2:45 PM, gregory.herrero@oracle.com wrote:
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
>   kernel/cgroup/cpuset.c | 42 ++++++++++++++++++++++++------------------
>   1 file changed, 24 insertions(+), 18 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 089f22e4a71a..3fb2f267af00 100644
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
> +	lockdep_assert_cpuset_lock_held();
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
> @@ -3923,6 +3928,7 @@ int __init cpuset_init(void)
>   	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
>   	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
>   	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
> +	BUG_ON(alloc_tmpmasks(&partition_tmpmasks));
>   
>   	cpumask_setall(top_cpuset.cpus_allowed);
>   	nodes_setall(top_cpuset.mems_allowed);
Reviewed-by: Waiman Long <longman@redhat.com>

