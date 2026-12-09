Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806095;
	b=aYP9/WNaKzHICaVvxbQPG0Sm4/MeUm7gAAnHExq3JtW4R+CFu9Qk9NThINtktOvO6sK7
	 +Bx2Tby81oj80mizwSk1/j4PF4CSPiJoI4ysi+/b7Da57Sps15HbQBM1XfLztyBRtWwCp
	 EaJyTbA5p/lGBeRmgpShIW/GWsiKNdUy5sD1wrfkpNsOyX/mJSuBXlPR3llH90ioP5unL
	 AxDLKHUHEJ5oe4u5wTODKnaRwu6kJ8+zivIVJcTYXlRBen0BDBxReCemdv1atU5/lotPI
	 jSlh9q8BUSmOT1gOnPlWlDST8K6yF0TFHzFEtWiHj1ToLP23uDgNMKAhrZcllo7F0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806095;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nm/axZ43SBs7+Be2SnR8xP66WNMSuRrkqFGlwoahWNQ=;
	b=HhB8Y7ypush9BW6r65E8WxhZisDTgzgQ0ZuJiXri9K0s+Thero8HQn1XQ0el1XbDdU+q
	 ZcH3548FDl40yAITsw7YUtzynpSsU/S48Bi3aD/W1N2w8QLilvvwBEPDqltz+wobeKboG
	 P8nFav1s8oB8vtUhRFWgp7Kbesog8NNitjLfbjZdgcQYJXOwaJrTJPcNuj1YFmSxbPWvX
	 BCsO64yjHHL7gDyGOXrQkU0f42gIwfyahDUPUHvIUKtJsX4iwA5U17Bdwq4JdgxHSXLF4
	 9QRgWIhybuPDXqosS+TFIIJLFNKefi3m+ppkvbX69ZEh2lMWjj7UNaAj/Stn20OrU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAFWTWKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED80606A68D;
	Wed,  9 Dec 2026 08:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAFWTWKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E881F00A04;
	Wed,  9 Dec 2026 08:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806095;
	bh=Nm/axZ43SBs7+Be2SnR8xP66WNMSuRrkqFGlwoahWNQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HAFWTWKx+BxFS0kXVdg+4BIzF/UrAwDpnLeSkukimW09pDQLw54IXzLIXSD8qY7Pp
	 azjEyEK7TK16mui/wM5ELjlZeB8JDTfpqi1MZp4X9nu3uMY4X4TNhd8oBQGUsUoVTm
	 Lng9cWbjOIIC1auTb9GfaHeKnuNCNVtWn5g2lOmO4rROQOxWVXmPypBZmz5b9jft7N
	 pjCCEjDMudWKt2ccv89nu4lN7hACklWubw2ekPvrHdXhA9IknsRBSkX6IeUEb+846h
	 7SjbtRVu0oyE+XFawCSmr2Qw1+Xkf7I66qW81AGqbyuJLTbv+fpdiLKoliVrGwqBQI
	 Xqkyxs7yKW9Zw==
Subject: Re: [PATCH net-next v2 1/3] net: multicast: keep source filter state
 when adding a source fails
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, 18983559317@163.com, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:48:14 +0000
Message-ID: <179680609401.3148.10932054759232148245@kernel.org>
In-Reply-To: <20261205081907.2229988-1-x-professor@outlook.com>
References: <20261205081907.2229988-1-x-professor@outlook.com>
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

- [Low] The commit fixes a bug that users can see but has no Fixes: tag
  (and no stable Cc).

Pre-existing issues:
- [High] When gsr_interface is 0, ip6_mc_source() (net/ipv6/mcast.c) can
  work on two different devices.

--

net: multicast: keep source filter state when adding a source fails

This commit reorders ip_mc_source() and ip6_mc_source() so that the
socket source list is allocated before any state changes. The new filter
mode reference is taken in the same ip_mc_add_src()/ip6_mc_add_src() call
that adds the first source, and device update errors other than -ESRCH
are now returned. The setsockopt() callers also drop a membership they
just created if adding the source fails.

> The device side of this was found with slab fault injection while
> testing the next patches.
>
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>

