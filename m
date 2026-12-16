Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425279;
	b=lx38HkndaLu/SCNtxR9xLcWhROAH/k1FmM1XC70gpT528BdCpRkeLMoJvPXwojMYHsB3
	 VC1aadrwgCDdE1b+6kahqYpS0KrBvkuAPZu8f/WaHciIMdqzo/Gj5IP+uo+6ZMTaXw3Tj
	 PgOPOvSm3AohvOtKCIYlpG0q3Oj+c+qAGwVvlMMpP02UZBBY61ajeH2Unvj4ceElER4Ag
	 XTykcW+3rt2X4w++9vmTuSC8TI9xGZR4TwriiYw8a9lcW9wDmxOuYIvjn9Zpf4/uK0ULe
	 XoQFMQuVt5EBed8MY0nMQSOI4OVsYQtHmce4VKcg9UIhRfPQtgsWBQq2jjlO9XheNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425279;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TwosmGoBLKBzFtKJumRpYjUMpbCofjch8sTE/jO2Gzc=;
	b=wBlRJ9Wx+OGec2sGpnszs7X0HKVhYcZuKrqAEI0aCvUz/Poztqd2nxEDbfVwMX0SQ+2d
	 iByzG5STWVcQBgHXDnqHMRKoWEjFByIfRCSnKMjfQcxfWhwhKtYJUoX+3ozdtCafUStsb
	 D2P7tpjk6MuAS1BXHix9t01628xmwkBDHbUioQvMG/khE25qRD7/wTHEUl6GSpS9OTUke
	 SNQ/koAYCIiy45zUKFIg0LDxBAogpRRSnVQD/cuHYMPJqrinJK/zfiiP2CSJ8CmNIIfMq
	 B7FbMHmeGN7VzszV1YeMHV2fBDQavEuTFgT8IptVekbTZgdpwcGGvCSyf33HQLpODYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MURMqVwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64998606A339;
	Wed, 16 Dec 2026 12:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MURMqVwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492371F01566;
	Wed, 16 Dec 2026 12:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425279;
	bh=TwosmGoBLKBzFtKJumRpYjUMpbCofjch8sTE/jO2Gzc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MURMqVwAWn4wsOBzeGIBPJEhG/pbMhC359YuxGxKxUwsCwt2fLGTfnRmXjfSGA8wv
	 DZBzuEpYMGjRImhSZyVVt5yqXjhrA6m3VfJHaufXKU06DveBTW3t7cGWSpd2WGIonr
	 DT7CJ7TMGKB+IXYMN5rjrKdFTLOHHWx38gclk4yggeRK30ROCHBrywl5maDCiUqxU0
	 96+uu/E9/Khf9YaZFqLdAXzRpmsBsfB1Eq+4ToGtr67bRxRQNmyMxauREVOdlNwFAk
	 EAoKbZ5an6voiwVuUJdpthAUw5yhbJlCEeqCYYHY+J6bADQBa8NmK/5fsTbomY9G2x
	 oX9q3BTSIrCYQ==
Subject: Re: [PATCH net-next v3 3/3] net: multicast: account device records
 created by sockets to memcg
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hannes@cmpxchg.org, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:47:57 +0000
Message-ID: <179742527785.3136.18180087019779336233@kernel.org>
In-Reply-To: <20261213144523.2577371-4-x-professor@outlook.com>
References: <20261213144523.2577371-4-x-professor@outlook.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: igmp: blocking memcg pre-allocation loop in ip_mc_add_src()
  under RTNL
- [High] net: multicast: device-down tombstones bypass memcg in
  ip/ipv6_mc_down()
- [Medium] Deleted group and source records are now allocated with
  GFP_NOWAIT | __GFP_ACCOUNT on every socket-driven leave, close and…
