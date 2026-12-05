Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444414;
	b=FWjT1IfXZF7VGowL/r2V5SftiVvisVaSREi87KXveWeK8SIyd4y7DEQV5VmA2wYrAV+6
	 zTfJk2L9Cs/lMUdBM5Q3vH/Pw8+P/OONe7L4GLUPWtvZ9vo1om6u8SVfYNMGcjedTAIk0
	 XMztq5LESDo1rgU1PixgVZu/V2vP4kUlzQDwco+0y1bdHc9v69b03QP/iqEH73DYScY2m
	 gYnK0OisZQz+QrNtFUgWzgB4KgG3VwxrAfYGek1a2x2f0acL6V+KR+JP7bRepi3wDbaMh
	 Ey3vKdf6G4lSlRY06e3jCDNHuvDNjo1VGiEkqwrWWBLs1B4AzvlqxapY/OtU4XWo+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ph1oZrVOWlJelaOAaSorAR3Pq8pjkLRdCi5EvgZb8QE=;
	b=hhfedxpBiblDS3M158y1jIA93tD+dg0MWhkDE3AkYdyEw7/LhxRqb+ZFN9mBlUBwurFs
	 O8aIrTK2y7o3K6MKVFAKpHfsegpiMoJvBNxXpqzht5rn8VMHFXQPNcQj4TEVsh7mU+iK0
	 8xLRVgtLx5zVj1fnMLzk9U7W0cH2smSooJaNhQOJBpMsiIa6r93r7A4PJY9DGyf6YRJzz
	 i0b283EwwR7XqTFSC7ywRKFouLo80iF9RmWuFhWsmUth0m8k4nT2ajjublhvSrj2DyEfX
	 a2N/l3T88B5OTpN3ypMfScp24+AN73GOTZcSKD8w0+nlU6HWgq70voSIUdeHJ6E5rAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ivvdp6yF;
	arc=none smtp.remote-ip=91.218.175.250
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5345606A322
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 04:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5345606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ivvdp6yF
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zpKJ904hgONEC8tfNY3i6lCU6ikF2ayDAw1cQr5jLr0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796444410; v=1; x=1797049210;
 b=ivvdp6yF9adGQK2EjhGZsy6XqzE4/1yy9S2NcoO1vf7Db+aeHWayUpPX11pi81EeXkyDWD5c
 8/TirR9Td/VHizw94bwW2AviJlFTYF1vTwOJ5shtAoon19NWpVwSoy3PJwY/w5hw4PgpQ8eunVb
 Bpp8SfqyJ7FHfkkZDk/VsJTw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18fa41d5d2b6abb9;
	Sat, 05 Dec 2026 04:20:09 +0000
X-Mizu-Trace-ID: 18fa41d5d2b6abb9
X-Migadu-Flow: FLOW_OUT
Message-ID: <3a00ed1c-0e0e-4583-b711-d6b085c35ae0@linux.dev>
Date: Sat, 5 Dec 2026 12:20:01 +0800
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
Subject: Re: [PATCH v6 01/12] cpuset: introduce partition_enable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-2-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261129024431.2485721-2-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/11/29 10:44, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Add partition_enable() to consolidate updates to key cpuset structures
> during partition enablement, including:
> 1. remote_partition
> 2. effective_xcpus
> 3. partition_root_state
> 4. prs_err
> 
> Key operations performed:
> 1. Invokes partition_xcpus_add() to assign exclusive CPUs
> 2. Maintains remote partition flag
> 3. Syncs the effective_xcpus mask
> 4. Updates partition_root_state and prs_err
> 5. Triggers scheduler domain rebuilds
> 6. Sends partition change notifications
> 
> This helper also handles the transition between root and isolated
> states of a valid partition. In that case the cpumasks are unchanged
> and only the isolation state of the CPUs in @new_excpus is updated. The
> caller passes the CPUs used by the partition itself, as the CPUs of its
> valid child partitions keep their own state.
> 
> A partition_state_update() helper is added to set partition_root_state
> and prs_err, and to reset the partition data when the new state is not
> a valid partition.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 56 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 45c6a2c99f20..37b28159d37a 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1708,6 +1708,62 @@ static void compute_effective_nodemask(nodemask_t *new_mems,
>  		nodes_copy(*new_mems, parent->effective_mems);
>  }
>  
> +static void partition_state_update(struct cpuset *cs, int new_prs,
> +				   enum prs_errcode prs_err)
> +{
> +	lockdep_assert_held(&callback_lock);
> +
> +	cs->partition_root_state = new_prs;
> +	WRITE_ONCE(cs->prs_err, prs_err);
> +	if (!is_partition_valid(cs))
> +		reset_partition_data(cs);
> +}
> +
> +/**
> + * partition_enable - Transitions a cpuset to a partition root
> + * @cs: The cpuset to enable partition for
> + * @parent: Parent cpuset of @cs, NULL for remote parent
> + * @new_prs: New partition state to set
> + * @new_excpus: New effective exclusive CPUs mask for the partition, or the
> + *              CPUs whose isolation state changes when switching between
> + *              root and isolated
> + *
> + * Transitions a cpuset to a partition root, only for v2.
> + * It also supports the transition between root and isolated partition.
> + */
> +static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
> +					    int new_prs, struct cpumask *new_excpus)
> +{
> +	int old_prs = cs->partition_root_state;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(new_prs <= 0);
> +	WARN_ON_ONCE(!cpuset_v2());
> +
> +	if (old_prs == new_prs)
> +		return;
> +
> +	spin_lock_irq(&callback_lock);
> +	if (old_prs > 0) {
> +		/*
> +		 * Switch between root and isolated, cpumasks are unchanged.
> +		 * @new_excpus holds the CPUs whose isolation state changes.
> +		 */
> +		isolated_cpus_update(new_prs, new_excpus);
> +	} else {
> +		/* enable partition should only add exclusive cpus */
> +		partition_xcpus_add(new_prs, parent, new_excpus);
> +		/* enable remote partition */
> +		if (!parent)
> +			cs->remote_partition = true;
> +		cpumask_copy(cs->effective_xcpus, new_excpus);
> +	}
> +	partition_state_update(cs, new_prs, PERR_NONE);
> +	spin_unlock_irq(&callback_lock);
> +	cpuset_force_rebuild();
> +	notify_partition_change(cs, old_prs);
> +}
> +
>  /*
>   * remote_partition_enable - Enable current cpuset as a remote partition root
>   * @cs: the cpuset to update

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
