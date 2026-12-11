Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000949;
	b=F4in20ZNThMrmOHVxcwZiAin4rMZ355Yo1cf/7Z5mAohpjVeOKlJY7ctzXdPpMHcLxKu
	 5mjsgmp82oXIhnerI2uRxpzYEy/blApSSNUzxTYceGo6uw9HRJK4ycYBTuGGoU8pDzCLF
	 sbJqEFJ/TF8tm/j/DiOLMazMviW7KPjblrtvmw/a3kp6fZOaa7qiPBbxoFh9kfSgHQrtW
	 K04pjvwmcwvcxUiIiuWeUV5qNWEc2n/ElEvg2BkFKwQ/HL+eYbwUXh43ZDUkr4o9hoe3b
	 bP5PSAO63GPzYxGR4x+WCrr4ZZrX3KhOA5mpprubcegIzOzzS0HnF7fsUgVKeVlV/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000949;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uAy+jnoFrv1T/zbU3/ev5Pq00r2oQ0wsx4FRwSlCsxM=;
	b=ZpekpGW0xiU4n1EN5gxPOdnrDdNLPZBuPzphuF0X4Z5l/RntG1X2QchxDrLG1pwU45+p
	 ep9Rc21tY+a7Oe6xppNkOut6CK38kxHvcUhUrtRpLRdZLmZUBQZGP04JCnwv4M0QpVvzI
	 MYvqbuJ4OkLmPcYlw7YFjFc/ccXrZtbztiVVpsroI8NfQl/q/MyIaq//djlihh8HWkkZc
	 hhFFehWO3sBuJCz1XXXad4IbsI2YiIdfua+kD5SxaW/UTS8hv4ZBjgHqRXoZFKZDwjwJW
	 d9zcMA02gZMKR5RRNiLxh5Ehmb3kC/yRAk6NDCF89BiUSB1sjxVkCGilK0Ju65gM1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=BHtRi1oO;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622DE606A32F;
	Fri, 11 Dec 2026 14:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=BHtRi1oO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=uAy+jnoFrv1T/zbU3/ev5Pq00r2oQ0wsx4FRwSlCsxM=; b=BHtRi1oOmZcZN2rL0C3
	Ln+3LGi0EDAZKH3tJM9TvN3/EWeudJOYHPfCtqhNUPjedNOKAC/GpcqNflmx6m2Pg6XhhOYHelccV
	FwxcGLEoX0JNRKJghSQd1AEb9hmYWHTY3ZN/YVWIiVxK9vNcT3BTqbObLl5yGnf+HS9j73qptb5my
	v5C5bHdzQFU2x5GSXViRnq8Z6gnAyXZZLvqECzRiQ/n2h0Ak9Ts5LWJi8+JEg7XdLDfzP8ZzcIjWd
	6apkKwCrB4zx2ygmtzEnWcl49E0C0gIUyg3/sjZohPafcmCsg4csnczyZDWxT259vu/9gU1sV6HrP
	w3EJve9y7RkvYhg==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21Z-00Guy7-0w;
	Fri, 11 Dec 2026 15:55:37 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:36 +0100
