Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653186;
	b=JB1RECx3xer0tA/c/Vw4y9kNJREIUrN0rDm5v1lpUqgvyhZ2qmMBWLWwixf7n00oXPeN
	 JGVAwMRjvleKk1nRtQSEYl7r8Ngrya/57EVq2nVZGto+69k3Q4BQiz2d7Ed7HAm8kBLkz
	 EZeJQEyEKcpPONn+jVND1Rlu8ZXJHiekbjgMUZ4L/9m0S4rNJ1dJAnAGzDWTGKsaIRyFi
	 NhtzrvHhYNZxAUWGw43kqJ6wUmpm5F0o8D9qlPbX9i9vdtgDEXTmFlXo9PfQo4laZecQM
	 GVR2TKG430b7OKlYiFzA+cIVE6LXijf+ZRr6TX0n3TsUPBkMJgJHDWEf/YFGPNCvUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
	b=Uk2J5giC3eBYTWT2kVFX0XeqKXYBZtQEfc3DQHWc29TKzkxT+mt1/7m7211huqAK+FGo
	 E7rEs2I7HYATgY7vDIn0CgQxhr975iNqQ9nuiS/U8PhpgyCniR+PjcsMwumN8OUj3YI0A
	 DCVF6TB16EyAaARO2c9RS+mwMhz1DqYjM9pF3C8u4tkDac8u4WiK3Nr4UpMDv99wTvDug
	 6LymIqRY3LmTUHRbKtSeT3n0fWCtBuIi769CakxNNIfNNgXMvaORTecLCrGX9n7B8u1XU
	 zEKvVcP77+umg5FdlooZsMs3luFtyNJj3zL9vGOw4njU1g+I0c6v3+fn6rjXXbdeWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e75dq5dF;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A6E606A31D
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 14:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e75dq5dF
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-43bf9548df4so3318061fac.0
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 06:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653185; x=1797257985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=e75dq5dFXvhCOrPO9uU9sYQHomDcHpy1IUmxZlGsNSwiZnGQ6UUerb9xXvsJgVYrf9
         PrtEEVpYu4EBG0atGNXBvnCMWCWoVjwR+ycCogSxCzYm7Iv6Pu01QmrBZKeUnZCmzSKU
         jKvyWLA2sdKu/hx2B5GPrsHH+BLqNtFgzw72fekQr3IUj5j7T6mPGAgQY8K4SU8iWe0q
         74354Jc2TE1RntzvgB63saXm2gRvOqVaPI+ZS0bnxGfB/44whfch/zYYg/x8N4cveiRl
         cWdHizKKCEkq6N166GZ2cnbZ5JiVkkHOr9hyGWvHTqh8FjDF1MtXiqLTu79HcG5KZYwy
         U7zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653185; x=1797257985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=kAPuTaRno9oEOH/03g0EKbPagvwqH8tCdY3eItHOBDCKZ56aCO/BLc1szhVUFMlQXu
         WSFgKPMq1bPPJaoOArSGHxzxfH/XCXLxBHQBADHofg+L3znSEo76jzhpD2IzLtXKQJqr
         emW/BfnGsWqxZ4J46STCeEXwFUFonosgs71FeYVWKDplGuTXz5lJFy/izvxmo2hRmbfx
         vGeAO0Z7kDdv46XCXeO7NKbuG+EZSOpHZaLF4JziiY4AesMutVhjAFuPD83DxnicqUeD
         GdF33ylxyMxR6QbxPdkjbDxmz796qDGfhRyoCzWPmnEP+jinSp04jNb05rYEyxBfNFRr
         P6Rw==
X-Forwarded-Encrypted: i=1; AL+hErHndlu0S6bM71GfY3GsiDdL5j27U6nXHpd3pRvDfh3YKJC3afAVFmjRY+a4vyOT1o9MAWSxUmWj@vger.kernel.org
X-Gm-Message-State: AB4q+uFUVZdZO+OgA4PeOcY4K+JkyMWr12SF9b70I+oksc9IW6Opyf9X
	D0nhL9xjO3P3bQSyIr0t4B8IQjDempUBPidtGlpHWaf9s+fdPVodG73a
X-Gm-Gg: AZFdTZdNUtTqc9JldhO///CIe3GUo5aaG4pbKzWR4cPBlw81RrRtlxpzWwL1DkvDcQQ
	cr3ETSgESHveUJsm4h0TRauWctYAPK1GhqzZRcGyHOpWhIaB5Ovh/e8icZqnFsJi1hroygd0SY2
	TIZOULBwfdpqGUvqJ0FDb7bbUup/aHnj5G395nL1+SlTJKW0D/8r/0YV1EcsRKkspNjqSEQhR2D
	n03vTDC36JLi+jndLFyUflfSrT9tvVSudzjFE7M/hdenVmyuvymfi6fApHQOxzFHEilGCxoK7wx
	sXyF11KAsQpJwfR2zqEeIjexGqHDG/rP9DNoGIh5gpMUGLGvnuGQK28MUZdI31ly7zTPVK3PlCh
	AtVptpi3/umjJiB2Vsl9IU2/hOG7KwHAtKaOa06mf6NliusZqLVZLPYRvtm5w5Kx6RSuWRI5WL0
	J3/ZQY+V61cSKDKNGukluDlZAeNGE7tyezNwdV2fs4CFHWq9Y3k+JfW+jslHrYjU+0r8zZYCiVD
	PCLdPvFhcO4ooMCgnwWeVZMHR6Z70dqA9mR2b43GzySORR+aC2nIwnu6SLPOGso0wmU6bH4/wmt
	B0Ober8a2/9P8b7rjvLNqEPlTReOUGhPVCyUlso/0A3Q8UxadkD3dTQV7HVa
