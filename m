Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906289;
	b=S/GXWixnuAbcrUeysBgZizP/hxfvpgq3q8ICE/aZA9n5YOmJ+Pzs+ES1C08fkgrcTTcw
	 5CYmJuVgWuNUqneHHnh/LgxEEFsg6FTytbmxefwLOMcgMyLy1xV2AXZq3+eDXkHteUm03
	 y+4jivA3YAQtQxxXXZulMlaMrWJUHlVAY24pI4tV8J9ie8mKpYcbEJvItw0ySY3wN9hxM
	 wcHSC929xk4V1qn/RxwTWp9bPqT/skfbjyUKOTJ1lcrSV7sn9fF0ik6jPsuLcrRp9FMw+
	 5yYUYdvqJsXnUqu2nc+8rlk9jO8hE+C+y9Rueppgko75CCpqL5JPYQzANO8z8a30vsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906289;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=3OdvPKsqdV46CDzy0sV31/pUAOhQcaqDzHxARtjKVvw=;
	b=v0190niLAa9HCml+G5Y7n4TIL0JhRrvxonI9eRS9hHy7dmD5nACktu+8oME70vRFRxA6
	 FqAe+FOiRtT6UnDHn9Xx5j2amPIYyon5Ws4jRQqtxTkXIhDSU3/RvGcLYTxNjNotVYxHe
	 tAJ98qTzycVwz/wiX5qFydgkg7xHdGXVdPD4o4QeFoFoQY62nId60CUdaqQyUZ06t1Rse
	 uk7t7v5xTCg15yAlVBY/e8AfCQFPmtxDner8RerMdNQ/olKRCJrNwRKTvaebYY71+eZjm
	 PdwqG6QouIaLBgsgQi+BapwO7Ua161UVEUmt/I+myFRDZyzPYfCAXo4czPEOhaSAVXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498BE606A31F;
	Sat,  2 Jan 2027 16:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 872D23EBEC;
	Sat,  2 Jan 2027 16:11:16 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Chris Li <chrisl@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>,
	stable@vger.kernel.org
Subject: [PATCH] mm: memcontrol: don't scan anon when zswap and writeback are disabled
Date: Sat,  2 Jan 2027 17:10:50 +0100
Message-ID: <20270102161114.3929963-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTEsdT6bHclvEAUSk2Bk8H+rdjyZ1ZYh5YnJ8Atfnlmu3CTRH6LzX0Ax9fUJoYcUTGiA4k8/HBZNNYE9TPWn4C5OEG/Y/hEesiSZpo1Xo9AB7wmes1arPRzeDEtADaWYWfe3gA4I4jF/n00jM5sqzFyZLj2fbKZjKSWf7HqykrqS89ymTK6NxqlLxxhM/AbC0g/822U2YwafzPU9FwjuVZNZW5bA6pizom1TV8IQFWYdLqIAc5/Ftfofl0+Ph32/Y9j2HeCX9EDlH24mf4DsW9rfcf28sBpLFTdlqd9KJyfgW0zTaG383WC+OURyfibzOG0aQeMU2PXSJJgkr7oLU1a2UqNPXEQdsDBwd+lVeYgX1PLWk7atBdjwQAP9BbUJ8Z8cMWKi8TMVprGTirh+6XA18dPPq6ti1xH4WnECzI3xHXyeu1BXORhERatf76t2OJCRzeL84pgTxGOsZs7KXaigGMP4P4Ym7pOzdxw10ItdknG1zwIM4BZfkjngzzkgp7ZKF7wo/6QyjYzzQXkTUrH8tIvmfk11UpAI5bVxpOq0FUoThuNPpf1lWsMlB2Ca+0olYTGDzHtMl8mdSCfd7Oz1mbuODk87bP0zH+O6r3xdTS5CrCxINdi43Bz3uJ9U4HW2HeRaQyzFOdORBEOpQI+fXjdQLzqkYTxS3+2HZIw5Og
X-GND-State: clean

With memory.zswap.writeback disabled, a folio that zswap fails to store is
not written to the swap device: swap_writeout() marks it dirty and returns
AOP_WRITEPAGE_ACTIVATE, so reclaim puts it back on the active list, still
in the swap cache.

If memory.zswap.max is also 0, in the cgroup or an ancestor, zswap_store()
always fails and no anon or shmem folio of the cgroup can leave memory.
But reclaim does not know that and keeps trying to reclaim anon folios,
which fail to be swapped out and come back on the LRU active and dirty.
We observed this never-ending reclaim loop in production, where the
workload was never OOM-killed and the whole host stalled.

Treat such a cgroup as having no swap space, as if memory.swap.max were 0.

This has two side effects:

- Zero-filled folios are not reclaimed anymore.

- Clean folios already in the swap cache cannot be reclaimed, the same
  behaviour as with memory.swap.max=0.

Fixes: 501a06fe8e4c ("zswap: memcontrol: implement zswap writeback disabling")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 Documentation/admin-guide/cgroup-v2.rst |  3 +++
 include/linux/memcontrol.h              |  6 ++++++
 mm/memcontrol.c                         | 18 +++++++++++++++++-
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 99f19dd26f1d..cb912f884e3e 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1952,6 +1952,9 @@ The following nested keys are defined.
 
 	Note that this is subtly different from setting memory.swap.max to
 	0, as it still allows for pages to be written to the zswap pool.
+	If memory.zswap.max is also 0 (in this cgroup or an ancestor),
+	pages cannot be swapped out at all and reclaim treats the cgroup
+	as if memory.swap.max were 0.
 	This setting has no effect if zswap is disabled, and swapping
 	is allowed unless memory.swap.max is set to 0.
 
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 886ca2fe6210..d5108e9fbac6 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1972,6 +1972,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool memcg_zswap_enabled(const struct mem_cgroup *memcg);
 
 static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
 {
@@ -1997,6 +1998,11 @@ static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+static inline bool memcg_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	return false;
+}
+
 static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..ba8e21072e2c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6132,8 +6132,12 @@ long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
 	long nr_swap_pages = get_nr_swap_pages();
 
-	if (!mem_cgroup_disabled() && !do_memsw_account())
+	if (!mem_cgroup_disabled() && !do_memsw_account()) {
+		if (!memcg_zswap_writeback_enabled(memcg) &&
+		    !memcg_zswap_enabled(memcg))
+			return 0;
 		nr_swap_pages = min(nr_swap_pages, page_counter_margin(&memcg->swap));
+	}
 
 	return nr_swap_pages;
 }
@@ -6442,6 +6446,18 @@ bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+bool memcg_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	if (!zswap_is_enabled())
+		return false;
+
+	for (; memcg && !mem_cgroup_is_root(memcg); memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return false;
+
+	return true;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
-- 
2.53.1-Meta

