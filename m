Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885091;
	b=xdQAvfnrFquOJvg2Bw/z5Dp24fTgvNoltDtl3NWaRV6+eg+O19uQFW7OkCGYKdOQ6WH7
	 ZW/zt1D/8r3a7ydtyT3tInZHFwULrBSube8tsiMfgN2pw6125gxvvL6B/qr6Lkft2pMAW
	 GQI7j/XUOK5aq3vvI8Gc5zVivdS/e0FIxqCVBGUbCxUMY9AVflhNb5ox3lzAIzlYOPMxc
	 aEcFYMs8GUM5YBAKL18l709dRm++YxYjpl9yE8EXXin/OvhElOc75UpVozdlLFd4yB573
	 0orzo/1Tbrg8FSiYvAsUYS6xiEtCpzb+M6BmJV40skHa9rDV4KFFBa13u6e2jN1F5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885091;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6IR5XrP3106lgS6r0cjGCTpdFLybprR9vHJo3AYdViQ=;
	b=uDO+dy40OEQGkFJR04m82TIIbBWgIgU8AxYQ5cHsTKlBBR40DRBVI5uNT6VBrFE65tEj
	 koigGj1hIKSBK7EWoEtr5mTfl6L1exr9qeM91z3jAs3g3HAcUuoc1O2yJAaoS2EUQGy4B
	 lTscM1nsm77wGYAeWWb5wXJKMy9l3d5xtwQKabEJn16Ce3uaYdpJlUXg/6Z1JwJc+u4TT
	 D3O7aP4JQB5NowcLvjhYH1vRDBwMqJ0m86kCLM64N7xKsbqhJ/oXlx27eDBwGEQpMWg78
	 Gd5sUt9DHQTNzz25DM7zyJU1ii+bUfgLD+6aFcjVlHpFgbpkNNw9V0uIDZTZbezVIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGsJyDCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D12606A31A;
	Mon, 21 Dec 2026 20:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGsJyDCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F211F000D9;
	Mon, 21 Dec 2026 20:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885091;
	bh=6IR5XrP3106lgS6r0cjGCTpdFLybprR9vHJo3AYdViQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NGsJyDCLhwe/r+4Bg/JqRsgaMNXFin7yVCt7f4bZoGhpTShozm1L3ubQGJYuyZ64h
	 uFQKHfc21aZhmyGENfesGreGcYH3u1IBNKmCBn3MChYTVcQvgD13lSoIQ1Am57+oaI
	 E4b705sYOQT7q6iCehbmGHbolT8BGY8sV4fUotkGG26SpAxvU3rUb6UQ34nXCKuXrv
	 HPYsKxDnOp4/q/XyZOdOIVYJAW75wyw7tEaXDJ8i7lU4k6cvmh/gT0dutm/GNPNZ15
	 uPFaQKtC9LRVyepxgRrg9kH9QvuTTYKskZCCWXGZ2kBS5A+HYIDClZ+/cpP3T+5qsa
	 fulZBmroIc/6Q==
Date: Mon, 21 Dec 2026 10:31:30 -1000
Message-ID: <aba311e60ad8c1b9c464732a28b40219@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Hari Kulendran <me@hari.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, JP Kobryn <jp.kobryn@linux.dev>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] cgroup/rstat: unlink from the updated list in O(1)
In-Reply-To: <20261219201615.4031644-1-me@hari.dev>
References: <20261219201615.4031644-1-me@hari.dev>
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

Hello, Hari.

On Sat, Dec 19, 2026 at 08:16:15PM +0000, Hari Kulendran wrote:
> @@ -418,6 +418,13 @@ struct css_rstat_cpu {
>  	 */
>  	struct cgroup_subsys_state *updated_children;
>  	struct cgroup_subsys_state *updated_next;	/* NULL if not on the list */
> +	/*
> +	 * Address of the pointer which points to this css on the list: the
> +	 * parent's ->updated_children or the previous sibling's
> +	 * ->updated_next. Only valid while ->updated_next is not NULL and
> +	 * the css has a parent. Allows unlinking without walking the list.
> +	 */
> +	struct cgroup_subsys_state **updated_pprev;

This is too heavy for a back link. Maybe a short trailing comment like the
one on ->updated_next?

> +		if (next != parent)
> +			css_rstat_cpu(next, cpu)->updated_pprev =
> +				&rstatc->updated_next;

Can you put this on one line? The line break is unnecessary.

> +			/*
> +			 * The whole sibling list is consumed, so there is
> +			 * no need to fix up ->updated_pprev of the others.
> +			 */
>  			child = crstatc->updated_next;
>  			crstatc->updated_next = NULL;

Instead of the comment, how about clearing ->updated_pprev wherever
->updated_next is cleared? It doesn't cost anything.

> +		/* Should never happen, but don't write through a bad link */
> +		if (WARN_ON_ONCE(!pprev || *pprev != root))
> +			pprev = css_rstat_find_pprev(root, parent, cpu);

I don't think the fallback is necessary. Can you drop it along with
css_rstat_find_pprev()?

Thanks.

--
tejun
