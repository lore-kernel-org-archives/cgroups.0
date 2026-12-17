Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524736;
	b=B8Ff/wS6wxhtWHqs44RM0EXvSuLt6gzuyXgtu6w54E56iXXY/vyGk7ReKIYv+1b8+1eF
	 Wo4D0vk2nhdv6ULIaJEqD5GJD9mkPAuqGjwQhRAZWv7ChvD3kyq++hd4eIuTOB/CRTKo1
	 DmS9+5hwAsLl6sQ0rEvKczz/80uEreqoUEK8gp0ih9qSJRQA2XVUd5nnMNHhN5OXdyhRz
	 ZVVEAuecKTFifR901pB5InA+r0BT95dPJOB8FWqyoM1Gp7SWVSXcCLyMCPIPmtjXo600R
	 yMvZNrcBCx4E/7FPsqHOGwtS6rm8kqMxt+3qN61ZO7Ojf8CHp/axhjxxJL/y9EOkgRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
	b=cYZe5KKZpeuHe3J0PLSeCn/+dHHeKydL8OYlX1W9oN1IHbwA0DRkTblul0ffpm9QUXjE
	 +JK2sPC+bEqa7PogQPcgn7GlO4xDKBh32zwrYlRdkvy0++XJKFGTQZT6YcBrYJnqhvf33
	 jmx+i3wYUWIEmaDtZxq6mOFs3wCqQbW0g4gF65YiQiZVvUwmC2iYcpXiJK8hqMA0ynFiR
	 mhGD5NdhuGaUt1TkTrk81VSSB0ItrzyUUsS4jqG9pevMBzGbQDObTvcDhPRVgJ2jGiSB1
	 xDPP17riDIoHgy2zuP/mG7GKHELGlZ9msqGOA9EOSqI17WXecIchTsrHyV7COnL86SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0Mbt643;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E707606A32D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 16:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E707606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0Mbt643
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso896560a91.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 08:25:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524735; cv=none;
        d=google.com; s=arc-20260327;
        b=FMbAgbinTGXF6CXgTWu3kPUeNYJIEGU0PTZerY5aordFd9Fu+bStxdj2t9uEfI6Fd7
         Ovg7ZmZhHTDRhVaTjd8H596QuyxSSO3/ddLkIQOq/OKoP0h69DhikvUgjRkjHT3yNP+h
         rNnWxWiLuZ8Ag9p0ARoa0eNRT7M27jJBw3tjk32bJl0Yh6OApKNslSA8QNXO4+RfHpzi
         yrvgXxaAwU96cud8TOl7XPoEDUhKrlhvHynNjZk9cMdkIj5dlZwwjwokzxVwD4RPDJPc
         zNf/qitc4vNGuZStqQJeHIRl8iNzLKGmbyvaXHJNDs2S2+517h6aYOI0mTtJO9MhgaVS
         aVyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        fh=UJw2I0CXXQQsQ4rCcHEoe20scQsNUJO94yY9ufSgQ4A=;
        b=XN1C1327PKxjm7mjr2GoE3BYAd9ySVcd8r39t4JKTPXXQ9vno+FGcSnTDhfEQ1czg8
         4oZe6WF7sOZgcLK3QUP2QxISn4I2Tp1A+BDBu9u5m+BPgq8eYV9vNyKulKWP5R7hYm8l
         bQiI2vZs++hN75/uNn9f1MMLtICrH5sXElvd+/T4Vc+FMOapd3zmwKmcTY35YxBpq7zY
         HIE65DJwFCAhC7jEc3H4akzIeoIdcb6XsHE9CAPUgrrj8Xefc/k+867y3A0z1IRjF29w
         qEyep3gTCUPAMzT2SCrnXxYG0/ogiGH45AaS5ubPSKL5lhKnXVxMWPCjBR6H3xySv+yt
         OEdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524735; x=1798129535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=W0Mbt643afFZgkaAfaWteeRrMEYgrb6tVjNB30w40Q4M+TR6MB6OqqPXYsmKfAU64F
         QBwCcSsYRsLv/94uUBTHkCvfHKuK/NG+EdD8Oq8JQhocdLVGA5XXSA5mL7nnrJt9X7I6
         u1AJbhUUH4kevNAJNQUYexO+xr44nP8+xp0qfvVYANOFEroFw+bN3zMD+K9HKBMBYEBa
         yOh9h8XFfwEaYSareAtYzuvUy093S8I1co8eBnUyd7JPSYO7yARjPmWUOfVAwR/tfxe7
         3Yy6F/Zlfv93Zs5FVIQ6B7IgIF8PmIFNrIfPUx2OZMfYfXKAHM0p22gFP5Fn5Q/uibtH
         YTBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524735; x=1798129535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=mya7wDA5pCNOUpcWcH9PpCDfiYJMW8d3pmb7iu2qGGKOifO49UOQNxHDSuEvqH83GH
         13PDHOgCDHgNYL+Zpf52UXgt0ZtMsJFRltFAsSiI1H1EryaMec/C/iF8Y72ZXFObHIWZ
         iQqldZ142ju5VCX44kKNDLmU3G9g4Hbr3hLpmu1ewixF1y+pfsuyYjRrlNPV8onyY+lJ
         GQqq88mlxxxgYYYvda63qQhtBKTuMkYVXIWxJDphx9QZtalrIk+mgj+swoFk8iRYF32N
         3VIGcf1ZEBkq/pcgXeSXwIsyrkB/3z+Jyl1r6w9luTK0WKml5bGaKRf7KoXa5cW7pNuo
         qPIQ==
