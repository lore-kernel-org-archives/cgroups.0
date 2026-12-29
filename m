Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550302;
	b=koHQ511TaRMDWWgDqijGYc42VQGOtNMBJCQ3aZNRv/JnDBGrZ0CtDIi4g8jfRFcEAwYm
	 A936UTVmf7VBiXVDoOLz8dRnOWIIwiLbBxU6KfLNL0BXXzb1rAIkyEwDZ4pJ6rtpu2J2y
	 QPmps7K2c3kvTHTWmUS9UIoW9cGAQQFUpl9goH0MXpMAqTsm+SAs3oqgVLv4J4LeHlRlg
	 DoSUh0ZK/Q2OtTsWcRn+IPK+bnaTf70XnVaF6OGx22ANCNA3CbWB+r9/XlpbQLFsk1tBq
	 zmyNntbgzzER0C2cy9zewKVoJfrBrfIkWhled97V6YQKdiNtohqIJRWZWuWMn4Qzreg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550302;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZP7g9AgS5bTYNwZSf3++La/RVrPAsI87+HqkDvyg0y8=;
	b=1J9EG7BzegEhu2YZ4kSnsUrrBzASlQ21Ay51nj5Xwwup4mAkQ9JGRQGTnjPvbNTSsd/k
	 pJOGR0NFuo0Uho8MuAbYkluzKievfo2FyQtErscxWmeUKIMwMAw4nzL+GFZVw3Ask/GkI
	 d6GCJQ20HVakRz5vF+jCaT6UQYKj3pPZob8h99nybjUbI2mfF3vkM27/X31MpRasrRHYj
	 cw9glUZ5uY11IbunvBQ+FItFuZIDZwyuO943jSP9pUiXgh+Hxpop4qXTtfLACyvf12RdK
	 3qxg6dgDwwWKOHVeG50bpj3np4H3sqDBRdknZSBBXGkOFA/nyfDWY9asZZUU1fipwvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EqXXj12q;
	arc=none smtp.remote-ip=95.215.58.80
Received: from out-80.mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AC4606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EqXXj12q
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zkRrqpZDHfTUxZZUAnOffWGwYp1wX2XTf8SQk7JGMfw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798550299; v=1; x=1799155099;
 b=EqXXj12qUU8sGAwL9JotSDtslA+ttEQNTbutZHp2n+xKbjxY8XgL36P37FUofTvFktbm7nZi
 Vh5pgkVaPnNDe10Mz5/hpvQuYyWCS3E/AMPp/9CDQUX8IPNQ7XvAwWaYf4BlQbFM2/ftWM6E7tb
 EXyMplZK0qr9hGOUHYP/6NlQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0869b2eacc6b63fa;
	Tue, 29 Dec 2026 13:18:19 +0000
X-Mizu-Trace-ID: 0869b2eacc6b63fa
X-Migadu-Flow: FLOW_OUT
Message-ID: <f1a8e7db-dd7b-44e2-8bf1-48eff1e49177@linux.dev>
Date: Tue, 29 Dec 2026 21:18:08 +0800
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
Subject: Re: [PATCH 3/6] cgroup/cpuset: use static scratch masks in
 update_exclusive_cpumask()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-4-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-4-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> update_exclusive_cpumask() allocates and frees its own tmpmasks on every
> write to cpuset.cpus.exclusive. Use the shared partition tmpmasks
> instead, avoiding the runtime allocation and the -ENOMEM path.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index ae3b92baf9dd..51231f0d595c 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2596,7 +2596,7 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  				    const char *buf)
>  {
>  	int retval;
> -	struct tmpmasks tmp;
> +	struct tmpmasks *tmp;
>  	bool force = false;
>  	int old_prs = cs->partition_root_state;
>  
> @@ -2625,11 +2625,10 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  	if (retval)
>  		return retval;
>  
> -	if (alloc_tmpmasks(&tmp))
> -		return -ENOMEM;
> +	tmp = get_partition_tmpmasks();
>  
>  	trialcs->prs_err = PERR_NONE;
> -	partition_cpus_change(cs, trialcs, &tmp);
> +	partition_cpus_change(cs, trialcs, tmp);
>  
>  	spin_lock_irq(&callback_lock);
>  	cpumask_copy(cs->exclusive_cpus, trialcs->exclusive_cpus);
> @@ -2647,13 +2646,12 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
>  	 * is updated.
>  	 */
>  	if (is_partition_valid(cs) || force)
> -		update_cpumasks_hier(cs, &tmp, force);
> +		update_cpumasks_hier(cs, tmp, force);
>  
>  	/* Update CS_SCHED_LOAD_BALANCE and/or sched_domains, if necessary */
>  	if (cs->partition_root_state)
>  		update_partition_sd_lb(cs, old_prs);
>  
> -	free_tmpmasks(&tmp);
>  	return 0;
>  }
>  
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
