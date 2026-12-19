Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714399;
	b=bWjYzXlj7/Fsdwu2PcPxVVL5yZ1Eb+lV9WZR0o5FykY1YuWkp4dvawjLckDhb740eP6U
	 NyxPhdO9Ihc3wxe5fLDhjtnfJPfh/1wLzo8ZZhhkJdMKbCLjlpXbIA84J48wpvNIcDf6v
	 XgmRmWaxod7+LL12cfCCtWWQxjvD4ta/Ld9lMYIA8XWn4TdtQhtnZfAezfejtJG6Y0MJz
	 ZN5jYdXEF2FVOJsOjoYoEgDNEpVfmgpzVqznJJC7sUJ3nXp0GckiLnM8bE1xUMny4CpvE
	 S5XxECKDXDxebjPwxCE+joS8Zo6L2Dqv9/UQ4Az2eaDVYOYeCnNJxH/yLhcNO2IEROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
	b=ryqGtzPJ7EG2yznyyv9GFuIOToGXrFpbd45SblUWt1pD7c34rbTD/Q4SKnv7FBidq33P
	 Hs52rcKIpr5zgyMEtoTE76Nhk6wJgr2LljjmZ4ep9AnGATXprOQ1ttHJkNUJRG3xfKlY6
	 zlcjlzJuM05Yp3F6E0gGwsdUCelHyszGRozw9mL77hRRf8vPQNT36+taLacLyt0L3ULwS
	 I2cYbE4tM5olhkKUtufRj+SSr5szFTBuSkj96WHoOGRhkgT2iNQ5RPqvR9KBQXnUJrxpS
	 +jrTkD20jPK7x+S6Ci32G5qu9DnyMK5In3tKHbspvGIb+n/t3KVSa2zx9gUW3lf7O9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HdzgwLA1;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15D9606A32F
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 21:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HdzgwLA1
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso719525185a.0
        for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 13:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797714398; x=1798319198; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
        b=HdzgwLA19qbPVQ/dREUmRgdb1ssBu+vy9oXDsx7U0Uu8SQLXa4qlKAAGBX7RWS64ib
         SjHlOrHZlCWfsSclJ3k/d4br67OFfKcffvPM4TpK04d2AryT0J/1UP8vncHz/T0ijo4S
         +LRdUcfiS54LTT+458o7p8HoMpfihJAu9/kBhvirK50qQxRwz+/+MWPJ/0Y+/Hv+tP5V
         PElzv38MtX0NEzZIg22G4ebXeEXve+MLCxpIyb+99jCDaK5FZ2pB76CrriLC8rh85YFi
         aoxuaWeekvd3h8RYbhFu/VqrmJYJJqSfb+D/jZP1/dezs0pauQN+MwaWsH3EKA8rvMwZ
         LXJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714398; x=1798319198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
        b=dm5atCSJnWTXqQb8NvrhCorzj7y74A0A7eu/R13Jmr2wPGhKqLrWw9le0efc503aO9
         3J+dfvRoKvTRTdPKl3GBV+J8aUqZKzqWvxM9g51KodJ4Dxu5PxFr/T1thUuF4Ok/qV9y
         tDwCPgmI/sf5MlID+ExIfc3ITPrxwJhsb7uaas27Lh0rZruOW7sBTlWKbxFFWQCLti6Q
         oib9vS+KMeTqmP7DdHihBziNtIEMYMzC3+a3gcM1J3hcY1QZEyCNsLIuhSQudk8w/GNL
         Pu+dgELoIMB/MvMhlwXWfuR2O9GRHaFV2UBTRRg1kc0hVZjU/mSPcvltPn39SoZIiYFu
         a7Pg==
X-Forwarded-Encrypted: i=1; AL+hErEoeVs6jbfy2nA8GpJsO06Jb5CheHVQj6XO1AxR9MQAJCu0R8izHrbpIBvtvQ646zvwWrTIMCB0@vger.kernel.org
X-Gm-Message-State: AB4q+uF9zi87ydwLDVWQOWeRCOa80hG1x9r1vv3lWEkc1PNty/jqHzS7
	RoHKwAsyLFvqZU/DEjVvVC4wzisTU0tb0phP7mvFRCq1MTqHUxYmuvBUJEbLlusi7PRS/8TAhaw
	9xu7/u52oWQ==
