Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761481;
	b=2lWhSwLCd+E1YZcSqzRFVEbTcT3hszKTdm8Zpappy/Tu/8ghfroGISbrUh7YxkrVEfbI
	 tBukC6nPMppEJT7JYXEdPHNKFC1vu19Wk0QpFuqaCH+Ct/evn9Y9YirxygtaOsMd6GCsI
	 PE0Jew2t+S4tXS4r6kSXNkOFZ8WD94EVqFrL5kHuu9vqRb/uI/h6rk3bc+w20E88T6b6S
	 PXDG8cmvgVqrSUR7qAmZ2tF02ZG0QtitDw1gQTV1/0i548Y4Q8LrNUttqxFZUkQ5tskQk
	 XQDYYfEXdmSwqNUqSH6mk9yYLaUnhUNilqllH01GwwBIqgyAvB/C1QHp47Lh7f4cERA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761481;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	b=JXgI3b7c5d5Qfxs96WmMSVH2SkYnxpFi7AT4YsqawyPU/yDwh37ol+NxyXs/hrzyMChp
	 GSOfzbPDACqGf45DAH2aFO+pFpGDZSjNv5fhJQDO2pwsQEst2ARpXFiXmDvl179jrhzLt
	 np8TojyDxZFP15Ns0jbvRR7wuPEQcHSK40Q06KQC8enmuyZNiXjT5MjypQOIaYSL/8GK9
	 ZfOuRiMpPgg3qgfFb1McSRJnM/DNJcpzSnCIp4VAXkR/fYcfHhH5EZh+HSwSgwMoG9wof
	 CjbWM0ISQdsoZcbgEylxY9Kduc9CES6ef59zOPRLUZNoc5Smsl/UKVhq2sTC54YKxbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNQUEOot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87F5606A684;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNQUEOot
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761481;
	b=nBKFgCX9J3qUtSoWhX7iRPnvUM+JhEn851ctWlp7At/ahN+InbBW0MBmubPfUeo6cMA6
	 UZImCaWRdGApHtgocr7izPE+1Qgk1W/gohVnURu3GKvcv1RbUEFxsVP6dd7s/kqZiazIQ
	 DAMdZo+0k/PggYce3Hy6Q6c4OreQ3OgbOMRy0x/va3NdyUaCB0/5q8Oe0x0azvAwAl6Rh
	 TuD8OPb6HhNJlBqmgSL1YvVLGjKcbVWOtZaysXWjmw5B7QbfnVMD4TJFuiIriBNzNsaNh
	 /00sWpIcS70Tk5vDFv3gy1z975Hg1QfA7X2mtaQ/seNff7wL/izTeQ8/SrUGaBqWmJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761481;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	b=ERx3A0bDRjraHSivDFJ4sDyMk+FjvObRf4eAbvi1QWOsJXjEqO8c49ZS8E4xn28Egy9E
	 oUSomHmbQoAaeq+iE+ja7vNglbN7nMYAOGqNoXUpiSo+1eMjyUucLnxMyK2c0+U1No9Qc
	 7gmZ/mvBLIMXLXzvvxQTDlzK/IwbajEzlmbPmWs5GCGv63UVLYwbqy1A4h0HSJGGPCt7N
	 Y1yygCDvYWHNOkjV9JjdDyTIhtpSygAk8tp+XVmtiNsvy+X274sZkCzUalCQIyizDrztT
	 Ng3u9G9q8yal/Xa5oj31Rkj3TG9pDIzmkVAd9l+SJmmxiWimEr6WbqieiClOsmGglyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6860C1F00A07;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761481;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QNQUEOotEkZaf1VQBOgwaoV6VOaonys1XS+6wMqtdM68DQGUiZlC5wSQKTKD7wybK
	 21z2qwTxFXsDPu8vdVg68Rdsw837pRs/tISuMQRdVXJ/w/f8pfAJ5AESQCBWV+xFPv
	 zNb6yBJmIrXUE+iNWwWXS3IoXgkLElOJ3RRVHyIOzlvbk+DBv94D8PncjhEsJIIrYR
	 8xoDoObAl9718t/B/Z58k6kqlQDqvyaFA5Uuww4eT0fIygRAMBxD8foVJA5+gGvDb8
	 xC47XRwCIqZOA+tPQw6/yTd89oG8pabFKycZPdbu8HP1VcfNXoLOZjSZ8L6C9pt0CM
	 KwXX0hQjXX9+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8ADEB51550;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:32 +0800
