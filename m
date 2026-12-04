Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368720;
	b=USX21g+ySogg+CDYl4fl06JAqL5WeIODMUwwFIdUsaaTHUo8STDYgXywvsjx6VYRL/h6
	 jWTyivLxYZ6lTbr0mXYW0HlqKwEaeJtDn7vW15PwqBj39/LbGuevzBa7HUaNKzCarnqdp
	 ILtEFxwz0i/8fVn1/ayqdA8NnS5G0tTvIMBSAJLHnv3UkfLcgIkIgndGrTzfxkh5yum7H
	 NhLQbdy9ZHv113gAx+b8bf2/ikwtpx9fFbXGZg2L3Lqjksc2D01m/sNOVK8E+R169w5Rc
	 KrGGRYsaUAk+L+oOAVwT6X3NUsxjtK6i2+zP2Ljv9vswn9aOqxOzKeQYRcAntRMf2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dqbJ0CR1vs11rb9GYYLr0AryAalAflrmNVEOlL+CAqA=;
	b=EtAlN/rer3SwL3panEYsVS5F27qTAfoBpdRXxze4KSkOX/j7YoVo1UkxPVYqkKV/VNAO
	 zSMU6g3ad1gXUi0Kdn7nAPlKenI3lkRoFjzskewYkH92pdmz2Rb8nosR3twMfCR92Dab8
	 8DWz30gQybazJn0TxyT4YGifIqIXDJ2J5XTYxNRTR1oUomOONsztLltnlNXcUGbJDFnzp
	 QRpCIveUstrlOfFrWiLkohXsMCBxFVYp+rivLK/W5jI0ZV5NXK+exKjODHa+AyuJHhDu0
	 CxYHbtaM0eMGEwy7amN2Gkij/G3lWVLSfIQV75QTBdV3Owx6JEMLgfqnWWMxHnKqwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AoA0OJfS;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57309606A68C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 07:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57309606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AoA0OJfS
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mzdhJ9qum5/bwSN/dmDvc16AmyMWBohL93qA28+pXuE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368714; v=1; x=1796973514;
 b=AoA0OJfSelqUgfWYAOFDNgDXcDB7f1R75gp390NfdgOruYRwgz112pZi/h8XqvwNdKsC2Fb5
 R/7Q/4fuYPUFmfOjLoTScsbP1TWzluwI8OlW/G19eU+X/veDfliiZ/E5jWpPcD6g5mp6Y89SwzF
 8TcEl3RxHOWdfC3Gj3hPRanM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cdb65f14498677c1;
	Fri, 04 Dec 2026 07:18:34 +0000
X-Mizu-Trace-ID: cdb65f14498677c1
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit kernels
Date: Fri,  4 Dec 2026 15:18:19 +0800
Message-ID: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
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

calculate_high_delay() stores max_overage * max_overage * HZ, computed as
u64, into an unsigned long before shifting it right by 34 bits in total.
On 32-bit kernels the store truncates the value to its low 32 bits, so the
shift always yields zero: memory.high and memory.swap.high throttling is
completely inert there. And since the caller reads "penalty_jiffies <=
HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
skipped as well.

Keep the intermediate in u64 so the shifts see the full width. Also make
the function return u64, and the caller's penalty_jiffies u64, so the
value is narrowed only after the caller has clamped it to
MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
unsigned long is already 64 bits wide.

Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
Cc: stable@vger.kernel.org
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..2625107a1096 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2573,10 +2573,10 @@ static u64 swap_find_max_overage(struct mem_cgroup *memcg)
  * Get the number of jiffies that we should penalise a mischievous cgroup which
  * is exceeding its memory.high by checking both it and its ancestors.
  */
-static unsigned long calculate_high_delay(unsigned int nr_pages,
-					  u64 max_overage)
+static u64 calculate_high_delay(unsigned int nr_pages,
+				u64 max_overage)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 
 	if (!max_overage)
 		return 0;
@@ -2611,7 +2611,7 @@ static unsigned long calculate_high_delay(unsigned int nr_pages,
  */
 void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 	unsigned long pflags;
 	unsigned long nr_reclaimed;
 	unsigned int nr_pages = current->memcg_nr_pages_over_high;
-- 
2.53.0