[Severity: Low]
Should this have a Fixes: tag? The user-visible bug is that an
any-source membership can be left in INCLUDE {} and stop receiving the
group.

It comes from the empty-filter mode switch in ip_mc_source(), which runs
before sock_kmalloc():

	} else if (pmc->sfmode != omode) {
		/* allow mode switches for empty-set filters */
		ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 0, NULL, 0);
		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,
			NULL, 0);
		pmc->sfmode = omode;

That code goes back to the initial git import. The IPv6 copy in
ip6_mc_source() is just as old. A tag like this would let stable and the
backport tooling pick the fix up:

  Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

The following patches in the series make these allocations memcg
charged, so these failures will become more likely.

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
> +		sock_kfree_s(sk, newpsl,
> +			     struct_size(newpsl, sl_addr, newpsl->sl_max));
> +		goto done;
> +	}
> +	if (pmc->sfmode != omode) {
> +		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);
> +		pmc->sfmode = omode;
> +	}

[Severity: High]
This isn't a bug introduced by this patch, but when gsr_interface is 0,
is idev guaranteed to be the device that holds pmc?

In ip6_mc_source(), idev comes from a route lookup on the group:

	idev = ip6_mc_find_idev(net, group, pgsr->gsr_interface);

That goes through ip6_mc_find_idev()->ip6_mc_find_dev()->rt6_lookup()
when ifindex is 0. The membership loop, however, skips the ifindex check
in that case:

	for_each_pmc_socklock(inet6, sk, pmc) {
		if (pgsr->gsr_interface && pmc->ifindex != pgsr->gsr_interface)
			continue;
		if (ipv6_addr_equal(&pmc->addr, group))
			break;
	}

So pmc can be the socket's membership on device A while idev is device B.

If B has no entry for the group, ip6_mc_add_src() returns -ESRCH. The new
code accepts that, but it still switches pmc->sfmode and installs newpsl.
Device A keeps this socket's old EXCLUDE reference and never gets the
source.

On leave, __ipv6_sock_mc_drop()->ip6_mc_leave_src() runs against A with
the new mode:

	err = ip6_mc_del_src(idev, &iml->addr, iml->sfmode,
			     psl->sl_count, psl->sl_addr, 0);

Wouldn't that either return -EINVAL from the !pmc->mca_sfcount[sfmode]
check and leak A's EXCLUDE count, or decrement another socket's INCLUDE
count on A?

If another socket already created an entry for the group on B, then both
ip6_mc_add_src() and ip6_mc_del_src() succeed on B.

For example, take an any-source membership on A and call
MCAST_JOIN_SOURCE_GROUP with gsr_interface 0. The join returns
-EADDRINUSE, so drop_group stays false, and then this runs:

	ip6_mc_add_src(B, group, MCAST_INCLUDE, 1, source, 0);
	ip6_mc_del_src(B, group, MCAST_EXCLUDE, 0, NULL, 0);

That removes the other socket's EXCLUDE reference and moves B to
INCLUDE {S}. MCAST_BLOCK_SOURCE with gsr_interface 0 likewise adds an
EXCLUDE count for S on B.

ipv6_chk_mcast_addr() uses these device-level counts to decide local
delivery:

	rv = READ_ONCE(psf->sf_count[MCAST_INCLUDE]) ||
		READ_ONCE(psf->sf_count[MCAST_EXCLUDE]) !=
		READ_ONCE(mc->mca_sfcount[MCAST_EXCLUDE]);

Could an unprivileged socket use this to make another user's socket on B
stop receiving the group, or the source S? The later leave goes to A, so
nothing seems to undo the changes on B.

IPv4 doesn't appear to be affected. ip_mc_find_dev() writes the resolved
ifindex back into imr, and ip_mc_source() matches pmc against it.

The commit message describes the -ESRCH case like this:

  "Return an error from the device update except -ESRCH, which means that
  the device has no entry for the group.  That happens for example when an
  IPv6 request with gsr_interface 0 resolves to a different device than
  the membership's, and such calls have always succeeded."

In that case the membership's own device does have an entry. Is it
intended that pmc->sfmode is switched on this path without moving the
reference on the membership's device?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205081856.2229881-1-x-professor%40outlook.com
