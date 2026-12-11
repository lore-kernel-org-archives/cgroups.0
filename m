Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972764;
	b=dkA3/RESOIkUF3cPF1IjOUeSwhIEbxM/RYaOrIY+4dW4L0zZpKWvWs2YfpEfOinzRQA+
	 uLmYk+HstFIjT/bdixcYdJJya+sdBtZZyybfcrQwAtGoJ7CjmaUK6VsNmo/TGUaKyQM0C
	 9UNL7+HYKUCvGt7uR389Of7DlPEdNlSATXQqK2BB+foh8tgWCeYuxEFnawT15x/qdsQYJ
	 ru9j3Vw8ZL5TaTU0d3K9w6/99RqWQjnjp+P6kBgtGGnDVwBpiyEj6J/WtgnRhU+e7NiPb
	 wLCkstCda2A6vXZmdOqvA/IOyHJMYPW1zNlYP4yCegkYKkPMcDtg0XK1fyHC/pjL9vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972764;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	b=23sSVN6m9KTfv3TwdmWnsB8m17E62FNNM42j5hdKC65zWsGXk07goRQuWFxKU/AaEmem
	 BqBQyZ4lmqwYT/uhQetX2SE4ln29jaYZbjtN/IjOXUb3cxIsMl+u/IPyKZ8RZ85R9xmuL
	 IHZWhXxIIQwJkeZjcNkYNzHqlC5O3qoVEVLlcxdYzRHXordS2zsiEMRH0w+Tk7taJKJPJ
	 s1J5CddLEWs1DAgvABJ/Y+38xh1/K6roXlOEZ9kHrQG/G3RhncDcrqeOIu2DSqqdwSN71
	 E3SrUVlLmY/CPVGePowwLVsNU35VRkGnkMIMxjhovpmjGn7BNgHFkkiwGX5q5p/cpjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d29klz50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D8160705FC;
	Fri, 11 Dec 2026 07:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d29klz50
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972763;
	b=0oy727Wj4M0z4Lim6wA9LGiPZWgATpblrIW28ChQVvjN83wCPX10NTlBzE4zdjKc2KCK
	 F9/xltScRNXzmSEQ9NMLIJ0hCcqT+oDKm/pSWrpsfD+cUEc20140/l90QnYWlvJSOJBvZ
	 NJnSVl7nEDrdjs/nsqaO91wKKo60eyzZRLztAwFuorx9ezxwrzFuhdq8MZ6FeAYhjroxL
	 qsd+tvx766US6hh+++M3LlwwmBSwZraa+o4RlMaZinTdctmSY1/GWRkdXtz9vBPBvq90A
	 WKzsxc+NUcG7x/EI49Y3bPRBvTxJZRTU9Ud7LxRRiCmzAhLF5+xDVFoLnViXatkzczg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	b=utKobJnLIv18mi9nGqr0LbVb3W/ciuIPD5jdQO9rjcF7Jrgy7qxTjmbiMJ4kqGUkAIsv
	 fBZfSbePH8+siequpHoi4aXfZ5/oBTpf6qP8oamMx0u2UENVoPUscJYCUSAtD1sWtD0yJ
	 qXLRp+zOJJtjyM0TqHQQpmwqBJr/ilzg0bt0QCyk2SCrwWYw4tml57TLBR1RmYvPV+3Ea
	 Iqaji45sNG4x6uwxsNEzCt4ZTCenumSmELDlsgPS6eEsgIYvKMOycjcbmzHqHdzYKY244
	 1MDXVqPTyQZfhlmbP5M2nNHpEzgn2N8l/ueb3dp1/8JcPL7kVbpcZJtt/qXh37TmDYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE0B51F02802;
	Fri, 11 Dec 2026 07:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972763;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d29klz50kcMLnauOQe8T6o5UKtcomy/LiV79CYki3duz0GI+Fmy6NVhPlLQIg4PuQ
	 /YQLIARAtUw3dUd3i718AhHEDsTNohGTfPSt9fS9s4hGq7ENTbcJHeZBQnVpvusUxA
	 4AuJsJkIKnKBVbk3es6A37nZ2ukhej7q2SuoIImERPONUYURVxfjCoiD3jckEcVO8b
	 0X96C2mYxRbEihnGtc/9TSqtvbveBCFMxoDtQD4MVAja0xkFeEO/z8mQZIJmqENzpm
	 0srQNEweseIslqONJshvIFfEFiAqcLAp8Qzge0sVSVJSqrP1fCb7hBDRc97gQ4bOCt
	 AVCkFneN7unCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D299A52666;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:23 -0500
Subject: [PATCH v7 37/65] mm: refuse explicit reclaim and compaction of
 private nodes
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
Message-Id: <20261211-private-numa-nodes-v7-37-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1212;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=X2fun+krscd47dxfcMC/zPK8hNowxiLyCSK/YIN+w2I=;
 b=RN4FUZvhHM3QAo5iNB6APCjhB6rSu5mqkk+wF04CTrsUVyXrENbnP81wJeb+9/LkEPpMhb226
 xAp8Hqy//I2DBwfg2zVaRhg2EczI/b5qdHJcBRjjpUnx5loyv2YgrpF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

kswapd and kcompactd do not run on private nodes, but nodeN/reclaim and
nodeN/compact name a node directly. Reject them for a private node with
-EOPNOTSUPP.

Memoryless nodes keep accepting the requests.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/compaction.c | 3 +++
 mm/vmscan.c     | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/mm/compaction.c b/mm/compaction.c
index 99c58dc9e307..d59e9aa831ee 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -3028,6 +3028,9 @@ static ssize_t compact_store(struct device *dev,
 	int nid = dev->id;
 
 	if (nid >= 0 && nid < nr_node_ids && node_online(nid)) {
+		if (node_state(nid, N_MEMORY_PRIVATE))
+			return -EOPNOTSUPP;
+
 		/* Flush pending updates to the LRU lists */
 		lru_add_drain_all();
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index f39a465b4cca..16e09b04e34f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8638,6 +8638,9 @@ static ssize_t reclaim_store(struct device *dev,
 {
 	int ret, nid = dev->id;
 
+	if (node_state(nid, N_MEMORY_PRIVATE))
+		return -EOPNOTSUPP;
+
 	ret = user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));
 	return ret ? ret : count;
 }

-- 
2.56.1


