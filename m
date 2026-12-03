Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317424;
	b=AzzFxeyP/udmI9aGbmagN7ubs99knNf4mWvIEJVTZ/H9hksPo9PCkaBNqRVWNpyUgAJd
	 PgufyoeQfEIIOu2NOFgjlhV2DtgrhvWjVh67aeUEOUE1PqgAFdAYzyYaaZXSM7Cy97Oes
	 XYwSfdZ2bsqNE50eAUu/2y04VKaWf4H6XSlG7zMQN9A08Z6bFqdRqxJQPqph33fc0ENnd
	 q3HKpWzEuXhL5jKbGhFz0mFvcfem4l+CPAnzRispp2ym0tJeZzEUQc5MvsyQQtdiaq43B
	 ibaXX8kN3URWZWSIzbBncdC9zqgha7QTj3ePOLLfgW8WK1EOcVAus1FLL2NTz3XTuVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=RDKreiH5mT6Z9tMv7+G9UBl8NUaskik1GMrm7olITTGHvplc3iHN94gq4HBuv2uvRw1l
	 etYdGtarczNDVHp1QWGvSSEYcewsZtF46WClqwbxflL4ujc84JY+XF7yXnPGu1Zk7Ey/h
	 nCTeDSLr1nT1OKWms/s7nsItV7wQXQzZXYr78doLpF1nnfln1WhwMGpiMK7REjDE49s+J
	 7tOkc290VyXWDpjH3sUBWQU4UFNXu4E5kEyEGKOcsQTaxNCg2IF/mUaKQWU5o5QfbSQL/
	 d/StxTr6MQoidfVjIEN8f1FgQiL7XolnqZ0i2j6/nlWN8xREvBKSLdZD26lQwrpb9XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpPRcg0Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23138606A68F;
	Thu,  3 Dec 2026 17:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpPRcg0Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317423;
	b=xtbJyRfAooztQNOw9ni6C406yFUmWUaY09fdF+opsTt5ijBH6zcY5O+zgN7fjBsRi0WE
	 RD1d2q9WrLLLhYKJOSRndJv1HjUL9HBDkcz6BJEvmQ55m4oiORS0NB8rARYAk6/Vb5xcH
	 VuopCA41UFzbpSCCBRTIE0WuZyfSKr3L3T3FIlNqz/WMqEDBUWkx8p8P/GK9dA/mEan0O
	 qErCZxnMtJEIgSg/e62MWiOd/VBCbDm2DH0ofKUKw5/eteyNAEURRabu9fGKVTSGhIFCT
	 qdKy/C9tbdXUGUqyfqXSXL3AyNrpsHgP4oJqZ9ZdJkNmdtYgMtuh6ZjJQcf8Q72ARJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317423;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=Zxo04EWrTh4tOUE1l+1zf5GFKxxRyBVUp3nYwuU/Ka1UyyWnnGHGpPYzr+vSzkqN0fJ1
	 asKnEDL+JJllYfYOykJF92BfvpQN/JR2Lyh9Dywy+M3E9GIgTYUyLvsMxdGhyCTht2Uce
	 sX1F8suqrjSdXZCaZAG07xvMdpHoMVDb0eSoeZFDoSprB9JIl+ETpcLrMkRLBeH/N4Gkt
	 Pj+83WwYpjrAOxckbsBsbJz9/v2cAcEY3pohTuYXk0EHjooCupGiO2hDqngIqBZmTcSII
	 YmxCiMWked36+9EVI3d0xC/CvDb10qlzEQmfRswyjs/bKSc9P+fttLQAknh2+kdwxZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B9301F00A17;
	Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317423;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jpPRcg0ZSijJXaLiACv7Onsn12EuP/CbZGhEf91uRU8MqLkUEQzZifLLADEq+SVnh
	 joXhGAGoiC9/WcuhrFvlqpN3aEBFchmHzFo28ebwfIn4IP1Ufeh4yza5mLG8mQU6QD
	 QKIGg2I9pjqLmiZz44/4Jr38g1WJNvUbESg7398LdsBaMk/3W52mf6048I2wRKqCgp
	 NkbRFzLM9OBtg5VQrFGjdGXcHEMeAbpQmaBkRas3LAYpIANgGvrAke5O7VBf2hiAya
	 iO5yEv88GpNEzkIGmFpFnixXpbo7a7nNNO2/BrBXCWJa6dxaI/yEqgOSL41K+1rm1w
	 yY/LkOr6PVhrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 483E54FA83;
	Thu,  3 Dec 2026 17:02:53 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:50 +0800
