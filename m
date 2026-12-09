Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778610;
	b=R4Rhpvlf0dxAIn9wTg0+uvOc+ya29QpUV9X0Z/9Mm9jQVPFx0g6rqooMa5FwhrICi47I
	 AB3DSdm05+Ollfwfg02ZOtP9UqgUJSlw0Zsc3DR5fLqImymZgRGY59soq++ldDWBsF5XG
	 sI87VZVgFVY5l0t+RzLOmUn2+oXSsKozVUPAXAnfD/Etpj8ZZgrL2Q9H4eg0E32YfUiDF
	 vlZUoUkrwD+OvkuWABYaz7PM7Qeq0pRQZAwyrD9dh7qw4YN/L/HQ6Q2hxFvA1WpPLtzuu
	 oSawlCaUzrM8VGF1Dr4U8tm/W3O1Btii5saF/G9qDsG6EsD6XTe5VD0vcC7N9s08mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
	b=qAmF+McB+luCcRYkCrTwx1LA2TZcAiibFI/bZpMqkY0vEbGMmS2LZgTWUTcBJHcP5v8e
	 usd94eFhwJQnZESVPCKCFpFkLfmAojtsEFMIwfRVuE5e7uS5HRYqBD4ZSVmR+nk5mHN4/
	 ItD3GORS29HZfBE8Pc2c3FmQpLdNsf/ISY19euSmzO+tPImkjcQVSVxDuMuwldMr863tG
	 WN6iXq/jyNG6WWxwWSmxoFsrV13CT0RcIjKqMPC1Q6FuZw4qKZI+LwVRkramgk6U21TX8
	 w2Hgho6m6t+it1ZfVdnm0vT0A0jWCObIUkCEumNriCMe939qpXHB6sMrsaXz0oHVW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D60606A33C
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D60606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c24619b19so374450d50.2
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778609; x=1797383409; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=atbzKtFDrknphE4lgm37ntjg3KYvVnqJc1dDxu9s+WZT1qWyqFWVwu1NNtnyzUr2JT
         Wl4F1EQn3q5Rku5gvLUgExKu1vGA122d3xWYugtnyQmegXhSL+F8l54/6299XXqWBk0W
         vRdzej6HHXEFexw1mqUlQIdvAEzD+JROAm4xU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778609; x=1797383409;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=S4Ikl20tKO1JVgTrOImKsj++JrkGuFEdPILgidax1Iz9qS9KM4N+Qd0lVlJpMaGc/U
         cFF6Wj1p6tVeG4qGGamDp1ky5ZCEytSLKjMIPSLuL3FZ2eIUeG7eqyHHD6xQXg/SY2dq
         TrQRSTxScWIuzQ1NFEPq3WPSpkU5JC+iwAb7gyfMbaMQp5z7VqxVgNt/RIovGV+pqxbZ
         KPGh4ciTPEwPTV4AieQA5e1P+4z0CBXX7UpyHMY4roTtyILxXbDnb/lXUatp/CfYGMeG
         J9M1DRuH4+igAIn3qM8NePFZS+7lqBQ1vtc1fG0+UECNmHoPE0JxJNS7r2aDIbTCaObn
         aoaA==
X-Forwarded-Encrypted: i=1; AL+hErEy8NMlZxgmGopcBEVup59NPKSdzmNUiUgU4d04OY6J6ZaqJbIxAwVZG0xb+8ogCbKTbQ8ap2y/@vger.kernel.org
X-Gm-Message-State: AB4q+uGDQc0JA0WHjufS4QpOZgMv8PVgpOKs313DWeNxcXJGqV4yjdmj
	VmoXUXV/F75vVtE+sCJqkuAzkl3lZiTi0R06MPtNcHvClipcTtE/cI+1Kk1Zb3hrSjo=
X-Gm-Gg: AZFdTZeFyqeG+hdlaHO3Wt2h6mH5I4H7NWULjsZghI+kNa5J9n8d53TRVYrdqFRcWeu
	7RFwzHQC7smlk2bR6zSvO2hobNHOwzekxnqi+bMYBrw5/yxrDRivVrG9oQXSZf5Zqhm2LfPCeFJ
	bZls0W5GF57ph4V6TGypdwnPwEkHVmFDODm1/FGcxEz0TQp6TLVCIr3j8Pse15FNDh4PaWgiEU4
	nHr3yYq+9e05Xo3m8kxOzvteserZeRgz9qvSHqQKHGQ9iPMU2/8V5J4qRfbI+6t9KVWKjxzRov9
	xTVdWHt3O4RA3KpaIujaXzVOlIY5/mawosq2QlUvCCo1bLeOUybM+XeX4sFVfDynicX76qhtJ+3
	k6XKNw4XXUXVqrfAcCS4ZYwF0i4rVCgRbEbaPusKRv/B9J5uLIgqe9rXTHucmPco/arz8pQ/878
	jgNu9YPZApGs/4yM4EF8vxKKgO3dzMq9kLdRL08daZiPkG6VhJZpQLDkwmLeItGeAyGHilQJ/QN
	OmFGqnxEiSqI5JR5curuvwoCAPkFcL1EFBvcqjYgj8/G2BmwOBpDapSrpkBE/3Ic/gvlg1oaK8p
	ME3U5in8pKviaxf9XzkUUjB3dHdycLWMW4qt6sSKvMIdig4TH7kFC6ZZuQRi/gK5/GgmVvrLjU0
	BtHAtlk8KV8X17awu/w0ATVdQ+Hd8y1pGevdDHEgvKpvslgWx1R+dAEMuzRi8I1w2lh8lxt8GL7
	5VfErjB+AXMdPkIGGA4BtPLos+IF982kXXLQPqrvdV0dr7qY2yyCOtmp2Y6v3dI40PsYNyAIA1N
	aXAPkDQYXvaFxLOjcfQ8EajSqPAM7PxMs+B0YM8
