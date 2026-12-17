Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475427;
	b=PyotOFK4PdiXfoBs7YGxd0dBpeqTRyVM0YQcfU06tMYUojxGlSFjrFlBXr2u5iUjDUhp
	 Zsuv7hcYAE1PIColmit0/J4z0jnDjgBEFACbb8QCVtGqSl2QCkTeBWhUieZxbgKoMaEWI
	 DMWthGRFxZ0V2Ift4li9GIklzqhCy/ncybzDiuPm3DgQiA2IBNjCoTv+QTzFhsvVjVFOi
	 opKdgW//P6dFwH+ShPpIXzY/krSMNIvzfjqlFW4UhsOiSDnMEOHJoliFzm6Fl30iiwgOr
	 vNQaAFrnD4rS1QdEupPxHNc5y1KRSK9gmaYM987m7C0hCYRUg4dWyD+TGEyOTT+bS8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
	b=2a/G2xC5G+lufhfD6Qdea1S37SsHgP0hCJeVONAPrc/PddPhquiBSg6iqkwatHWZx+tn
	 bXeU6rMEHxZVo5oYxTeiSq4HxIyb50s3dirsqi4GqBGLvGq9L0lcheJonbGBKlm6EKfHE
	 TNpTgyWGXLUsa82tj0JXWwoAl0FJ8Rv+EPeub0Vlhqz+72dV8q9xHlU2U8jq2gjsuXHNP
	 SYsQLuanffeOcvRWLiO5FL3/Yehpp2Tt2z3zkvcKZZoY9VlXavs0I4RrlxbIbZTY9GK+G
	 pWyO8twuJAKjrLcp55JQ5v5elTRcWQn81sD4/+Vt2NL/AnMQGJYpbi4vYPKz++GDlYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiKOxx92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4B8606A320
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiKOxx92
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so99285f8f.3
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475424; cv=none;
        d=google.com; s=arc-20260327;
        b=sGCNOzlv4QcQ8OL2Uy6pArBL8gSpWu6fy2Bgzc0nyWnuh15QRslonR+lzmFaWbBv7D
         8paLzrHIWnnEQYXDo86nIb6p0S9IFUX1lUUKosGXY953E5SRlwA4ZS0vKAgXzquR4Ibu
         NlLxjJ/0qz/n0QIQQUdzCzmmUSueFH2nw35ppeupDFFdw7SD78A1oghtSyL232LvVvlQ
         HjpDY2HJddPn7St3tDKs9+lWDtHk/xWNSDCtlGx8+ZaU1PeQTUblBuBAlcwTXsNbTfAw
         T2kHNlAXS+1X4SQdevsPYqC6UkhlIW2BYo3Yx7mNqHRyN2FLxe3lDOZgmoWQ4zW50fmy
         Lr+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        fh=T5DFOFWY7weCogRaDiPOMJl7GwNvIpgT3yihbzouU4Y=;
        b=Zf7m9sSlJGkgN0Wjk0h57befDp0p/muQGN+YhY4acAskfw8acjuQMwj9679HHmyGcS
         ATFdVntRT8G3ablWuGFfRFqPSEp5O9KV2RnWeoz71Ay6kgumD93yEsC9Rdc07wlA1SNM
         DjAtJuo/QmAxpiQuOoQNWAEVjHhXIeEF5iY1E5rVxsvRgPriOZd4kIYD7+JpuibAKdUF
         tg0jm2+3n9cszsu0fbCWO2wbieQsSqRLUJIBAHzEbuIFt1RQu6Fa72X0iqZ4SJK+ddBL
         O7534G3R+tqHerY9MvNGfKYKT1FUZFiE/VUksk+KPYPNqTzK5b1mcMm6jtkqJKz6lPeS
         nYIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475424; x=1798080224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=NiKOxx92eYiPDS18IYkRD9+GQ7KN/UTg7IK/dXg1ZeM5wxHsy5H8wN6djD0C5C59VA
         K1AmiX1c9Z1iywBLkfs0TwMuUHkfqKX39o7DckkHRjX5KZLzbclmNMgHzxmV8/62S8ll
         nZr2aaqcZv835i6L/iUz/Tj/Uxgm3j9hseAaICatJlE0wPGrCiOBw2PasuRRQE7wlu66
         lz0gN8oGHAxZn6qG8WL1TK3p2HPFGr8VT85dTZXUMV+lSWDKrjOmdJpL4EC3mNJN9FUe
         Ve2X/wZ8sANgH8c6ExOJf0D/2WnRODCUTAmlSxJClIz0FzOPkuSo6WTeNarWvjT2/lDL
         sBEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475424; x=1798080224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=mDCqsSP2HdQfLkCSUOh0qGXnjGt/nor7UrBcGyEoS5VzNdHmwCXnyRrQolA0VtzC82
         wMzL1wE6QCp2HBiHjmjDiN2Dxq3LL9E6ojPlgnsyNKUS58/dZlfXbTlZm+xrj2muaKz1
         1aZxcm+13bZZUFnI8DLGYPkefbbesgvVn0UILCWT+zy5IZEcsynhYd3iJllycJSok8RS
         LHtskcvx7PROVaz+qfx8FDRvUUe0RmOhEZi0jBGBcrHIAraDyU8mTDTEIiqvSr2sgzFj
         f2LI9ql0BUCHJ6R7X+WkG6yIOQlOx8Q1YPdTpI+6VYhPbHaUdi8ZzTs6aGPhKW7oQ780
         unYg==
