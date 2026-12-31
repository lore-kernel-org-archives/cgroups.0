Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706494;
	b=CHz69dAmQFgr2UowWaYAicCfS4Epj1vZsDTXxKjAwH5Nss8k0X76B8aIkgBFtGL0T5LA
	 Zo4HCmbhhZHtD57YXWB4535uT5WGMfxFW+yZtnQKUaAFKVV1P6Ak5mOX7WaeiOkC5qvU+
	 KPHqfwWI8FTTaELPH9uXRxSMXJJ+eqcsRx5bthERqcz2WVC787rLKeoN8jd88wsvsLP2/
	 Cthu+XRgJoam8857XIjDlwBf6IOFSVsRZrse3iaMt2Dw2Vf+0eBK2dbYJQDFt3IbI4UJu
	 L1XKtO8JT2cnvUV/XnU/jCtsp1o0VS9FYvkmMEmN++OT9/hj+ErLE5CElx7yL8yZxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
	b=SLZibHR5v4wK96jqWDGxN8dR8bhRDn9FqMjh3GbwEGBxiK1LpEm8Tz+quRUNmxik/XDt
	 49hducqGdH74I2Xb9bM0dBFME99ko+ml6Dkyma493ea71ORrMf/guHSw8jJRuM1uaycZG
	 IpmVBwtwtlPzMB6ImhxWmPMn7nwUqypoB1j2YrFVcJMj28uyEPee7k2Vvds7ouNH8biXZ
	 wcgcit7w7pdGADQTTcTWYTEwc5AJENM3ZKrJPTEmiqYZUuhNxDkFvDIRhCoMHSY5jXRqM
	 u0HOWik3nyTW7evbtvuK3WjCPWNU0c2bLsuI7KfQTtlDGxSjMqQx/UgAwZaqHFpFbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="YbZiQR0/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DC6606A683
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 08:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YbZiQR0/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3439189f8f.0
        for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 00:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706492; x=1799311292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=YbZiQR0/vL7//e6GABvk1bT/Pc2qrQOW3RmqJPi0tWp6GdoMWR/qmJCUJRcYGxryci
         oUJg6o4B0UHgU9xthjUIyFqU3k0T/ZkrgluzOX0NbgzTepaXXQ1kPYzX2AF5DecvZaR+
         kHzWkj3OmbMyn3BCyv/uGvhi1AmKNLMtSHldcGP30VVbyYYu30EyQyP9IhRBlNpS/h6F
         Oyt41jM/iRvRyPWZ4rMiDvjBhgI1/DYs6BAWXoV7Cb9QsXUwwcs3a+T2tyaidXfu1lcj
         ZsCvqdEOo7ArzwAUY2XLqWKqr6PzAUvtoAEn8wFFgMx7U9uZfV98E3KJtdUgaEoOQQyC
         PIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706492; x=1799311292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=j5ZIrhZ6glHx3sIGlRW+Ihlt6eP7NoCanUa94/f3JzFgPPt2qPoS1FlhspBZjyWdkv
         da+4UcSxovFEJzNavw0nXt400AmIUrftTDIeDwjxxP0ugwCDE9DNvUkw/BexEn0zRBoo
         pt3/Eh0ZpIGU1vvLFpvKgMlH7bgypjpZoBWp11S3IEbQ8WdrI5xpFEOIhHlsOaIyeYS3
         7zpMTdKL8JFDORuTkigKrdVtVsXj77Dci3GuP3j22IfnLTijmD8cXMZeY8hqeLO/zysJ
         gvodI2QTrgtLOsdm0XDZxYxnc2W2pQPJ8cYr1wvsTVHtOYGe8hRM1xAxjQmSJwCeJVs/
         Xt4g==
X-Forwarded-Encrypted: i=1; AL+hErGhXAQBqgX1F/OkhBJeBAb+pRPabmSybF+alKA2uaQexwJbdSqXj7EE37BKIdJ+oHzWITZMnkXj@vger.kernel.org
X-Gm-Message-State: AB4q+uHSXuner6vKAEwVty98PPcWuGq3kIdq4N4nOCaY00JF5K8tBkxo
	ugBzh5t4qC0u080cNoa5MeBIlBR6WP77KmUC9F0fZFhokGHCFgw64IQTk30olYdTTMdcBTbx84s
	zo1ckclk=
