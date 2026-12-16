Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425277;
	b=WoF19ETIuQwKYWXjj1sn3LOh1yO5jdbWy0MqES+bPF3rpcfzK2L3Ke+jt3rcRoc4Rt7S
	 q9l6vl3ZagYjlFr3lZ7Kd6/HjZrCFnAveqiypaMGcwYaW7fQ8u/a9sfmGbzHmGfAO2GBP
	 pVoT52aJSNzaS9n0ofOT9EdjNcCYy3shLt9j7VH2x9fYZC5HRnW8SuNuhB3rZ2AHI56T3
	 YSmmpp+FFQ+pJ8/CyAD8cnYtNLWMZ80qoCghtNUSNIhoJ7WQQJdcOhnftkIlPaTeWqMzK
	 t9bnhkQAgTijKh+3dvY/mAsTEdb/z05KKGR9im6Vg23PqWaJYxI0N8yePCzeEhuOgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425277;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z+TkDMbg0TO/LSK25JZCMJ7evWjc7XHwMXWuQV1nP0A=;
	b=5j0qrV293ZdCgN4jQ61Af5iopPH3+Cc2dMuln+j2whi2rPtnbYFmrYCqvIGykZA4sdSz
	 IdUWOvCh8G5QS/7VHdo50+AEtigohhS20oKdrfymSk76nb0Q3AhgSm2rJIzmU+JgOeAN2
	 UXpkfpNLxl8J2YhsGYmv06Jof7/2FiXzst4xOBmVYHSo0FITBxpBQCOOthum+GhtzZ697
	 7AmGqprxkdOfDzACYm0fZKfJCJPHMj2vWrQ4BQy2fpChuunFo2umK8bnDN1nYZgrUR7YJ
	 TUpUn1HfW3glscXTdOrPymGlySCco/vyIZzBeLeB/LhZ8UtqdeU5e0hOBVMpBUJf+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgmoDx4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32CE606A31D;
	Wed, 16 Dec 2026 12:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgmoDx4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBAA1F00936;
	Wed, 16 Dec 2026 12:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425277;
	bh=Z+TkDMbg0TO/LSK25JZCMJ7evWjc7XHwMXWuQV1nP0A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UgmoDx4mwZkVIaKx0iN9uPF1bVb7LZsb45idmpfpiiVIsDfB9JYmoWSvsPS0dj3md
	 3xpd4C5kgkpGko66Cm8XQsOPBTLZIX0UcPK315oygZmnfWYUVqwDtsx0ihkrLycNu/
	 qBSJ+MgoFwMKixCZkHxPYXn5UmFB2zTBePimE8UVYvn/DQnH9Hko+7InnddRI9oPxn
	 CTQyyRWCCBTQsUCUG9X29CWBRtupVw6oCTe5DUPHwNIcg9XOF67If77UO7QSFwgDPT
	 7BYrd0CbRnRU8CCG7axo7Ea8Loa4a9Oybik2cmSpx6oI5rkZLsfo3PoWSlbih4zKwC
	 8Jl/GlFa83oIQ==
Subject: Re: [PATCH net-next v3 1/3] net: multicast: keep source filter state
 when adding a source fails
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hannes@cmpxchg.org, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:47:56 +0000
Message-ID: <179742527614.3136.10201175267494311712@kernel.org>
In-Reply-To: <20261213144523.2577371-2-x-professor@outlook.com>
References: <20261213144523.2577371-2-x-professor@outlook.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch fixes a user-visible bug but has no Fixes: tag and no
  Cc: stable.
- [Low] The patch makes -ESRCH from ip_mc_add_src() an expected, non-
  fatal result.

--

net: multicast: keep source filter state when adding a source fails

This patch changes ip_mc_source() and ip6_mc_source() to allocate the
socket source list before changing any state. The mode switch for an empty
filter now happens in the same ip_mc_add_src()/ip6_mc_add_src() call that
adds the first source, and device update errors are returned except for
-ESRCH. If the source cannot be added, the setsockopt() callers also drop
a membership they created in the same call.

> Signed-off-by: Yingjie Wang <x-professor@outlook.com>

[Severity: Low]
Should this have a Fixes: tag and Cc: stable?

The commit message describes a reproducible loss of multicast reception
after a failed MCAST_JOIN_SOURCE_GROUP:

    in a QEMU guest it received 4 of 4 datagrams before the call and 0
    of 4 after it.

The mode switch done before sock_kmalloc() and the ignored return value of
ip_mc_add_src()/ip6_mc_add_src() both go back to the original
implementation. The patch does not depend on the memcg accounting patches
that follow it, so it looks like a backport candidate. The tag block has
only Signed-off-by.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 1af7d6dc5271f..3c414524d53ac 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2629,9 +2621,22 @@ int ip_mc_source(int add, int omode, struct sock *sk, struct
>  	}
>  	newpsl->sl_addr[i - 1] = mreqs->imr_sourceaddr;
>  
> -	/* update the interface list */
> -	ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
> -		&mreqs->imr_sourceaddr, 1);
> +	/* update the interface list; an empty filter takes the new mode
> +	 * together with its first source
> +	 */
> +	err = ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
> +			    &mreqs->imr_sourceaddr, pmc->sfmode == omode);
> +	/* -ESRCH: no device entry for the group, update the socket only */
> +	if (err && err != -ESRCH) {

[Severity: Low]
This isn't a bug, but the callees that return -ESRCH still describe that
return as a bug.

In net/ipv4/igmp.c, both ip_mc_add_src() and ip_mc_del_src() have:

    if (!pmc) {
        /* MCA not found?? bug */
        rcu_read_unlock();
        return -ESRCH;
    }

ip_mc_source() now treats -ESRCH from ip_mc_add_src() as an expected case
(the MTU cycle described in the commit message). The new mode switch code
can also reach the same path through ip_mc_del_src().

Could those comments be updated to match the new contract? A later change
that trusts the callee comment and adds a WARN or changes the return code
would break this -ESRCH exception.

ip6_mc_add_src() and ip6_mc_del_src() in net/ipv6/mcast.c don't document
this contract at all, while ip6_mc_source() now relies on it the same way.

> +		sock_kfree_s(sk, newpsl,
> +			     struct_size(newpsl, sl_addr, newpsl->sl_max));
> +		goto done;
> +	}
> +	if (pmc->sfmode != omode) {
> +		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,
> +			      NULL, 0);
> +		pmc->sfmode = omode;
> +	}

[ ... ]

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index 03138d1d850d2..da456f006f859 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c

[ ... ]

> @@ -485,8 +478,21 @@ int ip6_mc_source(int add, int omode, struct sock *sk,
>  	}
>  	newpsl->sl_addr[i - 1] = *source;
>  
> -	/* update the interface list */
> -	ip6_mc_add_src(idev, group, omode, 1, source, 1);
> +	/* update the interface list; an empty filter takes the new mode
> +	 * together with its first source
> +	 */
> +	err = ip6_mc_add_src(idev, group, omode, 1, source,
> +			     pmc->sfmode == omode);
> +	/* -ESRCH: no device entry for the group, update the socket only */
> +	if (err && err != -ESRCH) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213144523.2577371-1-x-professor%40outlook.com
