Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880802;
	b=JYng6GyoQgcApOonY/DOOOTF9gLOOmx/i5nhlHbUQELF43ayzNJHT21pLcBg9CnmFu0Y
	 0LMQymuQ5cWFPk3jDBU4+kJZ6XURRj8ZnDZyk9cfq7KvGNpb5OQw1l2C8UL0+pqTJI+AO
	 qbywn3gU+LWFLcFsWdTXfLrKUhbUdEVNGL8OioQYOVaRLCK/WLOCvCdkDO0HKl/Q4RsT2
	 zZxWLMvW6sr5oRUZm2eQMp6klCrLkyOAOE17lOMAQKFqSjtnFgw5Ny6Nj8yDCN5tryQXy
	 fC7AV0svG96FcWfL5sinel5q853Azw6d3Svhctav2ZDJc/NNNjtXxNzIU+d6NRnT8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880802;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IVL8ZApbQQwLv+bFdiSKiGw4mPCMq/Su/BIqgEOvoEA=;
	b=dUdtQDAllDe71aUsN+GLkxptoTimTNrMlPjMPXgY7YaLtDwOeDmSD5/vOEnTny4u5190
	 t8tHEDXq/WUYn0WchRWwIFg1y5LvtLnw3STT7sMcAKlzMt/DzxW5seGvp7jGSqt4sfvM6
	 1bNQz4le44hy6BrJ56ONe5lVceN1DMmgrxI5cTpQms9TWrs3UzKIhMuzfxxZhkTM4GCaQ
	 xnItu+VHVlBJ8RYhO0bW+DJrPv5eC5eM9riMXSMX5tRdMhjDibXyzDB3qrC3abymSBypI
	 d4KLXdRPg3Z9yf6IMkOo9TONnFUIEu1jARIyzI66QiCB3iVk0WEicBeMrs/ysn+VZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRAsPgYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFA0606A31A;
	Mon, 21 Dec 2026 19:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRAsPgYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F031F000D9;
	Mon, 21 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880802;
	bh=IVL8ZApbQQwLv+bFdiSKiGw4mPCMq/Su/BIqgEOvoEA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GRAsPgYckhAl+bOjxEY55vCckyvGCWXnVDgW6GvaMtYuqzgFidmIXwDLqRp/CBqAo
	 DzYRQttlrm1EarF3KS8DuHHup0jI47HpVlqqedl+bsTFVP/V/rVoGdLXS/CS+FEMYG
	 EkNGIDQOV4MO9zagN+mHCzviRsSs1D6qd+tXbDlg/guLIV6oG+DMnnmyu/SU6rSfLU
	 m5VqUAWacFgtVb4+naeE9xttVvVcLCWJ0f+lkb+ek+GIupAylv8d6Dw2s6R45Qmw4b
	 ChkjWlm8DuZnnEGt3t2TZmyy0toNWRqyLqNmee+MLGbWuoqBcRxXvKTQtTAEhO5wKQ
	 ONo7NhQpVuX/Q==
Date: Mon, 21 Dec 2026 09:20:00 -1000
Message-ID: <b8f545a958a03f5527d5d096c01beec0@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: hannes@cmpxchg.org, mkoutny@suse.com, shakeel.butt@linux.dev, jp.kobryn@linux.dev, yosry@kernel.org, ast@kernel.org, cgroups@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [RFC PATCH v2 1/4] cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
In-Reply-To: <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com>
References: <cover.1797845576.git.zhouchuyi@bytedance.com> <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Chuyi.

On Mon, Dec 21, 2026 at 05:46:04PM +0800, Chuyi Zhou wrote:
> @@ -892,7 +892,7 @@ struct cgroup_subsys {
>  	unsigned int depends_on;
>
>  	spinlock_t rstat_ss_lock;
> -	struct llist_head __percpu *lhead; /* lockless update list head */
> +	struct rstat_backlog __percpu *rstat_backlog;

Can you add a forward declaration of struct rstat_backlog at the top of the
header with the others?

...
> @@ -421,10 +449,15 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
>
>  	might_sleep();
>  	for_each_possible_cpu(cpu) {
> +		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
>  		struct cgroup_subsys_state *pos;
>
> +		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
> +			continue;

For the css_rstat_exit() case that sashiko pointed out, can you make the
exit path always take the lock instead of going through the lockless skip?

Generally, this looks like a good direction to me.

Thanks.

--
tejun
