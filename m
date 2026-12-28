Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500719;
	b=hy3UstlVIHyrRQnsI+23n1Fats/IFNEcK+p/ktItoDJ/KDT4X/g0EauQGPzPJlUIja0m
	 aytRVKqRwNNKesCUFMcXkTVk47rvXBEV0r8oPmG7no6jqslHg8RJ0VojZQuZUvZ457CzQ
	 YsTpck2VPOkUnCfR1fX66/MMAfs2+0C2JqIYV0tTEMCDpsz0M1livNnWiib+CE6EIslHc
	 iP05sNO42Vy8cbszACYepFouOTFQ4WeW2rP/KjDePca/7N/PzZZBfoNmZ2EWZwKc9lBLD
	 QtwUZhDlWHhLjIdOsDsR5k18kEf3pQ3La4GPkEzYHU8WXIAmuIWp/LvGzc3ZOtp7Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CxNRfKUgosYfbqV+Zhj9vskTDYh0T34H0vIQh/h+tds=;
	b=iWyQtyGRWFwGtKdSYekVdv+Ap/PfAUzn6K8D6G+534fP4hlzyR8IiF4Fl+KPdKYXYFys
	 ui8jYLcabguUaLJko48BviCu/gM2vemoDLNxkKOIUPJO1OYaVpJzHDquWb/9+BNawrSKr
	 cb22wy7YnL30Ieu3rfudCeVSpj8w/YWK3YmZNqdoc7o1t21xlRLSWvLwOTltwXdWy8dU5
	 ISe02c7pYJ7w8rR+cKlZ7H5UaTOkfcZRip4NP+iQBjGv5AOBZ3oSR3LiIWxhMWDTo/pAg
	 /lZoI428QpCOP13632bmYkKxeyO5LVdwSxyx+qsSw7x3BAzn4MkWmqU98Ih5Xq7DlPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPrMCFNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576CB606A31F;
	Mon, 28 Dec 2026 23:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPrMCFNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F04C1F000DB;
	Mon, 28 Dec 2026 23:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500718;
	bh=CxNRfKUgosYfbqV+Zhj9vskTDYh0T34H0vIQh/h+tds=;
	h=From:To:Cc:Subject:Date;
	b=WPrMCFNhr575zmMKhUzwC+bCKI89WmWSGluc08IB1kfzuYKMxgReqNhdgqIGTIndZ
	 VhcUDhY0AvcZ9e6m4jEJME9YakmWtdBV5QkXGcRZZHaty9X2qrRmVutfSQ6s+o+DzN
	 /hUKR9i/MDx8wnd3KfryHEH3mUf02UoQLwAf+AqPhZS2lSROHgAaSx/ZhQqo+1FVSK
	 Ieu0gfR6FcugXQ75AcBf+N1WN/7+YUhfMdeinmRQBMyAyYItw/DQaS8zxn84Wi3p6V
	 TRvyOMzTP8AFSMeN7NVWlYKdNQ+LevTt3HpRhCrrr8qKALBskYVsJPWTlTamw8tKp8
	 K4NdTrWYP2qIA==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Roman Gushchin <roman@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1 underflow
Date: Mon, 28 Dec 2026 23:31:49 +0000
Message-ID: <20261228233155.4193992-1-roman@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

A concurrent memory_max_write() setting memory.max to "max" without
oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
LONG_MAX and oom_badness() can overflow signed long or wrap negative.
On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
memory.max and memsw.max are concurrently lowered.

Clamp memory.max to totalram_pages() upfront and use
min(memsw.max, max + total_swap_pages) for memsw accounting, matching
constrained_alloc() without counting unusable host swap.

Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
Signed-off-by: Roman Gushchin <roman@kernel.org>
---
 mm/memcontrol.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..def1a3e93376 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1930,17 +1930,13 @@ void mem_cgroup_print_oom_meminfo(struct mem_cgroup *memcg)
  */
 unsigned long mem_cgroup_get_max(const struct mem_cgroup *memcg)
 {
-	unsigned long max = READ_ONCE(memcg->memory.max);
+	unsigned long max = min(READ_ONCE(memcg->memory.max), totalram_pages());
 
-	if (do_memsw_account()) {
-		if (mem_cgroup_swappiness(memcg)) {
-			/* Calculate swap excess capacity from memsw limit */
-			unsigned long swap = READ_ONCE(memcg->memsw.max) - max;
-
-			max += min(swap, (unsigned long)total_swap_pages);
-		}
-	} else {
-		if (mem_cgroup_swappiness(memcg))
+	if (mem_cgroup_swappiness(memcg)) {
+		if (do_memsw_account())
+			max = min(READ_ONCE(memcg->memsw.max),
+				  max + (unsigned long)total_swap_pages);
+		else
 			max += min(READ_ONCE(memcg->swap.max),
 				   (unsigned long)total_swap_pages);
 	}

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0.rc2.307.g244b56dba8-goog

