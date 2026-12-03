Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321924;
	b=oSsijpu1MFDmX8PGKFWQ8c6puhOWqChfz5bzO5SVl8nv8LmuSHSlVGj6D9Tj5mx/aa/Q
	 nbmB1zG+6RDw1bhDA4S/1ec/zd512qf7jDqqYQmm1trwt9szZEXAaZkzsh92uKxuCxtnq
	 HqTE7m2WRXs1kI+q6IFuEkl9JR3b0sKOkZnkwcXEBSY1wXJSaRUBDaHUQ8DPEZpTfOfeh
	 vOuxG5tcfHoVcidGpAVx6jJf17ODBFnElGafN35XeosAIA/jN+Mo6ca6qSnEzaoJLJ2Fc
	 KUNq2Z6LMhCqBIwQK/U8ncSbmQE73OOhVQAZWEi/WA+lfZh5TUqoM8htpLxOZ20vaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8tvxeo7ih1ienpmgaeWh/WH1I2IIyvEQRFwy8PVKbfk=;
	b=f0wAU9J3NT/Kdy7s/ruf7EsXSvUrYhFvnPenKudeCDaOjsHdiGLqchuf33FY/dedzqE2
	 LzakSP+kLMkhlGUc3EO3kOGoFNjAi6oG3VcRpRkdhmiGAha7jdeVYI0IaksERnKing6dg
	 ADipMWaBGXOVbIeSL312MNTYmS4r32YXB4Ntqeh/hD64j4OIW6XcrKHsEikG/eHJyNZFF
	 8BQHlFd5jVUh3EcDaSb+s6OPI4oBSxaev5Cl7Z7V6S6zo0Bfc4DMU83BTDdF19F1x4gT2
	 LOoYopdyGvQwvJCU62tstqlWaze9Yyoxk6Z0SLkIvsVavCSRig7laT3APaCjr95DjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X2RB9C51;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843EA606A322;
	Thu,  3 Dec 2026 18:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X2RB9C51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CAA1F000C1;
	Thu,  3 Dec 2026 18:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796321924;
	bh=8tvxeo7ih1ienpmgaeWh/WH1I2IIyvEQRFwy8PVKbfk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X2RB9C51nMl3q7+0Jn5WdwmvU+cfM3ue7Ra6HqfDPeXYUnezQS28DVFNiWcNcVeex
	 PVMHysoVqMnYjADvhAhMXl8oApZw218jrNGV3eLrOP42yyDHoBPDoMD9npL7WCwRe1
	 sb/DkRhe1stkzn4pYudIJ0XQDTmQeBL0fIMNoGyw=
Date: Thu, 3 Dec 2026 10:18:42 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kasong@tencent.com
Cc: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>,
 linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>, Muchun Song
 <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He
 <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, David
 Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka
 <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat Pham
 <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, Zi Yan
 <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins
 <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes
 <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, Vernon Yang
 <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, Tal Zussman
 <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, Xiang Liu
 <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, Zhao
 Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>,
 Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>,
 Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi
 Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 damon@lists.linux.dev, linux-doc@vger.kernel.org, Ridong Chen
 <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Message-Id: <20261203101842.7f85da8e6bc5deaf7bedb59c@linux-foundation.org>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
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

On Fri, 04 Dec 2026 01:02:31 +0800 Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org> wrote:

> This series implements MGLRU-FG following the idea proposed at LSF/MM/BPF
> this year [1], based on current mm-new. Depending on the workload, it
> improves the performance or reduces IO by roughly 10% to over 50%,
> fixes multiple long-standing issues with MGLRU metrics, and drops one
> page flag.

Thanks, I've updated mm-unstable.

> Changes in v8:
> - I ran a few end to end test, no observable difference from v7 as
>   the code is basically identical, but micro benchmarks seems very
>   slightly better.
> - Fix Zhengzhuo's tags, collect new tags,
> - Foldin a micro-optimization from Andrew:
>   https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
> - Fix a racy usage of folio_set_workingset in MADV_COLD path, due to a
>   rebase mistake in v7.
> - Fix a potential RCU lock warning during intermeidate commits, do not call
>   folio_lruvec without holding RCU lock first. Final code is identical.
>   And slighty change the patch order, helpers come first, then MGLRU changes.
> - Link to v7: https://patch.msgid.link/20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com

Here's how v8 altered mm.git:


 include/linux/mm_inline.h |   22 ++++++++--------------
 mm/madvise.c              |    2 +-
 mm/vmscan.c               |    2 +-
 3 files changed, 10 insertions(+), 16 deletions(-)

--- a/include/linux/mm_inline.h~b
+++ a/include/linux/mm_inline.h
@@ -464,8 +464,7 @@ static inline bool lru_gen_del_folio(str
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
-	unsigned long max_seq = READ_ONCE(lruvec->lrugen.max_seq);
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -482,7 +481,7 @@ static inline bool lru_gen_del_folio(str
 		gen = lru_get_gen_flags(flags);
 		refs = lru_get_refs_flags(flags);
 		new_flags = flags & ~LRU_GEN_MASK;
-		if (!reclaiming && ((max_seq - gen) % MAX_NR_GENS) < MIN_NR_GENS)
+		if (!reclaiming && ((lruvec->lrugen.max_seq - gen) % MAX_NR_GENS) < MIN_NR_GENS)
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
@@ -535,24 +534,19 @@ static inline bool lru_gen_del_folio(str
  * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
  * everywhere else.
  */
-static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
+static inline void folio_inc_lru_refs_fast(struct folio *folio)
 {
 	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
-	unsigned int refs;
-	bool has_gen;
 
 	BUILD_BUG_ON(LRU_REFS_REFERENCED >= LRU_REFS_ACTIVATED);
 	do {
-		has_gen = lru_get_gen_flags(old_flags) >= 0;
-		refs = lru_get_refs_flags(old_flags);
-		if (has_gen || lru_gen_enabled()) {
-			if (refs)
-				break;
-		} else if (refs & LRU_REFS_REFERENCED) {
+		if (old_flags & BIT(PG_referenced))
 			break;
+		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
+			if (old_flags & LRU_REFS_FLAGS)
+				break;
 		}
-		new_flags = old_flags;
-		lru_set_refs_flags(&new_flags, refs | LRU_REFS_REFERENCED);
+		new_flags = old_flags | BIT(PG_referenced);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
--- a/mm/madvise.c~b
+++ a/mm/madvise.c
@@ -380,7 +380,7 @@ static void madvise_cold_prep_folio(stru
 	if (!lru_gen_enabled()) {
 		folio_clear_lru_refs(folio);
 		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+			__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
 	} else {
 		folio_test_clear_young(folio);
 	}
--- a/mm/vmscan.c~b
+++ a/mm/vmscan.c
@@ -1004,7 +1004,7 @@ bool folio_reset_lru_refs(struct folio *
 		reset = (gen != lru_gen_from_seq(seq));
 		if (lru_refs_is_active(refs)) {
 			enum zone_type zone = folio_zonenum(folio);
-			enum lru_list lru = type * LRU_FILE;
+			enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 			__update_lru_size_lockless(lruvec, lru + LRU_ACTIVE,
 						   zone, -nr_pages);
_

