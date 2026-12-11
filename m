Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972735;
	b=deanth+SG655K5Dw5D1MRE01EdMmrFSvhKJgegn1wPOJh/MpA4yLJ99F2QOrjKTPk2HU
	 h5t+Z1pgTfP9x4coT0Va14kuueinkyI7vTMEQS6JXKHU1Y3z9pOyFu/lKK65bfxwYNNhO
	 lQJJfDSbrA9aniu5anFLvZQtx/feo5vlojYT0PzQDnsriQML13yEKC2EosaiyQrahfE9N
	 HE83TetNp3/Y3iRjFvEXJhzfmoY3NPvp0+YtxUDVS7dHY7oq3FWHX+XmuVqYAB3HFMuy6
	 P8UOlMQrUv0j1gVSQJfyguD9oPJAORAZoQJSGSNT6W3MDsSEIGObJNNqW6eGlY0xFcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	b=zupjgo83N/28Rsm0Q90kI0yZEjs1HsR0OI5AIJpIB7pZrsa0XfgDVaInsdkMpvDMToK+
	 d80r8zvsD8VMGIBktHYCabjtiih2zjobbaF2ZL9hc0NS1I8Fl2QboBKPEccyD0yyygf/M
	 aBDYAnHZCSqVM/qCDZXS0d4MbMoUDDoS85NZo+nkVkZAgIyB5UAuE12Kui3gs8YxVRShc
	 qVcZ0AS/LqZwZxvBtST2HHmhP5hQ1lAwFhQS9JoQ07mE7FCRYn7JjF78to6lZaN1+fEM8
	 8UukE5apANsRA0pfvaxSypiD4NdAKCLa2Fe0ENEOtjx+e7zuWvqQGhu0HKmqOVdkk2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IkpU7Mh/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9D160A2608;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkpU7Mh/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972734;
	b=bUIfYv62dLZBgQC9+mSJqBHb7rJxv8dLGPBoUP/DUAp0f+q+Tr77c9hHpiEGxaoLjUln
	 9A73FTs34SELbV6Yaih4SOmGHYtbKfqiQbLQAMJx397cPlqDTQk4qQgnoVSGrfTBk4RFO
	 Y/Ps8kIbqH7oUCEgRNa8GR7tZK0QcQEmOWXY8MoopEodifimM9qVY5hb5tEz9Jw9yKbHC
	 M3k6PiSxVcD7VPQfo/AicV1YdoshhzR3gMZOe5A3IPgr9QExtPrGo5x3EOCBD+WoyJ0i+
	 /r6+YuDr+cT8FpIPrQmXNZENEZPkAW16em4r7ac5Eg8vBV8tmNtq2CCfZTV6hbkP7zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	b=U0equQmAXETuTSExaW/BTLQMTz8VkdI1svrf/JfC+J+pBBEikFX97J/ID3JzbI259EeZ
	 InTRJ9a7QA1wkPV9LCY4gMttp6Da7cw2VBAEDB45GKipRXzrLOCtgrqMKAu7TXcoUXSgW
	 G7a7ntE9W6c9it4yo65NmLLsuopqhokcZokbUgKqGTPyY0/Ib0IrtfjeIJsVctoLygMYO
	 ArRR3gsgJHXZ85XwXSCFthvkcCQVPgrEhtzDq+XJ/6t0Jm784BLMku9byq+XVrgOKykQK
	 hRUOMWtC1pPxLMSUIKHYvNqo1zjXfeCrzPeWfE+vXckPXPk5s6sST/2tWetCQe0cf7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C4791F00AC6;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972734;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IkpU7Mh/yQYCRLlFZc0oh9SVM9AwTQDMQP/rw7oycLjxAiFsnn/7ybApUgA+XNFWg
	 rSUPm2XBIKYLuA+pORIDaV6fs7sxTKamtrigLFEx4FByWK139vhIAUahRY9Ouclggj
	 Y+uj366jeD+Q1BwyIvEWV06juyGe8hiScRr+uom7Q1GIuufunIllBy3J59MW0IdO28
	 rgD9u08chIlHYkyQCn9+4oWZ4HELm4OVRK6sBskyOZGg9g9De/ZmqHWFMe1aNNwt9M
	 hTf+uTVVepjruZPviQ+M9o9rJO7L97su/s1nrFLdDW2l6yMENA01rn0djUI8ZYP8Ec
	 n0jZesFhJG5Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EF5852603;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:57 -0500
Subject: [PATCH v7 11/65] fork: check cached stack locality only on common
 memory nodes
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
Message-Id: <20261211-private-numa-nodes-v7-11-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1024;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=85HHvjnyPIH49dmzYKU40TS078xrVeGlzSFwudcy21I=;
 b=wAUxEYQ5RJuTL7MaInO3qxF2PJJoDJ4/lHURF4r2BRtcxk8EvnEhGRDOw0HG50JxEklPcfFYI
 19jgawsmgvPCDyfQwN8TlILeSKoc/ALFf0Tr4VAlz7eFlJGX5zicfpo
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

try_release_thread_stack_to_cache() caches a freed stack only if all of
its pages are on the local node, unless the local node has no memory.

A CPU on a node outside N_MEMORY_COMMON gets its stacks from other
nodes, as a CPU on a memoryless node does, so the locality check would
keep it from ever caching a stack.

Skip the check when the local node has no common memory.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/fork.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..9334fcb4a269 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -254,7 +254,7 @@ static bool try_release_thread_stack_to_cache(struct vm_struct *vm_area)
 	 */
 	scoped_guard(preempt) {
 		nid = numa_node_id();
-		if (node_state(nid, N_MEMORY)) {
+		if (node_state(nid, N_MEMORY_COMMON)) {
 			for (i = 0; i < vm_area->nr_pages; i++) {
 				struct page *page = vm_area->pages[i];
 				if (page_to_nid(page) != nid)

-- 
2.56.1


