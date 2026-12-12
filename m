Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049572;
	b=BFH7vKUgqK4Cq4/YyzEGQnPKWpx/pjqtEmnD/JNuiXVbhdMFBL+8PYKp4p+yTWJzv+rL
	 2DDF0uxOAI/7q80PiUHIfqz6BEahWAGSmcoV/JPRI0QhMGaG1bRmjRmUsdY+O7GZRCSO2
	 Z4LiKL6fuY9oQZGSyTmf0vbfQjhOYIBCR20KCMHqgsX4EZrwLUkoAux4TYoU5dsUrIMKr
	 TmBR81WhTgUnakQs/U6MBD4l/611GRmaBQm1AZBeiQXyNR6a3LUCH1oEAo+Cg3HIjnm9s
	 CkWEPkNoopaPTSvXJsN/CTNTBq8WApE4xVDXQRonhckwnldhXkA34r/rzPOMkxJKXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049572;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Tj5lyCrmwFZnrFunHkzV8F1ZIdfhPBQ4/5XY3wdmKJw=;
	b=f663KrniELA3aFKEJCBl2aSJZD2wGYqrL/NkrMLLWsMfZoBNGTvc8Lk19vVcVpOj97y5
	 DIzhjmLlsB64XQ0DcBHxHvbP9baNoRL8JGyHI/juj8PYLvkxCNiTmqGRMR2GxMU8F9OSs
	 IGEiuWF7SLxwLYgpEDHtiUigM3Bsp2Vx0GpIRv6OnbyoRERCrXVroDm9oskkf/Iboyrib
	 3joEOnb64yQ3JXtdUeXydnaPL7ybOs5o85XYF8ruxtgvptjVxjxY6h9AgkMG0Gxn7wh3Y
	 9Q8Nd9+dgfzuXzQrAdzsNiB9QX+jQAGji+slo8s3+GSxoh2hyDRRVp2OKtmgTxWCLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o25W7sq7;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F55606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 04:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o25W7sq7
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZbfrLDG/kITzIkRcAlTkObMWXosXxUr8sqzRWDfNkFo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797049568; v=1; x=1797654368;
 b=o25W7sq77jB7sv8vJvKo0/P/4MSThRYT5zo7bjmOuKRM/2vCKgMx+tmQR2vWvKa+NSJOtZP2
 Qk+5eRfBQXfkOyhmxP61enYHGef3tB35a6e1kSGUkfdt4ZIZBUtplTsjqaMg88S+aOu2i7UsV+f
 dTwFqrQMMAxVo7HMYGFiS8Qg=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 712f5b664aa3df96;
	Sat, 12 Dec 2026 04:26:07 +0000
X-Mizu-Trace-ID: 712f5b664aa3df96
X-Migadu-Flow: FLOW_OUT
Message-ID: <a0f7172f-383e-4fcb-b8c3-090b86d70240@linux.dev>
Date: Sat, 12 Dec 2026 12:26:00 +0800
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
Subject: Re: [PATCH v9 02/13] cpuset: introduce partition_disable()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
 <20261212035435.3880502-3-ridong.chen@linux.dev>
 <sashiko-outbox-264995@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-264995@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 12:14 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: partition_disable() transiently exposes clobbered
