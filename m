Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761484;
	b=5CNj/86gWX+5hHYRIc5Jc0zZzNZpUye6BT7wLAVoXhIN8KNYuE2YaIiuQepz0I8gUJBW
	 Um0Oq4I/HmSOHjWxsdOVBm6Obq6W9L7pGqmAqBWTakTsgbNHcdY5W0Z5RcVGK3do7tX0L
	 hpOx9bRKzHm+vpcOdIsNXz2x/KvTKAawpRBc83Ru0BknrCAXAtIGTyCMmIJgzMuCGqUAQ
	 1MF6vO29vipKN3ciIZ+qQOHIRHvVqqYbV1lsFQeP0RdRPJQjLj4XgP9q+uppy1C5a8ujI
	 t1t/XAEma7/yPwKLzj9DBG8ZS9uV3d8hBEgP4+qi5njxxskEB2/wnkPEYIQnX4DOf/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761484;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=at33bKluCFtEvzX981XEQdvu7lcSNWpmSOK+umda6KeuywDaANA77ujVG4s7t0OqN/ri
	 sqAhGsKYW52P3Vx8s3w5Wpu2ymKPhisUJbST77HAYITk0u5OY236FjdIkuS6oDxZ6b9Y0
	 JaZ0d7LHDLzXARphMOgxC4NFToxN5gdOnIGROHyiYmO0aA9nlD8bmFcqYPoV340BvIMqG
	 /9YM9FjVz1KyI70fb81TkIURAUi+W8fsKLSJvBugBhbLrAdcP4BeVImEv8B2+xxoAXIYy
	 d7VnVVUv59+Jop3YP1jrguSXLNXzYiyL0jQyoFdYkKNRmIEUr4BHfqmees1cC1FRXmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv1CtQ5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC7B606A69B;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv1CtQ5y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761484;
	b=ROJ4/B+eB+KyqHD5qd/Bu7frGi3OJQWe5WklQl1eSr/40SWksqbW+NRPvUHpn++GjS9/
	 qCNiyOgk08XflCjtOCq0kPMrTzX10+BYvtcVKCXRbjWKbudnEjlHA8wzpyZFTnduedZka
	 RRpwH48Vxh/ppGza96H2cu9AAi6SJkd7VIIfCiMlsXriiELIY49ReXKJl12EAMY22h3na
	 GqVkT4/omScJO1Eban/kf6G4kac7vhEITGwfHF4f6+dCJTQd/QUGQpldYdVvSLslQqYTM
	 enPdZvMDSDUVCSxoPgN497HyO/+P/wDA0fjuzJnGZaeweI7kksANjPWYOIJc2GGogbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761484;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=NLueUT2fqu6VgONXuhlyhcq8hKwS/bV3aOT9/C4LZxBSjnLslXjcW6GGWzvX7gge2kRR
	 6MeZgQkTS1ySYv2TR2+x6SSTEtN9kV51vc2fuxGRIA57m1K4pJ+LVDE8Wlq0ZVRjNjhPz
	 0SPKSrGw5lTXIuciGwXyLfaaVUHvZMmV4FYt9VoJCFi2NCKReenJjl3ruDBNbRmIcV5RZ
	 uNjHwSeDEBh8LHO34SAI10sfZicbz2lYIk4avnKQhPagJ6Dns+IDGd+jGp1w+axAJmDOb
	 /2aY8DJqSAjastNvN3FOOpAQoFjJd6HjmsmK+PxCj880n+y6+qAcvbGv6ywCwoIcWlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1124E1F00A06;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761484;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wv1CtQ5yC/c57d2XnP0HoML3wr0Wgh4M862PP5SXwwo9Lp2S6AL1EEt+KqMqTqhWn
	 CG7x/RjC2fcS4+e24RbFPXDxVJdxSgqOFnWQxmj+rQ9lCS4fcB8wggLpkdfQ8I1q6I
	 UCLZEQ1bpvz6PJNrhuLFZjvbLoGZgSuStgPyDA42uyTajVbUPW1K94PfHXOPQS75Z0
	 qfbX58iYLOguXoElyKCKKj8UO29AFOjR8GjpRB94jWGYWasRcqE5DP7gdgmTijCp2/
	 kxIpGLvDhspX8a22I4U91tW+Q7YNH1L2/osE/CgEHC7DJyROLTX8wK272rGpWuVfPH
	 kiYSYDsQgl6yg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6DF551558;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:34 +0800
Subject: [PATCH v9 04/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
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
Message-Id: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=j9hVMTxtPoZhyRqrKh1wNgN5F0akVAhzMG1d5NLPrNc=;
 b=aX08UUeE8rtxnoj5FKOwXrCF8uA2x270TXDEMOV0qdrOK1bUPOhGqSOdswknjRL6GRRHfBFDF
 Ty9k1FlvJEFDMXcj3ad5GA1UTQS+QvCUUCNKAVlVv3Yc3tmt4CixjiZ
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com

From: Ridong Chen <chenridong@xiaomi.com>

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: dropped the comment table part, the series rewrites it]
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 02a09a2aaf6c..b68b971d5a25 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -322,7 +322,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -339,15 +339,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
 	 */
 	if (folio_test_active(folio))
-		gen = MIN_NR_GENS - folio_test_workingset(folio);
+		age = MIN_NR_GENS - folio_test_workingset(folio);
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
-		gen = MIN_NR_GENS;
+		age = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
 
-	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
+	return max(READ_ONCE(lrugen->max_seq) - age + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
 /*

-- 
2.56.1


