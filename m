Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549619;
	b=ikp/468C6htxgulLb10AuZmsQHxDvnvR9GUFee27y5qu5slWvFYw6pFy1n3j1BCtnhPZ
	 1pD/EBZ+eGBAdv/gaT7K/r9lyzzRyBZIaJvNuhHmEV5iDQzZx+roIZ2wSbGlNTerEi6VH
	 5DGxaE0hfWql5ioYxxF9aF7STXmYSr+mqL89rSITqhhWFdBSL2YQG80i1AbPe8CWXIjPV
	 3QnuVSVpGNGCX6aCBRmCzME5aDm6+Qm5J8LfETfSAYBYnTmQzD3RpRKux0HXoRMhnXV25
	 aYrQ4JCD9TXJM1Q2lWZxPBdoJJgzcYaThtEfMYJncYB95YzTTrU+A6N6m+eKPaXC2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549619;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ut3YW+i8mSCWt3MLizAEoC0jrYhBHnjK3w/MAlZGsnc=;
	b=z383TMGldD6w8nJLOsP5o+DFhIqodlMAHUbyqNOK5zy/3nqo91JQDRbm/pPNjYguJ5l8
	 4y2rOk2n4+BB8JVbvFIt0+jrUOXpWkubJ7tfu3ce3S0VlnA8m9GhvKxXtE5MjFbhDb1lc
	 wTAX1/Tg7GKNS+to12/PIy6+pabpBW5D0Mi1cbRaudEE9ey1uMWsqVaGx0IU/62OObBxP
	 G5lt9WhzaKmKw+fNwgg9jO0ZmeQ5L2Qy9ZhBiRnXh4ctDw0/tZfSjzLkTCSsKVwCAxoCV
	 P/9glaJDiMznuRML5pIDlpfvH0T7naKzGzP0jlwtXrj82er11l4PpiS7KQx9YfimOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wAbTP7sq;
	arc=none smtp.remote-ip=95.215.58.190
Received: from out-190.mta1.migadu.com (out-190.mta1.migadu.com [95.215.58.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC7C606A330
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC7C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wAbTP7sq
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LJAisw0icPcRHZBluAA+nUhda/Zd/udCJFgOGtWuL0w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798549616; v=1; x=1799154416;
 b=wAbTP7sqDLy278IFNC12F41mONhKwXpWnGWrT4DsB6VHiq/4T12k9itFV8bliI8l1vZZg0CX
 t1syJLWmXYe4vAmUc5qHdae/jObWtpt5eTmz16QxwORmH8RpXBndXt2Tv+pconMDFgd7xnpv3Jq
 nPM9XaIc+lup8ZEEgQsrqZtI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec7e4c0b350b8186;
	Tue, 29 Dec 2026 13:06:56 +0000
X-Mizu-Trace-ID: ec7e4c0b350b8186
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b21a8c5-6bd0-491c-a40c-e21ce40ea105@linux.dev>
Date: Tue, 29 Dec 2026 21:06:47 +0800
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
Subject: Re: [PATCH v4 2/2] cgroup/cpuset: Serialize partition reset against
 writers
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
 ridong.chen@linux.dev, peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-2-gregory.herrero@oracle.com>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261218194531.43814-2-gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/19 03:45, gregory.herrero@oracle.com 写道:
> From: Gregory Herrero <gregory.herrero@oracle.com>
> 
> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
> partition and dying one") moved partition cleanup to css_killed().
> cpuset_css_killed() resets the partition and releases cpuset_mutex
> before cgroup core sets CSS_DYING.
> 
> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
> window and promote the dying cpuset back to a partition root. The
> offline callback no longer resets the partition, so its CPUs can
> remain reserved after rmdir() returns.
> 
> Set a cpuset-private CS_DYING bit after the reset and before releasing
> cpuset_mutex. Writers check it under the same mutex through
> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
> the traversal can select a cpuset before teardown and acquire the
> mutex afterward.
> 
> OpenAI Codex assisted with the patch, changelog and race test.
> Sashiko suggested tracking the dying state in cpuset's own flags.
> 
> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
> Cc: stable@vger.kernel.org
> Reviewed-by: Waiman Long <longman@redhat.com>
> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> ---
>  kernel/cgroup/cpuset-internal.h | 5 ++++-
>  kernel/cgroup/cpuset.c          | 5 +++++
>  2 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
> index 1ba94ffaff9d..7038c2d01ef5 100644
> --- a/kernel/cgroup/cpuset-internal.h
> +++ b/kernel/cgroup/cpuset-internal.h
> @@ -47,6 +47,9 @@ typedef enum {
>  	CS_SCHED_LOAD_BALANCE,
>  	CS_SPREAD_PAGE,
>  	CS_SPREAD_SLAB,
> +
> +	/* Internal state set under cpuset_mutex before CSS_DYING. */
> +	CS_DYING,
>  } cpuset_flagbits_t;
>  
>  /* The various types of files and directories in a cpuset file system */
> @@ -218,7 +221,7 @@ static inline struct cpuset *parent_cs(struct cpuset *cs)
>  /* convenient tests for these bits */
>  static inline bool is_cpuset_online(struct cpuset *cs)
>  {
> -	return css_is_online(&cs->css) && !css_is_dying(&cs->css);
> +	return !test_bit(CS_DYING, &cs->flags) && css_is_online(&cs->css);
>  }
>  
>  static inline int is_cpu_exclusive(const struct cpuset *cs)
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 3fb2f267af00..2fd1a8da63c9 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -3754,6 +3754,8 @@ static void cpuset_css_killed(struct cgroup_subsys_state *css)
>  	/* Reset valid partition back to member */
>  	if (is_partition_valid(cs))
>  		update_prstate(cs, PRS_MEMBER);
> +
> +	set_bit(CS_DYING, &cs->flags);
>  	cpuset_update_sd_hk_unlock();
>  }
>  
> @@ -3995,6 +3997,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>  	struct cpuset *parent;
>  
>  	wait_attach_done_lock();
> +	if (!is_cpuset_online(cs))
> +		goto unlock;
> +
>  	parent = parent_cs(cs);
>  	compute_effective_cpumask(&new_cpus, cs, parent);
>  	compute_effective_nodemask(&new_mems, cs, parent);
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
