Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555994;
	b=Lw1zT3EcECMOfPo4pUSrs/l9JGlrtnylM0VuXSN29+wnyVZDWxzw5fvrzK7Mi2L08ys/
	 32cJwGV6J5SpiotEI+vbOYRO0zagl9L4yWopu48N3Dj+VaByAZkcteyrwqc/q8lu1EzNX
	 7MFmae9OUEUJvOK50Y9FlpLJwAzdiTiqEmm5lyKfkHwgkfI5thzl4jcHlVi9PfhxDx26f
	 recp+kkB7AgybtJuQENOUVIm1vMAa1W4FSHAu1Pbe0XF5O/yc/8ti1OMVHx9Lef2wVohQ
	 Ph6cq8du40ZzDjg54Y7b703XPcT6edvSWs613sobkyQSl7778HdxSaCiph238G8p/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555994;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EAeiFHUfnzZ7DIW/6sS/KI9pRx4iVfowjkowphPK6gI=;
	b=iqbngCPdWvLWuKxcavniaZalML07cxP7QPpsZ5yTW6r8po35DOcMYjuyxQQJ0h+83WnE
	 WFZDEJUfzMjQnIsHJ9GKutMxo/oeOV5xumgHpTzS6R4G3O3aIXxDFNi+UdBBecLmoE8GW
	 WMkkeNnOrPeKDOToth7CCu/9/VcSZWWL2hO+nrWbAZuATsk+v1EA5D6aedyBq+bnzdzmJ
	 lVJ/CZ7ZkfxWHaoyfmubGnr4NfCxGlC8x7FTb4FJnIRb1g427j86FX+xC47TwF84NfllL
	 ShOw8DATkxvBFzvg9glx4tEMoeauwMNhGbdRG4BoSgy/9sFx+U51qCBMsJm5A9Wg3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfK3Q8kc;
	arc=none smtp.remote-ip=91.218.175.64
Received: from out-64.mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4A3606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfK3Q8kc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nrrOoSEysphDcF/4tw13aQ66kwYOke4J3AlZ8sVldcM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798555988; v=1; x=1799160788;
 b=AfK3Q8kcl1kU/pxsy8QlsjEXZbxuHnoEOpx19gGG2A2MyYyeqVVOpYUbq/zBpeCxj/4024yp
 KangriuewvB/X8E9Aoc2nWBFYX+nC5BsEVlg7rH3qGU/fl9cHt6tcub+bDhgCmb7psjlSwwfDGb
 hCU1NZbnW5qri8ytYDlUNuY4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 581fb68293efb43b;
	Tue, 29 Dec 2026 14:53:08 +0000
X-Mizu-Trace-ID: 581fb68293efb43b
X-Migadu-Flow: FLOW_OUT
Message-ID: <222daca5-cc59-4720-a870-8841e15ac1bf@linux.dev>
Date: Tue, 29 Dec 2026 22:52:56 +0800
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
Subject: Re: [PATCH 6/6] cgroup/cpuset: use get_cpuset_scratch_mask() in
 remaining users
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>, cgroups@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
 <20261226102544.2971509-7-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261226102544.2971509-7-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/26 18:25, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Use the helper to get the shared scratch mask in generate_sched_domains()
> and cpuset_attach_task().
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index d7077be909f9..eedf87283377 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -911,7 +911,7 @@ static int generate_sched_domains(cpumask_var_t **domains,
>  
>  	/* Each CPU can belong to only one load-balancing partition. */
>  	if (ndoms > 1) {
> -		struct cpumask *seen = cpuset_scratch_mask;
> +		struct cpumask *seen = get_cpuset_scratch_mask();
>  
>  		cpumask_copy(seen, csa[0]->effective_cpus);
>  		for (i = 1; i < ndoms; i++) {
> @@ -3307,9 +3307,11 @@ static void cpuset_cancel_attach(struct cgroup_taskset *tset)
>  
>  static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
>  {
> +	struct cpumask *cpuset_scratch_mask;
>  	struct mm_struct *mm;
>  
>  	lockdep_assert_cpuset_lock_held();
> +	cpuset_scratch_mask = get_cpuset_scratch_mask();
>  
Hi Ridong,

Since get_cpuset_scratch_mask() already checks that cpuset_mutex is
held, the lockdep_assert_cpuset_lock_held() above can be removed.

Thanks,
Guopeng

>  	if (cs != &top_cpuset)
>  		guarantee_active_cpus(task, cpuset_scratch_mask);

