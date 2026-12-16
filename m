Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435921;
	b=K5ieS+c7scyeqVRCgVeWfM9w0eXe1m4xwHL8nf5CMm5dBopHNTagqw4MOPOuASl7L6T3
	 NlrVnhxPYnD12SJwP5JSHgkcxJEQIt5umKJX7b/2e/Vcm9SByLjH4/CRayspm5M9Bfpo4
	 BBZROpjydxCOdw3xSk+vCJ4kgcPA+QlZSjsJ+FG5fJOmtCpDVKVFR7VLcKwyFNlrndVtM
	 XeBUDAzBGJyrv9wL12GfrCJunZFgqHVFCW0/uT8HFemcVV0CfhIZqpiR6YMjhFd78jGjv
	 0bGHHgt1IPji29oNuWF11wyh1gLJlWclUI7IWzZ7zKMaRCPHNbwuwagyxj5pIHpjkUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435921;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SItCmK1Upn2ycupb4Er50oay68ZOdZgcOZgqM3M002w=;
	b=Yt9Bj2yMb+eFsab2vEGPF9TIvaGQBalkufxhZYxBmE/DSitr6TtnVy2M3QcTnC2NGyGR
	 JHfawqgQgqq/9/7TVoXuUuf2GjSt8H1T2W8Uc4dh5unjsvhWLW02WgTbkxP3XQtT66plF
	 WK6CvtK/PCBf1RvhhRvQeSK+ixOKj+NXJWJXaI/nbFSylo1JfdkVNtDQTmwJQS3jJ0kRW
	 YoOavU+Shq18Uy+ozjc+rYe5S+AuaoNomd7ESVtDzqlc/fivSTXvJmQp7KXx4Y57NszOW
	 G3rqQtK/zTSVl0ljOFp/t8Lo03hNh+PKMoWVJPNtsFvJLLx3CwMjZQAVZV7eTstH0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=seZQoS6D;
	arc=none smtp.remote-ip=91.218.175.167
