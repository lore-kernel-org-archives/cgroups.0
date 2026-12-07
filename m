Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670314;
	b=F/FFKhkR8ofHYdMSfpHQxL/umflXDaKr/XiyueCBn+Wp1YylZNhBCosLzdrrZ60B8NZ9
	 xUTmX5b/LS+sPjN6TN21QPo5/gD3t52goFc4NIpjxVDY6Nzs+5QmpdmgPfCu5Fqxq/6zr
	 xUgbo/9b0PIjiilmroZeeOhWComqlBkrdCO98oih275LrervCCzd7MMKuEguJ01OeSglu
	 S+/ADgUdP7DUFi2LVkzIpD97waLLmEydgb+4lPcgmxh3plAirshAgRfuBZb6el16cwsK+
	 xO0YtKBQIi76EW3EmlCG0POsBI5+bHXvEfAFkolBmogSQN5ZLV56sdDhepICDhRcOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
	b=i8cxyLQ8Vl9ytmpTBmF020ESHVgZCWxLwNVjO9TH/buAIxrM7HNA834c693HjKuDX9Ph
	 37T+fC9XhUmF/t6jV7S/QeQHnjRoIM2tsb6HMnzYrpT2N+NgzsydvP1JJQ4bPcvIYKaqg
	 XOKbMU4LCjdQFWkaSQuS+Xj1iGeV9nGTmV0YeYI4H7ePV0mLYjxt2UjxTiUHkZyFWC9r+
	 3oQG991pveQg0IppIgRAvdAl6W5Pvs/K4zvnjkiW0s3v1lbrSMdYV8pqEed378FORxgfK
	 Ys1b3Bd6g4LZqEn8sR5/p+5eKsEznqSnisgh/J5hdENlE6GexSd2lo/lkcKh5dv213Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CE0606A68B
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 19:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CE0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b502b9b702so36646787b3.3
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 11:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670313; x=1797275113; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=raT8T+p36OxjPZDy2P07EP6cGUktT3i76EcA5haXs4wfHPwdjOvJOxp9tSrzwA5orH
         JbLpvHVo4Q7zbT5j1IBaMIYKM30+5q/2yYcjfVSIDD+xyIZ7iS+53XiqxUhnNlhUDcWX
         mp4sKK/4e/upqz8pcNaeRiwe8ykMk08Yg6pQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670313; x=1797275113;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=z+2dLYM4nILaYQrka8fHlwTi9y4cww5muO9vpOOjHnjOiKAxb1pEsmozcu5wb+Sx2e
         GOXr+UDjhC8KXQPE4OOyMYqgSVLt9Fw55rmDc1RXNavbpqkzBmPGVqpMU/7STAmdHj1x
         4NbBQ+GrNqOQJTln0T5sUw70NQBN0C9mPDcdxvmaSpfVoRQ9FR3Bs43LnHkUyZ6IMkzc
         sE6v9o/Q14SzdDPVdA8onSX5AesTmiLbTmQprKVycvi/Kk72a20cf0wPkuZJXj7R2+0h
         HrfYVmTU9zmM4GKaBJBq4h1XND4caZz8vX04wVQtDTdynJgPoxKAdlW0UN25HThcWyYN
         xa9Q==
X-Forwarded-Encrypted: i=1; AL+hErH/9KTB/7bqwxXwQxD1ccKJKociyUJ8kwzYu/80+6X7bpYcKTSrHQtT7SaU/aWWEFRFZxTzxZob@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ6cj+chhWamvrzCIgiG6ra7wyb1KUeYC0I2vs7zzxthYCOkIT
	j24dh2LjUbsRPY4sp6suVq1zlKd08y1P9Gznrt7Bv0c2/4+akpIbVkwizHmUoM2p8Ps=
X-Gm-Gg: AZFdTZdv8lJzhf6bCcxQt9m/iwR7UuaT73p6/oKIIhcQeUNcpEMm4upqfQBVYYhMu3/
	JrtQGWEtF18YbIVrkF+at16XLQtxC/XTWYVJxfNcPx0muj1No6N0dBY+26Drt6GM0bpAInczT+W
	eegGO560XpbV6a7+WZ5z3TbzzZGNo3ELFCYPrpxxmlVZQM1ryEX3s52i9tnrrMBZXiTjbGdUMY4
	sYJFR5kWOgSrlAMqCPTO974RJyh/AOaR//hYC8PTHwkrYzoXaUmH8b36TZZKCpAOEbrIAZKrCI5
	6rKxvzDJlOQ1Iruiob62p5CrifW7VLasbcu+GLXcoTOgPaDVLNDwqBrjOtrD4yzs8PpenIQ3ewO
	KLaG05RyYH9X5puUAX6ZdOL6dlFL5VVe05yTleRICXohiG1aXJzl0cnvXecVqZ+eJdHxiTFgFPu
	6FzzqTMnPZQHEDi5Z/8Nr2rPXEXzyOT3yqCY9PJ0UO/iKjP3Ui74wVPmbQC8BKzAaT6k/Hk36vV
	TRWvHnlEQim0Vihb+odEpiV9u3jrjSM3Uf1sl+Pzg1ZpK0H2g3+fC13LFi1ndKXn3WwprZRtA0n
	rOXNUsmoXFw/vxkfI5Q9j3gaVKqHI69yZJhRR3cOrvhCr71fVwUxullMyCGXzY1WOFdbTN5jopi
	cxd9frOObsPCU5uKqVM8qZgKHpZpOTW7XRcQpfbelxU3XNgtrIst/fg7SP6vC8ZI5G7BWE5XXZK
	RMEmZjnsSuu8TdDDmGz38OKfbfrFl5SXqq3jtdowfAqSzfL8ziB6zW3SsisXDTei10KzjpPAkYo
	ba4ml27g0gxVcSIcX8DIBM=
X-Received: by 2002:a05:690e:c85:b0:67b:f3b8:aef2 with SMTP id 956f58d0204a3-67f72437888mr4369592d50.25.1796670313329;
        Mon, 07 Dec 2026 11:05:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4651011d50.13.2026.12.07.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:12 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:11 -0800
Message-ID: <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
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
    kernel-team@meta.com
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

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

Doing that then leaves obj_cgroup_uncharge_pages() having
__refill_obj_stock() as its only caller. gcc then unhelpfully inlines it
there, which made kmalloc() and kfree() pairs 1 to 2 ns slower, so let's
also mark it noinline.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index fb766ef066e4..d47c1d98282e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3273,8 +3273,8 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
  */
-static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+static noinline void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
+					       unsigned int nr_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -3348,7 +3348,7 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3366,12 +3366,11 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 	struct obj_cgroup *objcg = page_objcg(page);
-	unsigned int nr_pages = 1 << order;
 
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

