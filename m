Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706133;
	b=EISgHwfvYeu77YAp9kKVyT7YGYIwI35lMeyV8M62ktJ+/hxqVZT2ZuZtIzPScCAjNgQU
	 kLQIOaLGwjobRbgPK0Xh2hlS7W2D4HmK4xy0gpe8TW/YC/97Qdk9VZPymoeXle5g5xdd5
	 aWH8L+SC50gkcLFvPO1qEx0IV+QYLREJDkticG0qPKExnYBK+RYyAfK/HuDc8vSPP8wPk
	 qjM21euikCF0nWUUigWZD4AyQd0rAgdnAHwWt2iuXU2KfXQPTNTzSKvuxW/htJFrZZXTH
	 puR22ZVU3PdLfWXcOw1XKHu9WfYRYgfxHiHrXn/lu9EhvaqLSMmwviTNiCyuJDy1sdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706133;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Dem6FjNomCOC5vxdVE0wEqEnDPBmgMFdq3B9ohXx8nc=;
	b=uRj7831gkECPfLjQ+oCbta41hG3II+UdNbYQEQZ2IApjahhvm+DmKhlpTm0oX2jX6+cs
	 vG4w9RZK8CBh543rRHPVYiJ5Vfn3f5Tj0PO2NdCr7zb6rgQ+XGrYEl5RtLdjV1wfGpVRk
	 ZC6G2DxioYTXqXmnTfKVV2ysnteJpNht2q792712/DV8KydfNHcuRVTPWK3/xq2Q4xGrS
	 pX/plyT+MiQmQFbCf6WonvrML/bTEWdOzHGbwTGU8e7GlH5g5jbH6+3WOnXy368O2xtN5
	 S3hL1I3ek0QyN0BDXTm4uVplBO53X0DMsBv+L/jsMxR78CouZZ3dFPQG77UbQotSTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OE17QOKE;
	arc=none smtp.remote-ip=95.215.58.152
Received: from out-152.mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF31F606A31F
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 08:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF31F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OE17QOKE
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OTh0PdUwZc3mfY/oOKPVVsPGA2IBNDSTyGK0hUoC8dI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798706130; v=1; x=1799310930;
 b=OE17QOKEht8Ikoy89AKURPBomA0m5kue2SnQs/XzSSnhQvC1rkkLwHN/ljBUZUBSeWvVvd1r
 LQ1gBhESnmdTSQttM57tBuix/EcfBqG7W+R5k2zVYbh3wapUO/MHahbnTHj0yBVe+s8qnG4riB3
 HrBl6C6+Y+kWukZzdRI5ln+A=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2110751d6d339e9c;
	Thu, 31 Dec 2026 08:35:27 +0000
X-Mizu-Trace-ID: 2110751d6d339e9c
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com>
Date: Thu, 31 Dec 2026 16:35:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 kasong@tencent.com,
 baohua@kernel.org,
 Qi Zheng <qi.zheng@linux.dev>,
 axelrasmussen@google.com,
 baoquan.he@linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>,
 mhocko@kernel.org,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <DD56FB16-8824-46DE-9690-2C94FD7DF76A@linux.dev>
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 30, 2026, at 18:37, Vernon Yang <vernon2gm@gmail.com> wrote:
> 
> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Since commit 89f1c798647f ("mm/mglru: make generation page counters
> atomic") converted lrugen->nr_pages to atomic_long_t and
> commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
> without holding LRU lock") introduced __update_lru_size_lockless(),
> updating generation page counters and active/inactive LRU size counters
> no longer requires lruvec->lru_lock.
> 
> However, reset_batch_size() still acquires lruvec->lru_lock via
> lruvec_live_lock_irq() even though every counter it updates is safe
> without the spinlock. This causes unnecessary lru_lock contention
> after each batch in walk_mm() and after lru_gen_look_around() in
> evict_folios().
> 
> Convert reset_batch_size() to run locklessly under rcu_read_lock()
> using __lruvec_get_live() and __update_lru_size_lockless().
> 
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>