Subject: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec lockless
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
Message-Id: <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=8762;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=B6cfyKHpHRtxbghC1y18NMl8/bjdbkbGO+Yh1HGc54s=;
 b=QRjTqe8aaxx0PRf/itWHSlpPih+DuC/yLUJU394WAosb7IEZGBV2ZM/FfQYt/tZdxDyK/0LS/
 OTEzCw79wXVAkWqePC27NuNzfShPU61voQExHvB41rBtuM/j5Th2Xu0
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The lruvec spinlock in folio_inc_lru_refs was only taken to keep
concurrent aging from corrupting the size counters.  This is no
longer needed: the per-generation counters are atomic, and the
active/inactive ABI counters are updated per folio and linearized by
the CAS on the folio flags, so concurrent aging can no longer corrupt
them.  The same argument is what lets folio_reset_lru_refs() update
the counters without the lruvec lock.

Use folio_lruvec_live_get()/folio_lruvec_live_put() to hold the RCU
read lock around the lruvec lookup, drop the spinlock entirely, and
update the active/inactive counters with __update_lru_size_lockless(),
like folio_reset_lru_refs().

Without the lock, aging can advance max_seq while a promotion is in
flight.  Generations are indexed by seq % MAX_NR_GENS, so the folio
flags can return to the value read earlier and the cmpxchg succeeds
with a target gen computed from a stale max_seq.  Recheck max_seq after
a gen-changing cmpxchg: if it moved, account the committed update and
retry with LRU_REF_FORCE, which promotes the folio to the newest gen.
The retry may count the access twice, which is acceptable and avoids
folio_activate(), whose LRU lock causes latency jitter.  smp_rmb()
orders the flags read, including the one returned by a failed
cmpxchg(), before the max_seq read.

Also simplify the post-CAS accounting guards: gen is only assigned
non-negative values after the old_gen < 0 early exit, so gen != old_gen
implies gen >= 0, and lru_gen_update_size() needs no explicit guard.
The active/inactive ABI update keeps its gen >= 0 check because an
off-LRU folio has no lruvec to update.

Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++-----
 include/linux/mmzone.h    |  3 ++-
 mm/vmscan.c               | 63 ++++++++++++++++++++++++++++-------------------
 3 files changed, 46 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e198456e0607..fcedcb41ff8c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,10 +358,9 @@ static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 	       gen == lru_gen_from_seq(min_seq + 1);
 }
 
-static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *folio,
-				       int old_gen, int new_gen)
+static inline void lru_gen_update_size(struct lruvec *lruvec, int type,
+				       struct folio *folio, int old_gen, int new_gen)
 {
-	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -443,7 +442,7 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	/* use the refs from the atomic snapshot to avoid raced update */
 	refs = lru_get_refs_flags(flags);
 
-	lru_gen_update_size(lruvec, folio, -1, gen);
+	lru_gen_update_size(lruvec, type, folio, -1, gen);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, delta);
@@ -462,9 +461,10 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	unsigned long flags = READ_ONCE(*folio_flags(folio, 0)), new_flags;
 	unsigned int refs;
 	int gen;
