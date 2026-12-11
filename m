Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972735;
	b=wAbgPG414xdMov4ZtoFTo4/nsGj9EH86q4jmA/tT1UDv8x/T0hVMHAN3wJFjD7PSIWES
	 hR5ZJGHl6OYjneG7N0cyVDIM63Qirnl9j4sCyRskwB1V9B+XPJ1j07FvvBp9ML+rHdU7b
	 oOgyr4muNuYxuE9ek8ieorOlgbqK2naaZtHDQFrQLAiNsiUeYThh3JyeJTKizomeO7hxv
	 6HW4WMoq6U7zWoP8WAKThmTV4ddqct/bkeUZljIIbAIypV1FJZ2Y3KcIYN9CLlwn1vxJe
	 vbd16gdWPsaukD1bQfuqZJSImLs1dS/foccLSfO7jcjK0kf7sIeMhoT5qQcSRuvG3Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	b=rKDETEedVHj6mdopoCX258i6LrFL+ztFnDaIFVKYEfHbmtgmuqB7NwHNudvn+xHI5Lj2
	 0MNBYoCyPFIPQEBcRklNqQN1TZHvxhPWI8XOjA5Kt6i9Sq5OP0yDBeyKQFdSMCYx1PN5z
	 D7Ha11UoKT3wGwKUgfu5BsB10vphbK4Z+d4GG+hcUcePKdAqpwB1UxR4kw4Ud/+dO6QDf
	 kJHZJxbmctPVC6JKfYBwxnMv0juS9pZioBHsmBChZz15DunHd0uR146nm085yywzE4jrK
	 798FGlg6U3G7F2XdD8EEPyK6P6ivxxlM7es/FDSyMKOMenHnWdssA7VgwM1dREIsIcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/FUnmd8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAE060A5BFD;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/FUnmd8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972735;
	b=QJDblOHZQ5EIS9G9ywEiZ/MBljsOlMB18+k0Uj/LDhJuHpmb0dMTpMS9ihPTTkypRt4e
	 8bED7yeM5puvLQ+b8+yrFarDDZS3QOU1/jOXsXH1uF/yWRGYMP3MKLcl2oiI6AT+NK0DI
	 k1CVyKMlYkzXOc9X8HofQGnIdFUTtGwR67C8Y/Fw1MfnFZnyT5CkzKCZHoPQ+Gh//kxg7
	 diIZbTjos6byOcbyCZvZ26HgYxBGG0Kprs49hzGa2Ionhs4rObJyYNm37MCgRNpuCRlA3
	 SvZ76/Uj4JeHB1SbaG73Rkf8KXbzrjFjheD42uPneaG/6bmBLuZcySkzEkK1Mjzgalw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	b=oXFpmN1W76SHNd1oJVw1TKp6OZAfmZ7T06SYaSLf8Zs+2vXQvI8P5eT6Fqm27umh+Yob
	 fIa/2OWsTjpiWJweCYe5njYa57ECjDemfTmzzidmUsCDwUJ23+I9vT2MzRLn3Ik9wQFkV
	 RXDRTq0Y0DMh/mANdZZHNLLXf/midRlTv7kC/aAAUG1yf2vxnmQVTRNoipLlo4iYz+hMM
	 70ACsItyfSgtR8gU3RIWpbjPDn1cgR+ilVKrOPqsB4w4//FAv6eyIef9kysXeQrWx3YK9
	 GqGSZA/Ew0wGw319g0yqi6BK0+JNFUodOF/LOQLqGYqjo7KYolpiySBwpLglcn+ot+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 984791F00A04;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972735;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W/FUnmd8g8wOL4qHxw9SoKjd9LfmET2BLBjSrgz+XUIdnP2pxIPGiT0MeZ68ouzG6
	 310wYF7hdvORWfnPcDhJCNPqal+govEFpclI16/jMyFS72yubA/wTVwbMUy+qfKLAZ
	 sFbZ2nFjwHBrGXxFDq+hlQM3gYTVSC7IV3dwbMecZt2CCgVsfEHt22eaAJiLvBo+1R
	 ORbS5hYp+0bMmxF0PAk+HayinyhJ41mBWM+EfTsHXMSGJYvoGyGhAkjHKf3gwTj1bY
	 g82ugndYltrOdgG7CAGFkhvCRlPfXnPSND5i8/U5OWMbMBZGcnXSjRqUHF0n65Vl/E
	 oYsupvmFpkHnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C419525FF;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:56 -0500
Subject: [PATCH v7 10/65] sched/numa: restrict NUMA migration targets to
 common memory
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
Message-Id: <20261211-private-numa-nodes-v7-10-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1044;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=9Z6Lf4blvN+MhTfgkTsgSh46IbP7f9DdJWoSv5FmwUY=;
 b=hxSRoSUqPsJAyLnTSqH66ZCeE0WvTdgIzpifnnRlEPuzaRt0hVL6T331gDKAEzvzWAR4B1akM
 ciFqHIftDzDD/RXyL6/G2C94m006cTdLPLOzOMKwDE9wewoo6RdQIFU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

should_numa_migrate_memory() refuses to migrate folios towards a
memoryless node, since the migration can only fail; see
commit 3fb43636876d ("sched/numa, mm: do not try to migrate memory to
memoryless nodes").

A node outside N_MEMORY_COMMON can have CPUs but has an empty
__GFP_THISNODE zonelist, so a NUMA hinting fault from one of its CPUs
would isolate the folio, fail to allocate the destination and put the
folio back.

Check N_MEMORY_COMMON instead.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..bb01b6602411 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2878,7 +2878,7 @@ bool should_numa_migrate_memory(struct task_struct *p, struct folio *folio,
 	/*
 	 * Cannot migrate to memoryless nodes.
 	 */
-	if (!node_state(dst_nid, N_MEMORY))
+	if (!node_state(dst_nid, N_MEMORY_COMMON))
 		return false;
 
 	/*

-- 
2.56.1