Received: from mta0.migadu.com (out-167.mta0.migadu.com [91.218.175.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD41606A32C
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD41606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=seZQoS6D
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o9PDmhYXyIG369wbWVFAcBfWFCkv98TXLGcWXOWE19k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797435918; v=1; x=1798040718;
 b=seZQoS6DN7/EryyVg926AVwSsNKxN/Nxsu/98whABkqpOIwtfx+lmPveybxzvx3W1PXLyEUK
 dSR0gf/yJpE3eRDjjIqt1OPM7JDDSJaGxoGlJ5AHXHPsW3EG46NO2qJz6X0/3YcTHicaBDfNOk+
 41M9Ri4iJrOftI1D0XUcnZWk=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89de66201e1d6301;
	Wed, 16 Dec 2026 15:45:16 +0000
X-Mizu-Trace-ID: 89de66201e1d6301
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com,
	Yosry Ahmed <yosry@kernel.org>,
	Masaharu Noguchi <nogunix@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
Date: Wed, 16 Dec 2026 07:44:55 -0800
Message-ID: <20261216154455.2928575-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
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

syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
disabled, __remove_mapping() can free swap entries through
__swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
zswap_invalidate(). When that drops the last reference to an old zswap
pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
warns because IRQs are disabled.

__remove_mapping() takes the swap cluster lock with IRQs disabled when
it removes a swap cache folio. The lock itself doesn't need this, as it
is never taken from IRQ context. The only reason is __memcg1_swapout(),
which requires its caller to disable IRQs.

Only one part of __memcg1_swapout() needs IRQs disabled: the update of
the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
and the uncharge path can update the same counters from IRQ context.
The rest of the function is safe with IRQs enabled.

So disable IRQs around these updates inside __memcg1_swapout(), as
memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
where spin_lock_irq() does not disable IRQs, and
VM_WARN_ON_IRQS_ENABLED(), which checked the caller.

Then take the swap cluster lock in __remove_mapping() without disabling
IRQs, and drop the IRQ requirement from the comments of
__memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
lock needs IRQs disabled. workingset_eviction() only does atomic
updates, the swap cache stats use the IRQ-safe helpers, and
swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
enabled. Reclaim now removes a swap cache folio with IRQs enabled,
apart from the cgroup v1 event counter update.

VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.

Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Tested-by: Masaharu Noguchi <nogunix@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/mmdebug.h |  6 ------
 lib/Kconfig.debug       |  3 ---
 mm/memcontrol-v1.c      | 13 ++++++-------
 mm/swap_state.c         |  3 +--
 mm/vmscan.c             |  6 +++---
 5 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
index ab60ffba08f5..dcfb20564bce 100644
--- a/include/linux/mmdebug.h
+++ b/include/linux/mmdebug.h
@@ -142,12 +142,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #endif /* CONFIG_DEBUG_VM */
 
-#ifdef CONFIG_DEBUG_VM_IRQSOFF
-#define VM_WARN_ON_IRQS_ENABLED() WARN_ON_ONCE(!irqs_disabled())
-#else
-#define VM_WARN_ON_IRQS_ENABLED() do { } while (0)
-#endif
-
 #ifdef CONFIG_DEBUG_VIRTUAL
 #define VIRTUAL_BUG_ON(cond) BUG_ON(cond)
 #else
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..f63c89ee7d95 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -871,9 +871,6 @@ config DEBUG_VFS
 
 	  If unsure, say N.
 
-config DEBUG_VM_IRQSOFF
-	def_bool DEBUG_VM && !PREEMPT_RT
-
 config DEBUG_VM
 	bool "Debug VM"
 	depends on DEBUG_KERNEL
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..70d54c712a47 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -264,7 +264,7 @@ void memcg1_commit_charge(struct folio *folio, struct mem_cgroup *memcg)
  * folio->swap.
  *
  * Context: folio must be isolated, unmapped, locked and is just about to
- * be freed, and caller must disable IRQs and hold the swap cluster lock.
+ * be freed, and caller must hold the swap cluster lock.
  */
 void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 {
@@ -272,6 +272,7 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	struct obj_cgroup *objcg;
 	unsigned int nr_entries;
 	unsigned short private_id;
+	unsigned long flags;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
@@ -314,15 +315,13 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	}
 
 	/*
-	 * The caller must hold the swap cluster lock with IRQ off. It is
-	 * important here to have the interrupts disabled because it is the
-	 * only synchronisation we have for updating the per-CPU variables.
+	 * The uncharge path can update the per-CPU event counters from IRQ
+	 * context, so disable IRQs while updating them here.
 	 */
-	preempt_disable_nested();
-	VM_WARN_ON_IRQS_ENABLED();
+	local_irq_save(flags);
 	memcg1_charge_statistics(memcg, -folio_nr_pages(folio));
-	preempt_enable_nested();
 	memcg1_check_events(memcg);
+	local_irq_restore(flags);
 
 	rcu_read_unlock();
 	obj_cgroup_put(objcg);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..3ab1a2e5d8b5 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -328,8 +328,7 @@ static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
  *
  * Context: Caller must ensure the folio is locked and in the swap cache
  * using the index of @entry, and lock the cluster that holds the entries.
- * If @swapout is set, the folio should be in reclaim path and IRQs
- * should be disabled.
+ * If @swapout is set, the folio should be in reclaim path.
  */
 void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
 			    swp_entry_t entry, void *shadow, bool swapout)
diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..a395d4c4f061 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -649,7 +649,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 	BUG_ON(mapping != folio_mapping(folio));
 
 	if (folio_test_swapcache(folio)) {
-		ci = swap_cluster_get_and_lock_irq(folio);
+		ci = swap_cluster_get_and_lock(folio);
 	} else {
 		spin_lock(&mapping->host->i_lock);
 		xa_lock_irq(&mapping->i_pages);
@@ -695,7 +695,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 		if (reclaimed && !mapping_exiting(mapping))
 			shadow = workingset_eviction(folio, target_memcg);
 		__swap_cache_del_folio(ci, folio, swap, shadow, true);
-		swap_cluster_unlock_irq(ci);
+		swap_cluster_unlock(ci);
 	} else {
 		void (*free_folio)(struct folio *);
 
@@ -733,7 +733,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 
 cannot_free:
 	if (folio_test_swapcache(folio)) {
-		swap_cluster_unlock_irq(ci);
+		swap_cluster_unlock(ci);
 	} else {
 		xa_unlock_irq(&mapping->i_pages);
 		spin_unlock(&mapping->host->i_lock);
-- 
2.53.1-Meta

