Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972745;
	b=kf3ZK116RjF/TJwK7Rsrd+AJ/pCl191Sk4V6d8f7CgGXwu07C/3St7uzmymHitQfHPSp
	 hAtZGnqIRmzUi7ZYLxEDwGPEDHjLCosmFJQjtc6y8jE8MD1tPuZDAQ7ztedOp4GEKqJPx
	 zqkvfu32wYCRzmrgqGCh5/+jqvnw97MqE7gotJtBi5e5lv+yiTuUSVxt25ZYoIWpXhGVB
	 6IxcWbwra0flurVakPM5ayjatm7yx/wwr/DbjWxA7EIvWbsqsrNvUEVH84J2KC0y00os8
	 tj82PShufY67vFPPdNXtzpNDliau0zp1DMEjkeRrIXGTzem9qqWub4tUUEkmS0HASIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	b=rkq8dqTf8J5pB+O6wJZ+ukoJmaYeZBBJLU0yTgQ14OFZCasThmeWyNR1DKTpxlPBUSUg
	 uKX5eBAagniw26JrezL2XiTs1Bvi7MeAYUi1qPk2BP0UDtFb/GXsbITtUJzzslLFCI40f
	 ozqMayT7CHiwoCGL520nujOI+D8dr6o4s/Dvj+9mHCkWcVpUQbSy5AR2linAgwSpnfb3s
	 AmIZOWEYteFOASjHxHyWE2iqIs1HNzF8CHb07djxqbAeMoTyoreRb0chzzD10sL5rZggT
	 JQuNlKYuT5seBycF1Shmdd58e3WlQYuLKPnips5mw6WstHYpQoz8ZVo6GQYKOMx6d9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPCLnIxF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6C7606B411;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPCLnIxF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972745;
	b=tTPSjFjXqb6NzawPhDMvy6lf/+RnIpFT7RKTlMIgvcApLFIyzfdSyOQGNN2vWFv+D1OQ
	 RBUx2VN69Jpx7BpmZC6ixXk8YRDIEJsgrocjgz0Jkwvu2FWC34qmO0fnyVKJqbEDDQaeN
	 5RaDnaEz0RDGsctpm1836f5c5oMPGQ3o+v5OVVni6uqyoAlohn2gwCKoVYgKM1r+PKw2F
	 D29J9nXfRCx4Tugl8v3g6QlIPeiK0oSZUWkZBl+muuPqW1fezhbFlBuCZ6shCysmSE8L5
	 ImNAjjAH84g2HI/nvOXVqdPXgHRQ8E0ISzdm4CCdunTvR6KqQJIcrT2Lkv4SK/Piw0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	b=H1wqLH1jSIisHxagHz1Y26yc9pIrclSnLyo02xS+C8yUeKF6aexbDojD8gprj/7wJIMZ
	 1AyiyA7fNUPd466FQpM8wAnYYlZYDPafS7PJ8f8jTF25vjI0ABuRGxVg/gcaNLa7/oaNx
	 4Xw9a22xURTLTH3pgACdotdVV/lzKdNIyQ89H/UnhA8rHi0kx8eTuCW1YXBKTwUD+rgNr
	 7YMB5wBP3q25Msb1ND8OKWPkmICb3dUeqQ4BsnfadzyE58KclrLqxhZHxG+YQqKC7FoYV
	 +q1nmajVGJUttHfSgchfMn2vVPz7QI89tDFLU5er04Mi7yeNz7Md6S5Pmbt8DxCQqbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ADECC1F0092B;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972745;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gPCLnIxFp0hu7Xc637l+ZlcYEHjOc2FCHqBGSnvmQ3RXU34biHTuTAZIbc/SYwCYn
	 akCmQHMJuFtT5YdQ46aiAyczmMrDG0JC52q4PLJoZGUUl0LSrLpyvAVEeu32eIUOKv
	 ZwpI/LXIcdyP/U0F1K6OQvGWMGBLv0FRpuLvm3EWQRzGOxtDFw2/azxb2UKHvU/vud
	 PwzfL9iuz8Lj9jMeMzAtVnVLUgtTJF05g0O/kC0+aUVDEDKLPPppojBXUPmjeCYUMa
	 UuNonJmHFqS40DHb8DnBaazcLOoyGxWmLLbqdgCIFhxz4OWta81c8qVdHQmM6SUpd5
	 k45L3MpJhPvZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F312A5260F;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:00 -0500
Subject: [PATCH v7 14/65] mm: base hash distribution on common memory nodes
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
Message-Id: <20261211-private-numa-nodes-v7-14-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=752;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=s7GMnn90qd6t5y1tlXCUQ62gBB7qK2yszO2K5zaHymU=;
 b=OME4+8S51vZ/jiiISIsT9Mnfl+qhlfQvcM+/JrkfX15bOQ0JJYieE9+W3GYafkZkoq36eSDE9
 7rwDg3hNGycCG/rk5NO8hHkRLQBwxfsyHaezgU1d8rIsqO/SaspJkpv
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

hashdist is useful when large kernel hash tables can be allocated across
multiple NUMA nodes. The tables come from ordinary allocations, which
only N_MEMORY_COMMON nodes serve.

Count N_MEMORY_COMMON nodes when applying the single-node optimization.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mm_init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mm_init.c b/mm/mm_init.c
index aa08ab16e1be..ec1d70e59e4d 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -697,7 +697,7 @@ __setup("hashdist=", set_hashdist);
 
 static inline void fixup_hashdist(void)
 {
-	if (num_node_state(N_MEMORY) == 1)
+	if (num_node_state(N_MEMORY_COMMON) == 1)
 		hashdist = false;
 }
 #else

-- 
2.56.1