X-Received: from qknsq22.prod.google.com ([2002:a05:620a:4ad6:b0:952:3d23:56d4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4081:b0:94c:a8dc:78b9
 with SMTP id af79cd13be357-9520c323416mr409694085a.74.1797714397793; Sat, 19
 Dec 2026 13:06:37 -0800 (PST)
Date: Sat, 19 Dec 2026 16:06:37 -0500
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205081856.2229881-1-x-professor@outlook.com>
Message-ID: <willemb.ed32736a645@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
From: Willem de Bruijn <willemb@google.com>
To: Yingjie Wang <x-professor@outlook.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng <18983559317@163.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, "cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, 
	"linux-mm@kvack.org" <linux-mm@kvack.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="utf-8"

Yingjie Wang wrote:
> Multicast memberships, their source filters and the device records
> they create are not charged to memory cgroups, so a task can keep a
> lot of kernel memory outside its memory.max limit.  In a QEMU guest,
> an unprivileged user with default sysctls joined 58,500 IPv6 groups
> from 25 sockets on one interface; slab grew by about 40 MiB while the
> user's cgroup was charged less than 2 MiB.
> 
> Patch 1 makes adding a source to a socket filter fail without changing
> state.  The allocation of the source list can already fail today, when
> the socket's optmem_max budget is used up, and then leaves the filter
> in INCLUDE mode with no sources.  Patches 2 and 3 charge the socket
> and the device allocations.  What a join still leaves uncharged is the
> link-layer address entry and the two copies of it that the rx mode
> work keeps; on the dummy device used here, that is about as much again
> as what is now charged.
> 
> Changes in v2:
> - Rebased on net-next and sent there, without Fixes and stable tags.
>   The EADDRNOTAVAIL fix from v1 patch 1 is already in net-next as
>   commit 2f14be6c9b9e ("ipv4/ipv6: preserve multicast filters after a
>   failed source leave").
> - Patch 1: allocate the source list first and update the device in one
>   call, instead of switching the mode up front and rolling it back;
>   keep ignoring -ESRCH (Sashiko).
> - Patch 2: drop the IPV6_2292PKTOPTIONS change.  The copies made for
>   TCP children in softirq context would stay uncharged (Sashiko), so
>   that needs a different fix.
> - Patch 3: also charge IPv4 group records and deleted group records,
>   and pass the gfp flags to mld_add_delrec(), so that address
>   configuration and link events stay uncharged (Sashiko).
> v1: https://lore.kernel.org/r/cover.1795102467.git.x-professor@outlook.com
> 
> Patch 1 overlaps with the pending "igmp: use copy-on-write RCU updates
> in ip_mc_source()" [1]; I can rebase on it if it goes in first.
> 
> Tested in x86_64 QEMU guests on net-next d5cf954cebe4, with and without
> this series:
>  - W=1 builds of the kernel, of the affected objects after each patch,
>    and with allmodconfig, i386 and CONFIG_IP_MULTICAST=n;
>  - the optmem_max case from patch 1, as uid 1000: 4/4 -> 0/4 group
>    datagrams on the base, 4/4 -> 4/4 with the series;
>  - slab fault injection on the source list and source entry
>    allocations: the base reports success with the source missing from
>    the device filter, the series returns ENOBUFS and keeps the filter
>    and the membership;
>  - MCAST_BLOCK_SOURCE with gsr_interface 0 while the route for the
>    group uses a different device, normal IPv4 and IPv6 source join/leave
>    sequences, and leaving a source that was never added behave the
>    same on both kernels; so do the IGMPv3 and MLDv2 records sent when
>    an any-source membership becomes INCLUDE {S};
>  - with memory.max at 16 MiB: the IPv6 joins above, IPv4 joins and IPv4
>    source filters in a user and network namespace, and IPv4 and IPv6
>    join/leave loops with a 10 minute report interval ran without a
>    memory.max event on the base, and were stopped by the memcg OOM
>    killer with the series.  The join/leave loops kept up to about 14
>    (IPv4) and 17 (IPv6) MiB of deleted group records at a time; with
>    IGMPv2 or MLDv1, which keep no such records, the same loops stayed
>    below 3 MiB;
>  - 200,000 join/leave cycles in a non-root memory cgroup, in IGMPv2 and
>    MLDv1 mode to leave out deleted records, were not slower with the
>    series (five runs each; a coarse timing that includes namespace
>    setup).
> No warnings, BUG reports or splats in the guest consoles.  Kernel
> selftests were not run.
> 
> [1] https://lore.kernel.org/r/20261119125112.540125-1-18983559317@163.com
> 
> Yingjie Wang (3):
>   net: multicast: keep source filter state when adding a source fails
>   net: multicast: account socket memberships and source lists to memcg
>   net: multicast: account device records created by sockets to memcg
> 
>  include/net/addrconf.h   |   3 +-
>  net/ipv4/igmp.c          | 120 +++++++++++++++++++++++----------------
>  net/ipv4/ip_sockglue.c   |  33 ++++++-----
>  net/ipv6/addrconf.c      |   2 +-
>  net/ipv6/ipv6_sockglue.c |  11 +++-
>  net/ipv6/mcast.c         |  97 ++++++++++++++++++-------------
>  6 files changed, 159 insertions(+), 107 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.43.0
> 

The high sashiko findings on 3/3 look legitimate

- blocking GFP_KERNEL_ACCOUNT pre-allocation loop under RTNL in
  ip_mc_add_src() before checking existing sources, and
- uncharged device-down tombstones in ip/ipv6_mc_down() bypassing
  memcg, the issue this series aims to close

On the medium finding, then v2 reply and v3 commit message explain the
GFP_NOWAIT tradeoff for do_exit() and leave/close, but patch 3/3 also
downgrades setsockopt source-filter paths and kernel callers
(VXLAN/TIPC/auto-join) and drops over half of leave reports under
reclaimable page cache at memory.max.

Please respond to these or address them in v4

pw-bot: cr