- [Low] In net/ipv6/mcast.c ip6_mc_add_src(), sf_setstate() now gets `gfp
  & __GFP_ACCOUNT ?

--

net: multicast: account device records created by sockets to memcg

This patch charges the IPv4 and IPv6 multicast group records, source
entries and deleted (tomb) records that socket operations create to the
memory cgroup. Group and source records use GFP_KERNEL_ACCOUNT. Deleted
group and source records from socket operations use
GFP_NOWAIT | __GFP_ACCOUNT and are skipped if the allocation fails.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 27ba0cdcc3424..20ac35e8b3fbe 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2477,7 +2503,8 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
>  		*imlp = iml->next_rcu;
>  
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, group);
> +			__ip_mc_dec_group(in_dev, group,
> +					  GFP_NOWAIT | __GFP_ACCOUNT);
>  
>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);

[Severity: Medium]
Could leave reports now be lost much more often than before?

ip_mc_leave_group() and ip_mc_drop_socket() used to call
ip_mc_dec_group(), which passes GFP_KERNEL. With that flag the tomb
record in igmpv3_add_delrec() practically never failed.

GFP_NOWAIT | __GFP_ACCOUNT cannot reclaim. Once the cgroup is at
memory.max and the per-cpu stock is used up, try_charge_memcg() fails
the charge, even when the usage is reclaimable page cache:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!gfpflags_allow_blocking(gfp_mask))
		goto nomem;
    ...
nomem:
    ...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
    ...
}

For IPv4 the call chain is:

ip_mc_leave_group() / ip_mc_drop_socket()
  __ip_mc_dec_group(..., GFP_NOWAIT | __GFP_ACCOUNT)
    __igmp_group_dropped()
      igmpv3_add_delrec()    <- returns early when the allocation fails

For IPv6 it is:

__ipv6_sock_mc_drop()
  __ipv6_dev_mc_dec(..., GFP_NOWAIT | __GFP_ACCOUNT)
    igmp6_group_dropped()
      igmp6_leave_group()
        mld_add_delrec()     <- returns early when the allocation fails

igmpv3_send_cr() builds TO_IN/BLOCK records only from in_dev->mc_tomb.
So no leave report is sent, and the upstream router or snooping switch
keeps forwarding the group until its membership interval expires (about
260 seconds by default).

The test notes below the commit message say that closing a socket with
8,000 memberships in a cgroup kept at memory.max by page cache left
4,271 IPv4 and 2,847 IPv6 groups without a deleted record. That looks
like a common steady state for containers, not a corner case.

The same downgrade also affects ordinary source filter changes, not only
leave and close. ip_mc_del_src() and ip6_mc_del_src() hardcode
sf_setstate(pmc, GFP_NOWAIT | __GFP_ACCOUNT). ip_mc_del1_src() and
ip6_mc_del1_src() allocate dpsf the same way. These paths are reached
from IP_DROP_SOURCE_MEMBERSHIP / IP_UNBLOCK_SOURCE through
ip_mc_source(), and from ip_mc_msfilter() / ip6_mc_msfilter() when the
old list is removed.

When dpsf cannot be allocated in ip_mc_del1_src(), rv stays 0, so
changerec can stay 0 and no report is scheduled at all.

Before this patch, IPv4 ip_mc_del1_src() and sf_setstate() used
GFP_ATOMIC, which includes __GFP_HIGH. IPv6 ip6_mc_del1_src() and
mld_add_delrec() used GFP_KERNEL, so tasks that are not in a limited
memcg also lose direct reclaim there now.

The commit message says:

  "That also happens while the cgroup is at memory.max with reclaimable
  page cache, mostly when a socket with many memberships is closed."

Its rationale covers leave and close under RTNL or mc_lock, and
do_exit(). It does not cover the setsockopt source filter paths or the
kernel users that call the leave functions (VXLAN, TIPC, address
auto-join).

Could these records be kept reliable while still being charged, for
example with a bounded fallback, or by leaving the tomb records
uncharged?

[ ... ]

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index a9f2e474fad05..0dcc4501df177 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c

[ ... ]

> @@ -2609,7 +2619,7 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *pmca,
>  			   pmc->mca_sfcount[sfmode] + 1);
>  	err = 0;
>  	for (i = 0; i < sfcount; i++) {
> -		err = ip6_mc_add1_src(pmc, sfmode, &psfsrc[i]);
> +		err = ip6_mc_add1_src(pmc, sfmode, &psfsrc[i], gfp);
>  		if (err)
>  			break;
>  	}
> @@ -2636,7 +2646,8 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *pmca,
>  		for_each_psf_mclock(pmc, psf)
>  			psf->sf_crcount = 0;
>  		mld_ifc_event(idev);
> -	} else if (sf_setstate(pmc)) {
> +	} else if (sf_setstate(pmc, gfp & __GFP_ACCOUNT ?
> +			       GFP_NOWAIT | __GFP_ACCOUNT : GFP_KERNEL)) {
>  		mld_ifc_event(idev);
>  	}
>  	return err;

[Severity: High]
Does this loop do more allocation under RTNL than it needs to?

Every caller of ip_mc_add_src() holds RTNL: ip_mc_msfilter() and
ip_mc_source() under do_ip_setsockopt(), and ____ip_mc_inc_group() on
the join path. The loop now allocates sfcount ip_sf_list entries with
the caller's GFP_KERNEL_ACCOUNT before pmc is looked up, and before it
is known how many of the sources are already on pmc->sources.

For IP_MSFILTER and MCAST_MSFILTER, sfcount is newpsl->sl_count, which
is only bounded by net.ipv4.igmp_max_msf and net.core.optmem_max. Both
can be raised from inside an unprivileged user and network namespace.
ip_mc_msfilter() calls ip_mc_add_src() with the whole new list before
ip_mc_del_src() removes the old one. So when a filter is replaced by a
list that overlaps the current one, most of the preallocated entries
are never linked in and are freed again at out_free. The same happens
when pmc is not found and -ESRCH is returned, which ip_mc_source()
treats as non-fatal.

Each 4-byte source address costs a 64-byte slab object charged to the
memcg. When the cgroup is above memory.high and the task's
memcg_nr_pages_over_high exceeds MEMCG_CHARGE_BATCH, a blocking charge
handles the overage inline:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
	    !(current->flags & PF_MEMALLOC) &&
	    gfpflags_allow_blocking(gfp_mask))
		__mem_cgroup_handle_over_high(gfp_mask);
    ...
}

That runs reclaim_high() and can sleep in schedule_timeout_killable()
for up to MEMCG_MAX_HIGH_DELAY_JIFFIES (2 seconds), here with RTNL
held. With a raised igmp_max_msf, one setsockopt(IP_MSFILTER) charges
megabytes of ip_sf_list entries and can go through this path several
times. It can be repeated with the same source list without any net
memory growth. RTNL is global, so link, address and route changes in
every namespace, including init_net, stall in the meantime.

Before this patch, ip_mc_add1_src() only allocated an entry for a
missing source, with uncharged GFP_ATOMIC, so it never entered memcg
reclaim or throttling. The commit message moves the leave and close
paths to GFP_NOWAIT to avoid reclaim and throttling under RTNL, and the
add side seems to bring the same problem back in a larger form.

Near memory.max the unconditional preallocation can also fail with
-ENOBUFS, reclaim, or invoke the memcg OOM killer for a filter update
that needs no new entry at all.

Could the preallocation be limited to the sources that are actually
missing? For example, the missing sources could be counted under
pmc->lock, the shortfall allocated after dropping the lock, and the
loop retried if the list changed.

[Severity: Low]
Is GFP_NOWAIT needed for these records on the add side?

ip6_mc_add_src() runs under idev->mc_lock, which is a mutex. The
setsockopt paths that reach it do not hold RTNL:

  - __ipv6_dev_mc_inc(), when joining an existing group
  - ip6_mc_source(), for MCAST_JOIN_SOURCE_GROUP and MCAST_BLOCK_SOURCE
  - ip6_mc_msfilter()

A few lines above, ip6_mc_add1_src() gets the caller's full
GFP_KERNEL_ACCOUNT, so it can sleep and reclaim.

Before this patch, sf_setstate() used kmalloc_obj(*dpsf), which is
GFP_KERNEL. Now, if the charge fails at memory.max, sf_setstate() does
this:

	dpsf = kmalloc_obj(*dpsf, gfp);
	if (!dpsf)
		continue;

The MLDv2 state change record for a source whose state just changed is
then never created. For example, a new any-source join on an EXCLUDE
mode group that un-blocks a source would not send ALLOW_NEW_SOURCES.
The router keeps its stale state until the next general query.

The commit message's do_exit() and leave/close rationale does not seem
to apply to a setsockopt add. Also, "no source addition failed" in the
test notes seems to cover ip6_mc_add1_src() but not these records.

Could the add paths pass gfp to sf_setstate() unchanged?

[ ... ]

> @@ -2811,7 +2822,7 @@ void ipv6_mc_unmap(struct inet6_dev *idev)
>  
>  	mutex_lock(&idev->mc_lock);
>  	for_each_mc_mclock(idev, i)
> -		igmp6_group_dropped(i);
> +		igmp6_group_dropped(i, GFP_KERNEL);
>  	mutex_unlock(&idev->mc_lock);
>  }
>  

[Severity: High]
Are deleted group records of socket-joined groups still created
uncharged when the device goes down?

ipv6_mc_down() and ipv6_mc_unmap() pass GFP_KERNEL here, so
igmp6_group_dropped() reaches mld_add_delrec() with GFP_KERNEL. It
allocates an uncharged ifmcaddr6 on idev->mc_tomb for every group on
idev->mc_list, including the groups that sockets joined and that
mca_alloc() now charges. IPv4 behaves the same way: ip_mc_down() and
ip_mc_unmap() call igmp_group_dropped(), which hardcodes
__igmp_group_dropped(im, GFP_KERNEL), so igmpv3_add_delrec() puts an
uncharged ip_mc_list on in_dev->mc_tomb.

After that, ip_mc_down() clears mr_ifc_count and deletes mr_ifc_timer,
and ipv6_mc_down() calls mld_ifc_stop_work(), but neither frees the
tomb list. ip_mc_up() and ipv6_mc_up() only remove tombs that match a
group still on mc_list. Inside an unprivileged user and network
namespace, a task can:

  bring a dummy device up
  join N groups from a socket       <- charged group records
  bring the device down             <- N uncharged tombs
  close the socket                  <- charged records are freed
  bring the device up and down again before the ifc timer or work has
  counted the tombs' crcount down to zero

The uncharged tombs then stay on mc_tomb until the device is destroyed,
while the cgroup's usage drops back to almost nothing. Repeating this,
or using more devices, grows slab outside memory.max. That is the
kind of growth this patch sets out to charge.

These tombs were uncharged before this patch as well, and the commit
message says that link events keep their current flags. But these
records are copies of groups that sockets created and that are now
charged. Is this gap intended? Should these tombs be charged like the
group they copy, or should the down path release them once no report
can be sent for them anymore?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213144523.2577371-1-x-professor%40outlook.com