Subject: [PATCH v9 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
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
Message-Id: <20261209-mglru-fg-v9-2-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=3588;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=30OiqWlfcVeAp+Oin/rm1ktiYI9VpCMteIsJBA/cLUE=;
 b=1WbKhUEgpukT5ZFHmcv29OuqWcPXbBPHdCYuf3D4VT3UMM0hLYeDfxaRzaXA0sUjbZHORJNnW
 FKvNN1gJbOKADDYDo6hQHGOwqhhQRonZUUfahVBlYUIcRApe+FA7CCh
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

lruvec_page_state_local() clamps negative values to zero on SMP.  That
is right for readers reporting page counts, but can be wrong for
reparenting once MGLRU updates the counters without the lruvec lock.

Reparenting runs after the forced stats flush, so a negative is a real
balance that has to move to the parent, not be discarded. We will
introduce lockless MGLRU promotion which may cause following problem:

 1. A refs CAS on a folio on the child's lruvec moves it from
    inactive to active, and its active/inactive counter update follows
    as a separate step.

 2. A concurrent isolation of the folio reads the folio as active,
    debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
    to it.

 3. The child is killed, and the two __update_lru_size() calls from
    step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
    +delta.

The child is left with NR_ACTIVE_* -delta while the parent holds the
matching +delta, and reparenting the child's raw value is what cancels
the parent's credit.  However, if the child happens to hold few enough
folios for that counter to be negative, lruvec_page_state_local() clamps
the child's negative to zero, which drops the debit instead, so the
parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
total overcounted as well, permanently: the child's local counters are
gone once reparenting is done.

So use a raw signed helper and reparent with that.  Ordinary readers
still keep the clamp.

Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/memcontrol.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 18582b3c674e..1c2ef5af1599 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -572,11 +572,10 @@ unsigned long lruvec_page_state_monotonic(const struct lruvec *lruvec,
 	return (unsigned long)READ_ONCE(pn->lruvec_stats->state[i]);
 }
 
-unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+static long __lruvec_page_state_local(const struct lruvec *lruvec,
 				      enum node_stat_item idx)
 {
 	const struct mem_cgroup_per_node *pn;
-	long x;
 	int i;
 
 	if (mem_cgroup_disabled())
@@ -587,7 +586,14 @@ unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
 		return 0;
 
 	pn = container_of_const(lruvec, struct mem_cgroup_per_node, lruvec);
-	x = READ_ONCE(pn->lruvec_stats->state_local[i]);
+	return READ_ONCE(pn->lruvec_stats->state_local[i]);
+}
+
+unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+				      enum node_stat_item idx)
+{
+	long x = __lruvec_page_state_local(lruvec, idx);
+
 #ifdef CONFIG_SMP
 	if (x < 0)
 		x = 0;
@@ -605,7 +611,8 @@ void reparent_memcg_lruvec_state_local(struct mem_cgroup *memcg,
 
 	for_each_node(nid) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-		unsigned long value = lruvec_page_state_local(lruvec, idx);
+		/* Reparent the raw value: the clamp drops the child's debit. */
+		long value = __lruvec_page_state_local(lruvec, idx);
 
 		__mod_memcg_lruvec_state(memcg, nid, idx, -value);
 		__mod_memcg_lruvec_state(parent, nid, idx, value);

-- 
2.56.1


