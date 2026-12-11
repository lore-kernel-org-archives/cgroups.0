Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006904;
	b=p/6XRp2+uFT1LUCVDw9B4RQGcrcP0ziMz1sml91CvE65sKLIm8AYQKEb9ixQAqCIWTp+
	 tqdJHt0FeYr6Yqtam8nLd3xCjN4qS0mnN4V4pzG4IHMaEDNeEuXTwJIbmqNI31a/7qEuK
	 lqcDSWflWBBsBzI6IpzW6K6g5jcagliY550ev2bhNUA7I/3TIPNMamX7pOa+KtEEE95JH
	 n3LEq8nievmCiQvFN61pIfoR0ndxTg08HC7mu1tcURQ6uCW4j9BgWnEseXumjmYzVwJHC
	 wI4VGV1UQhkGcitTVCc4ivve3w8KxHp/YeqotNE0nlfcCQfaFNJPKvcLNPoJ26fx5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
	b=YitrauByqfml6R+XwhZ5mLi/VjTN+7ZBLEURhaOGlB4VVfdnAXDrSZq6A8A4SHiMdtPW
	 QbBL72pDILrGlj2xbUPuKJ2F4F/CrZHYzsD5Peu9jasYjX5aQXNulQ8EI5FTT8ImyMiB5
	 JF14r+naoIZYGGywwpzT4dpQLx4wlir5nOKZdY2KQsNQmwf6TnIqBw3C2dGy1cnRA5OHQ
	 ayUdUZpwvNQKY5HblgAIKcRHlYQ51NeY4JFzAGmmjMajlYj0PpTWtLFw1qSbdy0N7C/lP
	 fMcPQN7Xvt2DAWi+Dn7UPGOKyZHxqF06NmgTKq+J/CM9xNen3SY0TIQvM42Op/k4MnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGXJ38GN;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29592606A6A1
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29592606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGXJ38GN
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4a85c656c58so471041fac.3
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006902; x=1797611702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
        b=TGXJ38GNO1jBr2gOzx484KaY+74YhPmNXzV0gjIubc1YQydAVSH2t7uCY6a4bf0qVr
         0n2w6GoDT8eBEoGv+5Syflm1Roa3khSuPEBZthzf8erVQUfP6Qq8OXj8FraEes3zNuW5
         pCfbYhSrUjySyKqP4O4bIfR2aqyQKTEQUSCI/Wb/4xMU7EI45Y7HUNLY8q9+EM0oo372
         ukkXpwM+76glZI7+tdp5tIRmpCeKa2AYF5UIlYUiaDs2ImPMd200xMcyMtFNGt1g37j1
         WN0l4NLRUfwsTxfEP14339DPOt20mP00ZQMv9puOVhIdXc8SIpS15gcRo2D2SNPzZIeD
         SWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006902; x=1797611702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
        b=WZsUx0VyxC3ybDrSGGHKvnJEGOhSsMdtuUMNlj5YQwBSJ2lMdQu6QXhEoMRX31+ifS
         ZIwwRE8HHe6wmdixtV6LN+su3JNxC+8fEjlw1H8S2wqGMKJiL4GH8zb50pl1Qy+LxPZ+
         JbafJqsKHKg7xAlFluSa2CSX8lndDLzE5LxddEeCsAk2nu6IOnWUHqYec2a2zPqh+uzx
         g0/hhoHgB8tQf1X4iLtJ0yh+8JdLvRiMT24dRFksEhu20Nt2b/hsufpyzRJ2C1DcN06C
         vncNoEirWvzJDTsLq4jIQPZUcP23cftduOZDvvuV+nFiowr12156zmXBxCooQ1nvyrSE
         Tftw==
X-Forwarded-Encrypted: i=1; AL+hErFax9gTRSqwTIjRv+Lw7i/u6ipmgP76nYy9eAERuQRhs8Haffx1hPEFlCXiKtxUb3k9cC+6+LXU@vger.kernel.org
X-Gm-Message-State: APuU4Z+H1qssnIMvyGwlA1YOaJ6IJMrZAoRroGPIEv4zWurr6LB5c/4i
	o3vwDdlFJ02+UX4NsgO0IDO74VIZoEufreEpG9LtdPzFc8eU9VmFL0q6
