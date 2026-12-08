Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757940;
	b=hJSM/uZTFnrJpHfPiX4VErs7tnMj8zO+F59r5TaCPGQr75urXo0xgjjr9yFnudGLHqaY
	 1+6ID19fLGUVF2WYxbad/NI5RUccjOO/TaDS0HN8QsriMrcW0Z2Nw3D+x94hUPxNMy1i1
	 Wu+cNsgkn1oB3muvy/swheUHRJQlepdDislXN0nAGBKSPoZ0gPEZflKPX/YcfB1TmyoSP
	 W+jEj/07DbAQ5zCx3oyBakHoICs/dLrwqCaVviaVllGEM/xEVexhleTOY+bzgfSGoqTmO
	 +s6cmP0MAnQtEuDO3cGfnDDaCjgsXBtCCiLWFVwK7wAAN+Cgp9tjgkLk/k4CJLj9JuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	b=eec9swMAlkxL3ViWIJsvcZwpO4srdV7KTP0QyQmSDwJatgBV+dvRRiettISZqoHvE/DK
	 U4hgzTmKHaGmgro7bUsA+m9jBRgJ3jrYCLTpi77fnPINKBAPAxrvbs9koRpF2qUSIwMLM
	 F4ojgGw8UH7/pJINrZzRD0zWDgZcZMdbYie1Kz3TgKXw2ZpG7cjJrX8rXwYExW6ou+jDs
	 z65snYKaYSu2VpWbPcEiNjxw8QcaBoKL9CkfU+dq/AWJdR7MkoBDSYKLaw1nsVKa+n7cT
	 QJ76lESMsOdQh3Pe/e+hd8lvM25QHjtF3udtztUc7WU5V00ZMT0hHJryDqlq8F/6jCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM3dvhZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F1606A6AA;
	Tue,  8 Dec 2026 19:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM3dvhZP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757940;
	b=UxYDBKa5IWjcBk/stpUwzAlFs2u1Z7SwHqyvOylclITdc4iqDYrI4973Ab7BA3HTqXdm
	 lhKkqG/K0v3LIF1zldnyverQEE8PbMBUcOdPCAt792XlfPgiIYZMmjlYVxTwpgNwoQUIk
	 yr0pcFgpTHlYW0AWxLt0RaH7OpJkryQz78+rdV07w8ICAZ5RkyXd/EUmisoiBaNmw9MCe
	 VwBsYoM59XfY2skPSEmCG4ZLF2RJkG6CqAwU1yPi2RKTD7Go5fNe8lgwFuXKi/3xqZ304
	 UU3KVlVdM6Loh3skjae3LB/Zkht564VBHpQLnfvG5M/HP3pNw1Fakd5c0mEqGI9wL2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	b=YZOtM5F4Eqf/tdkqFtnhccgXNl+R9mtOQ0BTnyS61eYAkFuXqgs1wKajtz+1fXSQLBFT
	 wXwPzhRfsdPPyecQui0Ivg377tl/ZMahNparMB87QQNr4/Rvo3fQ2iZCyX0nsVoqpzbTw
	 +k6ll5hP7eND2ARpfA6Z9TmvFkztUWyOhGA8x2D+bnSiJ5kE1HmByQTqh72Y2SU6vxo+K
	 kVCFodhNU1m95SbKZfWs4smVsOABIN/FNkKAWKPBtVMk4h36HH6gbLRZzltCKRUN/116G
	 vwL3YbYCEFoeQg1qCBTW2OkfZ5PxUSHwixig8S825ZIkBLTk9qTsXYHJ6MQuHMBe0uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18B4A1F0092B;
	Tue,  8 Dec 2026 19:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757940;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fM3dvhZPxwytQRthr0ZtS3S1V11T0BuL1SBrqTbQJxW0Ih3EShL36vqIpMsXeUrmN
	 HCmRVKp2FhXIfqTOLLavYDbCgUzATPeYuh8gocIIGvYwmMXt5hnGvy2IDz5FnBx58k
	 49JR/QJILMnkZr4IMVUkXPJhZ1pKUTrxfq/XrTRtfPCoTOujZ+tv1MFKrp6hztFRn2
	 WYCZxVZrvFa0t/5fyyrKPPsPBjkZRH4r2d41TH2UkGdUiwrmapnk0jtwOSizcPZZnM
	 UkCDL1qKi0Dd6gdSJVHaZRezOlYnv8c156vXv5Tn0Mhfy3FrnahKC1FnVY73Rq8OId
	 A/Bb768Oltvsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C280451511;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:24 +0800
Subject: [PATCH RFC 7/9] mm/filemap: skip retrieving shadow when
 __GFP_WRITE is set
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
Message-Id: <20261209-b4-objcg-map-v1-7-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=1268;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ezeots2WVNBLJZShwoPnWAAL8l5qWRcGNCVbM2dY7as=;
 b=gNsZQf9gBhGfiO85o1iCV9dgDMLelDEKVamc/IfdnvHtUTVHtSa8Spcgf9vBzzWhm0d+Vci1n
 WdhFVYqqc8iBQ6dP/vQobnkfHxbD826ntaOB2FxxIeTsoQfeF1mUf18
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

filemap_add_folio() ignores the returned shadow whenever __GFP_WRITE is
set, yet still passes &shadow to __filemap_add_folio().

Pass NULL for @shadowp when __GFP_WRITE is set so __filemap_add_folio()
can skip capturing the shadow.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 7c2d4ea1e10f..1e12e8f8064a 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -973,7 +973,8 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		return ret;
 
 	__folio_set_locked(folio);
-	ret = __filemap_add_folio(mapping, folio, index, gfp, &shadow);
+	ret = __filemap_add_folio(mapping, folio, index, gfp,
+				  (gfp & __GFP_WRITE) ? NULL : &shadow);
 	if (unlikely(ret)) {
 		mem_cgroup_uncharge(folio);
 		__folio_clear_locked(folio);
@@ -987,7 +988,7 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		 * get overwritten with something else, is a waste of memory.
 		 */
 		WARN_ON_ONCE(folio_test_active(folio));
-		if (!(gfp & __GFP_WRITE) && shadow)
+		if (shadow)
 			workingset_refault(folio, shadow);
 		folio_add_lru(folio);
 		if (kernel_file)

-- 
2.56.1


