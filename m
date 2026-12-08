Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768762;
	b=Zzi2ryLfhXkkQp6g7iW6b+0RK/ySL8t/xQbUlLWTm72jdvqeRh+HaNeBehei2CwNFVNp
	 UmGKUmvmNEajoukhDnAqcvWNCXKtSc5KBe7RVEQg+ympUU5jeHDBdP5KpbgXVQaW5+9HT
	 ldRNx2iUxlza322oe30uJ4/7TwIcNdG14VQOLbK3JGvBqPqQodIJur2MdV3o0NbW0Fkok
	 Qbfhhgus1AX/HMW8gilI4fLXLfBPIvvPCZMWGUreywXIPGAv/rn/fuM+xHmKQnRmspg04
	 E06zvhVJe7muKSo/NRJQsFdtRp8+FqbPYRA+W8nPWZpataI8j93Fs88zhK1wMA8AmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQSdqcZhlqScz8ABDXQa4Z08geWUp3eS4Q/NDocHmjg=;
	b=ZQ4GtePBFZlpvIAIxt90Ul6TD/sl05Br4Pe6/YvbwVPztUu7YGn93rNONRPxS6h4W5g1
	 Py5tQcHbOPePeuSVe6jWqFYao1sYrt16A8Fw94pXmUdh4sZWoL59oy16UlJY/HHE7YZDw
	 Oyo5uskDNutsL2Caj1P21HTZVCP2+aK+sWxoncdrAzGengetjEEkFrCPlZ4efAaCuSndp
	 NIJyieysI5Iai5tcPmYDrv3m98AjfnO4lMIp99g0Natwja8h07B2WFGGqRkMwvrvUJUnk
	 z0F4j2TaCR8bE0BnDdqaLUviR/4i8KsmCYR9pP3CP2gFk9SsIJlGK/pMXUazO6z6FoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KVR1qAz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B2606A31D;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVR1qAz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6576D1F0092B;
	Tue,  8 Dec 2026 22:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768762;
	bh=hQSdqcZhlqScz8ABDXQa4Z08geWUp3eS4Q/NDocHmjg=;
	h=From:To:Cc:Subject:Date;
	b=KVR1qAz/f+sMfUC64cyEiao8qWzkVFma3UN4fip5jco5Lo2xxdqFX7O1EMQ8VDe52
	 loTWzUSVvnkZLTQQUmtgEuaZZ90BjM7JtCe6qOyFUgvd7VjzXTwXFU+dtGWM0x6OPM
	 DMyE5aoTWykgsXL0cfTJBaKqB572IpkwHBQRRJ1/VTNDBFecOL8KyIuaYrc3H0Vk4d
	 C7o1YJdwYX50D0hYysquJSsuCb/fKlw3rWKsm/jLQ/yTRMviPKo5WtjYN9n5oLkHGW
	 UXMmRB0AJ0e3qVB+WBwFWm+6z5jKEje1t0IHXyA+EkwjbGwMA5LQjQOHEcDN70zpYC
	 jKqw/lpPbV8hw==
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
Subject: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 22:25:53 +0000
Message-ID: <20261208222554.1468689-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

In preparation for adding a folio_*() variant, shorten the already long
name by replacing the mem_cgroup_*() prefix with memcg_*().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 include/linux/memcontrol.h | 4 ++--
 mm/memcontrol.c            | 2 +-
 mm/page_io.c               | 2 +-
 mm/zswap.c                 | 8 ++++----
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b3570..fe2381f858348 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1954,7 +1954,7 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1968,7 +1968,7 @@ static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
 					     size_t size)
 {
 }
-static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074ac..17b33f8a14465 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6431,7 +6431,7 @@ void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_unlock();
 }
 
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	if (!zswap_is_enabled())
diff --git a/mm/page_io.c b/mm/page_io.c
index 12deab296718d..0d2bc0037b96a 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -252,7 +252,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	}
 
 	rcu_read_lock();
-	if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 		rcu_read_unlock();
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..19aea0d90fd2f 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -938,7 +938,7 @@ static bool zswap_compress(struct folio *folio, long index,
 	 */
 	if (comp_ret) {
 		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 			rcu_read_unlock();
 			goto unlock;
 		}
@@ -1285,7 +1285,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
 	struct blk_plug plug;
 
 	if (!zswap_shrinker_enabled ||
-			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
+			!memcg_zswap_writeback_enabled(sc->memcg)) {
 		sc->nr_scanned = 0;
 		return SHRINK_STOP;
 	}
@@ -1313,7 +1313,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
 	unsigned long nr_backing, nr_stored, nr_freeable, nr_disk_swapins_cur,
 		nr_remain;
 
-	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!zswap_shrinker_enabled || !memcg_zswap_writeback_enabled(memcg))
 		return 0;
 
 	/*
@@ -1405,7 +1405,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	int nid, shrunk = 0, scanned = 0;
 	struct blk_plug plug;
 
-	if (!mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!memcg_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
 	/*

base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1.987.g2ec0ab4260-goog

