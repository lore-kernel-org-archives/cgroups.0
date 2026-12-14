Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279142;
	b=Esg/WJGUzCCmPsrkqL28RxSZjRBaRQEjp/Slpxrf+HkDElzCAsVsYxtZIG3Ovngr7cm/
	 py6Eyz2/yieYhHolIOPKdC8TBm9gYsBOsvhSdiPPXWgo1qDwQCbZQPdcEzx1+iCbDMtL1
	 KanUZso7ULZRkdv1/eg553XrPwW8BVkfq7yROvqeKUZTWYMoSU0hoMmiW6Pqn1vIRodyI
	 dwqG5/vKsIwwrdL/4yTXzeBxo7jtEN7y7WYA6fKgQNSRiQdpFid+smtzlQVOw7x1tPNrN
	 4U25LpXDcE/bK8tHhkWZOWAwINJQwDmrCu+Omh5r6dUl20cikRRgraeh0nO8SNYwjBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=6JStc3U9ngoXe/eQqeMdy6m3TisDZotmdvYldk8I3Vc=;
	b=VOI51v6BGIDYmMpyZoGRvuCFZ5mHoXGR/EYTYDFDkaeu6lvYvnwJckBquCP2wciaDy/d
	 sTR1e6hvldR/5EpGFBk+di3WK4E9eXCovcyxBCkcTLw3NeHL23z+J2Ksf9nj71deFpfdz
	 JC1+1sG3Ipt/GsS7b1WRZZhUorl+gYeGT3OCwptbR7WaP+RgNwpVQmcdxrAAbTjmt8//H
	 yGewfTxkpwtzyK7KRajVClB94xvidla/tYB9x4koIlTQ2vziuYcmjInY6xYrYPaC+98Jw
	 t5vRSH6/TuP44MYZFtjLJrWOv8HT2EeTdnuZ7/Hxr4q/ewuAGWF3vmP1q7fm+WCp/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RitQ8xca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D2F606A31D;
	Mon, 14 Dec 2026 20:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RitQ8xca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF661F00936;
	Mon, 14 Dec 2026 20:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279141;
	bh=6JStc3U9ngoXe/eQqeMdy6m3TisDZotmdvYldk8I3Vc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=RitQ8xcaZOborjopAOiaYN++ppqM+8oBwBJLgNHr67zMQKbHtFcN6rRxVJhWo6yYC
	 utX5fYocdf/081ICH3dfhhFruRjD0Kd0UJYZghdO++1TG7dBIowVjjsDL6fv8HwmAT
	 4fsNHQZxUTYuz6cYQNuSTMyMXtECkyN4u1appuTEt/4NZdxlLC4fjfbty7wz5kfUX8
	 yBhD8TTJJ+uH2aFJXB2cDrejvr1FH0KG5o4iWMJ4bsEcV4izstdR+R4kRwttZF3sN/
	 RkquhF0M+C8w3fdaQeT6ubp5D4XsSpy2xiKyhnIm8oGcg44lort7lyZku5HrxlNLmF
	 JPsysfLuVYF4g==
From: Roman Gushchin <roman@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Muchun Song <muchun.song@linux.dev>,  "Harry Yoo (Meta)"
 <harry@kernel.org>,  cgroups@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org,  Tejun Heo <tj@kernel.org>,
  mkoutny@suse.com,  Hui Zhu <hui.zhu@linux.dev>,
  kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
	(Chris Down's message of "Sun, 13 Dec 2026 20:26:52 +0100")
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 14 Dec 2026 20:12:21 +0000
Message-ID: <7ia4h5gf7hay.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Chris Down <chris@chrisdown.name> writes:

> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
>
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
>
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
>
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
>
>     value changed: 0x00000012 -> 0x00000014
>
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
>
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  include/linux/memcontrol.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>  
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }
>  
>  static inline void mem_cgroup_protection(const struct mem_cgroup *root,
>
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks
