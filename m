Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658313;
	b=vIDTeityYu5sD7JBrMyn3oDFyROAoN2nVi38TtSvBR61BU57ONg00VoN77i8OFNbd4NV
	 e9l1U4wu1Rt3uG+vQc4x9vkcN3515RAOmfohGyG04AvJYGkGxeDeesoZa7nJseU6/b9xD
	 7Rtv5kq/sfrJ7xVHke5qN2Wx4G6zfJLM//8C9uF78/chYI+ViqW12kwmEWjt/rXVACJ6S
	 M6XK3Xv6Yeq/EEyZgS/UiMqJ6dZElTWYhaJm37MKwsBva9mZLZGAdaQGHuoanJhYwtU1x
	 wRHP3Z/ylxi5tpL/B3Htur80Odhwy9HnVDQyNPHdbMJtrFMFa1DW9IxrxICKuDCIdng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=I6Y8jRuRWy8CVMwIDzoor8/PtlFS31lMd5JH9xBVLYc=;
	b=w7QoEhIgXshIyE9EALGQlXZLMN64f5Wn30L4KHFGw07Q56LSe5U0tgapMFwPAHQVY5nL
	 t+Hs6ENZ6sW5hx+Pci/Aw1xSJ1LYW9YyoLOUKOXk2SZLaLHpTe8oo5aaPQlSCo76sgMNw
	 KVnb4jAXd2uJrqFhrSDKyMvUNv3N1bgqnxAQ5To/iJedjPkGX62waUhueKJuuZ/D/EGiF
	 sXRQlt25hPRAppPV3Ub4gAYvrbShKsnJf8K9c02x0rM7upt/imde5YaE4EXwAXzUjlZTE
	 uetliU9eskkJO6d6o+ubguh9c48LKX0NhrD4Jfti0MwAG/y1/88cq4BeZHthnpbQDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+2OflrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95AF606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 19:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+2OflrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0351F000DA;
	Wed, 30 Dec 2026 19:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658313;
	bh=I6Y8jRuRWy8CVMwIDzoor8/PtlFS31lMd5JH9xBVLYc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=i+2OflrKCIrSeq0/74nCQZTnbJluGzx63DFqdIyMSQZzMSRk/cdAuXueVPzLBsvLB
	 tr1UI49AoSMHP35gUgcERFubttcErOlyOhdJQBYiKTdqu+A5fvYxF+Z4EwZXUG7qhL
	 hR07BHAJ2sAahbtyVGskMhxoi/2cxVhHNsk+93fph5JkcrWVp+qwe8/WAoR2uhR6Ta
	 guoTsEHxrmEH54LgGSfiysHCG40AOwUhDBJyJl6AYMSpim0tIQoN3ycBkk0ap4x/yG
	 n9mVBwhG7qs2UwwgManDhGkYwbWLV2Gbll5QvLhbxpSMhjsOBpA38lVN5g2eicVvvv
	 Iiz8VOGfuJukg==
From: Roman Gushchin <roman@kernel.org>
To: Vernon Yang <vernon2gm@gmail.com>
Cc: akpm@linux-foundation.org,  kasong@tencent.com,  baohua@kernel.org,
  qi.zheng@linux.dev,  axelrasmussen@google.com,  baoquan.he@linux.dev,
  hannes@cmpxchg.org,  mhocko@kernel.org,  roman.gushchin@linux.dev,
  shakeel.butt@linux.dev,  muchun.song@linux.dev,  harry@kernel.org,
  linux-mm@kvack.org,  cgroups@vger.kernel.org,  Vernon Yang
 <yanglincheng@kylinos.cn>
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com> (Vernon Yang's
	message of "Wed, 30 Dec 2026 18:37:25 +0800")
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:18:32 +0000
Message-ID: <7ia4zetm1ss7.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Vernon Yang <vernon2gm@gmail.com> writes:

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

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks!
