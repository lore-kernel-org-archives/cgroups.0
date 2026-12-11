Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972750;
	b=VPtdaSXCYRu/hwlH9EQ4a50HC/T7IL/7hz54j9qb7W0zM5Ig4ZAlCFNQvs8yDYUAYaT1
	 o67L++lpME6F5ncyi9S5mznqQcrsF/PcpgsqxBBpeuI26bcn3CqW5lV53Mqj6pVTZdK+6
	 sOE/sNLiWqpe1allRxZ5/pjHy7hfpq/H/E6nvN/VosnUHDg6NGseqOE0dnKid0dtiJyyb
	 b90UIgn4pXdOZMIcH82WdBCF+EV2zC59ny3a/c1RaM0FZ1E8DOr+zq/zzsI/Aq0UXo2US
	 kJwke4UuCSB/iH9eweT5Q2cbXqf51ucdwr9+xWJqkn4/nwdDK+ZSKXMP3PEcEoewrTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972750;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	b=tocEzfqnQVLwHhChES8zyRTtiF0l365R9k4EZf9hfJFfk/3+OjndU9e03Nju9t7Hxu0c
	 mnK/lMTlfbVpOkJquThBDRwcfv5x+mvBP5ttPgXhW7OrcbrFgZAEqZqwtQ3jz4euRm9IX
	 aFbf3aQS0ch8/2bf5DMCeXmlilczTTcP1s5ETEQpe1NlfpUZOFmBEd203YfIc5Pk8mDSo
	 2EKYcOC6qHZ1zmfXaAR0KPPnh1xLlTleOtfZsDuNsJiVeyofefuQuvrqWccMyUMxf0WOw
	 6HrUfDhDwit7QWlgeA7AjkIgA5Y3giAnlsPTXr6M3Y0Wd7w0kKHC6M5sqhkaxeSP8sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1u6Ypsr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ABF606D57D;
	Fri, 11 Dec 2026 07:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1u6Ypsr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972749;
	b=hioSowZlOkKR1KI4Jitro+sKP1d4zKOKwKmneGkIExdAq8BEQemvkSgDmeWTrQYZKX2N
	 AOeUHF/vICfNxgaekYxGKx/PQryuDW8C9+8sMmx5HgsVO0X7KDD+0kV+0sMFam8Qmupix
	 kMmO1sKeFgC2F4qGg4WjehHpdkSaaijUuaK+RcL99WH20uTQH6pz4MW8Dn4PjFVrlQ/YS
	 UuRxEjIg3d1ItKf2vyATermACCjeofqyHuLnx/U56VBmJTLybkb5999NJgbKTO3WCqoBq
	 QkF1rUBoWSoB5l0yFerHlI5fOm+Ltd0XjGelKv/Box6VLEVRNyG4KKyEcvCYRshF4Cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972749;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	b=X61Eo0wmIId+bLzCRKWyxVYZSNDDYwOChC3mKQ0pJx9oQZxybilNJaq6ZFqAC89Owymq
	 fvtcES/bEck0JTEbRI5vyE5ZTB9t6wYASUh5qQVo4mY7K0uhiqGO1FMSG61M0ImnV/kgp
	 rcD7zj12dmneoUmjZsNpErC8LZFldXH1tkQwHDoGKwjC5Dw3X1KbkK/cwiIs6OpEcAGZy
	 iB27xE6ObUfzo5yt67j+V8Gactb+nECJWCioN7nWCDM9mkx5vJ3VpRijYcoytDjohZIAk
	 E0SKLV87HqbcTYDqYqKcSWzYSTDvskVLvsAnntW2DP89FCHElIKwR/js0en0vLNIESw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E2A81F01831;
	Fri, 11 Dec 2026 07:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972749;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H1u6YpsrayAKSuX1LUWvC7Imyup7hTDrALMNRnzmoKog5D5a78K7979K47GJGlh/y
	 54kijxCwgXfNt9b/lwALMGlcC/s9+TNZO2vhQKQCHeQRpzJ0bGkYls7bH69WaNxVso
	 uC+kvaY1w0dcuoTfdv2du13qBumyBS5FThk4lsn+m1pRAL6/D7H5/yZ1Z9loTwNZqc
	 tcGv3Ig/h3M3P8dZ/mzOXYpECrmijanPwZ8e3wy3e6uLOtFkxD1qD46x8Ln2GACx2H
	 koaGeA1d0FzEbLw2tg+q3ikHZ7nkF4pkVptntXNXqhbGYM2ahNOnhMpeOwTQSEuDg5
	 iOCgGZVYTm22g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7301B5262A;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:07 -0500
Subject: [PATCH v7 21/65] mm/khugepaged: restrict collapse to common memory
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
Message-Id: <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2345;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mn83NMQ104XZl4u+X73sgv8id6k/ezSNv/ZGkLOR/ko=;
 b=ykqd0Fofqw5c3egL8S03U3XRb65j2olqWo0MMBIxgfbRugzhBP4fqT6M9mtAo3BeJi8V+fbOe
 pbAIpTuhvL8CydkK8IuSc96iqd1nlyrN+TUkR7inZsxL6sKueV+1gTa
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Collapse is an opportunistic MM service and should operate only on
common memory. The anonymous scan and isolation paths already filter
zone device for the same reason.

Replace the zone_device check with page_is_common_memory().

collapse_scan_file() gains a folio_is_common_memory() check. Page-cache
folios are never ZONE_DEVICE, so there it only filters memory outside
N_MEMORY_COMMON.

collapse_file() rechecks once each folio is locked, since a folio can be
added or migrated after collapse_scan_file() looked at it.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/khugepaged.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index cad9cb7b39ad..f9cc855e4666 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -628,7 +628,7 @@ static enum scan_result __collapse_huge_page_isolate(struct vm_area_struct *vma,
 			goto out;
 		}
 		page = vm_normal_page(vma, addr, pteval);
-		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
+		if (unlikely(!page) || unlikely(!page_is_common_memory(page))) {
 			result = SCAN_PAGE_NULL;
 			goto out;
 		}
@@ -1673,7 +1673,7 @@ static enum scan_result collapse_scan_anon(struct vm_area_struct *vma,
 		}
 
 		page = vm_normal_page(vma, addr, pteval);
-		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
+		if (unlikely(!page) || unlikely(!page_is_common_memory(page))) {
 			result = SCAN_PAGE_NULL;
 			goto out_unmap;
 		}
@@ -2397,6 +2397,12 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 			goto out_unlock;
 		}
 
+		/* A folio may have been added or migrated since the scan. */
+		if (unlikely(!folio_is_common_memory(folio))) {
+			result = SCAN_PAGE_NULL;
+			goto out_unlock;
+		}
+
 		if (!is_shmem && (folio_test_dirty(folio) ||
 				  folio_test_writeback(folio))) {
 			/*
@@ -2737,6 +2743,13 @@ static enum scan_result collapse_scan_file(struct mm_struct *mm,
 			continue;
 		}
 
+		if (unlikely(!folio_is_common_memory(folio))) {
+			result = SCAN_PAGE_NULL;
+			failed_pfn = folio_pfn(folio);
+			folio_put(folio);
+			break;
+		}
+
 		if (is_pmd_order(folio_order(folio))) {
 			result = SCAN_PTE_MAPPED_HUGEPAGE;
 			failed_pfn = folio_pfn(folio);

-- 
2.56.1


