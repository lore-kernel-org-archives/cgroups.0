Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335566;
	b=DG/qX9hQ4EJCbh6jOjxYIN3HwiiCZccWwVtUXXyzARlsFp+XoYZGx2GKEtdQPYDCJdlU
	 yYzs6zjgv38slmKQ79w+eYT11Z8A6fpc9oi9p1QSTZVwgF0tLkOM2tx3QvHjti5xHPiHG
	 56nZn95FNGVvsZdmfQEchXzUY6VE5h/OKLLCxaSKGE9/u2YwnEgAili79d28Pk3iI137G
	 OnEePmQ4jSn/RoLla7xZbp+pBueaBoTBraw+MMbYUpLSmG2OAzB/dlUIUw3i6Fa+zjuDe
	 v/gkkgllO7mYxW+/fn2t5/vYHbJP6sqMgy9YvTnkJBrOSyUXDz2iNbzooAat8JE4biw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335566;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=KTjS3TVJqgnSWA2UDBrrv5krjlS98OhFVoFyLK03TAM=;
	b=vq32/BaxGfRTHJ5ebhAcWxzJvcZcpMp0aKMppVrIE7bpzV9eNytmOv8giXRkDjyJ/BSL
	 AkeFz4jNuPz1rAF3+bMQgyI0qc25AW3WWmGXKUSAWBWMOJUjVCLGm/40EVGc7p2pImpIu
	 8JqxkS2Msrk4JijDhLup6vVLnyCoaO3yFovi1p49szFwQPakNtxljSEfWOJHgLkg9xyJk
	 e0kG6jAIVtNkar0r08NoWvLpP45zx0XnKFctCu15Y5pjNyMKHV1IUDPXE25lq6wdkF0Q4
	 5UM48a+E7Z3QsI6cY7nkbi7r7QRbEdA6P5YCW7QARL1+D9ohKbzmQ5VHvTo3Lv7MSrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3lSZomt;
	arc=none smtp.remote-ip=91.218.175.7
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026DE606A321
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 11:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3lSZomt
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BGH6/OL71AcpnkBJHvnpfqnOWURSrmvd+NSkoBmiMsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797335564; v=1; x=1797940364;
 b=J3lSZomt49LamIiqom/qSMGvPKU8Hk+6c6DsUdNkDEajGTk6bzCqrzeyoX2wkLFLMf2FiKtk
 WY3j5NJskReXQXB0d18ye28XPYQcUAV4S/Z8nH9actrvUoVoCz3ITEQOGHFk+DaPf0084IFVeAU
 uTxZ+Jlf3V/gc2Yzlbg5ASiw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f504dd08898d9a76;
	Tue, 15 Dec 2026 11:52:44 +0000
X-Mizu-Trace-ID: f504dd08898d9a76
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 4/4] mm/shrinker: charge the XArray nodes of the
 per-memcg shrinker units
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 19:52:29 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <754D5402-C1B0-49CD-B654-FB4E3547EF0E@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> The per-memcg shrinker units are charged, but most XArray nodes that
> hold them are not. shrinker_units has no XA_FLAGS_ACCOUNT, so a node
> allocated under the XArray lock gets no __GFP_ACCOUNT, and it lives
> as long as the memcg.
>=20
> Set XA_FLAGS_ACCOUNT for non-root memcgs, as "mm: list_lru: charge
> per-memcg lists and XArray nodes" [1] does for lru->xa.
>=20
> The root memcg stays uncharged: whatever task allocates a shrinker
> installs the root's units, and would pay for the root's nodes.
>=20
> Link: =
https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org [1]
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
> ---
> mm/memcontrol.c | 9 ++++++---
> 1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index e3bb4dfb304fa..1fbc7a746576f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4240,7 +4240,8 @@ static void free_mem_cgroup_per_node_info(struct =
mem_cgroup_per_node *pn)
> 	kfree(pn);
> }
>=20
> -static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node)
> +static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node,
> +					   bool root)
> {
> 	struct mem_cgroup_per_node *pn;
>=20
> @@ -4262,7 +4263,9 @@ static bool =
alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
> 	INIT_LIST_HEAD(&pn->objcg_list);
>=20
> 	lruvec_init(&pn->lruvec);
> -	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
> +	/* Any task allocating a shrinker installs root's units: no =
charge. */
> +	xa_init_flags(&pn->shrinker_units, root ? XA_FLAGS_LOCK_IRQ :
> +		      XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);

I'd like to rewrite it to:

gfp_t xa_flags =3D XA_FLAGS_LOCK_IRQ;

/*
 * The root memcg's units are installed by whichever task allocates
 * a shrinker.  Charging its XArray nodes would charge that task's
 * memcg for memory that lives as long as the root memcg.
 */
if (!root)
        xa_flags |=3D XA_FLAGS_ACCOUNT;
xa_init_flags(&pn->shrinker_units, xa_flags);

It's clear to me.

Thanks,
Muchun

> 	pn->memcg =3D memcg;
>=20
> 	memcg->nodeinfo[node] =3D pn;
> @@ -4340,7 +4343,7 @@ static struct mem_cgroup =
*mem_cgroup_alloc(struct mem_cgroup *parent)
> 	}
>=20
> 	for_each_node(node)
> -		if (!alloc_mem_cgroup_per_node_info(memcg, node))
> +		if (!alloc_mem_cgroup_per_node_info(memcg, node, =
!parent))
> 			goto fail;
>=20
> 	if (memcg_wb_domain_init(memcg, GFP_KERNEL))
>=20
> --=20
> 2.43.0
>=20

