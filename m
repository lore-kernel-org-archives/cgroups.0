Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710042;
	b=gLMK6t16W5RfopJxb4MfRg6Ze6cj1afL8wHGiRRZ3KOUe99SgUwLqfm2nusuMHKRHVlU
	 g+4q7t39Pc949O2xsyHYng2NruZ8xP4p4JSq1fZ9es09czf5PhoHd6AXHemedKEsLbSNY
	 1N0Ri8agF4UiMboQ0y62GEINwVXzF6TtVjLexY6ZeAhB2/o9UkeAUHYwTdYg3vtQP2HH0
	 tLgM0mZUcmT7Uea0enThn1IhZKjOug7LcZwKQxK/dpr/7s6sJ1AmuhCBjW2ILwJ+qZ1nd
	 dcG8aHGjCU7bkw/btZmcaAtsFGB4+U6IDCeNwltJACom7PMZfQYrTmzS2AwppxazoCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ssPubzJbGqQOnECvfHJGyonehJSH/JmMJqpGiyoDrBY=;
	b=hgnn/qDf4DR5QelkvxwiaDKVymXt+jhcQD1jysBpOlCs6fNTejvPBhUFWfPExY5azIh/
	 Lof27ltriJpzwRrO16EpUmwkS4Jck4Q1X97W+ETlhB8zOc868XZ0pnQwEYzJ1G7FhzkbY
	 +l3BeMjUR4338m9IQwBnw3F4UjSIg7sAA5p5RNBN3YpTlT+cOnhApZANuYawj3/0nV9eK
	 q7WXsSp2Rito0kidTkQdndaLgjC+P12k25Y28tYXwxk3tnjmyefNJ11o+mI7rdOt2q2RC
	 KNwv9bqYDkVF+2kC8ICJ4MukroXvUlcKdq2+tB0pmLnpRRTDHDlntaMsb3jViymEafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="do/AJalg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F71606A31D;
	Tue,  8 Dec 2026 06:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=do/AJalg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5C41F0092B;
	Tue,  8 Dec 2026 06:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796710042;
	bh=ssPubzJbGqQOnECvfHJGyonehJSH/JmMJqpGiyoDrBY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=do/AJalgNa0kx7oZ0SvOJpjLUgil4do+BKX2HBB1D7arOYIZwb7HGLDQvEBE4EflU
	 QY19OhjntX5q/KIwPfC35TiLuLjfg12UZfZz1k4T6Sod3rlORqF8k/6vlDZxSwSk2k
	 gpZJgqIFMQaas9OZmmKc6mTkYLdFHBgwx3fc13fU=
Date: Mon, 7 Dec 2026 22:07:21 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel
 Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei
 Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Meta
 kernel team <kernel-team@meta.com>, Linux-MM <linux-mm@kvack.org>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down
 <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-Id: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
In-Reply-To: <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
	<CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:

> > ---
> >
> >
> 
> Hi Harry,
> Out of curiosity, in what scenarios do we actually need to switch between
> MGLRU and CLRU dynamically at runtime?
> This has turned into quite a monster, with tons of corner cases.

Very good question.  Claude:

: You asked this in March [1] and so did Michal [2], in the thread for
: a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
: What I can find:
: 
: - Server fleets which can't reboot to change it.  Yafang said they are
:   enabling MGLRU on Kubernetes production servers that way, and want to
:   turn it off again where a workload gets worse [3][4].  Kairui said
:   they keep a fix for the switch downstream, as a fallback in case
:   MGLRU doesn't work well.
: 
: - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
:   persist.device_config.mglru_native.lru_gen_config property changes
:   [5].  That is an experiment flag, so it happens on a running device.
: 
: - Distros which build MGLRU but leave it off.  openSUSE has
:   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
:   in through sysfs.  There is no boot parameter, so even "turn it on at
:   boot" is a write to that file after the LRUs have pages on them.
: 
: - What it was added for: a kill switch for when MGLRU misbehaves,
:   354ed5974429 ("mm: multi-gen LRU: kill switch").
: 
: So I don't think we can take it away.  A boot parameter would get the
: distro users off the live switch, but not the first two.
: 
: What we didn't settle in March is how good the switch has to be.
: "Works if the machine is quiet" is a lot less code than "hitless under
: memory pressure", and we have been moving toward the second one bug at
: a time.
: 
: [1] https://lore.kernel.org/CAGsJ_4xA3tApXCs2S-sZh2qA9RK_1masQ7nb1NYyCHXwnP9FAQ@mail.gmail.com
: [2] https://lore.kernel.org/aaW6UwI1JuXIgz59@tiehlicka
: [3] https://lore.kernel.org/CALOAHbBRBot0EXmzPNb2zpgC2GV5NfnzAZuosTb-iygjaw3U=w@mail.gmail.com
: [4] https://lore.kernel.org/CALOAHbC0XbvG4OCy94j+ZUyTZt65QB0Y=p1UwKvGcsgcWKy7mg@mail.gmail.com
: [5] https://android.googlesource.com/platform/system/core/+/refs/heads/main/rootdir/init.rc

But this patch isn't only about the switch - it's also about a zone
losing all its memory before the child is reparented.

That being said, the patch is quite a pain for my merging and
scheduling plans and it seems to be churning around a bit so I'd like
to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
window.