Subject: [PATCH v3 2/4] mm/shrinker: allocate the per-memcg shrinker units
 on demand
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-2-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9034;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=GDlCkBG5rI2BQcPrC48NE51PdjMEk9qa9ksrb+FI+Tw=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7qTqxAM+wPPEnfefVEH5AMSascL8sonEKLQ
 3xgEJnU0kmJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6gAKCRBRlgpH+WFc
 KizPD/sHy1yEQ0Y+mfF7TD0kNRSfX9IcangcftVzszBVVyxTRbZfi+HCYdrQ9Q4bd70/NUVhOjd
 lo78T7YmnaY0tZcw1/lilB1aq4Go08/fXhnJZnw84yVk62M7jW9sFLnBsaugLO4ynWFDk4UNif4
 pJVtogrrdlFbJrREx90S8Cs9v1CzLhABYGwPihyUmhWAcPBzw0YNM9Rn8SQGP2GsqJ6t7RULMqa
 U29MpegNw3NNUIMgLaG69wER7a+RqDhNMg1K9NAZyhNDE9HWWsWvDHnI6IAQEbPu+xU/v3+ipWu
 zM4ykPjDlYceI7n4LCUPW32+qjq3ENlvtksYMVYau0UyhJh/cDUyM9LmNTqrgfzhy2ajh9Gnmk1
 ESFeNmNmuBtgAPZYPN+NGematzotpeDrCcqA+ImD0mnzH0W2uoXp6DKNTFAXXyJDrpqQP6LsC18
 FcUqIK+T6setHDCEUw0DVNLOZOH0dhV+l0laJy4q5xtB5of2y46QCRn5Ao1wjXEkdl7FOPT/9r/
 gOrN9DLbh0Ox5rXM0yS1iLMTPdCbwqvZd7o1GpwqTQWRBzenEzosYapWjP/RR54yvtfWFbfTCAC
 UsDScSeFxzqMHHuGb/qBkeKGKvoLuGPUxpscQUAC83/4b3dpUR0GSWzXPBaSHyBLwqaHPfIel+z
 uMZwc913jE0EuwA==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A

Instead of a shrinker_info_unit for every SHRINKER_UNIT_BITS ids up to
shrinker_nr_max on every NUMA node, give a memory cgroup only the units
of the shrinkers it or one of its descendants holds a list_lru list of.

The rule the code relies on:

  A non-root memcg that has a list on a list_lru has the unit of that
  list's shrinker, on every node.

The unit is installed before the list is published and lives until the
memcg is freed, so set_shrinker_bit() always finds it.
shrink_slab_memcg() walks only the units a memcg has: one that is
missing belongs to a shrinker the memcg never held objects of.

The root memcg is outside the rule: global reclaim keeps the deferred
work of memcg-aware shrinkers there. It gets every unit up front and is
the only memcg a shrinker registration still visits.

The install runs with the gfp of the list allocation and can sit under
the i_pages lock, which is taken from interrupts, so the xarray lock is
irq-safe and a node it could not get under the lock is allocated
outside of it, as list_lru does for its own xarray. The same gfp
charges the units to the memcg the lists are allocated for, as it does
the list heads.

Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 include/linux/memcontrol.h |  2 +
 mm/list_lru.c              |  7 ++++
 mm/memcontrol.c            |  7 +---
 mm/shrinker.c              | 99 +++++++++++++++++++++++++++-------------------
 4 files changed, 69 insertions(+), 46 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 1835c5ef63f31..74fde81ca5d53 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1751,6 +1751,8 @@ static inline u64 mem_cgroup_get_socket_pressure(const struct mem_cgroup *memcg)
 
 void shrinker_unit_cache_init(void);
 int alloc_shrinker_info(struct mem_cgroup *memcg);
+int memcg_shrinker_unit_alloc(struct mem_cgroup *memcg, int shrinker_id,
+			      gfp_t gfp);
 void free_shrinker_info(struct mem_cgroup *memcg);
 void set_shrinker_bit(struct mem_cgroup *memcg, int nid, int shrinker_id);
 void reparent_shrinker_deferred(struct mem_cgroup *memcg);
diff --git a/mm/list_lru.c b/mm/list_lru.c
index 3a79b77acf730..634c2d30b4e08 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -630,6 +630,13 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 			parent = parent_mem_cgroup(pos);
 		}
 
