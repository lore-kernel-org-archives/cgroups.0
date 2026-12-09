Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806097;
	b=dkTx/knOJJ2EhJs3BPaENeGiLfkF7/ooOCnIZPZqaQoubAetj0yd2ZlyfPEg+UuEO7Dv
	 UWI9wBB4CaFBGgH5CxFv/esaqhrt7Jfu1P28WyZNASLNwLU7fOSdmXwna+c5D3F5hnZ4J
	 oqQhaDugBJ7c+cBdktM14lLcPYXsReHL7FbiBHaJnlc8XuzG8zu3nhVb0V0JxlUklFzd9
	 UvZy3IQ0g7CZzLt7d8D4FSL1L3xZH7wGRtRSbxPjMe3oQnbHNRW6q1G0QJakPkwa3LP9C
	 9HX8hnmcEkvQQJ4UJtZVs3+ITG+ZWXv/HUkqc4geDegZiJx4kWlH2mSatDKrVXXbq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806097;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gy40uAtzJU1Iz7Ekhq4yvpCG9Gtyo5dVDr7pU0Al6rw=;
	b=sB7QzW3FOTVIMForK6xJ0k08jBJD7SPCuBVsKpZynB5TiVijhDK0FX4G1Z59hlwnMlXg
	 Mhb4PZvHsib4RiB6Awd6NPiXuCs3vmys0eEaiy1Ivq1/MKpiEFp2UA62tNhr5h4WKENHf
	 j3rKT8erW1pv1ArJVpLXEZtU0UvHUChDX1Tnbpr8rFkskqkzf/lV1dNbHAgBmjP/7ygB5
	 bI3/zTnU+pVqSHuN/MWeV7ChymcSjGXTU9t8jjNIquUzDCRhDqzcimmVIV9aAUaEGK77m
	 zrSv/cFFpSnd8f7phmrf/hy32lsZiVgzVrhmVUk2Sla1Uc+Esgp3eOXVLtmLrVLnpEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQC761yc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7739D606A696;
	Wed,  9 Dec 2026 08:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQC761yc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3C41F00936;
	Wed,  9 Dec 2026 08:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806097;
	bh=Gy40uAtzJU1Iz7Ekhq4yvpCG9Gtyo5dVDr7pU0Al6rw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TQC761ycS2DAEpYAsaN/yxELYHvHcZcSyn8XSBasGsYh8qN1Tw8NMutNb0LCT9Ff5
	 OVsQt44kcdflDA45ei1NAs4ZmHxW3HuVHVvIWyYOmyFYoU40WuGVIYQSYXp5E8QGr5
	 pAkpwfK842RDY2yYapPbfyEkrB4CgkdEguYjfJ/EkiakYeXgz0hH+Qx0/OC8570qse
	 E8BqOe4qIELv5ylRAXGA2ZZW7om3trqQCZU6Ok2a5OCPmtvpmGLyIUAnGG0zPB2udY
	 BMmxuaenQ3wPeDHMEKsLGekt9qLNMvn5LHnelgMpFOHdCv0CNvYHgpYqwyzlSrVJYI
	 wI7d4t04BJZUg==
Subject: Re: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, 18983559317@163.com, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:48:15 +0000
Message-ID: <179680609564.3148.8420190863626750271@kernel.org>
In-Reply-To: <20261205081925.2230129-1-x-professor@outlook.com>
References: <20261205081925.2230129-1-x-professor@outlook.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] IPv4 source-filter entries (ip_mc_add1_src()) and deleted-
  source records (ip_mc_del1_src(), sf_setstate()) are now allocated…
- [Low] The commit message says that on IPv6 "address configuration,
  ndisc, the bridge and link events keep GFP_KERNEL", and it describes…
- [Low] Socket leave and close now allocate the IGMPv3/MLDv2 deleted-
  group records, and the IPv6 deleted-source records, with…

--

net: multicast: account device records created by sockets to memcg

This patch charges IPv4 and IPv6 multicast device records to the memory
cgroup when socket operations create them. That covers group records,
source entries, and deleted group and source records.
____ip_mc_inc_group() now returns an error, so an IPv4 join fails with
ENOBUFS when the group record cannot be allocated. The IPv6 helpers now
take gfp flags from their callers.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 1ed7192e7cd6f..eb48c940397a3 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2162,7 +2163,7 @@ static int ip_mc_add1_src(struct ip_mc_list *pmc, int sfmode,
>  		psf_prev = psf;
>  	}
>  	if (!psf) {
> -		psf = kzalloc_obj(*psf, GFP_ATOMIC);
> +		psf = kzalloc_obj(*psf, GFP_ATOMIC | __GFP_ACCOUNT);

[Severity: Medium]
GFP_ATOMIC includes __GFP_HIGH. Because of that, try_charge_memcg() never
fails this charge at the limit. It jumps to force: instead:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
		goto out;
	}
force:
    ...
	page_counter_charge(&memcg->memory, nr_pages);
    ...
}

On this path, the only allocation that is checked against the limit is the
socket filter list. It comes from sock_kmalloc(..., GFP_KERNEL_ACCOUNT) in
ip_mc_msfilter() or ip_mc_source() and costs about 4 bytes per source.
Each source then forces a charge for one struct ip_sf_list from kmalloc-64
plus the objcg pointer, about 72 bytes:

ip_mc_msfilter()
  sock_kmalloc(struct_size(newpsl, sl_addr, numsrc), GFP_KERNEL_ACCOUNT)
  ip_mc_add_src()
    spin_lock_bh(&pmc->lock)
    ip_mc_add1_src()  (once per source)
      kzalloc_obj(*psf, GFP_ATOMIC | __GFP_ACCOUNT)

