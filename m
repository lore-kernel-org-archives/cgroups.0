Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491739;
	b=oFpyjWwYkKW7NlYhDPX2ZP5tAGRkF6mOMzX15raKjCcavKvBYww3Dv4HjExjW6DkAv0U
	 PLJzBTUz6NppiMbhMbQPawcJ+L+v2RAD+AUIWMPmj9p8402tG64/t/BiExKfbwv5dEZwc
	 HArfiDZsQhWDP3+e8ydrAQGHn8lBtTiN478EkLjxAdKC6OWWVdh7/PReBu3IbL59afR/e
	 WY7itvvZMRnnNNRKlbTYGPDmPTilKlv1JGgbiLwUSXVE8P1fuQY4d3F4LyE/qWddjsysg
	 V4zMhbqn3IttNj5l6KRXOFO+YEIHHkrxZ6MktIOpsvKlVjnRfwtuLw0o9H7Xxrn5o1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491739;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=juH2jXvL8z7vBcm5/L4wsGBTvT/6/G00Ruq3t3x64Ww=;
	b=t/6mawYIFeT5r0wuYPOxTR6cTHgn84TMPTM7RBwXHcdnbOzd5SJJ5xcoQ3msKLYCyejr
	 kDNZHVYMkTdp+mPOBbHcg7X6NtnLpL8ZABexMYpQEE84JpMRY5VThO3xZWSIcYBJaGq4S
	 uk0xK9t61SsV4d8TXKhU59zmhgsg1C6rfcYKOSyelvkl9FLdVpRBubzbHOpxXT3Mrsi07
	 l9ZCE1XBjim1iX2a3NIY/VLx1A3SPQ02Iy9VxxgvDJbaQ0UAuLjTQyd9gjArIbAg5Sa7F
	 0LEcGK2j1gtB578f+B4d7jhXpka94sld/aOkCXpKNN/yWaiGAfTlAZXAWE2jiXNdNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gl8M2xRo;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB54606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 07:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gl8M2xRo
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WjF+45FxUxu2jdN131QyUDGV7cCqqj7wfckNP7/kzaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797491735; v=1; x=1798096535;
 b=Gl8M2xRoyFZWOkUiiP84C+b2+AKdgwKX2DppwbPvYSKh/1oyK76fh5mcN5XKQ0NmygER1qky
 uURBuCAMP9BIoPVlYC+M7bSbDY4fT8r8Ys9qX9kMe9INkkS6rfKb/1UqjoySnLhdkaeS4zNorVm
 dnqzKXGiHOqSXBGOQHDEsGbw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1577107bf1048ee8;
	Thu, 17 Dec 2026 07:15:34 +0000
X-Mizu-Trace-ID: 1577107bf1048ee8
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Date: Thu, 17 Dec 2026 15:15:15 +0800
Message-ID: <20261217071515.382495-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.43.0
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

From: Hui Zhu <zhuhui@kylinos.cn>

get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
the flag from both helpers and their callers.

No functional change.

Reported-by: Yosry Ahmed <yosry@kernel.org>
Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339f..688cedaa69e2 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -911,10 +911,9 @@ static long memcg_state_val_in_pages(int idx, long val)
  * memcg is rare, so do the redirection for all cgroup hierarchies.
  */
 static inline struct mem_cgroup *
-get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
+get_non_dying_memcg_start(struct mem_cgroup *memcg)
 {
 	rcu_read_lock();
-	*rcu_locked = true;
 
 	while (memcg_is_dying(memcg))
 		memcg = parent_mem_cgroup(memcg);
@@ -922,7 +921,7 @@ get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 	return memcg;
 }
 
-static inline void get_non_dying_memcg_end(bool rcu_locked)
+static inline void get_non_dying_memcg_end(void)
 {
 	rcu_read_unlock();
 }
@@ -956,14 +955,12 @@ static void __mod_memcg_state(struct mem_cgroup *memcg,
 void mod_memcg_state(struct mem_cgroup *memcg, enum memcg_stat_item idx,
 		       int val)
 {
-	bool rcu_locked = false;
-
 	if (mem_cgroup_disabled())
 		return;
 
-	memcg = get_non_dying_memcg_start(memcg, &rcu_locked);
+	memcg = get_non_dying_memcg_start(memcg);
 	__mod_memcg_state(memcg, idx, val);
-	get_non_dying_memcg_end(rcu_locked);
+	get_non_dying_memcg_end();
 }
 
 #ifdef CONFIG_MEMCG_V1
@@ -1022,11 +1019,9 @@ static void __mod_memcg_lruvec_state(struct mem_cgroup *memcg, int nid,
 static void mod_memcg_node_state(struct mem_cgroup *memcg, int nid,
 				 enum node_stat_item idx, int val)
 {
-	bool rcu_locked = false;
-
-	memcg = get_non_dying_memcg_start(memcg, &rcu_locked);
+	memcg = get_non_dying_memcg_start(memcg);
 	__mod_memcg_lruvec_state(memcg, nid, idx, val);
-	get_non_dying_memcg_end(rcu_locked);
+	get_non_dying_memcg_end();
 }
 
 void mod_memcg_lruvec_state(struct lruvec *lruvec,
-- 
2.43.0

