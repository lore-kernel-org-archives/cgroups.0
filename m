Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713285;
	b=arPjWAsKYkPijhAO4YDJ9eaO4O7Z4AkkUzLTMZhZncXpgmuTEm0DFM5W2beVfGYxjXQY
	 QLGNYnhVE0tDJCkR+xvkeyKwqwsboC7Ay+4c0bEFcPX22xBXMik1ZpsbQxyHNMnEC/zmH
	 JU5lHv7N2zcCL0lBvPx9zMsG5QMS0iA+o3GB6a3dOy/dfvlbLga2CJBmgFIKY/lxdzOy2
	 vyy6w3nmlJyixpMT6d7KFrY77zKJPtkZo8SnO9YrUTEW7vbzvYhkE1ea/wZvmovbowyW3
	 o5Ap74sd0GB7Sfsydb+uvpcA04nrrLAXXhgvUMqJtEI3Ar/2rrhBRSTdIu7U7+vASFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
	b=3pn8bSukJCPXEM3GMgP4C6cfkGwyKKjCU2FuqFASYOYeLXE3EpB84EoRwHRL2NR1JQUw
	 IfzP7EStMX8BbYI7ZgNpQxmje4YTjDF5Heu9peo8+MnV9JA0TVi/Db0tydWivLITqXYCm
	 MRxvMv5XVHWkKEx0IoNP/l7tNn3EdI4VWIHMi84Lti5CvXIWDQkSqAsWW2WIIRBxK/5Yf
	 vkrwZKhwXbtJu3cEnH+i0Gu/4bdu4lTieO/Wr06qRJY+pbdzLcxqinf4SaLCmJ7df2Kaz
	 wRbNzK0nsjgEDa/B7J9yhQ24mQGFfjyBPvYkt5I8Arrt31d7SIipYuiTIMXD04OTKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUvAHZUb;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96EE606A333
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 20:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUvAHZUb
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so638976085a.0
        for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 12:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797713284; x=1798318084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
        b=eUvAHZUb10b0fBBblKypEfSZZVuojDrSXvqBR1vEG8RaQxRiJwZm/MXdyCP9gyMpGU
         toDu0JQY3qyX4X57rgzgF0l0PDQNt775PEnCQiB8xDESYp38cL2tcYnkqriN/LwdQcPo
         jr6okr0Yu9EWO9W07y1Rarh/D9pQemcflSyIZ/yRsLtApbpCQSARmD6veX/ddVzcMZ/C
         D6EZ63w3kHmSJAiePl0eTOlvAD0d6aQY4UK16w274kL+zZYCPvxLBobblU3iuM5We98j
         /tq+7jdCmNMudMa7JJiEUT6fdJd2gktkQrh1z77H3Ym4LxUEUPIazkElTpY2z6WDJ/jm
         Gzvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713284; x=1798318084;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
        b=OttC5gNUnwMv5OzDxcvTzmh3QGhP+7euB/3Em+HP4sUt1wOwdTMUCLVA/f2T3PUoZ4
         2XKTns2GQhf2MKhW8u8B+o+4URRMG6n0ZC0PWpkXP9uHRGQCBMhOq5lIxYueReY9FIaK
         tjWPF59gfkIiTJe1G//s/IPm7pX0BkOr+b9hMk7Rc7Q3sO5hb9gXmDRQOjVW3448L1HJ
         snr/OKVIpr7ajMbfU8kcIcaR9hzeQDYTVhKKNDkkrL3nGdY7lw/7ne8GdiYczxH66ZeA
         P9kn7aHZpKCDx52VjaQkHvfACu/Rcr93662J/JbF0vizM/fBL2UIqbgiufZTpwBpir9+
         Ug4g==
X-Forwarded-Encrypted: i=1; AL+hErFshfBnnBWwtLwL1nUAJEWk3y52pRc0Rsl4/he8xb7XMw4wjczmyeCv62fRWWqyyqiXjOHc04zy@vger.kernel.org
X-Gm-Message-State: AB4q+uGcZksbViQbebXCsuLL8VmcRw1hTpDRRDdwQWhoesrghvglpyO0
	tujct9c/LuxZWdyt8p45FG0pW5RKP5CHHiM6wLA5LHdggra8YCOOJaoVE8OtFpgo3B5SvXTpEXA
	ujfEGpx5f/w==
X-Received: from qkip16.prod.google.com ([2002:a05:620a:22f0:b0:94b:5166:8327])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6301:20b0:93c:6534:d04d
 with SMTP id af79cd13be357-951ddbabed6mr326274585a.35.1797713283460; Sat, 19
 Dec 2026 12:48:03 -0800 (PST)
