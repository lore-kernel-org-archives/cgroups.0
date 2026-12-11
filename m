Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972759;
	b=CzeoCM6fSmAGwo8StLXh35P7k2HBDzWM5rW3/KOeK1CCqs6B9EN1JAXJ15H23n3uV5j1
	 5pkKgQSQRGRM+mX7+guHcMfwJop7UV0yP5ex+c2BhYM7+i7eBLsDg2dFi7lSGS+Iw3+Wa
	 pNGf3oXeYm0I4GAEx1+yTcx5OEkzdylBlLVoWetZG7LcuVz3Omt31fP6+fbYyk9ce9/QE
	 x6vkgxKN8NWnMhCQilcmLq3nZFwvP1WBt0firowMutQRWLo8G4zjoS8islUttl/EYuibK
	 WUZoCfK+zMQbtbXLrnF8nTxSKwD04EiLFROvrgjeeueMxbORVLKrEgpO4o4EEp/0R4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972759;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	b=W7w9AE7Z0FhMHmizDBDMzaLo6uXmXtnU/N2HygmB3yg6WQst83mzMO9DVMHawEpTu/V2
	 882xsV73CdMJ8//ekvRRfI8OFKpArR6baAZC3HNfhn57UeRLQn7IWiUf/jI4ZxADF23YR
	 S0SA5O9WPsXGYh7lsWEvueLOJ4NKta1MNg2ruGo+aNZ0t/cLvXRYCANvtWsx1MyPwRJv0
	 cC1Li/DdGnF+2za0TNMVVrgYl9VeNJ5/D3vvhIejkMbjkU2iejVLYLvUjTMIda0QRQPZe
	 FHSGLJp594HTSCc1HcDhrwQvTPovcdo0EAVVn06soenYREOtX2UikDyPdO55i4+qaMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxYdt8g1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A13B606C322;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxYdt8g1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972759;
	b=puOt+QZA1fobGpStvZF89326feQ12lj7TAbtpHvQyIJ68T6nbx1qopNpHeP5t3gmP5He
	 lNG7E/nT0yULcRKcqq9Rrt2Zh4PjljfRBwVkfWeiPMYn+6xFhx5hxQJMvmXIk5QGVUoDl
	 YlEVuve1FNeRTQwpCEp1cf8XbN3oLBk5I5vNjVASLcXi0UgyjlTKc3s4qPT+KDO86L26u
	 DQLgs5EbneEtZmRf0MGkPVE2ijlLjtdbM+UCpkXGqi41aV1CcmmKRmwQ/EdHmLsg6Hkt5
	 NQbYzobyzK2uxsZhCIznOrYoML20apBCQyBVeunRUfb0aON3nX5fdzld+P40/KjyZXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972759;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	b=irgp0uxh75F/YwXnaxioX0gcDSPa2zYQSOhIktwEcIjmSMLMF6wMnsPO9x1AXS1N0mg4
	 KmIl0aO4yRcIiNb9P6Mjs2NRMy+depIFe8ZcQTd4A3lmqiywOm9YDrEd5ZRseVH7cWmaf
	 TejolNkwyxK6jeA8wvkSIbDa+lqOG4IPRPbSqdWPMVuavklLCaGAYRNIfJhbt8DsvCU/2
	 HgHhJ6KAV+H8pcakgQQ5DQDgfL/K6DlqsYfWBVcuXgvuyaTpJQoE7w7D72c0dAsWJhcOz
	 aaFlR2ZOqFJO9TZzAjC9TvD3jrqsuGM/wTwoudokDQCAZ9QMzpJn86g5eicNqwg6h6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C5061F031CE;
	Fri, 11 Dec 2026 07:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972759;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nxYdt8g1j8DmvPvr+E61e1U8Up6Wu9esEN7vgMr22lvskxdoIdYRjIrx0iAtvUC/4
	 YIflTnhOtNp4/D8DnGqSMHa4SRBOuFkhwFHK5wxVbtjuAysam2qApLGsWj68N66ghC
	 5Pb6UJaLe+vVNy27xUDjSq75tq3MYUGvEvheX1CrDXb3dgQYlfv8Cd4686Y/ZbGKnB
	 sheD6wNVg7wnEb3kdn1DZsqFP5KJ+vaX7aOU5UdWUC8VferpMBVaudlk8EobZkQ0Ol
	 d5mMKH15rK6Yd0lJSDjuOTx4uFFlS2pCDCxMzjL6jL8NJ3Px2ZJ5QG6RtQ7JPUwcFJ
	 TtQ5TG2SfAFSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B95D052640;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:13 -0500
Subject: [PATCH v7 27/65] mm/page_reporting: report only free common memory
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
Message-Id: <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1075;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=I9bQBTT4HQte9hji3pg+hvDZq9A6/R2wFhZfeUGvn4E=;
 b=fQbcjDc1hPiOzG1IWZzwSnx2KOLbNttQWUo8XtzvXj5v7JV8VyFcw00j7Gqa86b/JXu1kVZCd
 HltbmAMoZ/0Buq0JEPAWgk5/mKzXY2EPouE+60EeFRCRCpu3GN+Kr1d
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Free page reporting walks every zone and hands free pages of sufficient
order to the reporting device (virtio-balloon), which may discard their
backing. It holds a batch of up to PAGE_REPORTING_CAPACITY ranges of
order page_reporting_order off the free lists while the report is
in flight.

Skip zones in nodes outside N_MEMORY_COMMON.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_reporting.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be17801..1f4d46294647 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -272,6 +272,10 @@ page_reporting_process_zone(struct page_reporting_dev_info *prdev,
 	unsigned long watermark;
 	int err = 0;
 
+	/* Free memory outside common memory is left to its owner. */
+	if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+		return err;
+
 	/* Generate minimum watermark to be able to guarantee progress */
 	watermark = low_wmark_pages(zone) +
 		    (prdev->capacity << page_reporting_order);

-- 
2.56.1


