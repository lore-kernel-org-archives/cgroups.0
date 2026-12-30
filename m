Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627061;
	b=S5QP1a/RVpEGHp+a5HNtaUsXfCLfKG1ByjEiwNykZrDQI2ohx9DuPN6gBj+NvCzH/aDu
	 k5fqIwltMk36aaBQk3wvnaozZpj80jxkqyFZhk2bhDcCmsmfmee1nMKZFF7L+GcCLN/dT
	 TlnJNptQSVhBAjxBLyCpOGhn/RAWolUh2q9ZSK9gi6IX7X+zHTXu+G2UEQNI2E104bAA0
	 YwsGJbY3VwiovsX65tAASbRlzerDIFHRR1FMpjSJI5Ya4XcZ2uUqYD5SSbupLrkuD031+
	 9dXl19r5y44z9LvjJp1cKsaI2vcNxsaBnGRRAC99H6eaG7knOWIIoxReKajLoFE7CFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
	b=O0TrZ36oNrZdFypP5mqyxQg6LEtfktQzPLOnI96HcvJpDJ/vYKEON8jBRuri2Cca6Fmx
	 i5idoMBk8ZkZS2a0CTm3avoaPjU5+Oa/hDvmsRX5ZOHT9zjvVzWnsa7wAJokkdqYYUK9v
	 n9+I1ceNRu1dQLDz/SY+dgyzI6Vpue7wzTch49AhO9+05GpMx+f2LMzmH53rdlhkD73/S
	 W7OOCPl5Xulpw6I0ftzJvuHsROeMnostsYUYqG2Ug9Dyx+0HO5Gv75HGxW8t2jJFS5A0p
	 nRz3ndAFNWwq5bd4pXrg/20Zj2f6FXv7IuUwVRr8S5dqyfagXFix3/+MgoO/PL36tmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaaX4sfB;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50F1606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 10:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaaX4sfB
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1799719a91.2
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 02:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627059; x=1799231859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
        b=UaaX4sfBnY2ObXnDb5jqcVaX8QrT0lMBrUzoRR608T3pX4GHC6Mn8ZZtEhqNMtT/jC
         io5H9JTaA4giROiFvVKxHtOswevRGVZLT1GFGkl7kEpsdqTRLoOC/eEFKGYklGzaILt/
         7lc7DkXqHLbIUXzJInGWoFWENvYC5M1IGPl9ny7u+hHY8qR5ChWA7hkwanhzXco055Qg
         +RbGAjQnQfOASOQB3A6cECjOCbWMksSqt7haJAHN+p9OeIv6sazYariXqXRPk4Lb7Slc
         UKeVdA8WScsb9SGqTbdwMJmhJGyH+iHv2q0yZ16XFMSjaM6cc7RsQ7iTn1rcoIKqjEN1
         bnnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627059; x=1799231859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84Bs0lX5La9nC6Pd/lTQqelbQu4GXERGtLr2WBCs/Yo=;
        b=Hb4Ouz9Ezp5/Zbkx6KepkU714oQqJckaXw837XPkKIkHYfIrU6y1ZBdAuLf48oIXY9
         w5xNC0UcuBD5Z8x4nSKrT5ozk/g0Anyx5tCoPsJI69l5NmWOwVKpLPdnnWUBm8ikAsKW
         N73To9r9e6+o8E9eUnsA/rJM4s8GW/UouPcFMzeM+Y+6barYcJTlabYlIX6uQOr/owVW
         +Nwi6yz6ttD+gC76I0CRXJe9bor+qUsv9KN4kkD4z9tHJMwyJqxRB1BCfTolMGnqLWby
         a+ddFZFioQZNiVH/9sr+nOopQi/HosYdlf8uwTRayy0lM06HdV6ESBTBTi745/K8OSlb
         bpdA==
X-Forwarded-Encrypted: i=1; AL+hErGIg4TvlIn5jPGNr7XuxLgbJlTTICYtyWKkokvaqa6qC1HiR61/0m/HQ/dLWLFTQCJxdfJx3dGl@vger.kernel.org
X-Gm-Message-State: AB4q+uEPyHS7gDRm1gGeqWqczVHIvhTm7Hvj9f8jCjbpuc1PwD+KYJYo
	TM0N2730OCywBJ8y5oIlmbPNNEtR8IWqH6ztCSHbY4wDUe6b0deLT7cI
