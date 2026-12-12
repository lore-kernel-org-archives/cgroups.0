Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039962;
	b=D2vRmt4iITJQIE8j95kxkueY0c02GuAjFrAFdSxw9/Be69srWf0L1lNU4Tz67O27KZJ2
	 FQNaitWRU/wbjaNPRbTl5/G263hd4flVtT9sSasiFozCK88U8WdChj7ju5DE+8/TgV/hP
	 jRi9CBSwRzfuKjUr02Iq/b6aIwVX9hvrSKx4W5jJzDapMOpiOJUHn4opilBk/6Jw7fQVL
	 pLpXYQOfp/SwbShLFwd2aYomb90TjeJHquRDmX3Xb961qpVthL4QYg4onXlGhFgpwiy2m
	 eIdXxDyavqpvvGZVYTpPaYDhG7q4GFuEAhM0oZiPWn5r3aEIcotvnfuj96UvXyfUfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039962;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZ+8mzpzaGz4qSLIEPGtQUyC5t83ohXSE/dE4se/aN4=;
	b=Mc5L9LT1TU0kOpVtLsgdKG/6g8/qHqATFwwwja2d9qITJYBPt2I0EcfVl0Rqq7vHqhEw
	 dp7EWoBah9wQkGLtqlQmcZp9QSbvalau2HBSMiT2B5eDv5TCz+NmfN6PE8FbGiG09B6bE
	 tOFXqcEnxgCc6ep2hYGDTGZvMcoyy2vR6Askbsn81NTFrEoYv4G+pEGtuNQF0bYAjk9DV
	 gWnkXyCULCpaB/sFCflLmYQ5b44exMaZvEFz5mCkABG42lKWIUrKBfduXdf7nZNPqMZ3x
	 HNpXOaIgPQKt3OWjsVZyI4NeGleHKmYCuisbFty2sAPtxtNilOsusSm3sKn/hFwL2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=moUmdhbo;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4C8606A31D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 01:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=moUmdhbo
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ef2jGvWZNf5niM428ChTQ9xc19VXtcoPwgS6/XXqI+M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797039959; v=1; x=1797644759;
 b=moUmdhbocxI275gEnGP8avnXu9J3XXoSqUEKJFZrm6v+JSgyI4vwpSOpyuqeYWHpA3CZUJv6
 wwpiy8UETDGPh2PdPakXTJNhp7BK+rvbEsHe+sIyr9sL2XPVFZ65VVBmetzOnLu+U/Tut7M2dTi
 wqoB3GCP0HOt7CFe2zF0MXDM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3cad7cd1183ea811;
	Sat, 12 Dec 2026 01:45:58 +0000
X-Mizu-Trace-ID: 3cad7cd1183ea811
X-Migadu-Flow: FLOW_OUT
Message-ID: <1c7afd10-022a-43dd-85db-4ef6bf576b9c@linux.dev>
Date: Sat, 12 Dec 2026 09:45:54 +0800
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
Subject: Re: [PATCH v8 13/14] cpuset: remove update_parent_effective_cpumask
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-14-ridong.chen@linux.dev>
 <be67de98-e0b5-46a7-864c-ac4f6340653c@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <be67de98-e0b5-46a7-864c-ac4f6340653c@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 4:43 PM, Guopeng Zhang wrote:
> 
> 
> 在 2026/12/8 19:29, Ridong Chen 写道:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Clean up by removing the update_parent_effective_cpumask() function.
>> Its logic has now been fully replaced and centralized by the new
>> helper functions.
>>
>> The partition_cmd enum type is removed as well, as it is no longer
>> referenced.
>>
>> Update the comment about where subpartitions_cpus and isolated_cpus are
>> updated, which is now done in the common partition helpers for both
>> local and remote partitions.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 336 +----------------------------------------
>>   1 file changed, 6 insertions(+), 330 deletions(-)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 052f0281353d..0fb08ad3eb9b 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -140,9 +140,9 @@ static cpumask_var_t cpuset_scratch_mask;
>>    */
>>   
>>   /*
>> - * For local partitions, update to subpartitions_cpus & isolated_cpus is done
>> - * in update_parent_effective_cpumask(). For remote partitions, it is done in
>> - * the remote_partition_*() and remote_cpus_update() helpers.
>> + * Updates to subpartitions_cpus & isolated_cpus for both local and remote
>> + * partitions are done in the partition_enable(), partition_disable() and
>> + * partition_update() helpers.
>>    */
> Hi,ridong
> 
> Could this wording give the impression that subpartitions_cpus and isolated_cpus are only updated through these three helpers? cpuset_handle_hotplug() still
> clears subpartitions_cpus, and compute_partition_effective_cpumask() and update_prstate() can still update isolated_cpus.
> 
> Maybe we can clarify that this refers to updates related to partition CPU allocation and reclamation, or use some other wording?

