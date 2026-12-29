Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586421;
	b=JcCvsvSUpe2TSlwLKym59K8xo8Wi5VICoETEA/2YvHUbvV/Rz0NEvUp/l9eas2jxzZvX
	 Pm0AfUVjZc/DEveOMdQgf5lTZSOdU6xOmRUkVNpn1EdklwN9zLejFkz2FokZSVxJBWyj1
	 3i2/8L5dJpdmpm3i6kfDQ8G7EVzkokXJKC+Gx8mEZKcxG5nJwJa/PMOH2I2dsnG2cJhBY
	 xAYYrCRmO0WA1nvhG6pyA80AEJQi1nkl6kj9c0uw+/lVS7DIVL5Y/xClex/qXtLAm+Vuc
	 ZiqhMB9ypjGIx4vCspfv4OjzcPRB4wKb5prV/GqvkJ1sxnK+BucHGRXRviU6sgQGzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586421;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=EEbVY1Nc+4weQhEpL9C0fxgH+IOo+uYYRbAU3DKmrwA=;
	b=S4tpiWIUDkpyc5Toxjo2/FcaK0H6p3/wfTpoVhEZWZADnP5RDV0AIfh/eVG/C/oI3RCX
	 4p1/qji37T26qX9CNn/M4SNQzp/iy5ID4MrT3kxJOa1onhJHeyak7CiwFgg13WkQ7cZiQ
	 r12+1H1Qdi8zxLBaHd6IFzn4sEo4/B0IYymu9s5xURYfjzLLV/n2+LzURueKSAVc7VIPm
	 rvmABdQ1xBQ7qh3jS5bMSJCGuUwTWcXdUox1xjhto+mnMxgOBg5ZjkeceUQu4YpOHvNnS
	 XkYaSXYS0H80lDD5fG5e32HmC/8G3K1RWo25CD+gURbbCSdab8iZW7wdX0aFaiw2+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9A8ynmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBB3606A682;
	Tue, 29 Dec 2026 23:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9A8ynmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E718A1F000DA;
	Tue, 29 Dec 2026 23:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586421;
	bh=EEbVY1Nc+4weQhEpL9C0fxgH+IOo+uYYRbAU3DKmrwA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=k9A8ynmrt9x5Tm4DbTRVwonYwIkWmEVQiPt67TvP+Vvz6cB8HaQiizoB6mVnB5JNB
	 1OP/lA642V+H4SEChGEOVgXjAn3F9GIaHoBQvF9/Ewjk4wixesKr+EA4x0Cuo67AlA
	 0gn/SVwZdYMBquzKpmRayJlBtw8czEwvua6k5Hjr3qA7gbJQ8Q5XTIQST/lI4UISj3
	 ls/A5GLCwkm9sMu3ZYHFz5a6CH4kF7jMnX3Zrp7ocTW0VeN6zcwJDgNJs25d41se2p
	 1+X/6XXSgH1KohqGWMURnyaUVWSKT+Mf6pUGpNhwocnKvLccR8Yc7GYTSKpAbKiY2I
	 G217VfkQRWhxA==
Content-Type: multipart/mixed; boundary="===============3688968884939686265=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
From: bot+bpf-ci@kernel.org
To: moha.bekh.pro@gmail.com,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,akpm@linux-foundation.org
Cc: muchun.song@linux.dev,vbabka@kernel.org,harry@kernel.org,hao.li@linux.dev,ast@kernel.org,tj@kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,sched-ext@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 23:20:18 +0000 (UTC)

--===============3688968884939686265==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm: memcg: do not drop stock references from kmalloc_nolock()

TL;DR:
- Possible remaining css_put()/wakeup under runqueue lock via
  free_pages_nolock(), since page uncharge hardcodes true
- Design question: defer css_release() to irq_work instead, as Roman
  suggested; unanswered

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3366,7 +3388,7 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
>  	if (!objcg)
>  		return;
>  
> -	obj_cgroup_uncharge_pages(objcg, nr_pages);
> +	obj_cgroup_uncharge_pages(objcg, nr_pages, true);
>  	page->memcg_data = 0;
>  	obj_cgroup_put(objcg);
>  }

This isn't a regression introduced here, but is the hardcoded true correct
for every caller?

__memcg_kmem_uncharge_page() is also reached from the any-context page free,
free_pages_nolock():

free_pages_nolock()
  ___free_pages(..., FPI_NOLOCK)
    __free_frozen_pages()
      __free_pages_prepare()
        if (memcg_kmem_online() && PageMemcgKmem(page))
            __memcg_kmem_uncharge_page(page, order);
          obj_cgroup_uncharge_pages(objcg, nr_pages, true)
            refill_stock(memcg, nr_pages)
              css_put(&cached->css);

A non-sleepable BPF arena allocation that fails after
alloc_pages_nolock(__GFP_ACCOUNT) goes through bpf_free_pages() and
free_pages_nolock(), so it looks like it can still hit the same
refill_stock() -> css_put() -> css_release() -> queue_work() ->
try_to_wake_up() sequence with a runqueue lock held.

__free_pages_prepare() has fpi_flags available, but they are not used for
this call.  Should the FPI_NOLOCK case also pass false, for example by
handing !(fpi_flags & FPI_NOLOCK) down to the uncharge?  Or should the
changelog state that the page-level nolock free is out of scope?

Separately, Roman Gushchin replied to this patch with a design concern:

> Good catch! But I believe a better fix would be something like what
> ac6615d926a5 ("mm/memcontrol: defer obj_cgroup_release() to irq_work")
> does applied to css_release().

Would deferring the css_release() work to irq_work, as obj_cgroup_release()
does, be preferable to plumbing allow_spinning through the uncharge and
stock paths?  I didn't see a reply to that in the thread.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52629158748
--===============3688968884939686265==--
