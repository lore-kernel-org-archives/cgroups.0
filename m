Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317399;
	b=r7j0P/WydG4g+buKmiHzpvvWAytYr8dHCKRyVQ/FPGg98gg6xeqhvuVY+SHKEQ42wAFH
	 TwRtXgE0oGLZGtzQPz192abVCyWkrqObkxDDZqhYN3fTKl6bpBTwghufua24rWAYHpUAJ
	 mdm9QaKxmPSxJVJleJHf7sU+Dae2BLoerxlN/8TFZwP2vNcN94T6i6WDsBsL89xGy90mc
	 Hpkn9aW7XGrfEUBCUyobMCTMwVPpz8OsiQrLw7NnWCQrGdDtuJEQQ5BiQ0sbzWAyp1j/v
	 kHBzhUFsqNF9BolM7yoorSJnyrZny5yqHNqt2GASUT9QjqunSGtHUVBKSsTLIA/X07g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	b=hxfKJZd8DgMIvFq3MW4xaH2vxdT4nt5lxmkPqvGot7IyhL4cDuNHRtD2XdDmOG58wtXT
	 rOvTNnp6B7lLruei5s0ENvCKqP75b0jLoM9ov5fgwhHQQaUerGSQoaWZYO8mZKWwA3MmX
	 bJobqf7uzaXHb5Pxr85EVyVkJ1ZlWOU81yrHZA1ARzafOVDbj9uf8NVZ1Pxzw5BJYatrl
	 WluF4Z2eSqI3fi1aHD9P/3qriPXk/9QjoEGEnTmA96bSGGk1XuJzyp/zywonCcYYMMb3u
	 ruaUC9isrEb3VbkR9EfCvbM46rimYa6uwOcq2ucIZa+p1GFZDukOjq+qHrgztl3INJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKH062V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA215606A68B;
	Thu,  3 Dec 2026 17:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKH062V7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317398;
	b=HZs6w0OCYYwJkPM34+4QKrdYgKWCJGWKznTikCAnzlmK6f2H41eJzEQZqwQH4JQ623/d
	 r6Pnic37t/dBVkSlN/e0I8BLRGESAcpOBVos8E+7AjZwQeCO/kQXbKsA1pHKLKTv76Nhl
	 cdAjUlcEqd99fSCtopq5H4amQX7nuCPHGCuSVxVUoGo7tFknXLDIehT7JdLqqqtz7cCKt
	 NqamUfXyWncy5A6d6aXzY9gRbZUuCYs4qakhrnuXOqV9UVA1qKjbn6MQavkn6HpBiTmmH
	 iqVfyOqCC6Vrqk7hB5C13gaRmaPycwnCWo5e6XfPFWQ0rYmoWQZfk8wtiuuSyxe98VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317398;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	b=DGvrOP8eS0g5cHLkxrBU05vceYZwF3RN2qCZUNrujEHk7VTtBSPoH9smFVyzphbJeFQC
	 pnkGOyrABSTJNZg1LNlaH4SYHqzmLt/U8st/LoyKrcsQdf6Mbx9EIlwRfKkk7x9wfzuOQ
	 s0N/Zp9qXnS+d0NGmBm0FK6gCpqbSfimYNmjt2i6zpVhx8AWdLWjPiYVaUZiogqUDK02c
	 hfOx0Dadubfxol0HJf0jU/xhQSQ1iuxM1QkVfSL0ijqAxORXKzjHgmR+Hu88U2Nj33hVC
	 W9RYNLJ1qlv7arWZY8vrd/aT9tLkxXahT/WGXt3mVRrR8C37F2JjPP8UoIvJWQedlbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C68F81F00893;
	Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317398;
	bh=0dEIZANMVzaOedOJQ0qaUVzcAn11mImQewWf2kMz4jw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WKH062V7GqjF05VD6BEHgbgWm1V42TPps4uyD7rnNW/1p51dViSr4Zj0xtIADLQXS
	 +z32BWoMTsRPpEm83qG9X8WQKOFEJGIZJ1a0vFdiJpWeAtetq+A4F8pGyS3aeReayA
	 gf9EDx9PR3B0f1kk1KFCzkQxSkdambdIrHR6/fq9YH1Sn4+QaigrS7mD7iz6C6evCk
	 5yOV+Z80Q+LueEMhejsK+v96R5QdsdKZ8+/y6kcXs4rvXOmU2pAP67+dUKGcQ4mbIq
	 XjFfZyLNm7IwsP4JQ+PdN/HuUAnHA+pH4Xa4cob88joN+PcCKMJmldJEN5vYWOlQxK
	 O85L6l7Ipc4Pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 094EF4FA4F;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:37 +0800
