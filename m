Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335236;
	b=n2zgWHHaNdqRKswpOtg6xaYqycb7K6iAubIZYTGOsSoNDSPuoCtyV9jeA+dUSCQKZdlH
	 Ws52+PIO3+Hj65L+Vf/JZ1GcFfTg9J8jXG4Cla/ilCxIMySiZETDMH4xprq67baIjKsbZ
	 Cj0YVM/WWZh0JENeOxXbPfEnncZyzVxDOcpph5jFblhRv3hhq/rp+MvUvF8pT5GuBGaE2
	 Zg2c87ROHnXhrVulxOrlsrTUI/qQEbSlPoFqNjC9EfA6zKq/mXqt69Mgq3Wscbf0eaIgk
	 YLr2tkpc9eKJYYOQDNqdJgJrD6PDTglZMq8DMa9IX1T19gLTD/LFxFFh82FEDpzW6yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
	b=rNcWKN34UidpYwFkRQxGfYQNhtzXxJbGk8NG7r3wT38UDim0mnaQ0Gwo2SfeqpuLVF8y
	 0D0jtPTY9U3Y8Keo0EcwyR6WBLUk0MqSnaBel+T3zZ5TJw9a2qdH2VKt5DiNbhALxA89P
	 L2P+h2Ug7yOU8xSAvBhb1YZ9BqzpWFbLeOGC3fxuDUit1NKe+Eo0PzjxhTely4XU9Qe0W
	 OuLqVh+/qUcRR42as+kgJ4E2l62vquHiiGD/nLqCjGjxAgoKyZ9XM//Sz3qizSZJCHvyQ
	 P0nf4JK+ZCw4RNqGu8drYZTVYZA4ucBOk6dmydnUStk5IcHdE9u88HWPyH9kepPG/Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKFPTVAk;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522C9606A68A
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522C9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKFPTVAk
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da69e7c31so354819d50.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335235; x=1796940035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
        b=nKFPTVAkRFf+bFR6dVrrmhHT0dUublLjK4flgjAgKccdx3yghuzjNDVjlx3Jotu7nR
         3DdNuI1ei1TwARjJgc5iKsO7J/dTnDI6DGqDp/vnZ5xUgZcTZsDQrLcGr7FvKWZcYTXC
         CRiVSfYvIaVHwgglkDFdHqqo0xrXHy44ub/9Pbzawf/kKSMSvT0xKuCNgRd1+MK0Tjsr
         kOSvtCFLW52tboMIFiCtt+0OH+nsQlETJ6F8vRZYe6XigxZpm+amjMmUhDyoPmVT8HTo
         b5GszsCFYkJBwLHjy68ZsiOoY576qpt7gF29JqSc3IbJQ50RAmLd8AppA/lFce75JOaq
         u/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335235; x=1796940035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k/2RWVmMqxuzrmzy0xpAPcCtognw/MPU0Encu1HmlE=;
        b=psO2v6qAohrgb6n8I1c+HWxolNtZC7rpBX7vWPuTrLT5SC1dgEeUpvTEJRwHl68gOq
         KrCB1nEExCr8BrhTUpljaFuxxAS9UgkawkCWPxzPFoaWyeWAz4LFesB4L/WHp2Kwhf8y
         0XKlYbX889a4jyhUjNsKqpga8xbncafkxfsAbwg1h00iVP1tJS3WkDjaiIW+ANYzyfaj
         +DSYSl14eKw/TyoAN3H/8z6gE5RZFPyZp+GW+ZJoc/IfIU4is2bM4Y3Gj6OaBrcCi66G
         gXtnKqtVSIisMDt5NSS2lD0XaQcDBAVhdR5SLAZ6lhrQUvNOThH408AfNKe+/eHwrsu/
         5/rA==
X-Forwarded-Encrypted: i=1; AL+hErEncBzYQu4pVKxglucjwrVeFyhbdoUCOuXpoEL3YNZ2SzAR4ZBbnUR3EO3evVg3ZorAmfana1HH@vger.kernel.org
X-Gm-Message-State: APuU4Z+LDpyQbrSSz5n5RgLN1mnhgn7A/9JYJCCh+oqpHNB+g3IZwalk
	Unb+L87c8UghPK0l/A3RIjlkQFkVVaXlcsuSfNaK3CXff6gPFfvx6FQQ
