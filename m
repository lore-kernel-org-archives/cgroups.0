Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121969;
	b=2P+iodErt5++N6dJluBJDZzRWy8E2qDq5irSUuE3GL7mEuqOpv1MwMMtcmCpmVYLmFut
	 wpxRP4BhQwgmoUVCSZYQLsaTDCdEhAsHYLCDReA64qrI97FP3/xZwNxG3cszBwpFvyOXE
	 V95OHqv/SuLDIBSt8RcOALE5Ne5064kWuagOfCAAMLpCRLnRvEoSC7QguyhfQl19ETHI5
	 /IZBfughKJRFu2+i20NFeDHNzPs4amXtp6vAzl7Uf/stMELLKGgUv/9VtHOUZK9tz/7qu
	 Dd/ap4ZQaZhjnSDDFmFLyRjDhd4KG6lVcEnJzs50Dj575gLh7A6GrMa/Ejk9wt2A+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121969;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UAdaI0QsV1c0spzuLfLcza+GuyLoBly+ZWa+I8v0wsM=;
	b=Le8tKD/88povonZvBZ0Q6t407sHwOjCvIf3xn4kKlrtImYZ7n01zwiChQ5IvRVW1C/eA
	 iBVahavTR1/vUnLViSR01iaM8JGXZ0jGSmQhUcg42Ht5Fhht3dekeXssf/OK/oTzDw6Gy
	 5rS3CTi4e3cwxbeY1ofkCwWGPvGPSF/4RxNHx53bDjlZofArQ5PKuTMwPZ2MiwLNle6n+
	 adShpKuQPfd9dPZ+Kxg+P1MOm5LGfapmLdaMgIioOENVR7HL4UKJcdl9lNWB+n7ppTKV7
	 zbKn3oiG0EJy5QqMUO09Ct67zhLs/D6QaFTMYBl+WSmxdFBRE3XKGZ5x08SokuyElgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfS9u5um;
	arc=none smtp.remote-ip=95.215.58.124
Received: from out-124.mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A68606A31A
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 14:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfS9u5um
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2JuOzN0m4VKXUheh4eO1YkQltUOJp6Kko0FXVZ5crJ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798121966; v=1; x=1798726766;
 b=AfS9u5umkEdVvpaV+SuFF08967OQIKxvaN9GPyfUmP9lzsbAUnfEhgBDWGlc2e57ba6gqVmX
 apqIeHBeBLVTTrD+M6I+tNjnB9NZlqiFkGseWxkVNjzt7V7WAfYGSCsw5tbhJo7ax/T0mmBMXLq
 rSaSsVtr76wFPGKUYDZyOsCg=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5bc0a0dd403ca862;
	Thu, 24 Dec 2026 14:19:25 +0000