X-Forwarded-Encrypted: i=1; AL+hErGLh1ouoZd2fNPPSNluT4VfZatW/Namw/GIO9FAFAvUH9wtqNDFcYKuMnQwd6iEWUIrcuTAonBA@vger.kernel.org
X-Gm-Message-State: AB4q+uH9rXWYdWBV/3KOt95qQZQnTR9vCrIu49WzpaBPPEkj3lL9uqzA
	ZXJwv36q76ZU5EAA98RvsWoD0dMX6fXPK893go0aTVJT5pJuRoTfE4qWuGlnqSIOaeLrVxyC8PB
	/KbMu3b1NKJCZoCo0vLQu/CyBiIbyxoc=
X-Gm-Gg: AZFdTZdpdNKk2D9TfvgkYzncXWXZ/m+yG6zZNsExpwtzSYQe/CGC/zWv3hKM4gutAn8
	RCDr8WUN8DTHAUDRORgO9trj/gJYaIvuzobuL52DHDSASTsMHNt4SkQP4I73suCaOrDN1cL5hg8
	gHteOhfWiH5vBkemhui3P941YeDURxLN8AfMDTc2rtv0gURztxQU6vgf7FlBJO4s47Ydo4YKTno
	gUFSKCpdYjRZqnddsx8NBGLgn6mTCWX7Nc5IuiRro8HqaWpHLXI4JpAeJf+whhdXlVr5+6gLlyq
	F52JbiqsNOdByWIW9qMftAy/VzPAPXDRB69hZ2+cFhOsoMzuYTQePsQM9nZNu9xIGQvI+ZtgW2E
	0wGOw94hMoh0myl+zefxVjCSyx7W9yZv2MOfMNARXtXLCpaIce6vwBakUZAaA3zfGYDKiRMwYPl
	uzhOOrdM07oSU0GA==
X-Received: by 2002:a17:90b:2244:b0:3b4:1d3e:3d5b with SMTP id
 98e67ed59e1d1-3b95e5a44abmr2689184a91.28.1797524735230; Thu, 17 Dec 2026
 08:25:35 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 18 Dec 2026 00:24:53 +0800
