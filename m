Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006899;
	b=svB/r7rSETZ+IYUwdLEiHu08Dv/1NBQc5Mx+wzu70I/cFXyAEmx/9z76yx5zCaVgluvg
	 W2RM/ZtcyLYy9sINiQVW+N9gYRQCjSTQKHtcVzyV+wU+F6JL6RS39G82jNRmgGLNdiJur
	 5yvZ7UTMJJUfsEERzXVJIXe7caR2XT4Qkkn4cpCTWJgLZWLTlX1UiR2rQ8L561HmmV5y3
	 ETNWFoZQS7h1be/yOe+T9UXluYW8WizVVRff2y1nP+9zBXUvKPxiEVle2VaHxE5HbWYIK
	 cbJ6lSliQ6I31f01HAZTk/csSswirna2shti656WH4eZ9bEv1MJ9ILGCDLAd/Wvveqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
	b=zjNUvf7TJSU/nK3St9cQ9EffsHVyPqHYE8ZZH++3DkOoEvBxwmklpJnO6ClIAL6iVgdU
	 d/FwrtDAjqbwsoofMzcyL9YggHAdv1Q5GpN3uB+V4eDrJ/mYanjuKsiHfmMerevFuIPAj
	 URTcvaqBjDmddJVttrNET8ZC+12lB/0WTHuyl9iWKTcWCeiBWYrLm0U9ep5bhiI29A87K
	 PMT0bw4D9/Zq3KvxUDulA0Ss7RhnN0AcXHamH2rkqVx3G8/aQ0fHJKk9zbt14YBtMaM+y
	 SyX4xRqIn++Uv4GKuYfIqJMLg9EocCE/ubv64Ooj4kMWlgfxw5VfoAv5DhU6UnZHCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP9Lclt7;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8953606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8953606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP9Lclt7
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716c0217635so1238397eaf.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006898; x=1797611698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=DP9Lclt7FmboIBmdMrw6ejWVO0kNtg+KZ8hZkMDpAN9szJWUj72ykanKqCdSU7Hx8G
         ciiErEXHiWIPYfo0CZlVjUaFCwTRGXRiR9J7IQECDo8kCoBZo8j2rF62kW57/jeKnhNC
         Iu6e3Vc5eJ9xVdPu9rDG0IjgWynlBAyOPh+Qx+hg6cY0txs/17CuB7GwnktBBMGz24Fm
         qSTrXcn+hVI0f8rcKku/q1L7j54xdi+S1mn6hGSPD80DfTM1/oggVDgQe1pW82nB3Ip2
         jOausok4zNYolQuzQT+EhrW9kFDk5LeQyDfRSN45tXIDC9EjjukD9BWp2lIuvleFTIB3
         lcng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006898; x=1797611698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=AhWum1UidIWcqd3IN2LYbG3v2IXOqDG7t0D/m01ir0zTVNi7m7xKdoE03cLFZZg3lg
         ZhSb62lC7FHxNi/PGvDzEpoFteMt/alL+aLKKTIEhtxNeAmo6fUBgqhfOTIhvFckJQAt
         k6RBBY0xGAv86/NMEvCtzRLXMwtmtMQKUWimCNwqZNDW3Mv+mbl5Pe7pWjBVaq9ApD1J
         DDPO1ESoAR1ySxid38t6Jj6s4+NLcfVCofDymJYY+fqUwDsNh0x1UHWeMZk1zSBWca5i
         +sUPqypDU/SR+UqY+k6BXaNJKXSpogypQ+gr3IhS/2i0yYlifYGRiAnb0yXLHSRINvt5
         Wx+A==
X-Forwarded-Encrypted: i=1; AL+hErFwHCtAfS1xqmWzQXSMIRFf7mBW6X+GOJCqmu5aNLKGjRtmGiA/eCrS623YRulHfgIwkzlYcx6v@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pb3p75hzQOSEhhcyt4jiAqyoXab1uFAHapnZMC7YiPq5GuKml
	4/ogZIarWDHvvPcvwpcFgHvy9InpCr50V0M3VM8aSXoFlLABU+p3aOPN
X-Gm-Gg: AZFdTZdkv9Jg7qLDtA35iI2HtXnfx4i/sYca7o7y/vlpyN1VJTBZITxP6LOTdD8L4RB
	nGOIGEwIncqqlXxIeOGzwhr+yBpvt6UIhylFCaIU/ADAd6NPFwbo39mKAyTQJJwA3RJjXDi2k5U
	S0dj5jIEdXD4rLxc7VIL+flF9zOh4p2yVTru5SbtmomS/evas+9mAcIFnJuEO8clbqLArMXAV61
	74p8itspTzWbI+ZJLOYD865p+tVQIeLqUHg1DLpbdP1bYjaX2p9l3qbI4ygwwQpyO2NPN147FqR
	k0E+mfqTnjulJfWcQWtVuxnWaEnA7GNxqmd+6O7CgPipoCKjnweO5dOMai960YLG6lmOoKQz+L7
	qYNbfkXnUBqpZxeql7HTBlGVM9LsrNv3yXiiRObjMdoaA7E4j5xPUKYjuXWcmvaHWECrdRa/54J
	AKPedSxXCCUVxYYEZuZnmLcMjumnGcdEOopYRihzkZuxzdoqMynib6ODs5nRXLYn9sdkg3412Tf
	sIEksL/1E4CwDTDzy7BMKZ1HIAuHw7bTaa/T6O41+F6etWCJVuPKwN+27y/uckU2K30BVdfF65j
	jd3RHlUQhqs7vBnwZd+ZqlFaUQOdfZhoC9FeWhRaZ/ZBGZc3u7DeZ/Nx3/HgYRT1UnnnIhDvcI4
	7Kf+KrA==
X-Received: by 2002:a4a:ee12:0:b0:71a:f65d:315f with SMTP id 006d021491bc7-71c517505ccmr1101468eaf.21.1797006897822;
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:41::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f995sm1766700a34.12.2026.12.11.08.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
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
Subject: [PATCH v10 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Fri, 11 Dec 2026 08:34:48 -0800
Message-ID: <20261211163455.2088401-2-joshua.hahnjy@gmail.com>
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
index 51bbe2ab2ee6c..926511a664130 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2861,18 +2861,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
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

