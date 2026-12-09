Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778607;
	b=PbLV96jR7rpQiQxmd7q9ysHZb3taH+Tf0kAVqoFAMvVyhHHoQsfjT5DnTh4k3mxLt6u+
	 vWQz5QyFZms/ggy2DBOBzSsrgXw+mHTYINdGiTEr2R7MEsdxQ5RhCKs0F4+El2V+TkInF
	 HGaODRcVbNoi1ORxK6kzCQbKuudRrnXlIgDKA8Ma0lw7Jg1sU+9spcBpkfiQOeGYban+w
	 92kdFyKw4AgygsUojOLr0k+whEYRWpAQIjN1/iRAuwD+NWrQTJFwWeYl4luuVBozO5mCT
	 tXp86hZlYcKl2NxZ9L+DXvXzxDXEto8yI41jggV1WlWADAm8/c1lFFllt+8R27FUSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
	b=lgouCpCe3KEpkRDNOBsuS/idyPncYaGzSQjqxu+yU/YZRil0y89BIvN54knomX/OmpQO
	 3lZfRqEVgHsvdEFJc/pd05lp8U/u6cqSMaex1fHbl/4p9FNTz18wFDaql1KeZAtlsDcwt
	 gwA1XlwwVgPtlpE2lrcMyx+blHnhUDYQ7IcOvzRewk//Gww48lNbW/94h6cE3BLU97UOh
	 mm4Sz8uWkaIJ6Sv7aogMgFmxMTmt+VqjgNWBGygmScHytBm/k875MJx/iNs1gdWZGHW3a
	 Sc6zLSXWBaZ7eY+IGPi/Ex6TqvdAn5Hv6mkDb4RWvZdFnlkY3AkrEFpT0qNqBOdtjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DE2606A32F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5981c4834so2163147b3.2
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778605; x=1797383405; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=Hj2iijDdJBHtkTnEhds86i+4w5imJAXpczwWEwGOi6UuE3mONLhPYFxnEFyaZhGspq
         YbDbHwwKKli45mVZJIa8+HV3f3pYq3A2kWoZAwBkxk2gWWmZwCgcJwA+S903ohtMuJEC
         XYW4/m5v3AvwT1OupKM02BrGmMEIJxXllklHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778605; x=1797383405;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=rr6BXZtS33ptewuc0fQ7jQUVHzLdPHbZ6BAD6xC+y1aptm+eDQE3wuV5uF3oarPlpK
         /cCMucY2eZGFbZebO7OgpBQzEYgdqOE/CCh9utYsgH04Et909rVqgLAieifWVBTRSaMG
         ps8hY0QopDPOl6FTDRIS8NWdEg2EJPsnzcIVf6vH5jRszwlTbtvOFiLU4t2LTJT90KvO
         nnjcpEc/SQ9fLq4lcToYWabxxu1XFd6e02jcOvQ0C0OtGh3jrCHF1mrt3HzZkr+5aMT5
         tdDeKvSvq0M2pOJBEYY5tx7CBXlwoqtkxeR5FZYxBJkqCkyg5UcU1u82ALSleeg0/sgm
         Yjcw==
X-Forwarded-Encrypted: i=1; AL+hErHFNf5nbQafW4xTZErA1SURVa0JEeSK84hjcbliO90UxaoGlkH84lcx5M6RyWD3MiL3NNpwoReD@vger.kernel.org
X-Gm-Message-State: AB4q+uFeYsOc6AD/1PvB5hbLz2VItFiDSDfuEXGy5Mz1OL3KdzMCW7oo
	z0VZd0d/OpXmbsVKXa230GhSglDGpUpZQz/Y/7MXvn4WXeqAmaCWjinL5oCzOUm/cgw=
X-Gm-Gg: AZFdTZdYB3hXEIC3Zj8/4zyQBDosLiObwvvnLPvgLP9K/U2uM8+E2tGQn+qKxxuat9/
	QIuHUTzxa0RWgkdUpBLj2VGHfjVaHUfsjPeAVed6AOwmUaq+h+CbT1PAlfI1yU3gm6mAaBFdWH1
	baInGu8BeyA34NTgNCiuzm6Lzn/9s4y37ttwm+pkGY3dslVCQKDVfAB5/9meUZp8FyzHbQ/NFxc
	VWWA26muOq2Hq12XHku4I7iCQHdoMdI7kx93LzUGvBuk4iXfwRJ2Ac06iJ3Lmu5hSWK2/1vBTJJ
	FAKP8r+hdgtnBAxrgH3sA7Avv5LYeKOV8stxpBd8QfDLUoxkfoH+3gaXpEo3wNt0KCAvATk5hh7
	opHxhwcoD2IxuC2IaLmc8Os2ol/YEWiGysZyzMPbiWYsq6WGlUVKD9C2U9PGh7D7gWjeQtQvHgh
	S1jXeNnTECxZVUu2yQ7CZ1bxRuAVDJgbPFHSy3vIlb22zuxBaiRtapBh1tIHkXqfkoo7z40Y8k6
	6jZY4u28dBjQLfvtYPud03ldtAt4tmt1onwegJcuB0P+/sEwpwqUbUmrbCkpmZueZ6YyAKHlHjw
	UAFjQxldiLFPHzMaNkQp4kIbdoZ4U4Dk+3FDIcqsbjAXy76eUj8kKuVUr5Ru+0+JrBg+eFU9WGY
	eqD52nwEcWTo+t2xC1MJzCYvV1kbyVRFHX8aCsBJ2Yh5Kr4RfQGfSW/VeNBuv/mUrPwpB5rsKoi
	n64gp0cuKe5iOBDDoQJzoRnh7sOezULJ/z1KFD06bMN4jah4h4Ap5xyaPO/mxAR3gAxSIxRN7YP
	gmsilCMTFtWZt8/OEE=
X-Received: by 2002:a05:690c:c511:b0:8ac:cbaa:1704 with SMTP id 00721157ae682-8b735a75044mr5938267b3.25.1796778605574;
        Tue, 08 Dec 2026 17:10:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681ae13sm3572947b3.43.2026.12.08.17.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:04 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:02 -0500
Message-ID: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/4] memcg: speed up memcg_kmem_charge_page() and friends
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
obj_cgroup_uncharge_pages() and drain_all_stock() as well. Patch 6 there
has a comment as context that patch 3 here rewords, which is the only
conflict between the two. They build together, but I haven't measured
them together.

v2:

- Charge and uncharge pages above order 4 directly, as before (Sashiko)
- Drop the noinline from obj_cgroup_uncharge_pages() now we have more
  callers so GCC leaves it alone (sigh...)

v1: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261207141943.3506310-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 139 ++++++++++++---------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 108 insertions(+), 75 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1