X-Received: by 2002:a05:690e:4090:b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6802da9b8admr512719d50.28.1796778608928;
        Tue, 08 Dec 2026 17:10:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm639855d50.1.2026.12.08.17.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:07 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:05 -0500
Message-ID: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

A kmem page that is freed with put_page(), such as a pipe buffer, is
uncharged by mem_cgroup_uncharge() in __folio_put().

uncharge_folio() has a branch of its own for such pages, and
uncharge_batch() then uncharges the page counters directly from the
current point to the root of the hierarchy, whereas other kmem pages are
uncharged through the (much more efficient) per-CPU charge stock. By
comparison in our case put_page() uncharges one folio at a time (so
there's nothing to batch), and tasks in the same cgroup unhelpfully
contend counters on each page being freed.

Let's improve this by handing kmem folios to
__memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

A couple of things worth noting:

1. These pages no longer count as cgroup v1 page events or call
   memcg1_oom_recover() when they are uncharged. But that said, no other
   kmem or slab uncharge does that anyway, so...
2. The root's counters are also no longer uncharged for a page whose
   objcg was reparented to the root, which is how every other kmem
   uncharge behaved previously anyway.

Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
pipe with write() and emptying it with read() in a four level deep
cgroup (numbers in MiB/s):

                              before  after  root cgroup
    64K pipe, 1 task            8800   9526        11011
    1M pipe, 1 task             7052   7758         8527
    64K pipe, 4 tasks           5999   9597
    1M pipe, 4 tasks            4822   7426

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b2bbc1c0fef8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5529,7 +5529,6 @@ struct uncharge_gather {
 	struct obj_cgroup *objcg;
 	unsigned long nr_memory;
 	unsigned long pgpgout;
-	unsigned long nr_kmem;
 };
 
 static inline void uncharge_gather_clear(struct uncharge_gather *ug)
@@ -5545,10 +5544,6 @@ static void uncharge_batch(const struct uncharge_gather *ug)
 	memcg = obj_cgroup_memcg(ug->objcg);
 	if (ug->nr_memory) {
 		memcg_uncharge(memcg, ug->nr_memory);
-		if (ug->nr_kmem) {
-			mod_memcg_state(memcg, MEMCG_KMEM, -ug->nr_kmem);
-			memcg1_account_kmem(memcg, -ug->nr_kmem);
-		}
 		memcg1_oom_recover(memcg);
 	}
 
@@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 	if (!objcg)
 		return;
 
+	if (folio_memcg_kmem(folio)) {
+		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
+		return;
+	}
+
 	if (ug->objcg != objcg) {
 		if (ug->objcg) {
 			uncharge_batch(ug);
@@ -5588,17 +5588,12 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 
 	nr_pages = folio_nr_pages(folio);
 
-	if (folio_memcg_kmem(folio)) {
+	/* LRU pages aren't accounted at the root level */
+	if (!obj_cgroup_is_root(objcg))
 		ug->nr_memory += nr_pages;
-		ug->nr_kmem += nr_pages;
-	} else {
-		/* LRU pages aren't accounted at the root level */
-		if (!obj_cgroup_is_root(objcg))
-			ug->nr_memory += nr_pages;
-		ug->pgpgout++;
+	ug->pgpgout++;
 
-		WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
-	}
+	WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
 
 	folio->memcg_data = 0;
 	obj_cgroup_put(objcg);
@@ -5614,7 +5609,8 @@ void __mem_cgroup_uncharge(struct folio *folio)
 
 	uncharge_gather_clear(&ug);
 	uncharge_folio(folio, &ug);
-	uncharge_batch(&ug);
+	if (ug.objcg)
+		uncharge_batch(&ug);
 }
 
 void __mem_cgroup_uncharge_folios(struct folio_batch *folios)
-- 
2.56.1

