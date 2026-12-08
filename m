Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761480;
	b=4glG1f1cUOjO+yhr0GtyLKsaWiB6rjiZzYhjc2f8jSaV6OTR5WMnAwomguBE6KP/upVN
	 DSe+qXfgtC9GX9xz1JjAWBdZMZN5RWeyz313cNmt4Ajis5VUzKYoKU8dgzdIu3qB8r0wq
	 NkbwNgWmz0WjrMSjDvMNOc9qxYEDizBCGwl74dyLKxPYR05Huj4jqzxsZR94BzvkmeZo/
	 8Xb5KltGUaaTRAv7cQ9IYpkoWJjUHtDLaBnromPBuGaYojmRwGLTkRCI06072BCG9rp1w
	 BcJSsiVKQDoIxYsIBwqi3eIlQ6FaS2qFA4RJPzeMmRWpUmXn2mgr0OI+Cp1mUGT0wHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=hu/z9cXZu950LFVusR9ee1ZBGaXklWEx5bdr4G8RaJEcd+KTbT368dyV23fwNaVt9bQp
	 UOtxGQ8y7YpbtaLGLycM9kt+XKNgF7I+02VmDhOLhdZ0Pgj+0x09ONSjuv4pes60tRDZH
	 bXTZXZ45S/ekQKg8dbhlnfUJ2RxPFzq6TGhAVL82f7DOtHhxthcs5Hl18aFFgD7PZjVYH
	 dNab08PL75c37E68DG9QvrRXcV4Hsd6t23poY/8TJiRz0CrDSqzntOHIxBqQpzW5Lwavg
	 s42FVmo/PzLj9CY4sgWHR+4XpRRBmeOtA2Ej3+xxB4nh4PtmFxbwqSYO9b5wxLREtLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUJbz8K0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476F1606A33C;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUJbz8K0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761479;
	b=01lq3xFXhc+KZIpMQuawypvfN9ahhYeey/J/TvGXo0AqTU59AbRVlrRIoPVvH8FdQPrx
	 4v9SF3VxQGdQtStVCr6kA2pWSa8VIbaPmsCEjcsLHdl6iXx/NqkrJ2U/5WLZ5asqoizqj
	 /vmay6SwSeqPCD48VdTBNG2L7a3AtJos16fgSnkF1QDXSofcVXEB2+Wphn4yZkrdptpI3
	 oScbNNbAuZHyppPAS9IvGjUAjr0qsMLS9AXIEkN91V5M3LFfsy78Fi7EiNvZrWdw86SIR
	 Rgz6bbYUtHl/pKWm8FgbNTUpR1KoHT4k2GkLklaRVF2SDIJGtaktLGgT4FOwq6DMSzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=q82ZehaMakj2T+RPQsvEamnnHYk4UbKsErtoKuw5VkxPXJddosvGQeypFQgL4m89PEEI
	 PRBOqjIhDY6KS8NoVcQmTlsfFmtQj0kte6lca7+vjx4/49ijkJ/XiMOZeAZmLoFzrm2CA
	 vz9Jvy21D/YkbD4Ua6Flbu82QXqrJPOgNWEA0YPlHQLVtXI+3mTjoZVPNvlBCIxkBGXzl
	 AYyC1rLmA9aa/dwX+9wdfy2/+wqrmF/j15ouRY9BRXqYfU2ALmrnAXc7yUzHe520BmB47
	 /IkTjCLd7K4qYIPcPEBNvQpXtJVMzh24UgMiRVzfKFVVb/HY6ZfiBiJ2E4JV/eSlxRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D41171F00A07;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761479;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UUJbz8K086KWJBtgyRG2NRWOYk/iYHIycVC6Pvg3wqdEtLpy+iZMQZMKuUYfdfuos
	 1w8AotxsRxkhahe1KNPajY0d0BjJkLVajWYnA8kmjZJBLvRye/uEn/FlYHnw/su3J7
	 3jOrQ5Iyo4WWNDHn6jcarn+ayOcuMP/DUshnAruUNNYbeCvqDQwJGm2HkzHdfZeqhU
	 HWErX/Cxgb1otfNNO7Ey4CRbrMt0yWiQICGcz1gDhTOHI6I41XMVmHBL7K88jTT3YJ
	 r/TbMZg70+3tMApJ4HWTZjEm5YgxGVGQ+k5HzeJd0aFv/WyBt05mM8E4VGGp8HzuM8
	 N6fYUKF3CSYCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C9FC5154F;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:31 +0800
Subject: [PATCH v9 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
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
Message-Id: <20261209-mglru-fg-v9-1-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=QynBJfdaa/sFwF+BQ1CMao8O32YlJ/FMth5MT4ifFyE=;
 b=eBP8GkWrwqt+qDP/FZHRT/doOPMABDeMbC6HX1PIQcjhCsBamFz7+HuSRegVSZvuFvSXc3bCw
 jVvgwAdIUQHDXYZX7ZTriX0ZIeGYmYlAiDz/UqTT942MCr3fyVRY1Zq
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

To enable moving file pages in folio_mark_accessed directly and lazily
for MGLRU, allow updating the LRU statistic atomically without holding a
lock. It may cause temporary counter underflow, which should be fine as
the counter is eventually consistent and only serves as an estimate.

Use a standalone helper and leaves __update_lru_size() with its lockdep
assertion to the lock holders, which may batch the updates [1].

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.com [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2@linux.dev/
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 27c7bba542bc..02a09a2aaf6c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct lruvec *lruvec,
 				NR_ZONE_LRU_BASE + lru, nr_pages);
 }
 
+/*
+ * __update_lru_size() for callers that don't hold lru_lock, so can't rely
+ * on it disabling IRQs.
+ */
+static __always_inline void __update_lru_size_lockless(struct lruvec *lruvec,
+				enum lru_list lru, enum zone_type zid,
+				long nr_pages)
+{
+	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
+
+	WARN_ON_ONCE(nr_pages != (int)nr_pages);
+
+	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
+	mod_zone_page_state(&pgdat->node_zones[zid],
+			    NR_ZONE_LRU_BASE + lru, nr_pages);
+}
+
 static __always_inline void update_lru_size(struct lruvec *lruvec,
 				enum lru_list lru, enum zone_type zid,
 				long nr_pages)

-- 
2.56.1


