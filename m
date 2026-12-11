Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972761;
	b=m+pY5Omv7lmcE1ElMVPg0ujI4vKYkJgJG30fZvET5Lu/pWmmENbGB2QvtMURPAgD9EVb
	 MI/QHA0sFHrNquUzSczMRWzVHLHkQxwXmH2ngzEOMT57UbYK/PsododqqIgcqAXwrZIAM
	 YPLpMcgcgKxIs5ssD5SoGpM9eKe0ktM9xUjqtXVr3t7C8wZIudXpDpjeM8CkfWNI06JZ1
	 VPhRAcJHUr4ubJY7jJe3ROEPYBOmlTc228nuaUKXjkRau5FGjq6nFajf8p3go2nVeiNta
	 LDgIT/94UQUrXix86xHWjZQAbJ7OX/auZRvIP+y7OzEeQmeqMJgL7+w0iLEzrkRapDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Izo9eoRYIPxIffoocZLhcAfmqVtfDEhVlRpcQYdbEk=;
	b=DYRm4jWdBFek4qyuAKZwhUTrSpv2KlihQP4NIrN8BBtrlAEY0tfQnQVRwm9/TH23lYwm
	 ALS/pB7zHKu/DYAqFNVm0FLFIzNcdunF7W3iHHSu2ouFI6xWQ6CULrLosnvygnYQiz5rX
	 NFl5dgcTfX9Y63tQtNWOPE2MWEJOC/QDWF4s3MfcJ1n/JPNVPOCOxefK4ESBoB4Pumegj
	 g7WE1oz5Xv91FTTSlDAtBrq1xeEggfuJBjY7n20xD7SH+FEouFmAUxEtCtq/3lshn6VR1
	 VBJFpIpredRsMo7sQr81uZTQEaRAeBJB499xbkhIgovvM2XiRKBwQKmEILvPP2v9YSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6hZNzaN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C34C606A33A;
	Fri, 11 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6hZNzaN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972761;
	b=GnBmKfKW9fuKwiaKVuqKXzVI7/CiNjVcmlgILaeqZ6oNX6POX4i3Mn854557M0kbJus9
	 ev0fHXq8rPUkqloya0OXvvVbMgH742L4aOFTbn0MDEhP2/f7jVuwOYrPR/U9KLXB83/Ba
	 GpC19iBDlJpFAcOuwAzcxIrsHHRBrG+FvralzkxJklwQgnlmjrrIVT3jEM7BrJgf2T9kI
	 J2Deg2LOJysUNCX5s3BAXa6Lc1sxCl2nOMcaJPpHvN+U5qZVj5o/2e76aIGDSUlh2G3cZ
	 Y7OBWUH8Vib22NgIAvEO9atr95ESLA1A2OBReEFhu2e1UdMzky3u+ZUbD1wAusEk08w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Izo9eoRYIPxIffoocZLhcAfmqVtfDEhVlRpcQYdbEk=;
	b=HT4jp9t/muWW9ebHC0/dKK6K3+E/XVR0vOeS3w+NTPSXWKeTKJPellD7Wm/srjJgD+gD
	 0GJAnlNKyPz0MYIypmb2bd/FBKCIipiz0SNiMAwX/duY/+PD9gAtqcC1OcwWyWK3SydDZ
	 QSqJN+ZSH57N87ngGPID9SGRdN7D6oZlpglGurOi0R9xma295frzjk6akO6OwYzjZ5Fb9
	 PF8ChyQxzTxyRwXf9ARxg7haE22VBpsw2rCaSEve85erd/2FR39t7MnfnUcmz5D4Qqv49
	 oMgr+RE8x3Sqf/Vq+Y4xGEloqIw4Wz5YNfyRBu2QICwAlSkLXjw+G7ZhLaXswr/+92g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7DFA1F00A1F;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972761;
	bh=2Izo9eoRYIPxIffoocZLhcAfmqVtfDEhVlRpcQYdbEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R6hZNzaNajnYjyjxorLyom2+6xa/B8gVRix7iN6g2LiDL/9vVmND9jqWH+pBLcxve
	 fEwG61u8uWBx10n9w5OY6Lf5/fRtEX4y6odULOCrkprQyAejysh+75I59Sw9UaBFyF
	 mX297gEj/7en0VlrcoNftcrvWPk117ig8ocEI43Y3yW6DY2Jxok54NCu3BBElDldem
	 eoycRC87xGj7lnuz+qZKuvR2mkXhhBWItrsEFe9UEv7KEkLkIF5zXB5Q8kmS3RekIm
	 0w3O30uN+X7CFjAIXPOhWH+C7Ut1D5bwOWEHcSoBJoVIVUlLkgEs8SoN4oPFYH0ZYf
	 +7yhsoScPCypw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6399C5264C;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:16 -0500
