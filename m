Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768762;
	b=lnVzSbk5z8mYhfwr9SOHhg7TpZv1Kn/TYPeNqHx5jU1ugldmNyED21MAxUSRikhZ7lpS
	 0lRf0f6rmBVMSRuljmtVpXuJ4m0lRFgQElFewm5CE2/RIHW53ha/d9TH4ZHyrbED2INa9
	 w1yj8iFSy/DQGcGTHsHAH/G26k1D1gCCSo75/sptsOGc4Z4KYN/r6BKwwk5y8VzAuNWkO
	 hjMWtQiI112KBa9nbvWkQ//VCKukhi17wRd2/jHprZ866yVKW+C71i3HEUMFNA+uQrokd
	 86f81J+BBRbunCVIs+K4lhQgrMauzj1KFasNlKGg2DgXfNqllCGY2IJmiKkLINkQXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4XEKHZgawJKoXVJNRTUcZJ2b9LEJKKjfdCS4p9DZOKQ=;
	b=avgHC9uJQLFaQ1JF9OTCYUDLnLS8noq0/kgZDqrFly7msthD9YhokLj4TMi8/pBch/bh
	 poKGU6dgsbkEFDYyiJ4nyHAlXRuJQ/WKM8yWLA5ECFYtcKNFqe0TOf5bu/+TO+dfX2/Tp
	 HayLo5QbOT8+rjENfyQdCp5MMCE2Q2ts4j7UGlcJ+n0sTh9S+udsl4tym+l3xckk8lCaS
	 qHhWT6zA669MlLsc+wL9BL9BLAWTMxLw7ktRdSNzwt8xX6O+FBg2ACq672hlh8Zrr4FEq
	 Awd2zJXb9450BW/9RWZjUNWFBSTeesYZ+JiPelsNCNXtMh48zP/zcP9SiJ9He2o1f2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlUwCi5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABB7606A336;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlUwCi5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206B21F00936;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768762;
	bh=4XEKHZgawJKoXVJNRTUcZJ2b9LEJKKjfdCS4p9DZOKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JlUwCi5H7/z+r73S8vT6g1s3MgL4HXdRgRzJgMPFKQ7gGXHWBxIZES7hEvhohZT4w
	 fkHcoY/Wzt/J1LgzEPfMWVI866XuacYSxl+eN13djnNiVf+KOxFpbFfGIm1PUvnHdO
	 IUdHfk9zyJDjZeGQwVX991h/2bEs21WLKrMtjA7GZ9UxqoPrfzRm33L1RYba5snxyG
	 4m0+XtWiUry71Ox/f0iLP11YnFMQDYGnNgGtZE1Qhtmf41sI1at0+UMypDN3eH9dxz
	 WV+1+gNJ78CqYZvrJ4ic5CAgfpmmlaibYr+TPJCwOg6COpu3+VNog7kx/rQVElJXDu
	 sUSsGKAtRbzKw==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 22:25:54 +0000
Message-ID: <20261208222554.1468689-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
References: <20261208222554.1468689-1-yosry@kernel.org>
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

A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
lock only across the call just to pass in folio_memcg() safely, which
leads to annoying to read error paths.

Add a folio_*() helper that takes in a folio and takes care of holding
the RCU read lock.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 include/linux/memcontrol.h | 11 +++++++++++
 mm/page_io.c               |  5 +----
 mm/zswap.c                 |  7 ++-----
 3 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index fe2381f858348..c0833d853da1d 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1955,6 +1955,12 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	guard(rcu)();
+	return memcg_zswap_writeback_enabled(folio_memcg(folio));
+}
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1973,6 +1979,11 @@ static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	return true;
+}
 #endif
 
 
diff --git a/mm/page_io.c b/mm/page_io.c
index 0d2bc0037b96a..065043fc48b2f 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -251,13 +251,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		goto out_unlock;
 	}
 
-	rcu_read_lock();
-	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-		rcu_read_unlock();
+	if (!folio_memcg_zswap_writeback_enabled(folio)) {
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
-	rcu_read_unlock();
 
 	__swap_writeout(ctx, folio);
 	return 0;
diff --git a/mm/zswap.c b/mm/zswap.c
index 19aea0d90fd2f..7e580cd9c812d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -937,12 +937,9 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!folio_memcg_zswap_writeback_enabled(folio))
 			goto unlock;
-		}
-		rcu_read_unlock();
+
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-- 
2.56.1.987.g2ec0ab4260-goog

