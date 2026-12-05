Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444435;
	b=nVwKXWwrQNYMvtDQcT09wvDkT0mxIqSouQDNbkArT6IRcbtRZxKP8yblRnYWYONhjpKo
	 irfMSB6xYFxDPLMGKeaOAtuXyB44WwAIchFRL3DrRBGO9mmkp2b7b9gLJaNSYLLmR2RNX
	 KjnINyZt7bmuA1veWwbrXXMxs/tLSyI6AkRiN7tbhA7R3c/vRT8Ueuwrpi4nESraNueOG
	 xx9YcxRu7ml8gIcn6PuxYaMp0ZsK6XzJ4L3+PG3tZLnjjQd/shDGjv22YXeCNemGMDX29
	 /EWJuDJcxXcOXs10kEenDhVdE874M+ASxQEStffyZyPJff179DbkiW6EruyqVH47zIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444435;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DuCUdIAoyVRaMtCBwqv1syNBOjdLJULi6ZYped/BeDo=;
	b=pZZkEbAKS0L99V3IYawZKySWd1tfLJG6H7uPsD3CAbDXzMGyJ6Ts/pBgOWwpw8tdhPV5
	 4n+Zj9NLNcek97Yx2yVw3THmzF48OQgkluqZq83C58S7my8DpqwZY3XRKtb0yAVObR3UP
	 p8Fy7VOx7ku1keMtpQbEBsuawhQpn7nxKL7wWFdiNq1ipwhbewTYeyrwkUmpCBlG3VG1c
	 Re1URzQo7XL8K8lXBH29LKfDOcerbU5UJrTWFRU9tNcTbGsaTVByhd3JF9BZNvfJn2cUr
	 cEeF+dRvBv+N21qrgkJZbgVoVrFtcUI16rhMJ3kLyaDM1YW5utLKIXcriOHIlXMjRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rp5kkNHf;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87DF606A322
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 04:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rp5kkNHf
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+ZUG3bJa50he7tcvPpCxCUPlv8M49005zVuo4g08uVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796444432; v=1; x=1797049232;
 b=rp5kkNHfSy73g3C7SsyRQ+5Tk8m0ruG+8Tfc8QJIbtyuEEp39l0AQzoW2KKpdcdKjCpUOmYo
 xoqLU11voY27jTYoklkLTI/xdWRAX8LSewH4stlBd7dOlRmG72dhAQsaaGvn9uX4ib4FTxMSTKH
 ZJbV8cscim6I9IIQc1WgvT2Q=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c787d923fbc5ed10;
	Sat, 05 Dec 2026 04:20:31 +0000
X-Mizu-Trace-ID: c787d923fbc5ed10
X-Migadu-Flow: FLOW_OUT
Message-ID: <71bfee63-057b-4d29-b0ae-aca61d6e3abe@linux.dev>
Date: Sat, 5 Dec 2026 12:20:25 +0800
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
Subject: Re: [PATCH v6 02/12] cpuset: introduce partition_disable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-3-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261129024431.2485721-3-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/11/29 10:44, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Add partition_disable() to consolidate updates to key cpuset structures
> during partition disablement, including:
> 1. remote_partition
> 2. effective_xcpus
> 3. partition_root_state
> 4. prs_err
> 
> Key operations performed:
> 1. Cleaning up remote_partition
> 2. Removing exclusive CPUs via partition_xcpus_del()
> 3. Recomputing effective exclusive CPUs mask
> 4. Updating partition state and error status
> 5. Triggering required scheduler domain rebuilds
> 6. Sending partition change notifications
> 7. Propagating the change of the parent's effective_cpus
> 
> Only the CPUs actually granted by the parent are given back, as the
> parent may have shrunk. An invalid partition, or a partition under an
> invalid parent, has already given back its exclusive CPUs, so there is
> nothing to delete. A remote partition gets its CPUs from top_cpuset,
> which owns all the CPUs.
> 
> effective_xcpus is only recomputed when exclusive_cpus is set. With an
> empty exclusive_cpus, it is cleared by reset_partition_data() right
> after, so the sibling scan in compute_excpus() would be wasted work
> under callback_lock.
> 
> The parent is derived from @cs, top_cpuset for a remote partition.
> When a valid partition gives back its CPUs, the change of the parent's
> effective_cpus is propagated to the tasks of the parent and to its
> other children. A member or an invalid partition only has its state
> updated, so that all the callers can call partition_disable()
> directly.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 37b28159d37a..cfad92cf89d6 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1764,6 +1764,67 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
>  	notify_partition_change(cs, old_prs);
>  }
>  
> +/**
> + * partition_disable - Disable partition root state for a cpuset
> + * @cs: The cpuset to disable partition for
> + * @new_prs: New partition root state (should be non-positive)
> + * @prs_err: Error code to set if disabling due to validation failure
> + * @tmp: Temporary masks
> + *
> + * A valid partition gives its CPUs back to its parent (top_cpuset for a
> + * remote partition), and the change is propagated down the hierarchy.
> + */
> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
> +					     enum prs_errcode prs_err,
> +					     struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
> +	int old_prs = cs->partition_root_state;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(new_prs > 0);
> +	WARN_ON_ONCE(!cpuset_v2());
> +	/*
> +	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
> +	 * which should clear subpartitions_cpus. We should not emit a warning for this
> +	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
> +	 * may already be cleared when disabling a remote partition.
> +	 */
> +	if (!parent)
> +		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
> +			     !cpumask_empty(subpartitions_cpus));
> +
> +	spin_lock_irq(&callback_lock);
> +	cs->remote_partition = false;
> +	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
> +	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
> +		if (parent)
> +			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
> +				    parent->effective_xcpus);
> +		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
> +	}
> +	/*
> +	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
> +	 * empty, as reset_partition_data() clears it below.
> +	 */
> +	if (!cpumask_empty(cs->exclusive_cpus))
> +		compute_excpus(cs, cs->effective_xcpus);
> +	partition_state_update(cs, new_prs, prs_err);
> +	spin_unlock_irq(&callback_lock);
> +	cpuset_force_rebuild();
> +	notify_partition_change(cs, old_prs);
> +
> +	/* A member or an invalid partition owns no CPU, nothing to propagate */
> +	if (old_prs <= 0)
> +		return;
> +
> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
> +	if (!parent)
> +		parent = &top_cpuset;
> +	cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
> +	update_sibling_cpumasks(parent, cs, tmp);
> +}
> +
>  /*
>   * remote_partition_enable - Enable current cpuset as a remote partition root
>   * @cs: the cpuset to update

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
