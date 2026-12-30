Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659974;
	b=vC6QrjXBoJUfGMkWcptrkAVX3V5YFflf8gSuhc7DDEDC+/OauviT1erjEDeI/ypYfTSZ
	 BeXaDzodvSbh3cjIQDLcWfEZiF87AkLKzmM04+LccVjnB9JBJNbq17gS1lRsft+dwWHu5
	 cljK01DA2ix8T3vxC59rs/5+vqG4E/1btXyUqiwcU4awZiiGJCPjqLQCk0hXUNV3pwkqt
	 m8RXgZMS/B3XhZ/CuA8HCsjtkQiiuh36P/RTXcatei0BwI0lPXKYs852tlP56WQUgacWY
	 9KRF7ez4ACzOPWunky2zvRouE3W0rE60RIRtcKiajQgCQgrc9TcB/R8qmQ6n9lVSZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659974;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=jjBjFZXgClyWbb6x5X0hbv0Ow3P+vSuRRpUoBxPnZyU=;
	b=iU5a+6+WP30Xre3Dne5VAKVRD1n35LBtHIPWwTedTBHnYCcvC25JBwk4KEQR9qNhGWoB
	 Kng3cOD7uhi6JICwzWKLuWLggU2xMSWtNwhfF1E+/0fmFXlIeVUgnUFF5KNEixmyRCe0c
	 YY1ExMe/5tpOjiS3WELE6JuXLHIU4gZ0F1Jc1Jecq9U8YnRecny0Vs8KTmsXkbTDE2O0e
	 Z9UgbubIhPe8m9rh/lV8zq217+m3OhrPrw0OnF71OGHwdxcL2YCEDc0Ixqm4y1rxpBtdF
	 mL2GEqUm9iReDerng/RwksIvkwxPRHJozOWLAdewkQxPBbq2P1vrA3XxLg2Bki9m9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce9JVMhO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D5B606A683;
	Wed, 30 Dec 2026 19:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce9JVMhO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49881F008B3;
	Wed, 30 Dec 2026 19:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659974;
	bh=jjBjFZXgClyWbb6x5X0hbv0Ow3P+vSuRRpUoBxPnZyU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ce9JVMhOLr22aklvPnObdVn3A8Eb9Wgh0Z1CSwa90wXzd0I6pbv+TYpSKlyzRZnGu
	 8zjOwOF+sSv9jANiD1wY3hZt6yGPPS04jYwTOJ37l+0OPQz7zvNeUzOX7t3xD6fZYI
	 41XNE5tZV1BuhYXechefKk+pJPYxRRXhSMmmuIAfD78Q8PqgxtqbanvXf9HtBZO8Kl
	 jqvusI6KdYmW0lAjbnaxET0AAYbGHfWVsUzj131v3K8MIQzjLXNpO8tKE8kL+SEdZk
	 79m5KX9wy06qose2xYN+xWmx7hCWrA0/pZFtxXfrjeH408ithcyYUDNzxB/7np5xCs
	 ryA5YmKlnHEQg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:34 +0200
Subject: [PATCH 20/39] kmsan: remove unused kmsan_poison_memory()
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
Message-Id: <20261230-mm-drop-unused-exports-v1-20-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev

kmsan_poison_memory() has had no in-tree callers since it was introduced
in commit f80be4571b19b ("kmsan: add KMSAN runtime core").

KMSAN uses kmsan_internal_poison_memory() directly. Remove the unused
wrapper, export, declaration and !KMSAN stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/kmsan-checks.h | 16 ----------------
 mm/kmsan/hooks.c             | 21 ++-------------------
 2 files changed, 2 insertions(+), 35 deletions(-)

diff --git a/include/linux/kmsan-checks.h b/include/linux/kmsan-checks.h
index e1082dc40abc2..557c3c848cc93 100644
--- a/include/linux/kmsan-checks.h
+++ b/include/linux/kmsan-checks.h
@@ -14,18 +14,6 @@
 
 #ifdef CONFIG_KMSAN
 
-/**
- * kmsan_poison_memory() - Mark the memory range as uninitialized.
- * @address: address to start with.
- * @size:    size of buffer to poison.
- * @flags:   GFP flags for allocations done by this function.
- *
- * Until other data is written to this range, KMSAN will treat it as
- * uninitialized. Error reports for this memory will reference the call site of
- * kmsan_poison_memory() as origin.
- */
-void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
-
 /**
  * kmsan_unpoison_memory() -  Mark the memory range as initialized.
  * @address: address to start with.
@@ -74,10 +62,6 @@ void kmsan_memmove(void *to, const void *from, size_t to_copy);
 
 #else
 
-static inline void kmsan_poison_memory(const void *address, size_t size,
-				       gfp_t flags)
-{
-}
 static inline void kmsan_unpoison_memory(const void *address, size_t size)
 {
 }
diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index a706666db0973..278f0f909df79 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -380,25 +380,8 @@ void kmsan_handle_dma_sg(struct scatterlist *sg, int nents,
 /* Functions from kmsan-checks.h follow. */
 
 /*
- * To create an origin, kmsan_poison_memory() unwinds the stacks and stores it
- * into the stack depot. This may cause deadlocks if done from within KMSAN
- * runtime, therefore we bail out if kmsan_in_runtime().
- */
-void kmsan_poison_memory(const void *address, size_t size, gfp_t flags)
-{
-	if (!kmsan_enabled || kmsan_in_runtime())
-		return;
-	kmsan_enter_runtime();
-	/* The users may want to poison/unpoison random memory. */
-	kmsan_internal_poison_memory((void *)address, size, flags,
-				     KMSAN_POISON_NOCHECK);
-	kmsan_leave_runtime();
-}
-EXPORT_SYMBOL(kmsan_poison_memory);
-
-/*
- * Unlike kmsan_poison_memory(), this function can be used from within KMSAN
- * runtime, because it does not trigger allocations or call instrumented code.
+ * This function can be used from within KMSAN runtime, because it does not
+ * trigger allocations or call instrumented code.
  */
 void kmsan_unpoison_memory(const void *address, size_t size)
 {

-- 
2.53.0