>    prs_err
> --
> 
> commit 615155e38b1d9b61997bef178b18991270144986
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce partition_disable()
> 
> This commit introduces partition_disable() to consolidate updating
> remote_partition, effective_xcpus, partition_root_state, and prs_err when
> disabling a partition, returning its CPUs to the parent and propagating the
> change down the hierarchy.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 55d797d8977bf..cee437506e5c4 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1783,6 +1783,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
> 
> [ ... ]
> 
>> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
>> +					     enum prs_errcode prs_err,
>> +					     struct tmpmasks *tmp)
>> +{
>> +	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
> 
> [ ... ]
> 
>> +	spin_lock_irq(&callback_lock);
>> +	cs->remote_partition = false;
>> +	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
>> +	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
>> +		if (parent)
>> +			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
>> +				    parent->effective_xcpus);
>> +		parent_changed = !cpumask_empty(cs->effective_xcpus);
>> +		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
>> +	}
>> +	/*
>> +	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
>> +	 * empty, as reset_partition_data() clears it below.
>> +	 */
>> +	if (!cpumask_empty(cs->exclusive_cpus))
>> +		compute_excpus(cs, cs->effective_xcpus);
>> +	partition_state_update(cs, new_prs, prs_err);
>> +	spin_unlock_irq(&callback_lock);
>> +	/* Only a valid partition has a sched domain to remove */
>> +	if (old_prs > 0)
>> +		cpuset_force_rebuild();
>> +
>> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
>> +	if (parent_changed) {
>> +		if (!parent)
>> +			parent = &top_cpuset;
>> +		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
>> +		update_sibling_cpumasks(parent, cs, tmp);
>> +		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
>> +		WRITE_ONCE(cs->prs_err, prs_err);
>> +	}
>> +	notify_partition_change(cs, old_prs);
>> +}
> 
> [Severity: Low]
> Can concurrent readers of cpuset.cpus.partition transiently observe a
> clobbered cs->prs_err while update_sibling_cpumasks() walks from top_cpuset?
> 
> When disabling a remote partition into an invalid state, partition_disable()
> clears cs->remote_partition and publishes the invalid state before walking
> from top_cpuset.  Since a remote partition sits at depth >= 2, sibling == cs
> in update_sibling_cpumasks() does not skip it.
> 
> If its depth-1 ancestor expands effective_cpus, update_cpumasks_hier()
> descends to cs and overwrites cs->prs_err with PERR_NOTPART or PERR_INVPARENT
> before sleeping on task cpumask updates and notifying any invalidated child
> partitions:
> 
> CPU0                                CPU1
> partition_disable(cs, ...)
>    cs->remote_partition = false
>    partition_state_update(cs, ...)
>    spin_unlock_irq(&callback_lock)
>    update_sibling_cpumasks(&top_cpuset, ...)
>      update_cpumasks_hier(...)
>        WRITE_ONCE(cs->prs_err,
>                   PERR_NOTPART)
>        ... (sleeps updating tasks)
>                                      cpuset_partition_show(cs)
>                                        READ_ONCE(cs->prs_err)  <-- wrong err
>    WRITE_ONCE(cs->prs_err, prs_err)
> 
> Because cpuset_partition_show() reads cs->partition_root_state and
> cs->prs_err without cpuset_mutex or callback_lock, a concurrent reader
> (including a monitor woken mid-walk by a child partition notification) sees
> the wrong invalidation reason until update_sibling_cpumasks() finishes.
> 
This was reported on v8 as well, see my reply there [1].

This is an existing issue, not introduced by this patch. For a remote
partition, update_sibling_cpumasks() walks the children of top_cpuset
to update the siblings. It only skips cs when cs is a direct child of
top_cpuset, so for a deeper remote partition the walk descends through
its ancestor and reaches cs, whose remote_partition flag has already
been cleared. update_cpumasks_hier() then overwrites cs->prs_err with
PERR_NOTPART or PERR_INVPARENT. The baseline remote_partition_disable()
does the same walk, and update_prstate() restores prs_err afterwards,
so the same window exists there.

The final value is correct, and only the error reason shown in the
window may be stale. I don't see a clean way to avoid it in this
series, as update_cpumasks_hier() does not know which cpuset started
the disablement.

In a follow-up series, which will be sent after this series is merged,
I plan to stop using update_sibling_cpumasks() to update sibling
partitions. The walk will then no longer reach cs, and this issue
will go away.

[1] 
https://lore.kernel.org/cgroups/20261208112928.753766-1-ridong.chen@linux.dev/T/#ma3c28bab394fd73c106525c5bf69dd1761e88d66

-- 
Best regards
Ridong

