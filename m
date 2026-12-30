Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643877;
	b=BNOvPsylIaynAdTeDLhZpSEaXeow+SIEBNpM2Rn6QA1VwKDI6fB61QiqTi5A4hIIAZM7
	 b0say2YPH0Bolxl2pbJv16B4F3LHlPXkA/52tDwJoowpa1H6WPUawZiU4Puykwd/P0sQR
	 5idybyadGQxW7RaIX0J6Df8PgYI2mFcXMZ5vSd7sixplqdRpRIH1PB9EfZ4GDHuvHOYia
	 yEioimyvW6PauOT02zmHO8FcAT4JYZOGtuKHdP+ahkUFTgo1blqGkphvsrp/xJ+7BdKFp
	 mRVjNoIlOr+c+Cm2mSDaQg4KFqv8Rs2dcM4xBBxnldDWcLrMAxXQmPFI8AibIQQQUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643877;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+7w6u6f3vuEYVPACLtT55tQ1Ba2IEwTfl+xkH+SOdI8=;
	b=EHn+9e+K/jSNIY4sIgIC4JBBS5e9aj0Xne7x7PLwLEM0TdlBl//CHaJHjQpIdp4qEEcW
	 hQJE/dhYs0ue9+jwcpDAIh4wQTuoLKPj5H+dwzHgLa2J25vDPvTaimlHVpt27VLskuRMG
	 q/maqOff9BZnLSXFQCWUrX2L/hnBIuA1FbVkxOXpXv3dynSkuym7G9dQaibM7Ex9P6Hpl
	 YrCiaMXUgzL2u8cIkHaUhAHwKVEwTXYgOrcOdtknEhyoeMDhWOYkKq52kXX6p+7YwE+Gb
	 TTJX30QO1JuBgb7IUJ16UfDSTwMwlcL14orX6xOBVkAk74RBFFnZBMOw2oIirHR3ALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyEgzraX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93034606A31F;
	Wed, 30 Dec 2026 15:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyEgzraX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117671F000D9;
	Wed, 30 Dec 2026 15:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643877;
	bh=+7w6u6f3vuEYVPACLtT55tQ1Ba2IEwTfl+xkH+SOdI8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LyEgzraXNXQTRFXyGU/y4CLIPkcF7/ZXEf0dRjGapaLcnzcknPSAmvPCb+tHxPm1Z
	 by4MkwNUQ+b5w5Ceyo8vnLHuJY6cbjSe3tf4YY4NvUoKlHulYMlESHrfTYqvwDy1yR
	 2k9AfDcuTFxvUuiIyunJ648PLDBrIImwjVKl4LCG0cmJeh0U3t1U4WIbQ0EocYtxNV
	 bmXcIAcJC1Mqc8uqNzn0wBpXU3DRhz7FMAJY3VPz98JmFDrGl1wK1rSf1v3V4qtVtJ
	 IS6Y5myKpZ91BPEdUZPO9XZR7CEReHamnXf7LiMI6elGML1ab6dQ3pIF3lPPpqq95T
	 UQw/iSOSjSthQ==
Content-Type: multipart/mixed; boundary="===============2359549363948275790=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
From: bot+bpf-ci@kernel.org
To: moha.bekh.pro@gmail.com,tj@kernel.org,hannes@cmpxchg.org,mkoutny@suse.com,roman.gushchin@linux.dev
Cc: mhocko@kernel.org,shakeel.butt@linux.dev,akpm@linux-foundation.org,muchun.song@linux.dev,vbabka@kernel.org,harry@kernel.org,hao.li@linux.dev,ast@kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,sched-ext@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 15:17:54 +0000 (UTC)

--===============2359549363948275790==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> cgroup: queue css release work from irq_work

TL;DR: Commit message only: it describes refill_stock() evicting via
drain_stock(), which may not match the current tree (ce857f202923 changed
this). The code change itself looks unaffected.

>     cgroup: queue css release work from irq_work
>
>     kmalloc_nolock() can be called with a raw spinlock held. BPF local
>     storage uses it, so it runs from sched_ext callbacks and tracepoints
>     with a runqueue lock held, and charges the map's memcg there.
>     That charge can drop the last reference of an offline memcg: when the
>     per-CPU memcg stock is full, refill_stock() evicts another memcg with
>     drain_stock(), which calls css_put(). An offline memcg can be pinned
>     only by that stock, for example after a container exits with live
>     sockets. css_release() then queues css->destroy_work, and waking the
>     worker takes another CPU's runqueue lock while this CPU holds its own.
>     [ ... ]
>       drain_stock+0xaa/0xb0
>       refill_stock+0xb3/0x1d0
>       obj_cgroup_uncharge_pages+0x47/0xe0
>     [ ... ]

The changelog says refill_stock() evicts another memcg with drain_stock(),
and the quoted stack shows a drain_stock frame under refill_stock().  Does
that match the tree this patch applies to?

Since ce857f202923 ("memcg: uncharge pages outside memcg_stock.lock in
refill_stock()"), refill_stock() evicts inline and drops the reference
itself after releasing memcg_stock.lock:

    local_unlock(&memcg_stock.lock);

    if (unlikely(cached)) {
        if (stock_pages)
            memcg_uncharge(cached, stock_pages);

        css_put(&cached->css);
    }

drain_stock() is now called only from drain_stock_fully().

The problem being fixed still exists, since refill_stock() still calls
css_put() in the kmalloc_nolock() context, so the code change is not
affected.  Could the changelog describe the current path, or say which
kernel the trace came from?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52776096601
--===============2359549363948275790==--
