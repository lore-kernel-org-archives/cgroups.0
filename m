Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549673;
	b=dNLAnucCZr2ZjJRPl8+DEkqxbdX7aH1euXGyil8CN8ayoJvFRzBL5EaUhx8md7DEbF1U
	 09HoJj5Zmitfb4P0KrODz6r8Gv2qrn0XfAdiuURXXzX/BMk5baxkhD5JMtjQzTPJjzKdI
	 2gfTxXb7UDUq3F/bzdsCJqHkKDJYRhQSjxXUOJDJ4SNQ7HKtXMYoFqOHkS/ussJF+im3j
	 P9cl7yCor8/NIpzLHvnG31ciXWRdPaAyUSDQQ8hsqk0GPROnIaUGgnOHjNw9rm8LUlY+k
	 Zlw8l/0FODCpTdxBFweegk/XM/qn3tiJDAHawInAGQ3dUd5Wnjcg1ikIPLSmlxbcHaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549673;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ESF606wnc9yXRTQQ+FDE1D6VX1Ad6suZg6pYmlZAHFw=;
	b=UQrC+hy7uZcSiLIhyd0gKQSiMO6G5m9YCt258DUocfLxQjnbDF+U80osIOEcQ6TwZxXs
	 KTC1cyWxaZtyaJ7uCJ4t1vc3LjouKVvTZchlr8hItqICGeKX1559Dp6r8q7x+pKJCEPXh
	 mZzcuMYimgxrAl6Yo7hCz5egEzXmM9dQRmT2VnPIIhygmiXhiPfbQoMQEsoVR5tGfA8vi
	 Qz5h/UibEaUcxFNcnKD8zEJGvh6dfDsLB66Zd/aCWZJ2maM30+nqVNo3czwmmsLlxgNW8
	 KJRpvYQVryBNHnslJQ/p/gQasA0P6sgboI15z4mEYsocbywQfbA2Foy8fThJE5N2YJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ly7dDEZ1;
	arc=none smtp.remote-ip=95.215.58.199
Received: from out-199.mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF6B606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ly7dDEZ1
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i8PrIgElj8WhAemGj/ZwPl0aOvtiRPrGgRaOjBkvR1o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798549670; v=1; x=1799154470;
 b=Ly7dDEZ1oLHDXcmSPagiPB6C/5UzTvj0dw8ypSBEhYy1evWmzlVWl9GzMlhtEat5NsrXHI/1
 OQ9cbT4dEAiM7fMyoJdlR1e7QQpO6qdv/dmdpRaRXKsw2r8VPCuD7yO4Qwh2tCo3muqGMO4zKou
 otle/vrwgRBcvEdBTwCbGu4M=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 177e095507ec284d;
	Tue, 29 Dec 2026 13:07:50 +0000
X-Mizu-Trace-ID: 177e095507ec284d
X-Migadu-Flow: FLOW_OUT
Message-ID: <6be7b0c3-9b36-46f2-8995-a3694e7ef9e2@linux.dev>
Date: Tue, 29 Dec 2026 21:07:39 +0800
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
Subject: Re: [PATCH 1/6] cgroup/cpuset: add get_partition_tmpmasks() helper
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-2-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-2-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Factor the clearing of the static partition tmpmasks and the
> cpuset_mutex lockdep assertion into a helper so that other cpuset
> operation paths can reuse the shared scratch masks.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 21 ++++++++++++++-------
>  1 file changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 99c607898abc..e32f4bee62b0 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -232,7 +232,7 @@ struct tmpmasks {
>  	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
>  };
>  
> -/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
> +/* Scratch masks for partition operations, protected by cpuset_mutex. */
>  static struct tmpmasks partition_tmpmasks;
>  
>  void inc_dl_tasks_cs(struct task_struct *p)
> @@ -620,6 +620,17 @@ static inline void free_tmpmasks(struct tmpmasks *tmp)
>  	free_cpumask_var(tmp->delmask);
>  }
>  
> +static struct tmpmasks *get_partition_tmpmasks(void)
> +{
> +	struct tmpmasks *tmp = &partition_tmpmasks;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	cpumask_clear(tmp->new_cpus);
> +	cpumask_clear(tmp->addmask);
> +	cpumask_clear(tmp->delmask);
> +	return tmp;
> +}
> +
>  /**
>   * dup_or_alloc_cpuset - Duplicate or allocate a new cpuset
>   * @cs: Source cpuset to duplicate (NULL for a fresh allocation)
> @@ -2938,15 +2949,13 @@ bool current_cpuset_is_being_rebound(void)
>   */
>  static void update_prstate(struct cpuset *cs, int new_prs)
>  {
> -	struct tmpmasks *tmp = &partition_tmpmasks;
> +	struct tmpmasks *tmp;
>  	int err = PERR_NONE, old_prs = cs->partition_root_state;
>  	struct cpuset *parent = parent_cs(cs);
>  	int parent_prs = parent->partition_root_state;
>  	bool isolcpus_updated = false;
>  	bool disable_partition = false;
>  
> -	lockdep_assert_cpuset_lock_held();
> -
>  	if (old_prs == new_prs)
>  		return;
>  
> @@ -2956,9 +2965,7 @@ static void update_prstate(struct cpuset *cs, int new_prs)
>  	if (new_prs && is_partition_invalid(cs))
>  		old_prs = PRS_MEMBER;
>  
> -	cpumask_clear(tmp->new_cpus);
> -	cpumask_clear(tmp->addmask);
> -	cpumask_clear(tmp->delmask);
> +	tmp = get_partition_tmpmasks();
>  
>  	if (!old_prs) {
>  		/*

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