X-Received: by 2002:a05:6870:610f:b0:4a7:424b:934 with SMTP id 586e51a60fabf-4e3d5a436c6mr8534472fac.12.1796653184684;
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm7343016fac.12.2026.12.07.06.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 0/7] mm/page_counter: move stock from mem_cgroup to page_counter
Date: Mon,  7 Dec 2026 06:19:33 -0800
Message-ID: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v8 --> v9
=========
- Rebase onto mm-new as of 12/7/2026
- Fix draining issues raised by Sashiko for 7/7. Drop the lazy drain of
  disabled stock, instead relying on slot reuse, drain_all_stock, or
  CPU hotplug, just like any other stale stock.

INTRODUCTION
============
Memcg keeps a per-CPU stock of precharged pages so that small and
frequent allocations do not walk the page_counter hierarchy every time.
Today, the stock implementation lives in memcontrol code, even though
the operation it caches is a page_counter charge. This makes it
difficult to add new page_counters to a memcg and preserve the fast path
behavior.

This series moves the stock into the page_counter layer.
page_counter_try_charge() consumes the stock, charges a batch to the
hierarchy on a miss, and refills the stock with the surplus. Memcg no
longer manages the stock in try_charge_memcg.

So the stock keeps the existing layout, which is still a per-CPU bank
of 7 slots, each holding a count of precharged pages that it hands out.
It maintains exclusion using local locks on each CPU, and for remote
drains we schedule on the memcg workqueue.

This change gives us the following benefits:
- Separate charge caching (page_counter) from charge policy (memcg).
- Makes it simple to keep stock out of interior cgroups on cgroup v2.
- Prepares for future work for stock improvement, which can now be
  isolated from memcg changes.

With this change, make sure to preserve:
- All locking behavior is unchanged from before.
- Non-leaf cgroups do not hold stock. Specifically, their stock is
  drained when they become a parent, and remaining stock (isolated CPUs,
  concurrent refills, etc.) gets drained just like any stale stock.
- Exact charging for non-spinning callers.
- Stocks only exist for the memory and memsw page_counters as before.
  Other page_counters (swap, v1 kmem, v1 tcpmem, hugetlb_cgroup, dmem)
  don't stock as before.

EFFECT ON CGROUP V2 USERS
=========================
Currently when a cgroup becomes a parent, it doesn't drain the stock.
Rather, it just prevents new charges from accumulating by nature of
parent cgroups not usually having processes. We can do a little better.
When a cgroup becomes a parent, schedule drains right away, in addition
to making sure parents don't accumulate new charges.

Note that it was possible for interior cgroups to use stock before
(reparented objcgs, swapins, etc). We remove those to not strand stock
charge in interior cgroups.

Everything else is preserved. We preserve all draining, refilling,
and (un)charging behavior, including the uncharge path's refills
and direct uncharges.

EFFECT ON CGROUP V1 USERS
=========================
The memory and memsw counters now have separate stocks, which can hit,
evict, and drain independently. Their raw values can therefore drift
apart by the stocked amounts, even though every charge is applied to
both.

To preserve the user-visible property that
memory.usage_in_bytes <= memory.memsw.usage_in_bytes, the memory
value reports the smaller of the two values. Both raw values are already
upper bounds on real usage, so this stays within the fuzz that
usage_in_bytes always had (and this is also already documented, see
section 5.5 usage_in_bytes in Documentation/admin-guide/cgroup-v1/
memory.rst).

TESTING
=======
This series should not have big changes to performance, so I ran some
benchmarks to verify that. I did testing on a 16-CPU, 32G machine VM.
I ran repeated anonymous memory faults and MADV_DONTNEED to measure the
CPU time spent per page. So + number is worse. I ran each experiment
5 times, with 4 workers.

+-----------+-----------+--------------+-------+
|           | base (ns) | patched (ns) | delta |
+-----------+-----------+--------------+-------+
| cgroup v1 |     890.6 |        901.8 | +1.2% |
| cgroup v2 |     893.5 |        902.2 | +1.0% |
+-----------+-----------+--------------+-------+

Joshua Hahn (7):
  mm/memcontrol: flatten try_charge_memcg control flow
  mm/page_counter: introduce per-CPU stock
  mm/page_counter: make page_counter_try_charge() stock-aware
  mm/memcontrol: check PF_MEMALLOC after trying the limits
  mm/memcontrol: move memory stock to page counters
  mm/memcontrol: add stock to the memsw page counter
  mm/memcontrol: restrict memory stock to leaf cgroups on v2

 include/linux/page_counter.h |  35 ++-
 kernel/cgroup/dmem.c         |   2 +-
 mm/hugetlb_cgroup.c          |   2 +-
 mm/memcontrol-v1.c           |  17 +-
 mm/memcontrol.c              | 435 +++++++++++++----------------------
 mm/page_counter.c            | 227 +++++++++++++++++-
 6 files changed, 429 insertions(+), 289 deletions(-)

base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.53.1-Meta