+		if (!css_is_dying(&pos->css) &&
+		    memcg_shrinker_unit_alloc(pos, lru_shrinker_id(lru), gfp)) {
+			kfree(mlru);
+			ret = -ENOMEM;
+			goto out;
+		}
+
 		if (!mlru) {
 			mlru = memcg_init_list_lru_one(lru, gfp);
 			if (!mlru) {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 447fcf6a18240..e3bb4dfb304fa 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4262,7 +4262,7 @@ static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
 	INIT_LIST_HEAD(&pn->objcg_list);
 
 	lruvec_init(&pn->lruvec);
-	xa_init(&pn->shrinker_units);
+	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
 	pn->memcg = memcg;
 
 	memcg->nodeinfo[node] = pn;
@@ -4433,11 +4433,6 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	if (!mem_cgroup_kmem_disabled() && likely(!mem_cgroup_is_root(memcg)))
 		static_branch_enable(&memcg_kmem_online_key);
 
-	/*
-	 * A memcg must be visible for expand_shrinker_info()
-	 * by the time the maps are allocated. So, we allocate maps
-	 * here, when mem_cgroup_iter() can't skip it.
-	 */
 	if (alloc_shrinker_info(memcg))
 		goto reparent_lrus;
 
diff --git a/mm/shrinker.c b/mm/shrinker.c
index 8881d9b33f578..175e6b4230032 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -42,28 +42,38 @@ static struct shrinker_info_unit *shrinker_unit_lookup(struct mem_cgroup *memcg,
 }
 
 /*
- * A memcg is visible to expand_shrinker_info() before it goes online, so
- * a unit may already be there from either side.
+ * Installs run with the caller's gfp, possibly under the i_pages lock, which
+ * is taken from interrupts: hence the irq-safe lock and xas_nomem().
  */
-static int shrinker_unit_install(struct mem_cgroup *memcg, int nid, int index)
+static int shrinker_unit_install(struct mem_cgroup *memcg, int nid, int index,
+				 gfp_t gfp)
 {
-	struct xarray *units = &memcg->nodeinfo[nid]->shrinker_units;
+	XA_STATE(xas, &memcg->nodeinfo[nid]->shrinker_units, index);
 	struct shrinker_info_unit *unit;
-	int ret;
+	unsigned long flags;
 
-	if (xa_load(units, index))
+	if (xa_load(xas.xa, index))
 		return 0;
 
-	unit = kmem_cache_alloc_node(shrinker_unit_cachep,
-				     GFP_KERNEL | __GFP_ZERO, nid);
+	unit = kmem_cache_alloc_node(shrinker_unit_cachep, gfp | __GFP_ZERO,
+				     nid);
 	if (!unit)
 		return -ENOMEM;
 
-	ret = xa_insert(units, index, unit, GFP_KERNEL);
-	if (ret)
+	do {
+		xas_lock_irqsave(&xas, flags);
+		if (!xas_load(&xas)) {
+			xas_store(&xas, unit);
+			if (!xas_error(&xas))
+				unit = NULL;
+		}
+		xas_unlock_irqrestore(&xas, flags);
+	} while (xas_nomem(&xas, gfp));
+
+	if (unit)
 		kmem_cache_free(shrinker_unit_cachep, unit);
 
-	return ret;
+	return xas_error(&xas);
 }
 
 static int shrinker_units_install(struct mem_cgroup *memcg, int start, int end)
@@ -74,7 +84,8 @@ static int shrinker_units_install(struct mem_cgroup *memcg, int start, int end)
 		int index;
 
 		for (index = start; index < end; index++) {
-			int ret = shrinker_unit_install(memcg, nid, index);
+			int ret = shrinker_unit_install(memcg, nid, index,
+							GFP_KERNEL);
 
 			if (ret)
 				return ret;
@@ -84,12 +95,10 @@ static int shrinker_units_install(struct mem_cgroup *memcg, int start, int end)
 	return 0;
 }
 
-static void __free_shrinker_info(struct mem_cgroup *memcg)
+void free_shrinker_info(struct mem_cgroup *memcg)
 {
 	int nid;
 
-	lockdep_assert_held(&shrinker_mutex);
-
 	for_each_node(nid) {
 		struct xarray *units = &memcg->nodeinfo[nid]->shrinker_units;
 		struct shrinker_info_unit *unit;
@@ -101,22 +110,22 @@ static void __free_shrinker_info(struct mem_cgroup *memcg)
 	}
 }
 
-void free_shrinker_info(struct mem_cgroup *memcg)
-{
-	mutex_lock(&shrinker_mutex);
-	__free_shrinker_info(memcg);
-	mutex_unlock(&shrinker_mutex);
-}
-
+/*
+ * Global reclaim keeps the deferred work of memcg-aware shrinkers in the
+ * root's units, and root has no list_lru allocation to install them from.
+ */
 int alloc_shrinker_info(struct mem_cgroup *memcg)
 {
 	int ret;
 
+	if (!mem_cgroup_is_root(memcg))
+		return 0;
+
 	mutex_lock(&shrinker_mutex);
 	ret = shrinker_units_install(memcg, 0,
 				     shrinker_id_to_index(shrinker_nr_max));
 	if (ret)
-		__free_shrinker_info(memcg);
+		free_shrinker_info(memcg);
 	mutex_unlock(&shrinker_mutex);
 
 	return ret;
@@ -124,26 +133,15 @@ int alloc_shrinker_info(struct mem_cgroup *memcg)
 
 static int expand_shrinker_info(int new_id)
 {
-	int ret = 0;
 	int new_nr_max = round_up(new_id + 1, SHRINKER_UNIT_BITS);
-	struct mem_cgroup *memcg;
-
-	if (!root_mem_cgroup)
-		goto out;
+	int ret = 0;
 
 	lockdep_assert_held(&shrinker_mutex);
 
-	memcg = mem_cgroup_iter(NULL, NULL, NULL);
-	do {
-		ret = shrinker_units_install(memcg,
+	if (root_mem_cgroup)
+		ret = shrinker_units_install(root_mem_cgroup,
 					     shrinker_id_to_index(shrinker_nr_max),
 					     shrinker_id_to_index(new_nr_max));
-		if (ret) {
-			mem_cgroup_iter_break(NULL, memcg);
-			goto out;
-		}
-	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)) != NULL);
-out:
 	if (!ret)
 		shrinker_nr_max = new_nr_max;
 
@@ -229,6 +227,30 @@ static long add_nr_deferred_memcg(long nr, int nid, struct shrinker *shrinker,
 	return atomic_long_add_return(nr, &unit->nr_deferred[shrinker_id_to_offset(shrinker->id)]);
 }
 
+/*
+ * Called before @memcg gets a list on a list_lru of shrinker @shrinker_id:
+ * a map bit is only ever set on a memcg that has such a list.
+ */
+int memcg_shrinker_unit_alloc(struct mem_cgroup *memcg, int shrinker_id,
+			      gfp_t gfp)
+{
+	int nid;
+
+	if (shrinker_id < 0 || mem_cgroup_is_root(memcg))
+		return 0;
+
+	for_each_node(nid) {
+		int ret = shrinker_unit_install(memcg, nid,
+						shrinker_id_to_index(shrinker_id),
+						gfp);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 void reparent_shrinker_deferred(struct mem_cgroup *memcg)
 {
 	struct mem_cgroup *parent = parent_mem_cgroup(memcg);
@@ -237,8 +259,6 @@ void reparent_shrinker_deferred(struct mem_cgroup *memcg)
 	int nid, offset;
 	long nr;
 
-	/* Prevent from concurrent shrinker_info expand */
-	mutex_lock(&shrinker_mutex);
 	for_each_node(nid) {
 		struct xarray *parent_units = &parent->nodeinfo[nid]->shrinker_units;
 
@@ -252,7 +272,6 @@ void reparent_shrinker_deferred(struct mem_cgroup *memcg)
 			}
 		}
 	}
-	mutex_unlock(&shrinker_mutex);
 }
 #else
 static int shrinker_memcg_alloc(struct shrinker *shrinker)

-- 
2.43.0

