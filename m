Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685820;
	b=D0DYbzOwUhlDl6xi/N2wQEERxTDD/L/7IzIgwhpWQ1QtIneQrewNjm2a47oRLsQCRvYU
	 ywmV2IWVohsAayoIS1LaCZ8t+kUFZmiSz90haSKJlha0fc23pQOjxNdAMKtA1L1usZ/CK
	 tgOBRIs++YYe2MEEjqDKCJQPMHdg+XYBuAVjTEbrx+xET+dV4A6Oi29U3RHLXAMWEp16V
	 BC+/9GNKxWAvelckwNY/txD8SAatVkFovNC06DcJY66dR12pBkqSTD0AHdiZARtsnV7Q9
	 YC4ctFLCQOhiCvS8US/iBqoEOD+pET/LuFXo2Qt0/lrOUJSFCBCDp3W0a58+78CA20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xCjG0K86Furv165vFcynfQMHg/FCZuo5S3DlPEBK59I=;
	b=c7h/JoGgpyY7r0OtqtZzHVd9iwIrXn1mi7rcHYyJJQQU8wrFZn3OAVfd+RXDZH12TGYm
	 6din4P/TYlaz9gCyZBYNJyKMlBWrjMbf9hG7m88rMswJ/9PwU8Sa6QtZ9hxyBkzUBBZ7x
	 Y05VK488NDq9iFEcg/hzZYk5x8Jx3fK82f+7+dm4DObtlHrTNW6+bdtGlw2oOlUqLPrdq
	 05uCUJTUZjBw2qbS2om+tINyfXYvlSqsxRqIpJETKpdUg8+EfUslxmxnP+1oXth1wrPdo
	 9oYdveIgCS/pufCTUl/mTuWgevazDX8QQU0H73S34s6ZJNUwxypLGAPhpsj6G0YK46A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFq62qpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B575A606A33F;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFq62qpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312C51F000DB;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685820;
	bh=xCjG0K86Furv165vFcynfQMHg/FCZuo5S3DlPEBK59I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OFq62qpPrmuIv8ntmHLIMPrMMtlcnXYDN2ItcTs9b4NllvYeVd4RO8YsA8SUqqj2O
	 1tnP+GtWtLKV178Ok/pbRW+GSaa8AH91m8wy6EEFU6RMk8BtSsL6DA85RZr1DUN1yM
	 MfeczDDK6mQt0av2H4qmtD60oGV3iuczZzvhh3HNQmjHfBQChNdZfhguLeX9JDCm0h
	 npuUZLFyWTPn5gUGjCzZdpvqyCdYoSfsMTSFGf+3UlNyIL5Pv8egZ6yiQZwzBIjivt
	 OZuFpMRR0DhWlsqKG4nUNKoz3jSm1F3/IHx4McJS7xGUbsBzckLSGMTmE9DbhV5GCB
	 ACiT3kGn5Hlbw==
Date: Sat, 19 Dec 2026 13:10:18 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ayaCGwbvS8NX-jjz@kernel.org>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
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
Content-Disposition: inline
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>

On Sun, Dec 13, 2026 at 08:26:52PM +0000, Chris Down wrote:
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

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
