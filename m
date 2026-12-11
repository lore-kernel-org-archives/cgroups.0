Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000950;
	b=iUQb6BsYmPLw5ewwh86fF9XaB9L16Zo4d3n8Fp2wnlrywnUzhsWZd4AXp2caJDBmKbTn
	 LNy+nBax7nT8+BYcerRaWQOFvLoRdpCpUxraHjI/JbS0NH5EcxIQmOCnyKcnaLC7KPaKb
	 m/0nE17XLW8O6y7ExE5R2/9xXDRuJRd3D74CIMlwhHapr1I8ObCCcrL2hQuP9G6WY44i+
	 tC8tbk1QXEkSYM2UGZg7dlsRkFtrhWdDhyottZ3eykC3lDLAdFTrOWDYf/XR4Qk+8XFZF
	 WZD+JQ84k8o8O5w02A0ckslzJeJBY19BnOYaWyvrBAcZif1ALfxrolFGzLURu3xLjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000950;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=q+uRO7Ije5w3jMEN95XWIwau0snWqtoRZwocNdH7yQo=;
	b=hYpQXkXbLL6UWlzGnCuLv/MIaTaVg1+PpXJBt1QkEbZg1V7XDSvLcCPd50hWgCq3XgGZ
	 xpW4oGCYxVhTBpk+cXQpB5KD3C10z7b2JNP9wP0BkFLhB3WTSrbQVbLGfPVQ0ZnsDbbZr
	 cYrtLVvIotgdpPHkiDq1gMYUzpK0C8hYnMOAjBMQY1zhB4jnZM0YDn142KLJxH/6zr3IQ
	 CGK0UF+FQ49hS7xf+PIdEijsBUKhkNM1QeKG3NJsHJ5b8P8wtsrTrk6pkrW7cG07bVFiO
	 vAYSPFZTPwQmcBEqihOvempWpGGMvzsrWDmzXNp/04vh1kvYDJ88r58TCWr7GUPnnsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=fOkDOm8n;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D40606A69F;
	Fri, 11 Dec 2026 14:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D40606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=fOkDOm8n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=q+uRO7Ije5w3jMEN95XWIwau0snWqtoRZwocNdH7yQo=; b=fOkDOm8nQJ3WF+uXgYM
	oCmXVAMBofsYTf/Jg7bvnS2bQT9gm9sfN8n8ZE3+yafLkcEuITuFsmD2TwUerVv254cFFOXMvdrNJ
	7ayC/TyZSRhaCj1Wicpds/T3Y0jIH1ZQU3ciI/N2iW/HMGwZYnrfwVKZ3/Ok++dO3RgQRjwDvxAvy
	sCxxyqusqOyqUqRJhW2TbMAO/O/YwqNpg8wInrFylv2NIAUtW2gKs+Xq91nYdOrfhWNMf1SjmHAJa
	VRsEjNaaKT1xQJgBwrcvCdZjnQ8woMXyJULyRCAJrWioXctsR8X/MAiNBGCzoqIyNCbarz7GvlGx8
	KpHuNI7XeCgAcvA==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21a-00Guy7-0V;
	Fri, 11 Dec 2026 15:55:37 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:38 +0100
Subject: [PATCH v3 4/4] mm/shrinker: charge the XArray nodes of the
 per-memcg shrinker units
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
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2000;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=iQhFQD+Zybv2TVRG3Wjh+tuq+rdDzQXnB6zEIGwSDTU=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7rT+zkLaPpejPKZLVtfIS6W7kq/+dmhY7Ds
 jY4fuYICUSJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6wAKCRBRlgpH+WFc
 KkxPEACb2jJQcYe6jtuBVXbFh6A8z1RFe8ndxK5cezEpz3zhJ0On74GukEvdS8+b29BYScXIu4o
 RdXml1r/LqGfGimazhPmtTtmZScUyk/obDEi72gxxNOIkgzE83uvLVUcdXQleb8RYCiG8gCWWso
 Skue8nMIAIaSckfmUAudD/m8+AfFcLzmNuOhw1TMdCgYHT3Eul94e3c99E0vhQy0QuEVXQ0Ib1Y
 zqo54Va+nEXixC2PQQwGcEmjJCQ1x7c3QMXJoGo47BGPk3EoHYNlWAp0QHarf6IDpXnk+qAiNeO
 1oSQfTF8CgH3nSejQyZFSiBatOAnSsyv100JoKxAjmVGqFqnCouBS8hdysO8XNXOwNEdd3OmxVG
 dug3DoKdOtwhT7NvvVuQUHnxV9K5WwiP8qRwgPTaqbRZ49JyeR88KtuKpImtFhFRYq6gtsn4rGh
 lL96Am5fa/CIfHSbtNeTChN53U9CpOuHbszKoEPxMrt2wi7eNULWddhPQAnnuVNAU6/Nlae+hmF
 fJyH7WcvKLJRk/4ev6AbuGqFhyg6396ALTaXWDPVsetCZGLFJm5ZfYeRMV5hGEDA9KkRj7nac2p
 q0+NQzeqzCzGRiU9ruIv7s+2cVwC4/KdA1UhN29z1Fy7fGyq+8SGfqvxGGsInaqITPnYGW58vwq
 hhqRHRUDzKvqSVQ==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A

The per-memcg shrinker units are charged, but most XArray nodes that
hold them are not. shrinker_units has no XA_FLAGS_ACCOUNT, so a node
allocated under the XArray lock gets no __GFP_ACCOUNT, and it lives
as long as the memcg.

Set XA_FLAGS_ACCOUNT for non-root memcgs, as "mm: list_lru: charge
per-memcg lists and XArray nodes" [1] does for lru->xa.

The root memcg stays uncharged: whatever task allocates a shrinker
installs the root's units, and would pay for the root's nodes.

Link: https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org [1]
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 mm/memcontrol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index e3bb4dfb304fa..1fbc7a746576f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4240,7 +4240,8 @@ static void free_mem_cgroup_per_node_info(struct mem_cgroup_per_node *pn)
 	kfree(pn);
 }
 
-static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
+static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node,
+					   bool root)
 {
 	struct mem_cgroup_per_node *pn;
 
@@ -4262,7 +4263,9 @@ static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
 	INIT_LIST_HEAD(&pn->objcg_list);
 
 	lruvec_init(&pn->lruvec);
-	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
+	/* Any task allocating a shrinker installs root's units: no charge. */
+	xa_init_flags(&pn->shrinker_units, root ? XA_FLAGS_LOCK_IRQ :
+		      XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
 	pn->memcg = memcg;
 
 	memcg->nodeinfo[node] = pn;
@@ -4340,7 +4343,7 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	}
 
 	for_each_node(node)
-		if (!alloc_mem_cgroup_per_node_info(memcg, node))
+		if (!alloc_mem_cgroup_per_node_info(memcg, node, !parent))
 			goto fail;
 
 	if (memcg_wb_domain_init(memcg, GFP_KERNEL))

-- 
2.43.0