Subject: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing
 changes
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=4140;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=obRLNxQ0dDL4AjaOzwQA3156D12H2K4FtEhGYBcneME=;
 b=aQt4M+ghhcLVRjW2ziZ+SFauMyCg4j+Q/QxYgCmu36FOKbweX/s8SJuF5r2GsmD2ufAA4Jqft
 QBEYHUdU3zxDSvDjgxd/vX3D1A5rHsoX7kmSyDCUJMg8sZu0ydb+Les
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com

From: Ridong Chen <chenridong@xiaomi.com>

folio_update_gen() and folio_set_lru_refs() always end with a
try_cmpxchg() on folio->flags, even when the new value equals the old
one. The locked instruction still takes the struct page cacheline in
exclusive state.

That is common in practice: a folio mapped by many processes is visited
once per mm during a page table walk, and after the first visit it is
already in the youngest generation with refs cleared and PG_workingset
set. isolate_folio() and the eviction paths also call
folio_set_lru_refs(folio, 0) on folios whose refs are already zero.

Break out of the loop when the flags would not change. The update is
complete at the point of that read: the flags already hold the target
value, and a concurrent change to them is ordered after it. When the
cmpxchg would have succeeded, the value written is the same, so no new
state becomes reachable.

What the patch drops is the retry. A retry re-reads the flags and
recomputes new_flags from the newer value, so it overwrites a concurrent
update with what this CPU wanted. For folio_update_gen(), a walker that
read an older max_seq can lose the cmpxchg against a promotion done by
another CPU, and then write its older generation back on the retry.
folio_set_lru_refs() can likewise clear a refs increment that raced with
it. Breaking out keeps the newer state.

No caller relies on the full barrier that the locked instruction
implied on the skipped path: the eviction and isolation callers run
under the LRU lock, and the others (page table walks,
folio_mark_accessed(), lru_gen_clear_refs()) only care about the
resulting flags value, which is already in place. Note that
lru_gen_inc_refs() already returns without any atomic when refs is at
LRU_REFS_MAX and the folio is in the workingset.

Tested on an i7-13700HX with turbo disabled and the performance
governor. N processes map the same 2GiB tmpfs file (huge=never) and
read every page, then one aging pass is triggered on their memcg
through /sys/kernel/debug/lru_gen ("+ <memcg_id> 0 <max_seq> 200 1").
Time per aging pass in ms, median of 5 runs of 10 passes each, averaged
over 2 boots of each kernel:

  processes    base   patched
          1    32.9      31.7   -3.5%
          8   195.1     160.2  -17.9%
         32   755.8     592.2  -21.7%
         64  1597.2    1260.6  -21.1%

With one process, every visit changes the generation, so there is
nothing to skip. Before the patch, perf annotate attributes 53-58% of
the walk_update_folio() samples to the lock cmpxchg in the inlined
folio_update_gen() in this test.

Reviewed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: adapted and rebased for the series]
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 2 ++
 mm/vmscan.c               | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 48d617bb04e2..a86f680f1257 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -255,6 +255,8 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	do {
 		new_flags = old_flags;
 		lru_set_refs_flags(&new_flags, refs);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd70cbdf461b..c1b24e4029e2 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3337,6 +3337,8 @@ static int folio_update_gen(struct folio *folio, int new_gen, int *type,
 		lru_set_gen_flags(&new_flags, new_gen);
 		lru_set_refs_flags(&new_flags, 0);
 		new_flags |= BIT(PG_workingset);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
 	*type = folio_flags_is_file_lru(&old_flags);

-- 
2.56.1


