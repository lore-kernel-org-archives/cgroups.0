Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684797;
	b=ZCOxsGIypcCmwpXqgpgKHoobz/vDhsUQhYT6jq6uYq+hXFwQtZWLhUqkWhaCgRO/dGP0
	 Z/AM6Y0gO/05RBm2pX28C/EsEF+570NHrbnXpfTFLOwN355Ad7CJC1mBe+0U84C3nDR3i
	 x0qbrd5wy33TjvU2ICzM6CogzPB3+62qvfatkpiGr73OSi5Zce+itIYZ3ky7uK3mAXfNW
	 Od/xkobD93CgJvH0H5c5pS97B2ILngiVJvgOkxPZp4GFKv59rPE1yKYSr44euJzaxE8PK
	 m53zbwjJ7dDFzYY2FFxMK1Pjyxv9WkO9huuCRzw61fn6kt6RDmMlNrhzXjHIeeezFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gj3UwnqUSY1TExCF+e70qHxTsq/6OXH7r5GdFMkt1Ps=;
	b=dC5Cq/ZFAgr6h4xwJhnKEJg+YDBlKTs5ti1j12xmULeySnHjuXqnucfs6E5TGpxbFO7e
	 k61KaoF6GIDAyqdgNv8dTE/sJ+KauPMCtauMMmbCBz8OCrVqsd5kXtukbPzmI++ww/mbw
	 wEucnPUGf7JlfFrPx3ou6iMzz2lHppVWYQJwjB+dGn7mXzvPyPR6WU+o4S70nCDB9iAVd
	 zs4shnZvmZWW6kl9jjXDIOQlMu2QY/Zy7BPPmT5tc8PsovqEB1Sgto/XPLdd1a0K8lfW6
	 uYHnamysaU9u4SsKDQmTGjYxu/Lv4IxNV1mQ7cD5uH+/21A3Xccoa/11ntqgSJFpSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7dSCvIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0494606A332
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 12:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7dSCvIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E930A1F000DC;
	Sat, 19 Dec 2026 12:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684797;
	bh=Gj3UwnqUSY1TExCF+e70qHxTsq/6OXH7r5GdFMkt1Ps=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V7dSCvIKhAMA6CUv8b2upN8giuESTNNudpyFHORDonKdltRLjU3R8peUMC8098sS5
	 DV8LcNm1R77clvIIJ60jvi7p9svtK15GcCyir+DzMfzusKbNwdXc5W1dXIvMR9iLDI
	 9AeCEnddWzu6XNbJLntj1GFfrDTqlDkstG13g1s+NsJKlTbZRe0PhKuYmt+gNs1Jci
	 8wvo9OYLK6Ie3bhNFMoUAiKt7mK1cWIpemhPE5rq/KwNO9WOiRpwuscUVkAvUDaJwR
	 /lt0JYouy7pyd/6LCF4bKFu89+Mcq4MYokOPhAko13qfCrPr+oIEnhBJLlMjWHyYX0
	 69Y8M1qsHBxeQ==
Date: Sat, 19 Dec 2026 12:53:15 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Message-ID: <ayZ9uWOscnO7Xlpt@kernel.org>
References: <20261217071515.382495-1-hui.zhu@linux.dev>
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
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>

On Thu, Dec 17, 2026 at 03:15:15PM +0000, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
> 
> No functional change.
> 
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