X-Gm-Gg: AZFdTZe9+eTmFr5gpb0mZQCh/UJM8uCCaQgv3wARNmdLQob2jzmPiAzN/j5R/J/zB93
	ZI+gzF2mh+bMqvtSSP8Zq7+jDjKvEpVyLXBVdpheDfZrCTsj2g8Uw2VXeYzIcr0paTyOLQDwJHI
	zIKJTfXs7SdKPjuRxIH6/G3ONp6anXKmLqrjfw+7xqjvQRoZNdr1lBNtucq1rE8b3WLJaXkPE9j
	mvf+Z2MLUGhaSPtjksamby3iXMr3izr3iPcHPzmIkmTWBgXQFdKV2y2CNq8nFh9wMd0idqkz3n2
	DVxTKqkyme0/5Sp27nGS4W/Gu361bVWFqr5IxXtliaIIyXsqAFixetctVNTMcxP1/SS/lBvry2C
	wLUbxFSGXf8toOESaRBlEsUHUUt4id24+Kfq0O3ilYb+k/hPHItKke5KigGTkYzGs6j1YQu0hzK
	QjmFzAT/zIz+3zWzKxnSBLBIQInzPIafgNXWBbhCokzbd4ygUfuWD8snwLMCW9kyCliDblzuPCd
	6M+TFjQTTstmv6Mek1raZM4giwNPVvUtiQslGF1T62T62FIOPiz/cEHG9eADOzrWn0tqqEI7SgN
	cD7AJWVZBSax2ItxZSN5cB6hZZ+SMsaPvOfd7CdizidmbQicQaK9jYYlgCVjcJQ49ccJDK6c6fm
	Tt0BnjRbGaKWYaeAQuASu9L4HCs5nyMeYFXx5M6E=
X-Received: by 2002:a05:690e:1189:b0:67d:c0d2:d1b1 with SMTP id 956f58d0204a3-67f724297f4mr57983d50.23.1796335235216;
        Thu, 03 Dec 2026 14:00:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4a::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df8d33sm974037b3.39.2026.12.03.14.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:34 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 12/20] mm, swap: add debugfs counters for vswap
Date: Thu,  3 Dec 2026 14:00:02 -0800
Message-ID: <20261203220010.1302207-13-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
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

Add /sys/kernel/debug/vswap/ with two counters:

* used: virtual swap slots (pages) currently allocated
* alloc_reject: cumulative pages whose vswap slot allocation failed

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index ab65b84a51c7..afc48d33cc40 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/debugfs.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/task.h>
@@ -145,6 +146,7 @@ static DEFINE_PER_CPU(struct percpu_vswap_cluster, percpu_vswap_cluster) = {
 	.lock = INIT_LOCAL_LOCK(),
 };
 
+static atomic_long_t vswap_alloc_reject = ATOMIC_LONG_INIT(0);
 static void vswap_mark_cache_only(struct swap_cluster_info *ci,
 				  unsigned int ci_off);
 static void vswap_clear_cache_only(struct swap_cluster_info *ci,
@@ -2072,6 +2074,7 @@ static bool vswap_alloc(struct folio *folio)
 
 	this_cpu_write(percpu_vswap_cluster.offset[order], SWAP_ENTRY_INVALID);
 	local_unlock(&percpu_vswap_cluster.lock);
+	atomic_long_add(folio_nr_pages(folio), &vswap_alloc_reject);
 	return false;
 }
 
@@ -4847,9 +4850,25 @@ early_param("vswap", early_vswap);
 /* vswap does no IO on its own. */
 static const struct swap_ops vswap_ops = { };
 
+static int vswap_used_get(void *data, u64 *val)
+{
+	*val = swap_usage_in_pages(vswap_si);
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(vswap_used_fops, vswap_used_get, NULL, "%llu\n");
+
+static int vswap_alloc_reject_get(void *data, u64 *val)
+{
+	*val = atomic_long_read(&vswap_alloc_reject);
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(vswap_alloc_reject_fops, vswap_alloc_reject_get, NULL,
+			 "%llu\n");
+
 static int __init vswap_init(void)
 {
 	struct swap_info_struct *si;
+	struct dentry *root;
 	unsigned long maxpages;
 	int err;
 
@@ -4893,6 +4912,12 @@ static int __init vswap_init(void)
 	mutex_unlock(&swapon_mutex);
 
 	vswap_si = si;
+
+	root = debugfs_create_dir("vswap", NULL);
+	debugfs_create_file("used", 0444, root, NULL, &vswap_used_fops);
+	debugfs_create_file("alloc_reject", 0444, root, NULL,
+			    &vswap_alloc_reject_fops);
+
 	pr_info("vswap: created virtual swap device (%lu pages)\n", maxpages);
 
 	/* Last: everything above must be visible before routing starts. */
-- 
2.53.1-Meta

