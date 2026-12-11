Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006898;
	b=uiHTelZOXHTL5q5Nc9ePx++JAacKT6OWFf6mkSqCEO3invrzb5blTsSH8OyKwQY23XrQ
	 ktIXN0VXukahjkcl06DsbTJ3IQmi87wU7dP6fZJJ6BUwA9A5pZrNtKvpQ0GM2+3ftR6IR
	 U6hQHgrhYueYpyJAe5yhIgqgQhEXp6hJqnXd2bAJXPtl6L96LuXRcxxSUw2HTAh3iYt+M
	 jrlDWPCmqsWUL2DSYA9sDaAG/uLBRaKiZ9PsyzX+rZaiBkEMakXldgolV2dKBL/010uE4
	 qITXTryuMOjzPQi9tBXMhRUIeMJeF5nQlYwXssHvLSWbrcTTwZ/Ge1mioeRMWiVKxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
	b=qzLnc6cGKZOFSblIKeenpya2kWrZg+LfXWnE0qlUnsKaf/QjASMg5VkiyDFQvIthjZbX
	 SK36U07aV/laUSnuBBO8KQ+3W1tENEK/qjxy/8gVGIY7NFVIHFHGVmABEFF5iTtE+pMe/
	 n/8dnsYwi+9UWMm3xHwKCmko3fl2WSKyz0YIFGOqsuHreWaekGsbJwIe3O5/HwiR8+GZI
	 fvgLffQQ2fqrzMcP0FAhKqIj5euckylfd2cpeR4rCkVxKnmKWGlLN8myVCpjX7p0UCiQJ
	 geVAt9SJs/Qi7BX6/lDCluPynz6ZM9JbM7iuNCDLLrD1nYpmV1VHcXYz/Cm9s5OZDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/NmKNOr";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5CB606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/NmKNOr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-85a5455bd3cso714259a34.3
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006897; x=1797611697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
        b=E/NmKNOr/5at/E2LMwC7oFJltqw0AJFb4A7nE6rFHQGkuX8EBSKEkM2RT+dO3qWIGI
         55T67fiRncjW40sa9rsKQFdjI1KpSHJFM9vCf2vFQx4yF1NppUzwe/xWVgmnI2urFbq5
         4oLZ3kzAS4yz5x2HeLFzoIiCdhkiKc4TLxtqxBkO92+DYPa3W7mTIXqp27dwf74Jvf45
         WeQgPWjvvPs/ZLFHxOT7q/77vmVZRGNVwcofGbhlMaqFmx+waIOJCzOReSVpwgsCxk85
         6NzkFb5olwG+vKt5KLXHdnTSuorsUwk695Wg2yKm6WgEhbY52UvVcGofDpT+c91SJzVM
         xW7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006897; x=1797611697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
        b=sxoRM8cbeQ3s3x30jeGHgMyhYLq6hTi761ooOfyYYNsN56O/cw9TNvxGmgc8ObQUUt
         2TQra+suABCJrLLC55hVJzrAibuEVGRyrLaFsfj3mOASZ8cwMw8cfOU57+MyY1cBiP/7
         dtJche60yqFTbvIKsciX3Gk5MewaEc2kODrZ311MJpohMkSADSiGNNSYIUYBT1mOUnnI
         /FSJlJoOlcW+3iBlZDAUzP2+AP65cttV12Hx8/Z8TKMHH6J0wytOVUSBoTDg86wZPPsv
         0FsrNrvjfjaW6L5i5CVqG7awM8c9J3uVyqYzsW7WAIW6MsVCJl1QZoDPy4xzcwKYY//J
         QOpg==
X-Forwarded-Encrypted: i=1; AL+hErHoM6AoNuFpxn32yEtkADu5A20GMYP8r2RMIxqb9thjPCNyZs6YPBFoHqPtTt3/OTWb358kU2UO@vger.kernel.org
X-Gm-Message-State: APuU4Z81/MT/M8bPVlndQWG/aMI294KvOwPZyREQh/juET5YoJulTNIl
	gzeiIiuGx/TxlAib7NBlewApUZIi3jdzIBWxq5hdtNzE3HwtJfkazSUB
X-Gm-Gg: AZFdTZf47XCFIM+ZZ1EMRGJGZNmsXGQgQtPRJbGz7J9bxyBn0bZAiJMg4e3wdzPMvkf
	xjeO5vr12AnYZcBdU1GkfjVUEuNQDEJSIHJwJcbv7tsdfhE70HtLxh+u4mOK36gXLSI8yXQIx3h
	K9iprYwNYB0TQaZ9RrR9iAaTd6KMXg+Mq52Em+aHZ1SBFIi7yGckP1FJuZvXh6wSas8W5ZLlCKd
	rS+CyZoL7Fxdn+BB1Y0N8uNN/USw3lLfze+pG0KgWj19TlAmw3xwcK4g0b42gHJq0M0eJk+LPs7
	9b9dabBpMGljTKDnVgdQS2cRM948a/NzJRLe7CK7FRqU1N9jRGP9RtjlSNtuwaBWvZhTDTvn4qT
	QDfbfSvJF7wAZp8T2kgly8LCEzI45a3QdJanGrxo0QgVy6yF8GxYUREbu/GUIf0Kaxk0OyOVB7R
	QP0EXPHiS5ih59KYGUXQeL58uBUXo1lLYfdLGAMBAEg2QCGvimzqr+FkwrjYNndTTUuWeDj7qFj
	PFhxHvPt2+/VBCW3ZlDHpA4NmR7BH4SscG4MI/08vZMYG3RFgkldWVha/flkE8AmzAd1HRYYzAi
	XhTXUa3CB5EqUYemznBGHmmatx1wW/KLecitGXmQRIG+Wi4NUHKKH0BG6atq
X-Received: by 2002:a05:6830:2e01:b0:862:cc8d:abc1 with SMTP id 46e09a7af769-8645bf9aa66mr4137330a34.5.1797006896685;
        Fri, 11 Dec 2026 08:34:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d48378sm1888196a34.15.2026.12.11.08.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:56 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>,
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
Subject: [PATCH v10 0/7] mm/page_counter: move stock from mem_cgroup to page_counter
Date: Fri, 11 Dec 2026 08:34:47 -0800
Message-ID: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

v9 --> v10
==========
- Collected review tags from Chris Down
- 2/7: Document the per-CPU stock locking and lifetime rules (Sashiko)
- 5/7: Clamp memory.max_usage_in_bytes to the memsw watermark (Sashiko)
- 5/7: Don't swap if memsw limit of the memcg or any ancestor is not
       higher than its memory limit (Sashiko)
- 5/7: Describe the user-visible v1 effects in changelog (Chris Down)
- 7/7: Better way to decide whether the parent is a leaf (Sashiko)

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

Two smaller changes are that the peak usage (max_usage_in_bytes) is
clamped the same way, and when memory hits its limit first, the failure
shows up in memory.failcnt while reclaim still doesn't swap.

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

 include/linux/page_counter.h |  42 +++-
 kernel/cgroup/dmem.c         |   2 +-
 mm/hugetlb_cgroup.c          |   2 +-
 mm/memcontrol-v1.c           |  21 +-
 mm/memcontrol.c              | 445 ++++++++++++++---------------------
 mm/page_counter.c            | 243 ++++++++++++++++++-
 6 files changed, 470 insertions(+), 285 deletions(-)


base-commit: bc42ae8d280c910250cca7ce7b55101adaf6ef27
-- 
2.53.1-Meta