+	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -485,7 +485,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
-	lru_gen_update_size(lruvec, folio, gen, -1);
+	lru_gen_update_size(lruvec, type, folio, gen, -1);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, -delta);
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 42afb5375c27..14c58bbd1606 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -540,9 +540,10 @@ enum lruvec_flags {
 #define LRU_TIER_MIN		0U
 #define LRU_TIER_MAX		(MAX_NR_TIERS - 1)
 
-/* Access source flags for folio_inc_lru_refs() */
+/* Flags for folio_inc_lru_refs() */
 #define LRU_REF_MAPPED		0x1U
 #define LRU_REF_EXEC		0x2U
+#define LRU_REF_FORCE		0x4U
 
 #define LRU_REFS_REFERENCED	0x1
 #define LRU_REFS_WORKINGSET	0x2
diff --git a/mm/vmscan.c b/mm/vmscan.c
index f30c80c738ca..8d365f80f43e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	long nr_pages = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen;
 	struct lruvec *lruvec = NULL;
+	bool aged = false;
 
+retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		new_flags = old_flags;
 		old_gen = lru_get_gen_flags(old_flags);
 		old_refs = lru_get_refs_flags(old_flags);
-		file = folio_flags_is_file_lru(&old_flags);
 		refs = old_refs + 1;
 		gen = old_gen;
+		file = folio_flags_is_file_lru(&old_flags);
 		if (old_gen < 0)
 			goto out;
-		/*
-		 * Lock the lruvec if the folio is on-list. We are already
-		 * doing lazy promotion so in theory we don't need this,
-		 * but for now, concurrent aging would still corrupt the
-		 * size counters.  This is a temporary limitation and
-		 * will be lifted very soon, so the lock here is not a
-		 * performance concern.
-		 */
 		if (!lruvec) {
 			lruvec = folio_lruvec_live_get(folio);
-			spin_lock_irq(&lruvec->lru_lock);
 			lrugen = &lruvec->lrugen;
 		}
+		/*
+		 * Read the flags before max_seq, paired with the store of a
+		 * gen, which samples max_seq first.
+		 */
+		smp_rmb();
 		max_seq = READ_ONCE(lrugen->max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
 		if (old_gen == max_gen)
 			goto out;
-
-		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
-			/* Promote second page table access or executable */
-			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
+		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC | LRU_REF_FORCE)) {
+			if (lru_refs_is_workingset(refs) ||
+			    flags & (LRU_REF_EXEC | LRU_REF_FORCE))
 				gen = max_gen;
 			/* First access only defers eviction of an old generation */
 			else if (lru_gen_is_old(lruvec, file, old_gen))
@@ -932,20 +929,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
-	if (gen != old_gen)
-		lru_gen_update_size(lruvec, folio, old_gen, gen);
-	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && old_gen >= 0) {
+	if (gen != old_gen) {
+		/*
+		 * Gen-index reuse can fool cmpxchg(). Retry locklessly, accepting
+		 * an extra reference to avoid folio_activate() latency.
+		 */
+		if (unlikely(READ_ONCE(lrugen->max_seq) != max_seq)) {
+			flags = LRU_REF_FORCE;
+			aged = true;
+		}
+		lru_gen_update_size(lruvec, file, folio, old_gen, gen);
+	}
+
+	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && gen >= 0) {
 		enum lru_list lru = file * LRU_INACTIVE_FILE;
+		enum zone_type zone = folio_zonenum(folio);
 
-		__update_lru_size(lruvec, lru + lru_refs_is_active(old_refs),
-				  folio_zonenum(folio), -nr_pages);
-		__update_lru_size(lruvec, lru + lru_refs_is_active(refs),
-				  folio_zonenum(folio), nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(old_refs),
+					   zone, -nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(refs),
+					   zone, nr_pages);
 	}
-	if (lruvec) {
-		spin_unlock_irq(&lruvec->lru_lock);
-		folio_lruvec_live_put(lruvec);
+	if (aged) {
+		aged = false;
+		goto retry;
 	}
+	if (lruvec)
+		folio_lruvec_live_put(lruvec);
 }
 
 /**
@@ -3595,12 +3607,13 @@ static int __folio_inc_gen(struct lruvec *lruvec, struct folio *folio,
 /* protect pages selected by the tier PID controller */
 static int folio_inc_gen(struct lruvec *lruvec, struct folio *folio, int old_gen)
 {
+	int type = folio_is_file_lru(folio);
 	int new_gen;
 	bool gen_increased;
 
 	new_gen = __folio_inc_gen(lruvec, folio, old_gen, &gen_increased);
 	if (gen_increased)
-		lru_gen_update_size(lruvec, folio, old_gen, new_gen);
+		lru_gen_update_size(lruvec, type, folio, old_gen, new_gen);
 
 	return new_gen;
 }

-- 
2.56.1