Date: Sat, 19 Dec 2026 15:48:02 -0500
In-Reply-To: <179746647810.3147.4254481929577127743@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org>
Message-ID: <willemb.256c4de5afa9@google.com>
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the
 netns memory cgroup
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, flashhhhha@gmail.com
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	davem@davemloft.net, dsahern@kernel.org, idosch@nvidia.com, 
	willemb@google.com, horms@kernel.org, fw@strlen.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	muchun.song@linux.dev, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] Legitimate fragmented traffic can be dropped when the netns
>   memcg is at memory.max only because of reclaimable page cache.
> - [Medium] Any host that can send packets to a netns, including remote
>   hosts, can now put unreclaimable memory into a memcg that does not=E2=
=80=A6
> - [Low] Drops caused by the new memcg limit are indistinguishable from
>   malformed-datagram failures.
>=20
> --
>=20
> inet: frags: charge reassembly queues to the netns memory cgroup
>=20
> This patch charges the memory held by IP fragment reassembly queues
> (fqdir->mem) to the memory cgroup of struct net, and keeps an obj_cgroup
> reference in the fqdir. New queues and queued fragments are charged with
> GFP_NOWAIT and dropped when the charge fails. Memory added during
> reassembly is force charged with GFP_ATOMIC.
>=20
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f809ba8b5f7d2..cd1a25abcd4fc 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
>=20
> [ ... ]
>=20
> > @@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] =3D {
> >  };
> >  EXPORT_SYMBOL(ip_frag_ecn_table);
> > =20
> > +#ifdef CONFIG_MEMCG
> > +/* Queued fragments are orphaned, and might have been sent by someone =
else.
> > + * Charge the memory of the queues of a netns to the memory cgroup whi=
ch
> > + * struct net is charged to, i.e. the one of the task which created th=
e
> > + * netns, so that raising the per netns limits does not let the netns =
use
> > + * memory outside of this cgroup. Do not use the current task: fqdir_i=
nit()
> > + * also runs when a module registers its pernet operations, for all th=
e
> > + * existing netns, in the context of the task loading the module.
> > + */
> > +static void fqdir_memcg_init(struct fqdir *fqdir)
> > +{
> > +	struct obj_cgroup *objcg =3D NULL;
> > +	struct mem_cgroup *memcg, *old;
> > +
> > +	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
> > +		return;
> > +
> > +	rcu_read_lock();
> > +	memcg =3D mem_cgroup_from_virt(fqdir->net);
>=20
> [Severity: Medium]
> Can remote senders now put unreclaimable memory into a cgroup that has
> nothing to do with them?
>=20
> struct net comes from net_cachep, which net_ns_init() creates with
> SLAB_ACCOUNT. That means this lookup returns the cgroup of whichever task
> created the netns:
>=20
> net/core/net_namespace.c:net_ns_init() {
>     ...
> 	net_cachep =3D kmem_cache_create("net_namespace", sizeof(struct net),
> 					SMP_CACHE_BYTES,
> 					SLAB_PANIC|SLAB_ACCOUNT, NULL);
>     ...
> }
>=20
> Every queue created in inet_frag_alloc() and every fragment linked in
> inet_frag_queue_insert() is then charged to that objcg. Both happen only
> because packets were received. The only bounds are fqdir->high_thresh
> (4 MiB per fqdir by default, unbounded if the userns owner raises it) and
> a reassembly timeout that the sender can keep refreshing.
>=20
> In the usual case, a flood of incomplete fragments can hold up to the sum
> of high_thresh over ipv4, ipv6 and nf_conntrack ipv6 inside the
> container's budget. This memory has no shrinker. The container's own
> GFP_KERNEL allocations then have to reclaim other memory or hit memcg OOM=
.
>=20
> Some runtime daemons create the pod netns from their own process (for
> example a CRI runtime). In that case the queues of every tenant are
> charged to the daemon's cgroup, e.g. containerd.service. Before this patc=
h
> that memory was not charged to any memcg.
>=20
> If that cgroup or one of its ancestors is limited (for example by an
> enforced system-reserved), could traffic to many pods push the daemon
> into reclaim or memcg OOM?
>=20
> The commit message says:
>=20
>     When a daemon creates the netns on behalf of a container, the queues
>     are charged to the daemon's cgroup, as struct net already is.
>=20
> struct net and the other per-netns objects are bounded and cannot be
> grown remotely, but fragment memory can. Should the commit message
> mention this difference?
>=20
> > +	for (; memcg && !mem_cgroup_is_root(memcg);
> > +	     memcg =3D parent_mem_cgroup(memcg)) {
>=20
> [ ... ]
>=20
> > @@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(str=
uct fqdir *fqdir,
> >  {
> >  	struct inet_frag_queue *q;
> > =20
> > +	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
> > +		return NULL;
> > +
>=20
> [Severity: Medium]
> Can this drop legitimate fragmented traffic when the cgroup is at
> memory.max only because of reclaimable page cache?
>=20
> GFP_NOWAIT has neither __GFP_DIRECT_RECLAIM nor __GFP_HIGH. Once
> page_counter_try_charge() fails, try_charge_memcg() goes straight to
> nomem and returns -ENOMEM. It does no reclaim and queues no async
> reclaim:
>=20
> mm/memcontrol.c:try_charge_memcg() {
>     ...
> 	if (!gfpflags_allow_blocking(gfp_mask))
> 		goto nomem;
>     ...
> nomem:
> 	...
> 	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
> 		ret =3D -ENOMEM;
> 		goto out;
> 	}
>     ...
> }
>=20
> A container doing file IO usually sits at memory.max, full of reclaimable
> page cache. For such a container, the queue charge here and the
> per-fragment charges in inet_frag_queue_insert() only succeed when
> consume_obj_stock() or consume_stock() find bytes or pages already in the
> receiving CPU's per-cpu stock. Otherwise the queue is not created, or the
> fragment gets IPFRAG_NOMEM, and the datagram is lost.
>=20
> Whether that happens depends on which CPU last charged the memcg, on
> RSS/RPS spreading, and on other memcgs evicting the stock.
>=20
> The notes below the --- say that refusing the charges at memory.max
> dropped 5-10% of the datagrams in this same page cache case. The "no
> loss" result reported for that case seems to depend on the per-cpu stock
> leakage, which the commit message only describes as weaker enforcement.
>=20
> The existing socket code behaves differently. mem_cgroup_sk_charge() uses
> gfp_memcg_charge():
>=20
> include/net/sock.h:gfp_memcg_charge() {
> 	return in_softirq() ? GFP_ATOMIC : GFP_KERNEL;
> }
>=20
> In softirq, socket RX memory is force charged and pressure is applied
> afterwards. The packet is not refused.
>=20
> Should the commit message at least say that containers at memory.max can
> lose fragmented UDP, DNS or tunnel traffic this way?
>=20
> >  	q =3D kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
> > -	if (!q)
> > +	if (!q) {
>=20
> [ ... ]
>=20
> > @@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue=
 *q, struct sk_buff *skb,
> >  	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
> >  	 * queue/fragments kept for later reassembly).
> >  	 */
> > -	if (!last)
> > +	if (!last) {
> > +		if (!frag_memcg_charge_skb(q, skb))
> > +			return IPFRAG_NOMEM;
>=20
> [Severity: Low]
> Can drops caused by the new memcg limit be told apart from drops of
> malformed datagrams?
>=20
> ip_frag_queue() only special-cases IPFRAG_DUP. IPFRAG_NOMEM therefore
> falls through to discard_qp, and the skb is freed with the default
> SKB_DROP_REASON_NOT_SPECIFIED. Overlap, too-big and mixed-secpath errors
> get the same reason:
>=20
> net/ipv4/ip_fragment.c:ip_frag_queue() {
>     ...
> insert_error:
> 	if (err =3D=3D IPFRAG_DUP) {
> 		SKB_DR_SET(reason, DUP_FRAG);
> 		err =3D -EINVAL;
> 		goto err;
> 	}
> 	...
> discard_qp:
> 	inet_frag_kill(&qp->q, refs);
> 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
> err:
> 	kfree_skb_reason(skb, reason);
>     ...
> }
>=20
> ip6_frag_queue() in net/ipv6/reassembly.c follows the same pattern.
>=20
> The new-queue path has the same gap. When frag_memcg_charge() fails in
> inet_frag_alloc(), inet_frag_create() returns NULL without setting
> *reason, and ip_defrag() frees the skb as NOT_SPECIFIED.
>=20
> Killing the queue on IPFRAG_NOMEM is described in the commit message, and
> nf_ct_frag6_queue() does the same. lowpan_frag_queue() only frees the skb
> for all insertion errors, and that predates this patch. What remains is
> the drop reason.
>=20
> The existing per-netns limit in inet_frag_find() reports
> SKB_DROP_REASON_FRAG_MEM_LIMIT. Could the memcg failures use that reason,
> or a new one?
>=20
> >  		fragrun_create(q, skb);  /* First fragment. */
> > -	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
> > +	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
>=20
> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261213081138.2237272-1-flashhhhha%40gmail.com

Both medium points look valid.

The series also does not apply to net-next currently.

Please address or respond to these medium comments and rebase.

pw-bot: cr
