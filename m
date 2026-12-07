Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670308;
	b=l26hSz+ubhIEQJbdSYPJqIO24g/SoZxs/irBXmOqzlp+25DwnRxiF0wNWZWIDAyMCM1l
	 6cctAtP9YCeo2o/5vo9HI8i0ww37LnNK9UqdXIfW+xL2N1P/3ajM+2qvzxaoS7aiHfnig
	 xgeLIh1l+mumVWrt4j1gN2s2Js4f4jiS3SFicaBPQLXkxqZbd040ws6hduT2k0NSiTsRC
	 28M5E1PNYfpQr5CZVKil7JpT1W3H/dYeiyPDf3Jv/ZoPYPw4KZG7Y2pXg9POCn28DEwbn
	 WTSicz8eQYF0J1/822Yqx0w5ht0yK5RmoooFCACn5D40rz9yU8sW0Hfz+Y+1ufmywaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
	b=axgTJRtEjOeJzue4TmSGQicj+4AsWbECKFITMt/gajoLJIYnWyOJunCUStquNqPhqEvc
	 OypYfBPRdC9gl+aQhwmTI1orjJd1a5ny59fo/8enkX1uBgpgk/adKgvvIO9EnTQ418HNa
	 IiVO0GUHxYgEV3VHTqKt6shtb57a+pR9r9LE+HskzDXEW+icX+ZBf5+jIZgtWzqtWcUo7
	 vUkbVZtA18BNoY5vJhZYkR0Daz+NFQnKJvsgm75iTuW7ooG9R2sSysTMnSG+4MnEDU/Xz
	 fva4fqJdjoL7xEJ8t/1udnHghRGvXPoC9g9YTM+zDc7fbGd6SMos1/HbABF6OMAF6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC55606A31D
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 19:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b3559d2968so28257b3.0
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 11:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670307; x=1797275107; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=VvWd0inMcvgMY/q9v4dvj33bwMWYAm5tQFGeIA2hWOh9PZTtl26plWu3LcKfR52ecp
         mWTnCtBkyGCm+V9DkEzFn0IvZtXXogzv4pMrXC2/bjtoqw21C7wDR5zW2Qw43oco/Kh9
         ywnOvc9Crd3avsw1nQmJL1C0wDYyg33AFw1hY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670307; x=1797275107;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=tIFkGmePlW4+Z3CFrjFlIAq/lrUE2jrntL2bDrHiB3Do4FWDrklf25694TkuyoAEjC
         DAuSLD+1GrWXRg/V65k94zhF69qR7oUVIXlIGnv/CwsVgGDi6v+ADa7t6Mox1ktpDthv
         zEYQxrdrd02Oo6i7CyX7tCPK7hWNIzheMdxSskAwdVGqja0NV8nrO6BjSh8RaEVqPbus
         TRL9T/VF94wpAXdmTBEDQW4vSDcLMkOuoGfbxlR3xw+MyTvTZlhXF6VuvPHliHchoNOp
         rl1VvGhbeXgNKtkZbjEPiekExeQKe7JQjxmDwrsp77yzuYmt8l7sVaO2bod428JENBIQ
         aIsQ==
X-Forwarded-Encrypted: i=1; AL+hErFpX56HF6bSQR4ZteBJXE0h8WKvlaWQziEmFSuWqvOdm7S6pDTSapdWnfsJTJpdUlC673jRdiIb@vger.kernel.org
X-Gm-Message-State: AB4q+uGYDNrKsp6E8mLq3gVTHVZUqAh3lJsgj3biaS2A/I3NCnoQvZXo
	DJbTzly/V5T9N4weO248/5diCFMQQrbhfCJv/sJxAKjxfPbRLx36JkZdTL8lrnG32vM=
X-Gm-Gg: AZFdTZfgrhQ5PQEVQzN5FrNiE6WqtM4SzlVxoOoGIJZixl3OZRH/tjPNmTDQ8FjE6Xg
	VGqYxLNbe4Guwm3QmNYWbweoegYWTO6HyDiFxBTQN+yftEG61uEiBnnmVBcml9x/iA+JOJ4ZMuW
	142CJhZNcPorAguoy4TQn7aes/1QxP5/7NO8E79tnL2P/OfqSnC6P67ITmGZ5dnKOcLj26eVwkE
	6FiPZDUcZSMsmdAWxbUWqmbgXtRRRp8gOkFGA6oZe/efUo+MCbkRMtGGHl9Prt7GJkIlAVlyL5M
	k3yKL9sBKR59/kcxchNTxBBfWNJPsK/Tb6J6yJdXE8D6tIkyZjiDi+eSZuXFBtXTJSx+h1rrXoU
	7bWF1RFjMiERqI1hOPZAFKxE1iQQDcgk3/OCK3vCWwOlmuS58dW3XugDWMWT0RHaSuny1FEqoIh
	bpldGuF3jiCdWzMRWKrG6MIU/fHTl0yzt0/vw4YU+9AV23WmLQNkPTIcEQLjRVgx5Bjs0ZAZkSp
	v80zIVHmY1fEN8+n83wlJ88JIUxzfCe+Ax+Fs86VIFTRRmBraSpzqqT9lWFXlal+aYRT0lxu+95
	+EHa50NbAShzY9a759ygcl/qn3xQw/6h9kzaAcw/HxCR0ttNeM63Q4unuc0xMe9OGza5QDh7XCB
	4NH3MM8riIdsJF2Jy24jRXtz068FMe0bKZbKs6uDJL9vydzx1Gh4wnJ7vao9nAQibUYvOZfbfxe
	b+X1FFkzw4YTCKUiVuTwITmvkc6lzEP9TZrjW2oYO3n9n9wkQgfg7/4kjWCsmwjd0b+JKGyCMC9
	cUjfcN0nXLX/mfW8VVVvgBYNK+HixEomr3wC0RAsNB4
X-Received: by 2002:a05:690c:a95:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b660df1232mr55095847b3.55.1796670307027;
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm4773433d50.18.2026.12.07.11.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:06 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:04 -0800
Message-ID: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. It still
applies on top of this one with git am -3 and the two build together,
but I haven't measured them together.

[0]: https://lore.kernel.org/r/20261113220539.2275715-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 134 +++++++++++----------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 100 insertions(+), 78 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.56.1

