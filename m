Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043218;
	b=Z9WUBDjaaeuILfXt4yYi+spC8nSWOzkXVwt2kB4DeX9HD6lPsnmI9wZEpT+z69i0n4fh
	 CKxT/QwFSxu5+hmuJmbhAK6fkLZ/N4uKd8u3h6rdlhVMn68gGs6o09z6nBFDoAXdNiobU
	 bjPIbCgpWgwz5L+v7YiabVT8nqqU1UThIoNDrpJdF6NV1V58u2owjPBUGXcbxvkJ39QW/
	 LapxF16V+rMSrG1cpSv3N5C6ReCSNg5NXfYjOMgCdv975HMMX3nNrHSeBD9PVANw52d/U
	 DghkMSQ0IUJouT6/B6/xq9MLfSaTgy3K/+0Jw5tm5hMh+J7g2Ugv3p0MeIcSqvrBkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DRxomF0bN58RP5Bip6zOR6X9jDARe609qE0chu4HmO0=;
	b=CnVTF7gg+X6Uaz7L7+AEw6YG2iMZAUwb/MkCCIXIc3QWnJ7IMXG1HJ/pKZVL1LjrgZwy
	 fXESU3sXNSsPMFwThcJEVVN+oaGU5yicpmAwu8SamYsrdxszfREa70NjL2nJrNdaWwlqk
	 zzhyHxw7YuSlzSaTIIZw8opELaujWIY5smqGHOntLbLDnIoIFBfE+C60VcNGag2z+WSkN
	 3mACQT3HPADxkptywMtSD6QrASLKEEPDWZF4Ppi35ieMzpNHc3CKd+HuublieTPrQ8b1G
	 3DbstZ/7jUr8a7yluK5W8kyXlVPHvfAKn/SycetewSnVobBJgRZ8KVzpbl1msqsdNug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8VhBsNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852FD606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 02:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8VhBsNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4FA1F00936;
	Sat, 12 Dec 2026 02:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043218;
	bh=DRxomF0bN58RP5Bip6zOR6X9jDARe609qE0chu4HmO0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a8VhBsNEjyO3lB2cqdRlq56S/p+2tWhko4OrAPgijGhY6+5Mn8ksHkbOwS+EMXIcY
	 R/748KBDsbAMzGhKuItHqEP8buld+bxkSsFbVaDfwUuH0tWd0cDkqfWmBcNKkvt7gZ
	 sHsYGR3CWpmvAx/J3rfN4FWTiSXQF/mK3m3UjiHhnBEnfT7aalyi84BGr1JxtIAbb5
	 8Ue6IL24G9tko5Sl2Eh36cPNUQjh9mOPiTDWW8INWIDzvEbwXXhhvqH5qVLtMQzJ4b
	 nCJE1firk/stge5FdEEGIYV+rL9EhdRTz3wTY+Z7nBvAmJ6Pa2lVM92cnWnkADLv9N
	 HwjKvFkghbeAw==
Date: Sat, 12 Dec 2026 02:40:16 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: memcg: document the stat-update vs reparenting RCU
 contract
Message-ID: <axym0p9BhHOtDn2q@thinkstation>
References: <20261211062223.515838-1-hui.zhu@linux.dev>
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
In-Reply-To: <20261211062223.515838-1-hui.zhu@linux.dev>

On Fri, Dec 11, 2026 at 02:22:23PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> The rcu_read_lock() in get_non_dying_memcg_start() must cover both the
> CSS_DYING check and the stat update, not just the walk up to a
> non-dying ancestor.

The caller of get_non_dying_memcg_start() must hold either 1) the RCU
read lock or 2) a reference to the memcg.

Otherwise acessing @memcg will never be safe.

If accessing @memcg is safe, walking up to ancestors is also safe.

I don't understand where "The RCU lock is needed to walk up to a
non-dying ancestor" comes from. That is not true.

> This is subtle and was broken once by commit
> 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying"),
> which lost stat updates racing with memcg removal on preemptible
> kernels.

I don't understand why it's useful to mention that it's broken on
_preemptible_ kernels.

The contract is built on RCU.

Well, disabling preemption works as a RCU read-side critical section,
but it is quite distracting to mention it when explaning the contract.

> That commit has since been reverted, and the revert has been
> queued by Andrew Morton.

This is not useful to have in the changelog.

> Document the contract on both sides: the updater
> (get_non_dying_memcg_start()) and the reparenting
> (reparent_state_local()), so it does not get broken again by mistake.
>
> Suggested-by: Harry Yoo <harry@kernel.org>
> Link: https://lore.kernel.org/linux-mm/axsZJTp9BJ0sccsi@minisforum/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

Please don't respin this immediately with LLM :/

-- 
Cheers,
Harry / Hyeonggon
