Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000949;
	b=4k/amz0OKaamfJDxihMWgf5kWnMy+8kuBHBeqAdzZLNBn5b8W94TNC0elHMmsbh9nwto
	 Nq2+T3S0Zjv8ditt4W6BeFi9Gc0AvtzSpw8LyRig+cqGmUscjskw4J/etKPfwMta2u2mI
	 GWI5jScdwCq0jTXSJU/gIK2qeXD9qyBelZEeR/eyY929kr3s4zgczqrtStmaRT3E150v+
	 mHNup3hLW3+iSx0XXafZ5Bww6+3FCywnoFJ7nK6tOMQwu4QdoVMYYr1lKi09mCveszLwv
	 q+Z0EJLnuu1zdYh+wBN/Dq8va4/lgCuh6MnpCq/ownBqhg6UKhQgff/48+PxWCF0xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000949;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8JosRlRBK+K3QnVPPESGcQBlMBt0HOXSkhtnPjmjGYc=;
	b=KkE458HkHb4DArddtC00QVbW/+88Y5abYMPNmZ2SpSygEamAQd+BUPZOLv00zVhkNdtl
	 sOYaGj8ZLBcozcBKJ1Jj70WOGakxg8yckvF7j3SZedkAwMaWdVsMB+vruZQcMSEp+sR3C
	 sRuFJiVp2sbUhZcoyMcxIUvIabM7cL/66P/syW0P+mfFiH10zdZgxH6o8S1hXBfe7LGck
	 DA+tJVlLrJxFoR/DeUMs8WhdbzOtQmCMt5fa1pfQh0xh2X+o1S6gDHnMl6NG7HiEmc1gy
	 qX/izjJh/VuS6yyOhmeruwOl3ap+OsRiuukotLICwwPLIXCFuv2s1ZNi5KDM9LM1r6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=eeE9WMrb;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622E9606A335;
	Fri, 11 Dec 2026 14:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622E9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=eeE9WMrb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=8JosRlRBK+K3QnVPPESGcQBlMBt0HOXSkhtnPjmjGYc=; b=eeE9WMrbGxcoyKG36j8
	EMPOGOD9tOzZ1aAy29cvWKij+6A8k0QMdioXVoefBOqUE/DeSzG6KSvNRYJD3uPxH7JuJY1Izrj9k
	FAeQgeH4Oqb94nV+oKKiEDhYAurdAI6RFJzDNw4kwdqn3oppc1VcTKxggoXYg4CHqWaotI8cm7o2l
	CP7SipcbzqXEV+XgjBzsRTZEDTKKzBC2BzAEH+5oeBFnCu9DmtAn9e+rfseyegJk1mHxxhFgPok9A
	WVsCxfSgQ/8212C36X6zM2TBVE1enhBojQkYiXMaZkLZtg66ylQjQpDLR9ddXFquyGIu1eoEX8oR9
	CvRBT2okazu3YZw==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21Z-00Guy7-2L;
	Fri, 11 Dec 2026 15:55:37 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:37 +0100
Subject: [PATCH v3 3/4] mm/shrinker: move struct shrinker_info_unit into
 mm/shrinker.c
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
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1859;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=0A79JvxRrYUW7lhKgXkhcko/u+jpnLFQh8QrsXyqQ6I=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7quZV1kaFqLDmv2w0yD/LlmPaBB+9QMgSZY
 6GUbcWfq06JAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6gAKCRBRlgpH+WFc
 Kq0ZEACMSWySjb3Y+uqgTVqNxgqykNys1s7qxUMEYvLlOmcKhhPRPtcOe5JDRL6M94pNgsJzKEC
 Y1/leSY5MMFR8RsXVvCprxF8NjbfPGAKTy1mmThnA9NB4ZtYsVduVaw3ovf0ywmzb6Y64maASxa
 iAyJ7IyVvstDO8DjXrbSPZYZSOJmfwUCkrpuVLzqqqdAJjHlNTbgwE36ZCE2Z8Dq5jjUjdGDVAU
 sJJQxGmMWCxKBK9JUlWTuZyXqKGBcJp3Uvqalvqz1y+93VbpI9JKcWtwWOVbnP/62d1TOdUas/Q
 wG3V6U5IuRV+y785hBXeIe+Ggv9b62tSBtdofCpb1BpOcLeElu5hOG//+kLetyS32lVHd5RZ+6R
 Gt43WSy1WybojQU8AMZuFr0VEQl3Q+dZp0xVn2OdDLxRBIdM780cZq3V0fY11SbC9uOJRkjvOQN
 ZsbmE8E+wTK3FnYDz34GeCCnNfS0DUmJPUi/Gu/xRojfQ9zsPv2YpNNUpWdLLSzNIZMEdtKl3wC
 M1+m+tOXWjxgvnsjq0Jp1LS9l7voQBtPBuQkUBgBSfWXjiCyHQu4iuNfc0C6MXYHEbDz0yP9pSY
 Y/2TsTFg6Vm0ZTqz0UvFPQk6Pm2UCuuGHPrLYnGsxfhNcgDQ7xkJzUVpFDwr6wRWsVul4qElmMc
 cuTKdWlqgVc2pag==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A

struct shrinker_info_unit and SHRINKER_UNIT_BITS are used only in
mm/shrinker.c, but include/linux/shrinker.h defines them for every user
of the shrinker API. Keep them next to their only user.

No functional change.

Suggested-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 include/linux/shrinker.h | 11 -----------
 mm/shrinker.c            | 11 +++++++++++
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/include/linux/shrinker.h b/include/linux/shrinker.h
index 2eae68a7ff6c5..4e1857b44088d 100644
--- a/include/linux/shrinker.h
+++ b/include/linux/shrinker.h
@@ -7,17 +7,6 @@
 #include <linux/refcount.h>
 #include <linux/completion.h>
 
-#define SHRINKER_UNIT_BITS	BITS_PER_LONG
-
-/*
- * Bitmap and deferred work of shrinker::id corresponding to memcg-aware
- * shrinkers, which have elements charged to the memcg.
- */
-struct shrinker_info_unit {
-	atomic_long_t nr_deferred[SHRINKER_UNIT_BITS];
-	DECLARE_BITMAP(map, SHRINKER_UNIT_BITS);
-};
-
 /*
  * This struct is used to pass information from page reclaim to the shrinkers.
  * We consolidate the values for easier extension later.
diff --git a/mm/shrinker.c b/mm/shrinker.c
index 175e6b4230032..9f0133c147839 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -11,6 +11,17 @@ LIST_HEAD(shrinker_list);
 DEFINE_MUTEX(shrinker_mutex);
 
 #ifdef CONFIG_MEMCG
+#define SHRINKER_UNIT_BITS	BITS_PER_LONG
+
+/*
+ * Bitmap and deferred work of shrinker::id corresponding to memcg-aware
+ * shrinkers, which have elements charged to the memcg.
+ */
+struct shrinker_info_unit {
+	atomic_long_t nr_deferred[SHRINKER_UNIT_BITS];
+	DECLARE_BITMAP(map, SHRINKER_UNIT_BITS);
+};
+
 static int shrinker_nr_max;
 static struct kmem_cache *shrinker_unit_cachep;
 

-- 
2.43.0