Subject: [PATCH v7 30/65] mm: keep private memory out of the system memory
 totals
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
Message-Id: <20261211-private-numa-nodes-v7-30-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=9658;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ruU2mxI7gZq9QzPWhPfkdFG599xi6sVEF3QPmYPwpHY=;
 b=lhyJsZGJbVDP+jUthaPmoFnm1eGQWPW5QsielPhSqjKR0HLBPeFiHK2lS+CAPv3HTu64M+jUz
 2E65nGxsP3kCDPgLDK74Pg6svPl5S0jBGeP3BihY+wGlojFG9zl8VYu
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

totalram_pages() (MemTotal) counts every managed page, and MemFree
counts every free page, including private memory.

Many limits and defaults are sized from totalram_pages():
  - the overcommit limit
  - OOM capacity
  - tmpfs
  - zswap defaults
  - others

Private memory is not usable by ordinary allocations, so it should
not inflate these counts.

Count only common memory in totalram_pages() and nr_free_pages(). This
also holds once applications can bind mappings to private memory: the
commit charge is made at mmap() time, before any binding, and is not
per node, so counting the private pool would let unbound mappings
commit memory they can never use.

The two must agree because some callers (files_maxfiles_init()) use
their difference as used memory. A node's features cannot change while
it has memory, so counting each node by its features keeps the total
exact.

Several readers use NR_FREE_PAGES directly with the intent of getting
the common memory count:
 - overcommit reserve defaults
 - DAMON's free-memory metrics
 - dirty limits
 - MemAvailable

Switch them to nr_free_pages() as well. Other nr_free_pages() callers,
such as hibernation's image writeout throttle, now also see only the
free memory their allocations can use.

MemAvailable also assumes that about half of the file LRU can be
reclaimed. Reclaiming file pages on a private node frees only private
memory, so count the file LRU on common nodes only. The dirty limits
keep counting file pages on private nodes, which need writeback like
any others.

The vmstat counters and per-node meminfo still count private memory.

We have to decide based on the node's memory features rather than
N_MEMORY_PRIVATE because the first onlined block gets accounted
before hotplug publishes the memory state.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mmzone.h | 11 +++++++++++
 include/linux/swap.h   |  4 ++--
 mm/damon/core.c        |  5 +++--
 mm/mmap.c              |  6 +++---
 mm/nommu.c             |  4 ++--
 mm/page-writeback.c    |  2 +-
 mm/page_alloc.c        |  3 ++-
 mm/show_mem.c          | 41 +++++++++++++++++++++++++++++++++++++----
 8 files changed, 61 insertions(+), 15 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index f64d5ebd582d..2246fcb63f03 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1873,6 +1873,17 @@ static inline struct pglist_data *NODE_DATA(int nid)
 
 #endif /* !CONFIG_NUMA */
 
+/*
+ * Whether the System RAM on @nid is private memory. All System RAM on a node
+ * shares the features set before any of it is onlined, so this holds before
+ * the first block publishes N_MEMORY_PRIVATE.
+ */
+static inline bool node_memory_is_private(int nid)
+{
+	return !(READ_ONCE(NODE_DATA(nid)->memory_features) &
+		 NODE_MEMORY_FEAT_COMMON);
+}
+
 extern struct pglist_data *first_online_pgdat(void);
 extern struct pglist_data *next_online_pgdat(struct pglist_data *pgdat);
 extern struct zone *next_zone(struct zone *zone);
diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..e6b3b3179c24 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -308,8 +308,8 @@ static inline swp_entry_t folio_page_swap_entry(const struct folio *folio,
 /* linux/mm/page_alloc.c */
 extern unsigned long totalreserve_pages;
 
-/* Definition of global_zone_page_state not available yet */
-#define nr_free_pages() global_zone_page_state(NR_FREE_PAGES)
+/* linux/mm/show_mem.c */
+unsigned long nr_free_pages(void);
 
 /* linux/mm/folio.c */
 void folio_add_lru(struct folio *folio);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..87904abb5897 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -11,6 +11,7 @@
 #include <linux/kthread.h>
 #include <linux/memcontrol.h>
 #include <linux/mm.h>
+#include <linux/swap.h>
 #include <linux/pid.h>
 #include <linux/psi.h>
 #include <linux/sched.h>
@@ -3349,7 +3350,7 @@ static unsigned int damos_hugepage_mem_bp(void)
 	unsigned long thp, total_pages, free_pages;
 
 	total_pages = totalram_pages();
-	free_pages = global_zone_page_state(NR_FREE_PAGES);
+	free_pages = nr_free_pages();
 
 	if (total_pages <= free_pages)
 		return 10000;
@@ -3997,7 +3998,7 @@ static int damos_get_wmark_metric_value(enum damos_wmark_metric metric,
 {
 	switch (metric) {
 	case DAMOS_WMARK_FREE_MEM_RATE:
-		*metric_value = global_zone_page_state(NR_FREE_PAGES) * 1000 /
+		*metric_value = nr_free_pages() * 1000 /
 		       totalram_pages();
 		return 0;
 	default:
diff --git a/mm/mmap.c b/mm/mmap.c
index 43e2a1ede9b8..17106fbd7922 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1574,7 +1574,7 @@ static int init_user_reserve(void)
 {
 	unsigned long free_kbytes;
 
-	free_kbytes = K(global_zone_page_state(NR_FREE_PAGES));
+	free_kbytes = K(nr_free_pages());
 
 	sysctl_user_reserve_kbytes = min(free_kbytes / 32, SZ_128K);
 	return 0;
@@ -1595,7 +1595,7 @@ static int init_admin_reserve(void)
 {
 	unsigned long free_kbytes;
 
-	free_kbytes = K(global_zone_page_state(NR_FREE_PAGES));
+	free_kbytes = K(nr_free_pages());
 
 	sysctl_admin_reserve_kbytes = min(free_kbytes / 32, SZ_8K);
 	return 0;
@@ -1639,7 +1639,7 @@ static int reserve_mem_notifier(struct notifier_block *nb,
 
 		break;
 	case MEM_OFFLINE:
-		free_kbytes = K(global_zone_page_state(NR_FREE_PAGES));
+		free_kbytes = K(nr_free_pages());
 
 		if (sysctl_user_reserve_kbytes > free_kbytes) {
 			init_user_reserve();
diff --git a/mm/nommu.c b/mm/nommu.c
index df99495c8902..a6f70c5d9ec8 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -1858,7 +1858,7 @@ static int __meminit init_user_reserve(void)
 {
 	unsigned long free_kbytes;
 
-	free_kbytes = K(global_zone_page_state(NR_FREE_PAGES));
+	free_kbytes = K(nr_free_pages());
 
 	sysctl_user_reserve_kbytes = min(free_kbytes / 32, 1UL << 17);
 	return 0;
@@ -1879,7 +1879,7 @@ static int __meminit init_admin_reserve(void)
 {
 	unsigned long free_kbytes;
 
-	free_kbytes = K(global_zone_page_state(NR_FREE_PAGES));
+	free_kbytes = K(nr_free_pages());
 
 	sysctl_admin_reserve_kbytes = min(free_kbytes / 32, 1UL << 13);
 	return 0;
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 5e3e70f2f560..b73ea8bf5b0e 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -317,7 +317,7 @@ static unsigned long global_dirtyable_memory(void)
 {
 	unsigned long x;
 
-	x = global_zone_page_state(NR_FREE_PAGES);
+	x = nr_free_pages();
 	/*
 	 * Pages reserved for the kernel should not be considered
 	 * dirtyable, to prevent a situation where reclaim has to
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 3a7c12fec906..a94a619a237e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6513,7 +6513,8 @@ static void setup_per_zone_lowmem_reserve(void);
 void adjust_managed_page_count(struct page *page, long count)
 {
 	atomic_long_add(count, &page_zone(page)->managed_pages);
-	totalram_pages_add(count);
+	if (!node_memory_is_private(page_to_nid(page)))
+		totalram_pages_add(count);
 	setup_per_zone_lowmem_reserve();
 }
 EXPORT_SYMBOL(adjust_managed_page_count);
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..1ff750df3df3 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -30,6 +30,24 @@ static inline void show_node(struct zone *zone)
 		printk("Node %d ", zone_to_nid(zone));
 }
 
+/* File LRU pages on common nodes, whose reclaim frees common memory. */
+static unsigned long common_file_pages(void)
+{
+	unsigned long nr = 0;
+	int nid;
+
+	if (!IS_ENABLED(CONFIG_NUMA))
+		return global_node_page_state(NR_ACTIVE_FILE) +
+		       global_node_page_state(NR_INACTIVE_FILE);
+
+	for_each_online_node(nid) {
+		if (!node_memory_is_private(nid))
+			nr += node_page_state(NODE_DATA(nid), NR_ACTIVE_FILE) +
+			      node_page_state(NODE_DATA(nid), NR_INACTIVE_FILE);
+	}
+	return nr;
+}
+
 long si_mem_available(void)
 {
 	long available;
@@ -45,15 +63,14 @@ long si_mem_available(void)
 	 * Estimate the amount of memory available for userspace allocations,
 	 * without causing swapping or OOM.
 	 */
-	available = global_zone_page_state(NR_FREE_PAGES) - totalreserve_pages;
+	available = nr_free_pages() - totalreserve_pages;
 
 	/*
 	 * Not all the page cache can be freed, otherwise the system will
 	 * start swapping or thrashing. Assume at least half of the page
 	 * cache, or the low watermark worth of cache, needs to stay.
 	 */
-	pagecache = global_node_page_state(NR_ACTIVE_FILE) +
-		global_node_page_state(NR_INACTIVE_FILE);
+	pagecache = common_file_pages();
 	pagecache -= min(pagecache / 2, wmark_low);
 	available += pagecache;
 
@@ -73,11 +90,27 @@ long si_mem_available(void)
 }
 EXPORT_SYMBOL_GPL(si_mem_available);
 
+/* Free pages of common memory, the memory totalram_pages() counts. */
+unsigned long nr_free_pages(void)
+{
+	unsigned long nr = 0;
+	int nid;
+
+	if (!IS_ENABLED(CONFIG_NUMA))
+		return global_zone_page_state(NR_FREE_PAGES);
+
+	for_each_online_node(nid) {
+		if (!node_memory_is_private(nid))
+			nr += sum_zone_node_page_state(nid, NR_FREE_PAGES);
+	}
+	return nr;
+}
+
 void si_meminfo(struct sysinfo *val)
 {
 	val->totalram = totalram_pages();
 	val->sharedram = global_node_page_state(NR_SHMEM);
-	val->freeram = global_zone_page_state(NR_FREE_PAGES);
+	val->freeram = nr_free_pages();
 	val->bufferram = nr_blockdev_pages();
 	val->totalhigh = totalhigh_pages();
 	val->freehigh = nr_free_highpages();

-- 
2.56.1


