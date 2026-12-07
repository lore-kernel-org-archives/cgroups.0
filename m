Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653187;
	b=oaJ+0ldPAhZmIc9I+OyetOEUVIV2aaprdhUH8v0BkOiQLaVhWGhll07Mx7/jD13NeGJa
	 K4I3+zbB5gTX5O9SHqLqMoXIW+rg2/rR88jQpay/5cW/cMjayHJmoLjX6nD88JzDj2zyH
	 bSaajuvUsfMm8dVH3/YUInovNXA54kg3fiikZaDr4wgTF0J4IJ9Dn4tTZ6DYAH52VgEAm
	 eNi4JgTFw1iRow3Xxc361/ZEwSSbZFFN9QLC1OO58gQpCWOZWzP2YzUkgR8tKXbGotIYT
	 SkgGxDl5fT0IOnIr1nIAPJ5X2R3Mae+3jcTj9wVmp7z6VC5vWEM/bE0uywrZs+ZTXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
	b=QxCaJ++u53VJsPRBtJm1zrqitOb6LRYc55dyByf+Xne6wqPhFV5cbD0+CDmHncJDv372
	 sQlOWh6r2zTa0evWVLb13Fv5VPwTy/xfvxMLPTD+kqENX3rblw1f30kthaXHzhwve2hlx
	 1d/BebKH7ni1u5Xc+obW6Vc6Cb1WnVu0BF4OOjtNLm+Vz0+V/M5yzk1s136XSwIcfY7kh
	 BiwpRrUiTGAjOSR1PVlNsdRAJwjh8Au3CLIEhRnc68uyjRptahF8lVhUg/VUCuFlkciWa
	 HFd1w+TOK9wOjuvG2AM5Ed/K+W61jTyTMNybw9dR/Yr7JsAw1h4zq6Ino2YEIIkTeiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE7aTXkq;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D20606A337
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D20606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE7aTXkq
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b0d330acfso2248799eaf.1
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653186; x=1797257986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=VE7aTXkq2FalrJqU7foo5xJ30lmD2NNMd/mntHXU/En1PqbmUGm0l7T4RjeRvIgouj
         gkxqUEz61KWFrjsDRSYjTlhR465EsjVYng8xR0rHc7Js6Xor1W9RkRbfR2Jc6eFcAfTQ
         yHtt0SevoOGPzuX1rPJPXXj6RoLhu6SYDuFrlStVRsIFNIuFF0wfxhtIT+OWRDrXWSwd
         WwpA5x1EYonr65aymaLS9Kqkt3ZoitiYldwjIpuQcuxXTvSyhGqqqzs2CzeXpbWQtZCL
         qaowgMCzjt6me5X7BlnB4/1Hz2Ge7mMaSmUfmfAr3GBmPswETJrhViAiVqdbNf1k4Sad
         PoPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653186; x=1797257986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=ZlcMSLYZCSbCFraDIp00DTkIqE3mz2hx6paHKJSvVAg/p8R3SZGdXYf7TcygZVhrfV
         Y02mQuGNtcEac2wT2y6sTWfyX/CEMd/FM4F/bdQYp2tpYbgyHLkHH1GUaNmMqgsNr3RU
         E2tcVO6QEUry09wbVBxsa6GWcYh3pyAWH8scaQSo1n8scWCC9nd328z+0Mc/4GpF7Lzm
         zmy+nr0ppyYkeRGVjQMwY2b812eYtyk7C31XqrJdBoyHkJ7xrzqttoJV8A7L1J7S2whe
         Ks9GOjh5OekA78iRk9Dn4B4JbzDbzw6HQQUNnAOtgpBwIaD7F1x6rDN3nVHgSULzNVU4
         QsZg==
X-Forwarded-Encrypted: i=1; AL+hErGRZxRAEwCgbBLy7ZfDlQpXsF1M/dpflbztjeJPGy9TEFeDY0jFn1ICrY2s2OTu7ZeqStwQp0Fh@vger.kernel.org
X-Gm-Message-State: APuU4Z8s+7imS7tnMwcX8YjfEg4Il0+4kd+03b9VsaPZtmoDmEPBUEDY
	w0U7lW5U8V3NDIRUScHC7jA3nNnkALayaqDgTRI0ZvvYJIXYs3GR7Z3V
X-Gm-Gg: AZFdTZd4NqyR7Zf7XOY14nsF+fL0IimGY+4AQFCQEkm3ydnwASuq0qeY0NobnBxbTUf
	CPc5Z83LgguozL7iWUw+FLR2TR8fblCbQRdLb48MLk1AGeJIfqcZgpa8I3LkE6Og/WzL6AtdiHR
	d+9Oo9Mv1lGtWIjicAgRLyHwu4Avvu3BicyTAB8dYqSFSMVo45+vu8Q9M5BWdVvweMSx9N7M+Up
	3gxA+qvBZdwiURAzWNHNCcrdHXr2RRn2sfQxiukb4ASsM8/5s+1yT03jHOsllE/lrU7vlpiJfcH
	5omYi0m79tCsjQ/CsqyuBA5vaUkar4bm6xquk91y7lGTdcuLyvL4iH69e9l64WD61fPfA8ICWOl
	tDOZbAQrHtWTnfYiWFB8phvlrN5eRoxZOTZcY72/+5zzuxURbRFUd3mWy7KMkDyblPSAy9msn9X
	77WCMWH9wqJUnmoL2njCZcIGsL+RVgnGRXCMgNAme0N6h2H4RKDjNI+BBNrVnEq+eRrBARlQq9P
	yFCsA/6JjsNSU5gJFYXrd+SpFRHhAERxbUFhGR4sQuuVJqTxh1UqMjSjKKZLf6IFxaNad35DsAj
	SW9mgRE/OHmY42dzBbXQhucPrMev3nCldszTj5nLalFadKZRWLmRQ3nutE/42oaXZfvF2TpxunT
	TSWLICA==
X-Received: by 2002:a05:6820:16a0:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71bdf6ffe12mr9276879eaf.45.1796653185783;
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8350fc2sm10602515a34.24.2026.12.07.06.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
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
Subject: [PATCH v9 RESEND 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Mon,  7 Dec 2026 06:19:34 -0800
Message-ID: <20261207141943.3506310-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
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

Refactor try_charge_memcg by flattening the nested memsw/memory
page_counter operations to separate the logic between the two.

When page_counter_try_charge is made stock-aware, this flattening makes
the control flow easier to follow since each page counter now has its
own success/failure paths.

No functional changes intended.

Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074ac..47747e3c96610 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2859,18 +2859,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
-	if (!do_memsw_account() ||
-	    page_counter_try_charge(&memcg->memsw, batch, &counter)) {
-		if (page_counter_try_charge(&memcg->memory, batch, &counter))
-			goto done_restock;
-		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, batch);
-		mem_over_limit = mem_cgroup_from_counter(counter, memory);
-	} else {
+	if (do_memsw_account() &&
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
+		goto reclaim;
 	}
 
+	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+		goto done_restock;
+
+	if (do_memsw_account())
+		page_counter_uncharge(&memcg->memsw, batch);
+	mem_over_limit = mem_cgroup_from_counter(counter, memory);
+
+reclaim:
 	if (batch > nr_pages) {
 		batch = nr_pages;
 		goto retry;
-- 
2.53.1-Meta