X-Gm-Gg: AZFdTZdl80pKjzSmMDwecsdMEl6qzg70H2KbHXoyCkeytSC5h8M0ZFJsIcckAjkZtSR
	3ZFxB/I+ywjJpbK/9Pnpy5zZahx5+HlttabUIR0ESGu2NCPH7ZtFsNXBzabQ9aToFvbU1UJMtqt
	nKODgSA7gY3qzhTM350Ws1J09G5YBA4vNjcGcrfAcl30813JpUEuPMKQIBp65SKgi7nWsQUGZeH
	K6nHkMrS6PRLbBNa2MG+IcksB5t41I/7jX1W2zx1vuhh5MzKm26Yk3VIhAOdSF+n60OTCTe7yjD
	IE1iosEO0dxIFmTt7Ft55ftFx3ETWMd00AtJ2JIjurziR/5I6tRe4o0/UWGgj4sVfvADkSVhtVJ
	nQ90EzI566JQAuoDllwSuJL08nD7pXzrjjNbQmLotO8SROYdEBjApDt431ABCdHGTW3ToU7pe9t
	dGwjewZ9dBx4jfGW6zMObaTjV2KzD+EU86srGAdx+nR8/Pxcr+ef5yISUcGXINjFSLwCIMAt+07
	gIYgPmg2g7kUk3Gw+9WrDww956p61+1XhJtu66TbrN9cGgbNctBnwaxSKEpDgM4F51lxN5rpVC+
	J321Jse0yq32mARG6jepeJchFFYSctX2lgDyBu6JHV2vHEjakoLK3N1+tMSy47hCgXP1xBJ1EL4
	npVFbz2VPOIr/
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr10415448a91.30.1798627059480;
        Wed, 30 Dec 2026 02:37:39 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm3608705a12.6.2026.12.30.02.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:37:39 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>
Subject: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
Date: Wed, 30 Dec 2026 18:37:25 +0800
Message-ID: <20261230103725.3728042-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Since commit 89f1c798647f ("mm/mglru: make generation page counters
atomic") converted lrugen->nr_pages to atomic_long_t and
commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
without holding LRU lock") introduced __update_lru_size_lockless(),
updating generation page counters and active/inactive LRU size counters
no longer requires lruvec->lru_lock.

However, reset_batch_size() still acquires lruvec->lru_lock via
lruvec_live_lock_irq() even though every counter it updates is safe
without the spinlock. This causes unnecessary lru_lock contention
after each batch in walk_mm() and after lru_gen_look_around() in
evict_folios().

Convert reset_batch_size() to run locklessly under rcu_read_lock()
using __lruvec_get_live() and __update_lru_size_lockless().

Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 include/linux/memcontrol.h | 12 ------------
 mm/vmscan.c                | 18 ++++++++++++------
 2 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 886ca2fe6210..29bcdb2f77cb 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1568,18 +1568,6 @@ static inline struct lruvec *__lruvec_get_live(struct lruvec *lruvec)
 	return lruvec;
 }
 
-static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
-{
-#ifdef CONFIG_MEMCG
-	rcu_read_lock();
-	lruvec = __lruvec_get_live(lruvec);
-	spin_lock_irq(&lruvec->lru_lock);
-#else
-	lruvec_lock_irq(lruvec);
-#endif
-	return lruvec;
-}
-
 static inline void lruvec_unlock(struct lruvec *lruvec)
 {
 	spin_unlock(&lruvec->lru_lock);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 1dfc383c559c..1deab2184ea3 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3796,11 +3796,15 @@ static void update_batch_size(struct lru_gen_mm_walk *walk, struct folio *folio,
 static void reset_batch_size(struct lru_gen_mm_walk *walk)
 {
 	int gen, type, zone;
-	struct lruvec *lruvec = lruvec_live_lock_irq(walk->lruvec);
-	struct lru_gen_folio *lrugen = &lruvec->lrugen;
+	struct lruvec *lruvec;
+	struct lru_gen_folio *lrugen;
 
 	walk->batched = 0;
 
+	rcu_read_lock();
+	lruvec = __lruvec_get_live(walk->lruvec);
+	lrugen = &lruvec->lrugen;
+
 	for_each_gen_type_zone(gen, type, zone) {
 		int delta = walk->nr_pages[gen][type][zone];
 
@@ -3818,15 +3822,17 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 			int delta = walk->nr_activated[type][zone];
 
 			if (delta) {
-				__update_lru_size(lruvec, lru + LRU_ACTIVE,
-						  zone, delta);
-				__update_lru_size(lruvec, lru, zone, -delta);
+				__update_lru_size_lockless(lruvec,
+							   lru + LRU_ACTIVE,
+							   zone, delta);
+				__update_lru_size_lockless(lruvec, lru,
+							   zone, -delta);
 				walk->nr_activated[type][zone] = 0;
 			}
 		}
 	}
 
-	lruvec_unlock_irq(lruvec);
+	rcu_read_unlock();
 }
 
 static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
-- 
2.56.0