X-Gm-Features: Aa3M54qPvHksmQ4xUox2lkujZe8fZx1THhGE0oXWQGXcfKgTuO_jSSw_tb3gysc
Message-ID: <CAMgjq7ATPFh4JNKEj0axiP_kUjbXuthDG5H34agoQEV9ngejQg@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Nhat Pham <nphamcs@gmail.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  include/linux/mmdebug.h |  6 ------
>  lib/Kconfig.debug       |  3 ---
>  mm/memcontrol-v1.c      | 13 ++++++-------
>  mm/swap_state.c         |  3 +--
>  mm/vmscan.c             |  6 +++---
>  5 files changed, 10 insertions(+), 21 deletions(-)
>
> diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
> index ab60ffba08f5..dcfb20564bce 100644
> --- a/include/linux/mmdebug.h
> +++ b/include/linux/mmdebug.h
> @@ -142,12 +142,6 @@ void vma_iter_dump_tree(const struct vma_iterator *v=
mi);
>  #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
>  #endif /* CONFIG_DEBUG_VM */
>
> -#ifdef CONFIG_DEBUG_VM_IRQSOFF
> -#define VM_WARN_ON_IRQS_ENABLED() WARN_ON_ONCE(!irqs_disabled())
> -#else
> -#define VM_WARN_ON_IRQS_ENABLED() do { } while (0)
> -#endif
> -
>  #ifdef CONFIG_DEBUG_VIRTUAL
>  #define VIRTUAL_BUG_ON(cond) BUG_ON(cond)
>  #else
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a..f63c89ee7d95 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -871,9 +871,6 @@ config DEBUG_VFS
>
>           If unsure, say N.
>
> -config DEBUG_VM_IRQSOFF
> -       def_bool DEBUG_VM && !PREEMPT_RT
> -
>  config DEBUG_VM
>         bool "Debug VM"
>         depends on DEBUG_KERNEL
> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f286888507..70d54c712a47 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -264,7 +264,7 @@ void memcg1_commit_charge(struct folio *folio, struct=
 mem_cgroup *memcg)
>   * folio->swap.
>   *
>   * Context: folio must be isolated, unmapped, locked and is just about t=
o
> - * be freed, and caller must disable IRQs and hold the swap cluster lock=
.
> + * be freed, and caller must hold the swap cluster lock.
>   */
>  void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
>  {
> @@ -272,6 +272,7 @@ void __memcg1_swapout(struct folio *folio, struct swa=
p_cluster_info *ci)
>         struct obj_cgroup *objcg;
>         unsigned int nr_entries;
>         unsigned short private_id;
> +       unsigned long flags;
>
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> @@ -314,15 +315,13 @@ void __memcg1_swapout(struct folio *folio, struct s=
wap_cluster_info *ci)
>         }
>
>         /*
> -        * The caller must hold the swap cluster lock with IRQ off. It is
> -        * important here to have the interrupts disabled because it is t=
he
> -        * only synchronisation we have for updating the per-CPU variable=
s.
> +        * The uncharge path can update the per-CPU event counters from I=
RQ
> +        * context, so disable IRQs while updating them here.
>          */
> -       preempt_disable_nested();
> -       VM_WARN_ON_IRQS_ENABLED();
> +       local_irq_save(flags);
>         memcg1_charge_statistics(memcg, -folio_nr_pages(folio));
> -       preempt_enable_nested();
>         memcg1_check_events(memcg);
> +       local_irq_restore(flags);
>
>         rcu_read_unlock();
>         obj_cgroup_put(objcg);
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 886b58bea86b..3ab1a2e5d8b5 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -328,8 +328,7 @@ static void __swap_cache_do_del_folio(struct swap_clu=
ster_info *ci,
>   *
>   * Context: Caller must ensure the folio is locked and in the swap cache
>   * using the index of @entry, and lock the cluster that holds the entrie=
s.
> - * If @swapout is set, the folio should be in reclaim path and IRQs
> - * should be disabled.
> + * If @swapout is set, the folio should be in reclaim path.
>   */
>  void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *=
folio,
>                             swp_entry_t entry, void *shadow, bool swapout=
)
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f3..a395d4c4f061 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -649,7 +649,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>         BUG_ON(mapping !=3D folio_mapping(folio));
>
>         if (folio_test_swapcache(folio)) {
> -               ci =3D swap_cluster_get_and_lock_irq(folio);
> +               ci =3D swap_cluster_get_and_lock(folio);
>         } else {
>                 spin_lock(&mapping->host->i_lock);
>                 xa_lock_irq(&mapping->i_pages);
> @@ -695,7 +695,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>                 if (reclaimed && !mapping_exiting(mapping))
>                         shadow =3D workingset_eviction(folio, target_memc=
g);
>                 __swap_cache_del_folio(ci, folio, swap, shadow, true);
> -               swap_cluster_unlock_irq(ci);
> +               swap_cluster_unlock(ci);

Thanks!

Reviewed-by: Kairui Song <kasong@tencent.com>
