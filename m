Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972754;
	b=5sqjTBOJlvRlgFrEm+RPixqh1uxHPc/MabhVJ8LfsdxPp3lWuB8NMR+7UEQ4SeiSat3/
	 6WAR1gtOkNxAKjSZMMY3JPARD98iQ6m9DmM0mRqxdZAh/gpVKVav65X8EB8xpoaiRjhXq
	 LKFXW3gAPqXaKqiPxbGGvA1L4Zoob1x85YcwEHOsvNwDAs1oKShkJKk5jtZO5yl4jQX5A
	 tY/x/PMSXuwa5waAO+9JzyjilBM1xMrI+qpS3YQSkdyw18l1flrMxoYEBnUt3caHxRt3z
	 NCMEcIcZBCELdSymaSvW86ZZkzlSVBx4xWubn+ehvmAXkChKioEbk/2rfOB6kv2gUVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972754;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	b=cABVUkhjMYORdB7afRrHdKSOF1nog4ucbnKBCnshvopK7kcuRwxCtX5ICc2aDA/ZfFzH
	 pLeq++oR4zwMfAvY/t+A7dJrOK+XjmnhS3MYsx3RfJDB1msXoZy2fSOfXDf5AOczYW1i/
	 PU5cXt3MaWfMNJvwlUAeiCXKi+ienlo4HddyKrcT8SKJrEOs3XHgckbPbQdLJ0H9CK9IH
	 M20+3FIldmY5aZxlaxvDdR69tSV5BxtIo6J7nTmTgYlkDxUwKkYjVY9iX4VLKWmY5o4SO
	 zPdVzdjKrc0QTulmTOulaL730ADeMFqLaW10mlxtaDTlpxJ4HDs7TgyUXaoaVXnMGZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyXZrVYr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98E060A263E;
	Fri, 11 Dec 2026 07:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyXZrVYr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972753;
	b=2ttabZ/HmSWMCMUMuyNIC71l+KDi6joRdLfyW6P/opi3Lfk42jk9kV8MCsED8wGbTyC1
	 kcK7///cPG9SByK2gS7c7R9xxRZjmMaQbOPQoMqQqv+7gEoUA4iVIxPuGp7etIYhL5+Z0
	 Nc+e4wSZUlAKXlm9sDGa5uS4L3HS7jaR84azqqsgz+it64lWk7WJnPNTlUbo5CwuiV+wX
	 Bwbi781mq2T/RZMg/xRODgxrLPvtYQrytO+Gt3Xy1QC0p7Oar7ZGa7H6OD4C+EekD2rYN
	 1zwgp3zOKnoIZmG+i0IBdnxS3DWkMmYQ3bJzOtDMAvl5ClEnqaI/1ZnpCdmc1OjCsaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972753;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	b=beIktZ7TEeXPbkZsrLK4aeLaagOsDYZuJGOwohiUyybOvSxbYEXe17pQK+UKrV3ehpnL
	 gnRzwVj/CCvQuz1AsmoNmy6OsdFDZu2Glw4PGMidWJUWDtXybtTbTU2/ETNzKQ3tJKx6u
	 9UmYtBN55hhepJV3M9vN6wy3YWwz0llo7U+nF2clX3GCclgCEQSub0RJO8w5Wo1yrJT1P
	 l3MQWPC+lDbXatHf+YnXwSRlF0zkuoUJApotSioGsuM6RGy+6d0v2AZ39wmKzGb2c7Dvm
	 l4MprDn8rp1x4JS3G0LYcrMIh4via8T7ZJ6p7iP3gZ33EIe7XwNzCcOkOlcaK96wnxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 201331F01821;
	Fri, 11 Dec 2026 07:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972753;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jyXZrVYrIm6pJHsQFukUyZ0bpFlg9nvCRfrImDp9LhRm8R+DFvIJxMpST8e0IqW6q
	 nCejwFlSma2NDphT8cdZ+/4HMLlp0Z8+Z/5gT1gpPG3kw44CunuxGwSsFMsT7Cvb75
	 e1qFiIyIwV4gbMbGTuI6i6H317rimpta8ca3HKh6BXVLGAjV7DPTzaWeX5/DNKx3th
	 0uRFUHs9toSW8oZossFq32mzmzZhiwvVUpKfTtdidzwl/OQ7TS7Pnu2VUXLOpN5GCr
	 mzDomjhD0iWvcLbPZOaxC4yFGC2WcZ9mC1NAKy9iwpbxOY4y1/BlKEEdiYSTj2AYcv
	 E0teN66YhUR5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85FF85263C;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:12 -0500
Subject: [PATCH v7 26/65] mm/migrate: leave pages outside common memory in
 move_pages()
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
Message-Id: <20261211-private-numa-nodes-v7-26-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=847;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=rGgOh5Q8qRvrZDnj5+D5cMMaSxu08bQYVKM0GCaEwgE=;
 b=fyt4PJkrhgRoNklk3koarFM10VBhSIyqpq1QEvPdVnZn9jyxXHPtoteDpPCmotALcVPjafr77
 sSDN8eaVe7eCVihEtiZs2DqgcDxa2rGY2d71bfQazH6Drq1Np4IJHIu
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

move_pages(2) moves the pages a caller names, and reports the node of
each page in status queries.

Leave pages outside common memory where they are: refuse to move them,
similar to ZONE_DEVICE pages. Status queries move nothing, so they
still report the node of each page.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/migrate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index ed628f3dcd61..f7177cf024de 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2347,7 +2347,7 @@ static int __add_folio_for_migration(struct folio *folio,
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
 
-	if (folio_is_zone_device(folio))
+	if (!folio_is_common_memory(folio))
 		return -ENOENT;
 
 	if (folio_nid(folio) == node)

-- 
2.56.1


