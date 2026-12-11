Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972724;
	b=2Nh7DkffHTXTMRrZksRlRIf5W2pph09FQh985zJcxo7Rp60E0jctdq00rAM9Jw3ryoXh
	 RNrKsZrvodoSIJBZsDEZ5l7+XxmfdIhxPJQkD4SZI6EZa5sqR62SckEXqDL3+66Tv4ZBz
	 nuthd0h4jUHDjxgwqjxI/pXud783bfBpKV1W4JUmPJtKq5fpOf0SHRJQWGvnwH1aorQux
	 qK+IUQoWMT4EbSepRolYs0VLeC/xkzFwuB2zSBr4ANuIkoGry53DfoRl/ZAaYi2oXVKot
	 thY+VnF8Gcsug598JNNaVeRZTvHZgMbR3VVPq65L1aTaSTjxvcuVsdS0jOCi8WTIPOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972724;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	b=QkqmoGMHQFt6StYK1atjhuXroN0JAc3hyFvZKlWrIhqJW9PA1auk3Woh/qsC8VolQVrR
	 LuJfHsm9QybVyyb4tG13T3+j8vhIYwLlqu4WhxfDVPVX+o+IdcxU+12J1WqgRqobSE28Q
	 GPivcGstoP5c8J6O8v3x9JfYsiyYgncvZEUFietTx9ZhVqNZCopx7KGc0eNWi+xgjk1yn
	 5zBd+WN2jukA80AcvAtSvxv2r2Ik9LfoDhSNUUzaM/3XPaP4CA6WrQ5aNAa5tiATGL935
	 jWVZOO1a9od5TKkinZmsukhE97oAWcwrQ4FOlB9lI/T5T/EcDAIR/BxIwtqkCu//img==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwBNa4is;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52A7606A33E;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwBNa4is
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972724;
	b=KdjZLtEJloeh+JH9/7TBTkGjQVKrbmt92ew5GCv2Hy4z6ylQLi7IlPWB4BYkv6LFXqN0
	 1lhsXrBz4ioi+LQ5X5DEFwUWGEy4d503WdkCyI3Pbks1P05P9AoDkTGhKGTctjsVtH3X3
	 IZ0aVUTNI0b2jXeXsqlvxedvz9gO+py+OXpPpS1CnJQbAKc6XTEUIqAv8afJBelmNo552
	 qrCWyuO3qVl3x/5ITvbrEv/WumNoohiawL8pMaPB8B0K5xR7QurhJy3laJ4ZvKNbSUBqY
	 I1ub5oqq24zFBLT/YOdS434/ILQ4v8cY7Q+g/GWfNNptCYCzg9oZuGFbB6OHxulWybA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	b=wkIRU+0obKlbO71i9F6TuADP75IxY/oHJm6rtRMECdLmsHuRx4mxfmFF1S02ibyLWfbG
	 Sgs5BucY8deByywC1J7iT7Qt2NSs2Lv2zdLSRLz8W5f8YE0uxrwaBIYBLuHtQiLvymdrG
	 0y3sWNyh875j065Ox4IW0iNY09Pp6FWI2MJX7dwVo29kHmJ9iZ2kPDlf8sVhuEqpLXed4
	 RPKWOfa+4qRr4WY3F6dvzkHGRkdOuBd8v6HyX2vfxI5wS80s03U2du8laDkG6z8uBbFZO
	 tFRwlrJQiQezyoOaBCPwetQkR+mV4j8OahOIJzHRiJBPvj/0dDtEaU0qaSOQ4oeRwsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8B411F00A06;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972724;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dwBNa4ishcac1ztQgbCiRR3w2PdOz6w7Z2AjD53bCrRPJHG/KqTgDPdjnmRh9KwDA
	 r3aXYEodG4JBU4zidqcLeq/JJWfog5RcBSNpEPk1quKCTLdzhU/yuk/uHI/sYULBrd
	 RhzDaHp2/3lp0aypt/NMDcy7ZOfZyUmaVA4ty/hCgWOPzvGEwbgu1NukMJqbGJNtQt
	 P3j5ilSqMtqGZVyaJbU6YQjUkqsxhnS5FiwU7rFBzYB7pHjjuAh01gvXpQNndwVt44
	 AeUzEXfW5EnfdeCJKcPhuP0QZ402S8X4hXaf58zIeJQzkRkprYep4nYoLHT+n4u3MJ
	 3SadsGKIE+s0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E890525DF;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:47 -0500
Subject: [PATCH v7 01/65] nodemask: add node-state iterators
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
Message-Id: <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=2119;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=G4ssD0bod7vgjZxwR56nCucNo1kgkEnObUnor5Z23Ok=;
 b=tYTjfTAY7pysLl4qdJvCsuMNwSrqXEQs5aN63wd2YevgTF3JF3OtfOpVKU+pV1nM+lmBG5JIn
 KxVGLbKnZ7aAZzvP5Rf5boOc9LKwL68CnM4Hc8XJ0qe4L0YWEcqMNhn
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add first_node_state() and next_node_state(), so callers can walk any
node state the way first_memory_node and next_memory_node walk N_MEMORY.

Add for_each_node_mask_state(), which iterates a nodemask intersected
with a node state using the bitmap intersection helpers, without a
temporary nodemask.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/nodemask.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 607373bd83ee..90bdcffa42ea 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -411,6 +411,11 @@ enum node_states {
 
 extern nodemask_t node_states[NR_NODE_STATES];
 
+/* Iterate the nodes in a mask that also belong to the specified state. */
+#define for_each_node_mask_state(node, mask, state)			\
+	for_each_and_bit(node, nodes_addr(mask),			\
+			 nodes_addr(node_states[state]), MAX_NUMNODES)
+
 #if MAX_NUMNODES > 1
 static __always_inline int node_state(int node, enum node_states state)
 {
@@ -435,6 +440,12 @@ static __always_inline int num_node_state(enum node_states state)
 #define for_each_node_state(__node, __state) \
 	for_each_node_mask((__node), node_states[__state])
 
+#define first_node_state(state)	first_node(node_states[state])
+static __always_inline unsigned int next_node_state(int nid, enum node_states state)
+{
+	return next_node(nid, node_states[state]);
+}
+
 #define first_online_node	first_node(node_states[N_ONLINE])
 #define first_memory_node	first_node(node_states[N_MEMORY])
 static __always_inline unsigned int next_online_node(int nid)
@@ -481,6 +492,12 @@ static __always_inline int num_node_state(enum node_states state)
 #define for_each_node_state(node, __state) \
 	for ( (node) = 0; (node) == 0; (node) = 1)
 
+#define first_node_state(state)	0
+static __always_inline unsigned int next_node_state(int nid, enum node_states state)
+{
+	return MAX_NUMNODES;
+}
+
 #define first_online_node	0
 #define first_memory_node	0
 #define next_online_node(nid)	(MAX_NUMNODES)

-- 
2.56.1