X-Gm-Gg: AZFdTZdCmedBziICX/rUFZ8YW+qozGc2i4doVClTEHneV7lsueIyw1nMweUKFpVL8fy
	uQFNZU+ZWClQT/clqZrTXKrlYD2s2LyEsAvan2XnCZcXzqGDKHXuU8nNDCG9R6CNOJZqdtznlQW
	KFe1GzdHtx/6CIph8kTtxzS9ywr4SOZNbqNJXEoq2frGN0/R2vXjbjylE2hJpTjiRkiHQYelKh9
	WEz+QyXDpMpGEVSimzQ3MTCCi8dlhadPCqh1viwo36Nrf8N0vJYa14U6RbIPpb+dWh0D0mditsw
	GwyR793iP2AJAXMuZRUE6gfbQ6y7EWXlZ/GrqE3Ou9ENKlydaQKWSc3Pv2mIdWiGztiomNc2Rzc
	RhMSz/PmbqupG21YtqMacjePuoy9cPu+9/oTRPafgNLXQZk8QIkcjJ+u4LtkCkm95cD8f4lofFF
	yyTCcaz4lVT2d246Oh+zMtU+NjrCV4IZBwQ6dfViLlX6Mp+/D2zYj/Wryzv9gS6818kaCwZgJZM
	qgD+HLZm/BDseAzEwpjxdItlWMjAqsZiAMzWH0GBHAmnQgxdp+6d0DEePhHZ7S3h4ktyYuoh768
	zF7lXA9g1dTQBYj++Lp7mbKllmegCJXyHtIhgzrkVmGqUoU+8iF6uPaSpvflNg==
X-Received: by 2002:a05:6000:4509:b0:4f1:6fe3:203f with SMTP id ffacd0b85a97d-4f16fe32149mr10687225f8f.3.1798706492323;
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm68849468f8f.42.2026.12.31.00.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Date: Thu, 31 Dec 2026 09:41:31 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: [PATCH 4/4] memcg: wait for stock draining before retrying the
 reclaim loop kernels after f735eebe55f8
Message-ID: <azYVO9bBB32BOeqn@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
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
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>

After Robert's confirmation that the batch size change alone fixes the
issue for him I have updated the changelog also for the originally
proposed patch to wait for draining. While we are still discussing
details and will wait for Andrew's patches he is working on, let me just
repost this one as 4th one in the series. I will defer to other memcg
maintainers to decide which patches we will get merged in the end.
--- 
From d3dd6f2037bd1f72cb6870a1ffad1d6b88537f38 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.

While setting NR_MEMCG_STOCK back to 1 eliminates the problem the async
nature of the underlying draining makes the whole operation very time
sensitive. Especially with smaller memcgs reclaim rounds turnaround migt
be quick enough to be faster than the draining work to finish.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress. Waiting for workers on (potentially) many CPUs
might take quite some time to do this only after the reclaim has already
been active and we checked the success. In most typical case draining
would be done by this time already and there will be nothing to wait
for.

Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 51f6aed05df0..56bfb621034a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2457,6 +2457,24 @@ bool drain_all_stock(struct mem_cgroup *root_memcg)
 	return true;
 }
 
+static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
+{
+	bool ret = false;
+	int cpu;
+
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
+		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
+
+		if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_work(&memcg_st->work))
+			ret = true;
+		if (obj_stock_flush_required(obj_st, root_memcg) && flush_work(&obj_st->work))
+			ret = true;
+	}
+
+	return ret;
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2928,6 +2946,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
+	/*
+	 * pcp stock draining is async. We are failing to make a sufficient
+	 * progress through memory reclaim so wait for those workers to
+	 * flush their cached charges and retry.
+	 */
+	if (wait_for_stock_drain(mem_over_limit))
+		goto retry;
+
 	if (nr_retries--)
 		goto retry;
 
-- 
2.98.0


-- 
Michal Hocko
SUSE Labs