X-Forwarded-Encrypted: i=1; AL+hErH98YsnqBHMEfYgiVCN7GCTE/6wUUqguJykfoM5ScirG2JkXLrcR7D4dLofnLR1p9gZnKF0C2MG@vger.kernel.org
X-Gm-Message-State: AB4q+uFNpaWtIB5bFs9/PG4ws8nYabOjZa5cZXFKrrMxn19+WsxanWW7
	YPxXrJY3x5yMGG1e/LioHR5UaboKsyposA3ZHzUnrUbT3X4w3BFznlq60NE0aisLxIQup9IPZw7
	ZMZyD586KL0q9MHo00ysekEmAabk+OQg=
X-Gm-Gg: AZFdTZe2319kcmeyTXsvDIA56LbX2RAsiWwgpRSJRrr0Q5nMch96ymNexBLQmTdQDQ0
	j5dAyaCQ9bFwm6nO1R6BhGf8FOTa2+FYq9lh5fHB6w7E025T0jNaVISDtvFWuHnnGniUohTzSCC
	P9/2PSHF7D532tZrQzszmkego0DdZpwfRLqOykOfIvJhqN7yBlzkrQPX52iHvsg1TGmiKeHJ52w
	ncXlpCx0ebPM/nGoWOV/yBvetcMmel4GmJyg6Fex6iR3L/kUR6CAnkN/ZKPYzXZEID0Lwv/vNTk
	O7gENAa8wcBXUGk84j3rr1f7BOj1NtkrlTMW/8desNYx5KhVM0EJxHTREuQOj3H68wlF9NNu5Kn
	Ys4OqIJXuc4Tr9+snxB69sizGL+dPFAZzQhreTb8JcWApu48W+Mc41bRUjlyRFx2pK1aD5x3TkR
	49YlLWIELfCg+1blPR72HuYRwb/FPrnWD5ZRitwiWO/0KURpd4YlRi11TMWftP2AoNrv61xJ7WK
	Ck=
X-Received: by 2002:a05:6000:4284:b0:4a7:8406:1e91 with SMTP id
 ffacd0b85a97d-4ec1cfe6046mr759086f8f.30.1797475424379; Wed, 16 Dec 2026
 18:43:44 -0800 (PST)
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
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:43:32 +0700
X-Gm-Features: Aa3M54p0qnfXwNOrOeWpXY-f5XHfNhq9DIi47jsnL6AnthBMJC1q6Zzoj2_vFLc
Message-ID: <CAKEwX=M9N5kUBDkA+Egm-GovSvXUJr=Zv+q53N836p9K_OrDEQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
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

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
