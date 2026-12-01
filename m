Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156374;
	b=hyHxqW8WUZJUguofQehRkD335N9jrKYRe9UapR7vZsyvW1DcTKZkWWT7Apm1eEYXwQc6
	 Bi4KxMlGd3zbI44XNmODYtyoiZWqjDxUR7se2QqyuBR8+vAgNW0BqmXvVdK79BknpXUhG
	 ufec8HcDYnz1MQyszm1M58cjgK9pdqi8JOZnHyWG5tUwq6kjx+Emo78Inh8VmqlxOXkq1
	 OEaXREvBiyAe9tyuqYejw2HrypHvJprUx6i4cbReXMENTAMsjWcgwP7Iz2TdtN9eK9OSX
	 9e6bJtECEuXvAhapxUc4UyeGkflGTJhiFJPXKSAR3PA6IWtjxQ85OdUyM90EykZJfQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	b=AGSF8GN5pe0xkhtnO3sKY/VeI8ObVgvaLSCHpIscDa7ymaw0xT9hwyJ/lScFhkjZAxkv
	 NW2ycaywFrWYaFA0YLhxzXfG8bza4RJDTob7Ofs2cxiDYxNXhia6oaX3nzcGy/9x9l5PV
	 Z+WOYifhurhbfpEAu3QCEYWgi4+411IKTK+UWfwfzxS5Fm6AlZYd9lLn2uZt53xw48Zfi
	 gZQzDSNRkz0vNE6o8a0xoKrZGTQrcCYl3yVXtQmNyfYFb6MxOm6Tuu9RNLOkjNDy9/nQ9
	 /KGeOLzQ5n3mOmx6D3mvhJUcvhkQdir+7UtDPNB7f+2fqgjq22JVcGXtysWU0NnIcPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2eayTZU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8A9606A322;
	Tue,  1 Dec 2026 20:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2eayTZU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156373;
	b=W9tE5nK2M+Wr2n6CEz0zzg9svVBniE9eb2ymbTUp9UBQuL7zb8VZ8KiqxKbTqlLJ3D5J
	 IrS6rjk9xtYQ89pKAS0Y3vw3xbFlwHBrCHxoniH1ZoZCDHX8/y435AysP6Dlpl5oN5PNk
	 YJ25oCJcMTGQ0E6F97cpia0sT0KPAGdBNegqS+I+cQgj7ekoFBZvwF/iaI9XMhsJ98Ger
	 fWn6du+WKXVSy866i5EFN1dsnNs0SR6Tsl5CpEOgWa29tBxlNeV6Nu4wFhlNp+/THTUjz
	 calhCnxYUKQYINRith5zGT/wWKB2Nb4fYVXeegMJnhN4MS2FvyzlmSnz+DX5NnJC+1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	b=NBESYyVVehpBN7esrZs/iSUXytTi9zAnodd45Id5M+QENWEQUMWg1lSIDNHHwIle1osU
	 zgmwnGcYVJ/itNGFYtxb/gWQ9qz8SoESIhMruGS9NlKctKGyeWP7NSw1ZpHQ55/9CzibI
	 RvfFqmDeUH6qiWaBONixHFQaG2xuocaMF/oeawfo1Ycx1InM+sBWJVh6BdE2HMvm6YTId
	 nFh+fMCsXueqtMUDgv/0Fqit8Bn+7mEkacOwr8JZszF/6kkqaG7J0fUzm49X2RID/yWmG
	 49KfxkgCXGHswBPRve4raiLMkIF8hERql4WYhFS8G9RqjA2RpcJEhXONLETIUCO+kRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 316CD1F00897;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156373;
	bh=slbhZrmkgOgx0K1L0qHDbww6arhGTbhecxDQGiWURj8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W2eayTZUum2SfJHj8ZMyWayzcpfn5tBqMEQ9UUv2USz9WycNUPdw2+VvZkyUOfrEH
	 ZeRC9mdComecNK0uIPZXj0N6C3hO/dNQeA/I9BnV1bdwKsQ5JEd7MFICvqqiAxvYxw
	 jttXZ76ctfCdDTXA1cEzJssuIJtgVO1AvxtbYw/zEKNRJx1Zzx89e8ox7kIfBNpp+P
	 mMQEYDeOX9aSiapeJDihHAgR8W/z/thWRCPLmWuUhveL1eTK0VkbFORiJQvN4Qm6nv
	 lEh8Fg1stRs6hJ2aKI4uCHu9rbCzeJZRCKz7rEh1oAwFtzcw0NYP13NFWFvAMFs3xG
	 SNuZGY7OTm6lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C4DB4F080;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:42 +0800
Subject: [PATCH v7 02/19] mm/memcontrol: allow update of LRU statistic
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
Message-Id: <20261202-mglru-fg-v7-2-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=qXFuHmDwQBOnKqZ0W0daLMxgdZg0bnsFTnVtBNCG9B4=;
 b=FE9DKqKRDprrSlp7dw3mG5Vk8i0uffWtX/MGk/JssxRgqJ6f3hIFsSm5fqyM4d9ib9k39vkFE
 0lEpl6cdPE2DSE8p6OGvQm+tXGmjEMuaVtA9+t7+xAfHE3W0MLxvQi0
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
index c6aa1d4b69fa..b68b971d5a25 100644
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


