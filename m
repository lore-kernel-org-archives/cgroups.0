Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477738;
	b=QBcMgH6wpUsNP9r/ezWFmgp8ckdKOe6Xz9JtBF2oNDqXPaXvbvEII906KHeAUbDw/gYS
	 xIq+nxzbnJfi3rPuWRxk6cde062Fxojo14BsWsPtbYbIjXiS83DyV8+sI/N115qBNmzA9
	 ZjKcMYEu68HWh4cH+pSdciSn7yAfusXsMp3kU736xNz/NEJMf1MAKdXkx6tow2i9aHOGI
	 byZx3tDX9YTXfCsCgPLSBpuvYLPa0Tzes/Agqpj/dcZ5T9IxriIH+1gnSfLlJhfihJlI3
	 ICB1q/nxkMIqD/XzUveb5o+msdNCBpcUZUPKaNXi38gu6wngLgqaM62HFKye1pUFK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=mY5PaYBqeYLyJ+LizluOjBJBhNJVWGA5aBneNoewaOY=;
	b=zQqmztVbajY81f/raeA2tcwvaWxqJrkRyCCllVz6XYBj0FrY1YM86m2kcKfCKf2X01ai
	 5pjPm1G87U7R+sfZ3PFsYJc3LAXpb/Kgysjqsaf0q58DK02W7xrighqqZX6Ax1x9VGSEK
	 0AAf0tkGJRl8THkpqWTGeysfVyeMz8WGiZ129VFF+/f1d7XDRgkvLb15yta+UpJl3F+hd
	 BD6rTXzr+9bfVtJwjqd8Ds9Rvbvc446JO1U/QLKOYbN2zV+9prl01+JkCnw5oKMRC65NJ
	 VmdivCHnOKJk8kTenbo3NhwFKTFFgCQugZetaXWNCd3EmgVhI7bgPCF0S68wb2Cwdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="u/r9+suA";
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C6C606A321
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C6C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u/r9+suA
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mY5PaYBqeYLyJ+LizluOjBJBhNJVWGA5aBneNoewaOY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797477736; v=1; x=1798082536;
 b=u/r9+suAIxVUJbPW3r10RWvbA4R/gqwVC6D/tcLs23Cft0jIsAhAgeG9D10xOxcGoCx0Ics9
 gUXN9YmnmCOk/UYGYyGfopIOd/w2DbLEIw2E1++/34wrL7MfaGQRO0Rhw+JeknY2oB5XGuxY7To
 0jxtTryvLELu1qWaGSdPcVPI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3669f31fad242c52;
	Thu, 17 Dec 2026 03:22:15 +0000
X-Mizu-Trace-ID: 3669f31fad242c52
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
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in
 __remove_mapping()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
Date: Thu, 17 Dec 2026 11:21:56 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 Nhat Pham <nphamcs@gmail.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-rt-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Meta kernel team <kernel-team@meta.com>,
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com,
 Yosry Ahmed <yosry@kernel.org>,
 Masaharu Noguchi <nogunix@gmail.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E5B1AA5D-E814-42C6-B276-BA729C3CE8BF@linux.dev>
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
To: Shakeel Butt <shakeel.butt@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 16, 2026, at 23:44, Shakeel Butt <shakeel.butt@linux.dev> =
wrote:
>=20
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>=20
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as =
it
> is never taken from IRQ context. The only reason is =
__memcg1_swapout(),
> which requires its caller to disable IRQs.
>=20
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>=20
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>=20
> Then take the swap cluster lock in __remove_mapping() without =
disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under =
the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with =
IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>=20
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>=20
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in =
synchronize layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