X-Mizu-Trace-ID: 5bc0a0dd403ca862
X-Migadu-Flow: FLOW_OUT
Message-ID: <2c0bcfac-016d-45a1-a509-c1288987b258@linux.dev>
Date: Thu, 24 Dec 2026 22:19:16 +0800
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
Subject: Re: [PATCH v10 13/14] cpuset: use local_partition_update() to update
 local partition
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-14-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261212102341.44275-14-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/12 18:23, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Replace the partcmd_update handling of update_parent_effective_cpumask()
> with local_partition_update() in update_cpumasks_hier(),
> cpuset_hotplug_update_tasks() and partition_cpus_change(). The first two
> compute the new effective exclusive CPUs with compute_excpus(), and
> partition_cpus_change() passes the ones of the trial cpuset.
> 
> In cpuset_hotplug_update_tasks(), while subpartitions_cleared is set, a
> valid partition is disabled directly with PERR_HOTPLUG and its load
> balance flag is updated, and no invalid partition is revived.
> Otherwise, local_partition_update() invalidates a valid partition, e.g.
> a nested one with PERR_INVPARENT, or revives an invalid one.
> 
> There are a few behavior changes, so that a local partition is handled
> the same way on all paths:
> 
>  - A valid partition updated by its parent or by hotplug is validated
>    with the same checks as a new partition, so it may also be
>    invalidated for a housekeeping conflict.
>  - The sibling exclusivity check is no longer done when reviving an
>    invalid partition, as there is no such check when creating a new
>    one [1]. Its cpuset.cpus may overlap with a sibling, and it takes the
>    CPUs not used exclusively by its siblings. PERR_NOTEXCL is no longer
>    reported.
>  - A partition invalidated by hotplug clears its effective_xcpus like
>    any other invalid partition, unless cpuset.cpus.exclusive is set.
>    Before, it kept them, so its siblings could not take these CPUs
>    while it was invalid.
>  - An invalid partition is revived on hotplug with the same checks as
>    a new partition, so it may be revived without an active CPU if it
>    has no task.
>  - Hotplug updates the effective_xcpus of a cpuset that is not a valid
>    partition as well, the same as update_cpumasks_hier() does. Before,
>    they were not updated, e.g. a child partition invalidated in place
>    kept its effective_xcpus.
> 
> As partition_disable() and partition_enable() may update effective_cpus
> directly, the tasks are always updated in cpuset_hotplug_update_tasks()
> when the partition state is changed.
> 
> [1] https://lore.kernel.org/all/20261208112928.753766-15-ridong.chen@linux.dev/
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 98 ++++++++++++++++++++++--------------------
>  1 file changed, 52 insertions(+), 46 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 5c3e74bd73fa..26946216e1d1 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2110,9 +2110,8 @@ static int local_partition_enable(struct cpuset *cs,
>   *
>   * Return: Partition error code (PERR_NONE indicates success)
>   */
> -static int __maybe_unused
> -local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
> -		       struct cpumask *excpus, struct tmpmasks *tmp)
> +static int local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
> +				  struct cpumask *excpus, struct tmpmasks *tmp)
>  {
>  	struct cpuset *parent = parent_cs(cs);
>  	int part_error = PERR_NONE;	/* Partition error? */
> @@ -2197,9 +2196,9 @@ local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>   * check for error and so partition_root_state and prs_err will be updated
>   * directly.
>   */
> -static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> -					   struct cpumask *newmask,
> -					   struct tmpmasks *tmp)
> +static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
> +							  struct cpumask *newmask,
> +							  struct tmpmasks *tmp)
>  {
>  	struct cpuset *parent = parent_cs(cs);
>  	int adding;	/* Adding cpus to parent's effective_cpus	*/
> @@ -2595,12 +2594,13 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>  		rcu_read_unlock();
>  
>  		if (update_parent) {
> -			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
> +			compute_excpus(cp, tmp->new_cpus);
> +			local_partition_update(cp, NULL, tmp->new_cpus, tmp);
>  			/*
>  			 * Capture current partition_root_state as it may have
>  			 * changed. Always recompute effective cpumask as tmp->new_cpus
>  			 * may be clobbered when update_sibling_cpumasks() is called
> -			 * within update_parent_effective_cpumask().
> +			 * within local_partition_update().
>  			 */
>  			new_prs = cp->partition_root_state;
>  			compute_effective_cpumask(tmp->new_cpus, cp, parent);
> @@ -2759,8 +2759,8 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
>  					   trialcs->effective_xcpus, tmp);
>  	} else {
>  		if (!trialcs->prs_err)
> -			update_parent_effective_cpumask(cs, partcmd_update,
> -							trialcs->effective_xcpus, tmp);
> +			local_partition_update(cs, trialcs->exclusive_cpus,
> +					       trialcs->effective_xcpus, tmp);
>  		else if (is_partition_valid(cs))
>  			partition_disable(cs, -cs->partition_root_state,
>  					  trialcs->prs_err, tmp);
> @@ -4212,59 +4212,65 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	static nodemask_t new_mems;
>  	bool cpus_updated;
>  	bool mems_updated;
> -	int partcmd = -1;
>  	struct cpuset *parent;
> +	int old_prs;
>  
>  	wait_attach_done_lock();
>  	parent = parent_cs(cs);
> -	compute_effective_cpumask(&new_cpus, cs, parent);
> +	old_prs = cs->partition_root_state;
>  	compute_effective_nodemask(&new_mems, cs, parent);
>  
> -	if (!tmp || !cs->partition_root_state)
> +	if (!tmp || !old_prs)
>  		goto update_tasks;
>  
> -	if (is_remote_partition(cs) && (subpartitions_cleared ||
> -					(cpumask_empty(&new_cpus) &&
> -					 partition_is_populated(cs, NULL)))) {
> -		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
> -				  tmp);
> +	if (is_remote_partition(cs)) {
>  		compute_effective_cpumask(&new_cpus, cs, parent);
> +		if (subpartitions_cleared ||
> +		    (cpumask_empty(&new_cpus) &&
> +		     partition_is_populated(cs, NULL))) {
> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
> +			update_partition_sd_lb(cs, old_prs);
> +			goto update_tasks;
> +		}
> +		goto update_xcpus;
>  	}
>  
>  	/*
> -	 * Force the partition to become invalid if either one of
> -	 * the following conditions hold:
> -	 * 1) empty effective cpus but not valid empty partition.
> -	 * 2) parent is invalid or doesn't grant any cpus to child
> -	 *    partitions.
> -	 * 3) subpartitions_cpus has been cleared.
> +	 * subpartitions_cpus is cleared when top_cpuset runs out of CPUs.
> +	 * Disable all the partitions and revive none of them, or the
> +	 * partitions visited later would not be invalidated.
>  	 */
> -	if (is_local_partition(cs) &&
> -	    (!is_partition_valid(parent) ||
> -	     tasks_nocpu_error(parent, cs, &new_cpus) ||
> -	     subpartitions_cleared))
> -		partcmd = partcmd_invalidate;
> -	/*
> -	 * On the other hand, an invalid partition root may be transitioned
> -	 * back to a regular one if its effective xcpus has an active CPU.
> -	 * No partition is revived after subpartitions_cpus is cleared, or
> -	 * the partitions visited later would not be invalidated.
> -	 */
> -	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
> -		 !subpartitions_cleared &&
> -		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
> -		partcmd = partcmd_update;
> -
> -	if (partcmd >= 0) {
> -		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
> -		if (is_partition_valid(cs) || (partcmd == partcmd_invalidate)) {
> -			compute_effective_cpumask(&new_cpus, cs, parent);
> -			cpuset_force_rebuild();
> +	if (subpartitions_cleared) {
> +		if (is_partition_valid(cs)) {
> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
> +			update_partition_sd_lb(cs, old_prs);
>  		}
> +	} else {
> +		compute_excpus(cs, tmp->new_cpus);
> +		local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>  	}

Hi Ridong,

The fourth bullet in the changelog mentions that an invalid partition
is revived on hotplug with the same checks as a new partition.

Are we missing the PERR_REMOTE check here?

I had a look at the explicit enable path and noticed that
update_prstate() checks for an existing remote partition underneath
it.

  if ((parent == &top_cpuset) &&
      cpumask_intersects(cs->exclusive_cpus, subpartitions_cpus)) {
          err = PERR_REMOTE;
          goto out;
  }

I also went back to look at validate_local_partition() introduced in
patch 7, which is called by local_partition_update() on the
hotplug path. However, I couldn't find an equivalent check there
or in validate_partition().

Looking further at local_partition_update(), once the validation
passes, we simply enable the invalid partition.

  if (is_partition_invalid(cs)) {
          partition_enable(cs, parent, new_prs, excpus);
          update_partition_sd_lb(cs, old_prs);
  }

With that in mind, consider the following scenario where we try to
make a direct child of top_cpuset a partition root.

A remote partition underneath it already owns some of the requested
CPUs, so update_prstate() leaves the partition invalid with
PERR_REMOTE.

A subsequent CPU hotplug event triggers local_partition_update().

Without the corresponding PERR_REMOTE check, the partition could
be revived even though the remote partition still owns those CPUs.

Since we don't support creating a local partition with a remote
partition underneath it, could we share the PERR_REMOTE check
between explicit enablement and revival for direct children of
top_cpuset?

Another thing to consider is how tmp->addmask is computed in
local_partition_update().

  cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);

When cpuset.cpus.exclusive is explicitly set, an invalid partition
may retain an effective_xcpus identical to the candidate mask,
leaving tmp->addmask empty.

Given that partition_enable() takes the entire excpus mask on
revival, would checking the full excpus mask against
subpartitions_cpus be the right thing to do here? Or is there a
better way to handle this? I think this part may need a bit more
thought.

Thanks,
Guopeng
>  
>  update_tasks:
> -	cpus_updated = !cpumask_equal(&new_cpus, cs->effective_cpus);
> +	compute_effective_cpumask(&new_cpus, cs, parent);
> +update_xcpus:
> +	/*
> +	 * The parent may have cleared its effective_xcpus or invalidated cs
> +	 * in place, update it as update_cpumasks_hier() does.
> +	 */
> +	if (cpuset_v2() && !is_partition_valid(cs)) {
> +		if (!cpumask_empty(cs->exclusive_cpus)) {
> +			spin_lock_irq(&callback_lock);
> +			compute_excpus(cs, cs->effective_xcpus);
> +			spin_unlock_irq(&callback_lock);
> +		} else if (!cpumask_empty(cs->effective_xcpus)) {
> +			spin_lock_irq(&callback_lock);
> +			cpumask_clear(cs->effective_xcpus);
> +			spin_unlock_irq(&callback_lock);
> +		}
> +	}
> +	/* A partition state change may have updated effective_cpus already */
> +	cpus_updated = cs->partition_root_state != old_prs ||
> +		       !cpumask_equal(&new_cpus, cs->effective_cpus);
>  	mems_updated = !nodes_equal(new_mems, cs->effective_mems);
>  	if (!cpus_updated && !mems_updated)
>  		goto unlock;	/* Hotplug doesn't affect this cpuset */

