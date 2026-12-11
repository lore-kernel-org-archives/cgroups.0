Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972770;
	b=jt6oNlqd3Ohl3c4ERDxJsSfSPwdCdlXsbOmgoeLnMBB6C3TP4fFaIHgCDYCK4CCmBSJS
	 ywqZOQ6LDCNctkNXzLlm7nHLJb+EtwKf37agFeXxSuldrS8vUxy2WIHt34Gi6LkHZ77K+
	 0PhqhTUSAvYOSBzRKpTZi5TeO2a+Dbp3tLFIZ30aO7is4VSRlex66SAqW5KgLVsFWV6m/
	 aMgMwNZ9unr76hKfUhcTMBNfG3nSv9YI0CIUBRLd7dDPInRXtQvC2noVBNvnSN8ySQtbW
	 pRBxU8WnzcP1K273cgQ/QovjAcUZDsFtPNY/eGJLqlvsp2Ns1EGR0LJLQ8J7EVlEraQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	b=lS6jHWQWyCRLgRbvN8UXInv+KYjSbnsnnBQ8uelS/iOSJz61SQdj4KR8DwoWVmgXM+sh
	 xXURnpPK3FT+QVcJEcAVzM1ZkZ7+2jIfj/DZaKccJfKxvRGFzDkE0KabJibh2i5tFA+Pv
	 EkTHgn0Pi2vb2Jh4wWdhMxHJ3MU/3mN3AHJSx96ZBlNub+ZTGx5mjJv9ID7BMbMGXzejB
	 qmzwg8q0mfGzFARSMLOdinlFsMBfCYadcRI7mA1RbGYiQuhKTy3dZkXuiM42Joqt8K+Ef
	 e9p16Abik1B1h2P+yfQVYmP0DPjz/vMgS1jJgnLzIL61bJtJiNc557iM84NSVOdqEbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuXO6NCc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25148606BB65;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuXO6NCc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972769;
	b=k1BC6gQRIWRPcr2juCxgeTn769Po+5+Z4sw1rr61ZRzMpdnhRfROvAdrZSSfZnQGDSCt
	 WdakrUB4AVKNhwikKkWs1t9epWvb2nVCtM9nQXI/qNOY/sSUwV8jrc46+sxedyFWtOb21
	 /2oktQSoBJIdaVW7upnALf1ZBtaYsAWMivYWrezSyTJE+iAKiK18azA8sqn7FMaWsFSFi
	 w2f/SmW3cqeJo+9TozJC6eAsbA4tn6yyHqRrer2FmtJBs2xJqjC6AW/ez7ZYnXtBmEKzy
	 n1fjCVuakAxOR062NQ8Rlx/maZwFsMZgz8lDJlnKu7F7owwpofY5q9TsKRMogO5c6Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	b=YtwrOmfN3NNqgSmBMU4I1aK2DPSDbOgItA7We5cfvW7HaG/t2VcjLnYP29AhPg/sOb0M
	 nEs+zPRfySpVg+MGlbO8df8gfTRyEdmuDPrFZ9P7Qu/JQuAT3ZBwAR45OSnBpNQvnYXuE
	 oxh8zRChgC5u5gKQ2cyeWQbT5VHuvwH7mhCmwXod5IqepO1LQ5MhB1ZZxFGj8OxL+DKVG
	 g2CXnUTj0m+Kmou0A/ZrZSRwZ+FDIUkgnRBO69URA3QbbhDFYls1LFW+HA7I8XtISb21D
	 rFrE/ibTvV2jkBfUKE7F1/y7yFbYOqjsDuEUB0FEHFphVbFfejonGZ9PFbL/V9yNGPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C2001F02EF3;
	Fri, 11 Dec 2026 07:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972769;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NuXO6NCcL36OHe2DtGC/i/xonQPJsJXx1WJqaioTqME28oNSOJW6TGhZ4eTi8MWBk
	 KMMTOikP4V9k/Ch/cCe1yb5/kHnPSIidTFMBQtl5btsaCLfQCF6OgOgNIMFeeo0bBu
	 uRJILfznjv5NLmdObbxgY+DLPB+UQptvmYN1c2FIkhmdSbnrcc4Rpi0QVgDU9T54cy
	 1ISu0CU5FNFv5Ab4lGtcTzjuoQ5Mnssl43jxNX+JU4dxvClB2Hmgp/1o5bkzfHwglX
	 DCZ/OG/WjUiJYiDvzITrmm3/x2w8pMn2l7EJJjtOvWjj68PO+wDGsPbYhGZycuN0U1
	 VJDQg7mlpmpyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07A4D52657;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:19 -0500
Subject: [PATCH v7 33/65] cgroup/cpuset: keep spread page cache off private
 nodes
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
Message-Id: <20261211-private-numa-nodes-v7-33-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1904;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=tdeehcUVPRzmvqyn1dOThtK5NdHHsMWJEQ7Kg1wEPBo=;
 b=bT2FQC5qXliZ1xaBLquaSp4JVfvpU7ciedkuYQeBNFnnFov9wQ2BmFe7cJsI3WaOI0w5kWvaA
 +8CNDzT4PabB3sTIfqPz7YPHwA1aYB+rpf1qe2Ofz2nBpWSUBjILTA+
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

With memory_spread_page set, cpuset_mem_spread_node() rotates the
preferred node for page cache over the task's mems_allowed.

mems_allowed can include private nodes. A private preferred node will
fall back to the nearest common node, which takes an extra share.

Rotate over the intersection of mems_allowed and N_MEMORY_COMMON, and
seed the rotor at random from it. Taking the intersection once per call
avoids a race condition where a cpuset membership changes concurrently.

If no allowed node is common, return the local memory node and leave
the rotor alone. This is usually a temporary condition resulting from
hotunplug or cpuset membership updates.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/cgroup/cpuset.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fd4ed5395359..8be1a555d16b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4620,7 +4620,17 @@ void cpuset_nodes_allowed(struct cgroup *cgroup, nodemask_t *mask)
  */
 static int cpuset_spread_node(int *rotor)
 {
-	return *rotor = next_node_in(*rotor, current->mems_allowed);
+	nodemask_t common;
+
+	/* Spread page cache only over memory that ordinary allocations use. */
+	if (!nodes_and(common, current->mems_allowed,
+		       node_states[N_MEMORY_COMMON]))
+		return numa_mem_id();
+
+	if (*rotor == NUMA_NO_NODE)
+		return *rotor = node_random(&common);
+
+	return *rotor = next_node_in(*rotor, common);
 }
 
 /**
@@ -4628,10 +4638,6 @@ static int cpuset_spread_node(int *rotor)
  */
 int cpuset_mem_spread_node(void)
 {
-	if (current->cpuset_mem_spread_rotor == NUMA_NO_NODE)
-		current->cpuset_mem_spread_rotor =
-			node_random(&current->mems_allowed);
-
 	return cpuset_spread_node(&current->cpuset_mem_spread_rotor);
 }
 

-- 
2.56.1