X-Gm-Gg: AZFdTZclKoFPzKgMktLhuxnEYksvJZuXvR4YQuIfAjvEzInBFHiVdiKGmoq+9aNu96w
	FG5A7PYXAtO7TWVvmm04YpKtzB2Scqc6OZXBs4IZr0WLEjfiRKyNp5H6MseCyvdimRGAfm7KV8K
	a2LlK9NFmW1mZppMSezMGJ9rGyceRZCqkye+bgDGQ4MSzZLBrpM8I5ilWuNTXP6p66VbLejzZMo
	yYy04plBHGn+AKIWxyMf/fGbEv5gOWLDU9nYVSWCGf0oAtsGxq0ySHBgCbduRrNeQkpYJdbZi26
	gs/L5wwpyzBQNWeeXLr5u7BCIItCd3zHk1KD6DgL6PreHcWK+i6fj0JdZ9YXraPDLX6ulURcMWA
	ziwUTeXyKW5Dcgnku/rnD2m/en3Wv6dBpNpx+iDs3AgsaP3g/CfzmM6funiQe/Gza+l/B+eHrTt
	+qMYfaT3S9JFuWVuoqT353EM1oy1ucpEdb2VGnyBfTsySBR/RyY5nvqqPzf4odkbubwEnnZdv55
	OClax36fCTbLyEsB0KRCAPb/kks4VJ4Bxl3UBmYnYULGEb04Vro+JrxTI6liNyoWD3xOD7bnJ+f
	EwvJSCAR9a0uON+GkFQh1hvZGw8QYp4ekus1W38AXOKH6BMHkG1qfqY1293a
X-Received: by 2002:a05:6870:5489:b0:4a7:d2ee:7eb7 with SMTP id 586e51a60fabf-4fac4d2b56dmr2311787fac.39.1797006901092;
        Fri, 11 Dec 2026 08:35:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddfc9738sm2381371fac.10.2026.12.11.08.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:00 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 4/7] mm/memcontrol: check PF_MEMALLOC after trying the limits
Date: Fri, 11 Dec 2026 08:34:51 -0800
Message-ID: <20261211163455.2088401-5-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

PF_MEMALLOC charges are currently forced right after consume_stock(),
before trying the limits, so that they skip memory.high and the
high_work worker can't queue itself from its own reclaim.

A later patch in this series moves the memory stock into the page
counter, so that the stock is consumed inside page_counter_try_charge().
That leaves no place between consuming the stock and trying the limits
for the PF_MEMALLOC check.

Prepare for this by checking PF_MEMALLOC on both outcomes of the page
counter charge instead: skip memory.high on success, and force the
charge on failure. These charges still do not batch, so the resulting
usage is the same. The differences are that a PF_MEMALLOC charge that
hits a limit is counted in the cgroup-v1 failcnt again, and its
MEMCG_MAX event goes to the cgroup whose counter failed, as for any
other charge.

Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index cef6cc06d48aa..ebc340a30fbe4 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2841,23 +2841,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (consume_stock(memcg, nr_pages))
 		return ret;
 
-	/*
-	 * Reclaim may need memory to free memory. Let it go over the
-	 * limits for a while rather than fail or OOM kill. Doing this
-	 * before trying the limits also skips memory.high, so the
-	 * high_work worker can't queue itself from its own reclaim.
-	 */
-	if (unlikely(current->flags & PF_MEMALLOC)) {
-		/* Find the cgroup this charge puts over its limit, if any. */
-		for (mem_over_limit = memcg; mem_over_limit;
-		     mem_over_limit = parent_mem_cgroup(mem_over_limit))
-			if (mem_cgroup_margin(mem_over_limit) < nr_pages)
-				break;
-		goto force;
-	}
-
-	if (!allow_spinning)
-		/* Avoid the refill and flush of the older stock */
+	/* Charges from reclaim or non-spinning contexts don't batch. */
+	if (!allow_spinning || (current->flags & PF_MEMALLOC))
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
@@ -2882,6 +2867,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 	}
 
+	/*
+	 * Reclaim may need memory to free memory. Let it go over the
+	 * limits for a while rather than fail or OOM kill.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		goto force;
+
 	if (unlikely(task_in_memcg_oom(current)))
 		goto nomem;
 
@@ -2977,9 +2969,9 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 out:
 	/*
 	 * Don't forget to raise a MEMCG_MAX event for forced or rejected
-	 * requests. mem_over_limit is NULL if a PF_MEMALLOC charge fits.
+	 * requests.
 	 */
-	if (!raised_max_event && mem_over_limit)
+	if (!raised_max_event)
 		__memcg_memory_event(mem_over_limit, MEMCG_MAX, allow_spinning);
 
 	return ret;
@@ -2988,6 +2980,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (batch > nr_pages)
 		refill_stock(memcg, batch - nr_pages);
 
+	/*
+	 * Skip memory.high for charges from reclaim, so the high_work
+	 * worker can't queue itself from its own reclaim.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		return ret;
+
 	memcg_enforce_high(memcg, batch, gfp_mask);
 	return ret;
 }
-- 
2.53.1-Meta