In a user and network namespace, the owner can raise
net.ipv4.igmp_max_msf and optmem_max. A single IP_MSFILTER call can then
push memory.current above memory.max by a multiple of the remaining
headroom. The excess stays while the socket is held.

The commit message says the forced charges can leave memory.current above
memory.max "for a while". Since this overshoot isn't bounded by a
constant, does the bypass stay open for IPv4 source filters, only at a
smaller scale?

ip_mc_add_src() already rolls back when ip_mc_add1_src() returns -ENOBUFS.
Would GFP_NOWAIT | __GFP_ACCOUNT here, which has no __GFP_HIGH, enforce the
limit? Preallocating with GFP_KERNEL_ACCOUNT outside pmc->lock is another
option. The same question applies to the dpsf allocations in
ip_mc_del1_src() and sf_setstate().

>  		if (!psf)
>  			return -ENOBUFS;
>  		psf->sf_inaddr = *psfsrc;

[ ... ]

> @@ -2392,13 +2394,17 @@ static int __ip_mc_join_group(struct sock *sk, struct ip_mreqn *imr,
>  	if (!iml)
>  		goto done;
>  
> +	err = ____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL_ACCOUNT);
> +	if (err) {
> +		sock_kfree_s(sk, iml, sizeof(*iml));
> +		goto done;
> +	}
> +

[Severity: Low]
Kernel-internal callers of ip_mc_join_group() reach this path too, not only
user sockets. Is the commit message accurate when it says "address
configuration, ndisc, the bridge and link events keep GFP_KERNEL"?

With this change, IFA_F_MCAUTOJOIN address configuration on IPv4 goes
through here:

inet_rtm_newaddr()
  ip_mc_autojoin_config()
    ip_mc_join_group()
      __ip_mc_join_group()
        ____ip_mc_inc_group(..., GFP_KERNEL_ACCOUNT)

On IPv6 it goes:

ipv6_mc_config()
  ipv6_sock_mc_join()
    __ipv6_sock_mc_join()
      __ipv6_dev_mc_inc(..., GFP_KERNEL_ACCOUNT)

Other in-kernel users are:

- vxlan_igmp_join() and vxlan_igmp_leave()
- join_mcast_group() in net/netfilter/ipvs/ip_vs_sync.c
- enable_mcast() in net/tipc/udp_media.c

Their group records and deleted records are now charged to the task that
configures the address, device, sync daemon or bearer.

On IPv4 these callers can also get the new -ENOBUFS from
____ip_mc_inc_group(). Before, the allocation failure was ignored and the
join returned 0. Under a memcg limit, these can now fail:

- inet_rtm_newaddr() with IFA_F_MCAUTOJOIN ("ipv4: Multicast auto join
  failed")
- vxlan_open()
- starting the IPVS sync thread
- enabling a TIPC bearer

The behaviour itself seems reasonable. Could the commit message mention
these callers and the new failure mode?

>  	memcpy(&iml->multi, imr, sizeof(*imr));
>  	iml->next_rcu = inet->mc_list;
>  	iml->sflist = NULL;
>  	iml->sfmode = mode;
>  	rcu_assign_pointer(inet->mc_list, iml);
> -	____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL);
> -	err = 0;
>  done:
>  	return err;
>  }
> @@ -2477,7 +2483,7 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
>  		*imlp = iml->next_rcu;
>  
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, group);
> +			__ip_mc_dec_group(in_dev, group, GFP_KERNEL_ACCOUNT);
>  
>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);
> @@ -2923,7 +2929,9 @@ void ip_mc_drop_socket(struct sock *sk)
>  		in_dev = inetdev_by_index(net, iml->multi.imr_ifindex);
>  		(void) ip_mc_leave_src(sk, iml, in_dev);
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, iml->multi.imr_multiaddr.s_addr);
> +			__ip_mc_dec_group(in_dev,
> +					  iml->multi.imr_multiaddr.s_addr,
> +					  GFP_KERNEL_ACCOUNT);

[Severity: Low]
Can this charge fail when a socket is closed at task exit, so that the
IGMPv3 leave report is never sent?

GFP_KERNEL_ACCOUNT has neither __GFP_HIGH nor __GFP_NOFAIL. Once a dying
task has passed OOM, try_charge_memcg() returns -ENOMEM for it:

	if (passed_oom && task_is_dying())
		goto nomem;

task_is_dying() covers PF_EXITING and fatal_signal_pending(). An OOM
victim with MMF_OOM_SKIP also fails the charge. In either case:

ip_mc_drop_socket()
  __ip_mc_dec_group(..., GFP_KERNEL_ACCOUNT)
    __igmp_group_dropped()
      igmpv3_add_delrec()
        pmc = kzalloc_obj(*pmc, gfp);
        if (!pmc)
            return;

IPv6 behaves the same way in two places:

- __ipv6_sock_mc_drop()->__ipv6_dev_mc_dec()->igmp6_group_dropped()->
  igmp6_leave_group()->mld_add_delrec()
- ip6_mc_leave_src()->ip6_mc_del1_src() and sf_setstate(), for the
  source tomb records

Without the deleted record, no state change report is queued. Routers and
snooping switches then keep forwarding the group until the membership
timeout.

Two cases would hit this. One is sockets closed in task_work during
do_exit() of a task whose memcg is held at its limit by unreclaimable
memory. The other is an IP_DROP_MEMBERSHIP caller that is picked as the
OOM victim.

Before this patch these were small, uncharged GFP_KERNEL allocations that
in practice did not fail. The commit message says a deleted record that
cannot be charged is not created "as already happens when its allocation
fails". Isn't that path much easier to reach on the leave and close path
now? Is this trade-off intended there, and could the commit message say
so more directly?

>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);
>  		kfree_rcu(iml, rcu);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205081856.2229881-1-x-professor%40outlook.com