Thanks, you are right. compute_partition_effective_cpumask() and
update_prstate() will no longer update isolated_cpus after the
follow-up series, but the hotplug path still clears subpartitions_cpus.
Will update it in the next version as:

/*
* When a local or remote partition takes CPUs from or gives CPUs back to
* its parent, subpartitions_cpus & isolated_cpus are updated in the
* partition_enable(), partition_disable() and partition_update() helpers.
*/

>>   /*
>>    * Exclusive CPUs distributed out to local or remote sub-partitions of
>> @@ -1147,17 +1147,6 @@ void cpuset_update_tasks_cpumask(struct cpuset *cs, struct cpumask *new_cpus)
>>   	css_task_iter_end(&it);
>>   }
>>   
>> -/*
>> - * Commands for update_parent_effective_cpumask
>> - */
>> -enum partition_cmd {
>> -	partcmd_enable,		/* Enable partition root	  */
>> -	partcmd_enablei,	/* Enable isolated partition root */
>> -	partcmd_disable,	/* Disable partition root	  */
>> -	partcmd_update,		/* Update parent's effective_cpus */
>> -	partcmd_invalidate,	/* Make partition invalid	  */
>> -};
>> -
>>   static void update_sibling_cpumasks(struct cpuset *parent, struct cpuset *cs,
>>   				    struct tmpmasks *tmp);
>>   
>> @@ -1620,7 +1609,7 @@ static int compute_trialcs_excpus(struct cpuset *trialcs, struct cpuset *cs)
>>    * This has the side effect of invalidating valid child partition roots,
>>    * if necessary. Since it is called from either cpuset_hotplug_update_tasks()
>>    * or update_cpumasks_hier() where parent and children are modified
>> - * successively, we don't need to call update_parent_effective_cpumask()
>> + * successively, we don't need to call local_partition_update()
>>    * and the child's effective_cpus will be updated in later iterations.
>>    */
>>   static void compute_partition_effective_cpumask(struct cpuset *cs,
>> @@ -2179,319 +2168,6 @@ static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>>   	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>>   }
>>   
>> -/**
>> - * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>> - * @cs:      The cpuset that requests change in partition root state
>> - * @cmd:     Partition root state change command
>> - * @newmask: Optional new effective xcpus for partcmd_update
>> - * @tmp:     Temporary addmask and delmask
>> - * Return:   0 or a partition root state error code
>> - *
>> - * For partcmd_enable*, the cpuset is being transformed from a non-partition
>> - * root to a partition root. The effective_xcpus (cpus_allowed if
>> - * effective_xcpus not set) mask of the given cpuset will be taken away from
>> - * parent's effective_cpus. The function will return 0 if all the CPUs listed
>> - * in effective_xcpus can be granted or an error code will be returned.
>> - *
>> - * For partcmd_disable, the cpuset is being transformed from a partition
>> - * root back to a non-partition root. Any CPUs in effective_xcpus will be
>> - * given back to parent's effective_cpus. 0 will always be returned.
>> - *
>> - * For partcmd_update, if the optional newmask is specified, the cpu list is
>> - * to be changed from effective_xcpus to newmask. Otherwise, effective_xcpus
>> - * will be computed and a valid partition will be invalidated if it is the new
>> - * cpumask is empty. The cpuset should either be a valid or invalid partition
>> - * root. The partition root state may change from valid to invalid or vice
>> - * versa.
>> - *
>> - * For partcmd_invalidate, the current partition will be made invalid.
>> - *
>> - * The partcmd_enable* and partcmd_disable commands are used by
>> - * update_prstate(). An error code may be returned and the caller will check
>> - * for error.
>> - *
>> - * The partcmd_update command is used by update_cpumasks_hier() with newmask
>> - * NULL and update_cpumask() with newmask set. The partcmd_invalidate is used
>> - * by update_cpumask() with NULL newmask. In both cases, the callers won't
>> - * check for error and so partition_root_state and prs_err will be updated
>> - * directly.
>> - */
>> -static int __maybe_unused update_parent_effective_cpumask(struct cpuset *cs, int cmd,
>> -							  struct cpumask *newmask,
>> -							  struct tmpmasks *tmp)
>> -{
>> -	struct cpuset *parent = parent_cs(cs);
>> -	int adding;	/* Adding cpus to parent's effective_cpus	*/
>> -	int deleting;	/* Deleting cpus from parent's effective_cpus	*/
>> -	int old_prs, new_prs;
>> -	int part_error = PERR_NONE;	/* Partition error? */
>> -	int parent_prs = parent->partition_root_state;
>> -	bool nocpu;
>> -
>> -	lockdep_assert_cpuset_lock_held();
>> -	WARN_ON_ONCE(is_remote_partition(cs));	/* For local partition only */
>> -
>> -	/*
>> -	 * new_prs will only be changed for the partcmd_update and
>> -	 * partcmd_invalidate commands.
>> -	 */
>> -	adding = deleting = false;
>> -	old_prs = new_prs = cs->partition_root_state;
>> -
>> -	if (cmd == partcmd_invalidate) {
>> -		if (is_partition_invalid(cs))
>> -			return 0;
>> -
>> -		/*
>> -		 * Make the current partition invalid.
>> -		 */
>> -		if (is_partition_valid(parent))
>> -			adding = cpumask_and(tmp->addmask,
>> -					     cs->effective_xcpus,
>> -					     parent->effective_xcpus);
>> -		if (old_prs > 0)
>> -			new_prs = -old_prs;
>> -
>> -		goto write_error;
>> -	}
>> -
>> -	/*
>> -	 * The parent must be a partition root.
>> -	 * The new cpumask, if present, or the current cpus_allowed must
>> -	 * not be empty.
>> -	 */
>> -	if (!is_partition_valid(parent)) {
>> -		return is_partition_invalid(parent)
>> -		       ? PERR_INVPARENT : PERR_NOTPART;
>> -	}
>> -	if (!newmask && xcpus_empty(cs))
>> -		return PERR_CPUSEMPTY;
>> -
>> -	/*
>> -	 * Except for partcmd_disable and non-NULL newmask, use delmask
>> -	 * to compute the current effective xcpus value and use it for
>> -	 * tasks_nocpu_error check.
>> -	 */
>> -	if ((cmd != partcmd_disable) && !newmask) {
>> -		compute_excpus(cs, tmp->delmask);
>> -		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
>> -	}
>> -
>> -	if (newmask) {
>> -		/*
>> -		 * Empty cpumask is not allowed
>> -		 */
>> -		if (cpumask_empty(newmask)) {
>> -			part_error = PERR_CPUSEMPTY;
>> -			goto write_error;
>> -		}
>> -		if ((parent_prs == PRS_ISOLATED) && (old_prs == -PRS_ROOT)) {
>> -			part_error = PERR_ISOPARENT;
>> -			goto write_error;
>> -		}
>> -
>> -		/*
>> -		 * partcmd_update with newmask:
>> -		 *
>> -		 * Compute add/delete mask to/from effective_cpus
>> -		 *
>> -		 * For valid partition:
>> -		 *   addmask = effective_xcpus & ~newmask
>> -		 *			      & parent->effective_xcpus
>> -		 *   delmask = newmask & ~effective_xcpus
>> -		 *		       & parent->effective_xcpus
>> -		 *
>> -		 * For invalid partition:
>> -		 *   delmask = newmask & parent->effective_xcpus
>> -		 *   The partition may become valid soon.
>> -		 *
>> -		 * Note that the no-cpu check is not repeated here:
>> -		 * validate_partition() has already evaluated
>> -		 * tasks_nocpu_error() with this very mask, and a failing
>> -		 * write is routed to partcmd_invalidate instead.
>> -		 */
>> -		if (is_partition_invalid(cs)) {
>> -			adding = false;
>> -			deleting = cpumask_and(tmp->delmask,
>> -					newmask, parent->effective_xcpus);
>> -		} else {
>> -			cpumask_andnot(tmp->addmask, cs->effective_xcpus, newmask);
>> -			adding = cpumask_and(tmp->addmask, tmp->addmask,
>> -					     parent->effective_xcpus);
>> -
>> -			cpumask_andnot(tmp->delmask, newmask, cs->effective_xcpus);
>> -			deleting = cpumask_and(tmp->delmask, tmp->delmask,
>> -					       parent->effective_xcpus);
>> -		}
>> -
>> -		/*
>> -		 * The new CPUs to be removed from parent's effective CPUs
>> -		 * must be present.
>> -		 */
>> -		if (deleting) {
>> -			cpumask_and(tmp->new_cpus, tmp->delmask, cpu_active_mask);
>> -			WARN_ON_ONCE(!cpumask_subset(tmp->new_cpus, parent->effective_cpus));
>> -		}
>> -	} else {
>> -		/*
>> -		 * partcmd_update w/o newmask
>> -		 *
>> -		 * delmask = newly computed effective xcpus value
>> -		 *
>> -		 * This can be called from:
>> -		 * 1) update_cpumasks_hier()
>> -		 * 2) cpuset_hotplug_update_tasks()
>> -		 *
>> -		 * Check to see if it can be transitioned from valid to
>> -		 * invalid partition or vice versa.
>> -		 *
>> -		 * A partition error happens when parent has tasks and all
>> -		 * its effective CPUs will have to be distributed out.
>> -		 */
>> -		nocpu |= cpumask_empty(tmp->delmask);
>> -		if (nocpu) {
>> -			part_error = PERR_NOCPUS;
>> -			if (is_partition_valid(cs))
>> -				adding = cpumask_and(tmp->addmask,
>> -						     cs->effective_xcpus,
>> -						     parent->effective_xcpus);
>> -		} else if ((parent_prs == PRS_ISOLATED) &&
>> -			   ((old_prs == PRS_ROOT) || (old_prs == -PRS_ROOT))) {
>> -			/* Parent partition state changed to PRS_ISOLATED */
>> -			part_error = PERR_ISOPARENT;
>> -			if (old_prs == PRS_ROOT) {
>> -				cpumask_copy(tmp->addmask, cs->effective_xcpus);
>> -				adding = true;
>> -			}
>> -		} else if (is_partition_valid(cs) &&
>> -			   !cpumask_equal(tmp->delmask, cs->effective_xcpus)) {
>> -			/*
>> -			 * If there is an expansion of parent's effective_xcpus,
>> -			 * we may take more xcpus from parent. The parent's
>> -			 * effective_cpus should still have active CPUs or nocpu
>> -			 * should have been set. We also need to do a
>> -			 * housekeeping check for an isolated child with root
>> -			 * parent to make sure that it won't exhaust all the
>> -			 * active housekeeping CPUs.
>> -			 */
>> -			cpumask_andnot(tmp->addmask, cs->effective_xcpus, tmp->delmask);
>> -			if ((parent_prs == PRS_ROOT) && (old_prs == PRS_ISOLATED)) {
>> -				part_error = prstate_housekeeping_conflict(old_prs, parent_prs,
>> -								tmp->delmask, tmp->addmask);
>> -				if (part_error)
>> -					adding = cpumask_and(tmp->addmask, cs->effective_xcpus,
>> -							     tmp->delmask);
>> -			}
>> -			if (!part_error)
>> -				deleting = cpumask_andnot(tmp->delmask, tmp->delmask,
>> -							  cs->effective_xcpus);
>> -		} else if (is_partition_invalid(cs)) {
>> -			struct cgroup_subsys_state *css;
>> -			struct cpuset *child;
>> -			bool exclusive = true;
>> -
>> -			/*
>> -			 * Convert invalid partition to valid has to pass the
>> -			 * cpu exclusivity test when cpuset.cpus.exclusive is
>> -			 * empty as well as the housekeeping check.
>> -			 */
>> -			part_error = prstate_housekeeping_conflict(cs->partition_root_state,
>> -							parent_prs, tmp->delmask, NULL);
>> -			if (part_error)
>> -				goto write_error;
>> -
>> -			if (cpumask_empty(cs->exclusive_cpus)) {
>> -				rcu_read_lock();
>> -				cpuset_for_each_child(child, css, parent) {
>> -					if (child == cs)
>> -						continue;
>> -					if (!cpusets_are_exclusive(cs, child)) {
>> -						exclusive = false;
>> -						break;
>> -					}
>> -				}
>> -				rcu_read_unlock();
>> -			}
>> -			if (exclusive)
>> -				deleting = !cpumask_empty(tmp->delmask);
>> -			else
>> -				part_error = PERR_NOTEXCL;
>> -		}
>> -	}
>> -
>> -write_error:
>> -	if (part_error)
>> -		WRITE_ONCE(cs->prs_err, part_error);
>> -
>> -	if (cmd == partcmd_update) {
>> -		/*
>> -		 * Check for possible transition between valid and invalid
>> -		 * partition root.
>> -		 */
>> -		switch (cs->partition_root_state) {
>> -		case PRS_ROOT:
>> -		case PRS_ISOLATED:
>> -			if (part_error)
>> -				new_prs = -old_prs;
>> -			break;
>> -		case PRS_INVALID_ROOT:
>> -		case PRS_INVALID_ISOLATED:
>> -			if (!part_error)
>> -				new_prs = -old_prs;
>> -			break;
>> -		}
>> -	}
>> -
>> -	if (!adding && !deleting && (new_prs == old_prs))
>> -		return 0;
>> -
>> -	/*
>> -	 * Change the parent's effective_cpus & effective_xcpus (top cpuset
>> -	 * only).
>> -	 *
>> -	 * Newly added CPUs will be removed from effective_cpus and
>> -	 * newly deleted ones will be added back to effective_cpus.
>> -	 */
>> -	if (old_prs < 0 && new_prs > 0) {
>> -		/*
>> -		 * An invalid partition becomes valid again, its effective_xcpus
>> -		 * was cleared or recomputed when it was invalidated.
>> -		 */
>> -		partition_enable(cs, parent, new_prs, tmp->delmask);
>> -	} else {
>> -		spin_lock_irq(&callback_lock);
>> -		if (old_prs != new_prs)
>> -			cs->partition_root_state = new_prs;
>> -
>> -		/*
>> -		 * Adding to parent's effective_cpus means deletion CPUs from cs
>> -		 * and vice versa.
>> -		 */
>> -		if (adding)
>> -			partition_xcpus_del(old_prs, parent, tmp->addmask);
>> -		if (deleting)
>> -			partition_xcpus_add(new_prs, parent, tmp->delmask);
>> -
>> -		spin_unlock_irq(&callback_lock);
>> -	}
>> -
>> -	if (adding || deleting) {
>> -		cpuset_update_tasks_cpumask(parent, tmp->addmask);
>> -		update_sibling_cpumasks(parent, cs, tmp);
>> -	}
>> -
>> -	/*
>> -	 * For partcmd_update without newmask, it is being called from
>> -	 * cpuset_handle_hotplug(). Update the load balance flag and
>> -	 * scheduling domain accordingly.
>> -	 */
>> -	if ((cmd == partcmd_update) && !newmask)
>> -		update_partition_sd_lb(cs, old_prs);
>> -
>> -	notify_partition_change(cs, old_prs);
>> -	return 0;
>> -}
>> -
>>   /*
>>    * update_cpumasks_hier - Update effective cpumasks and tasks in the subtree
>>    * @cs:  the cpuset to consider
>> @@ -2554,7 +2230,7 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>>   		/*
>>   		 * A partition with no effective_cpus is allowed as long as
>>   		 * there is no task associated with it. Call
>> -		 * update_parent_effective_cpumask() to check it.
>> +		 * local_partition_update() to check it.
>>   		 */
>>   		if (is_partition_valid(cp) && cpumask_empty(tmp->new_cpus)) {
>>   			update_parent = true;
>> @@ -2578,7 +2254,7 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
>>   
>>   update_parent_effective:
>>   		/*
>> -		 * update_parent_effective_cpumask() should have been called
>> +		 * local_partition_update() should have been called
>>   		 * for cs already in update_cpumask(). We should also call
>>   		 * cpuset_update_tasks_cpumask() again for tasks in the parent
>>   		 * cpuset if the parent's effective_cpus changes.
> Should this be __local_partition_update() instead? but that doesn't seem quite right either, since after the rework,partition_cpus_change() can
> also call partition_disable() when handling an explicit CPU mask change.
> 
> Maybe it's better to just describe what has already been done, e.g.:
> /*
>   * For an explicit CPU mask change, the partition update for cs
>   * has already been handled by partition_cpus_change().
>   * We should also call cpuset_update_tasks_cpumask() again for
>   * tasks in the parent cpuset if the parent's effective_cpus changes.
>   */
> or something along those lines.
> 
Thanks. The partition state of cs is not only handled by
partition_cpus_change(), but also by update_prstate(). So I will just
describe how the tasks are updated here in the next version:

   /*
    * cpuset_update_tasks_cpumask() will be called for tasks in cs
    * if cs->effective_cpus changes. We should also call
    * cpuset_update_tasks_cpumask() again for tasks in the parent
    * cpuset if the parent's effective_cpus changes.
    */

-- 
Best regards
Ridong

