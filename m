Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889990;
	b=3V3OrOC3cD0l7OnXwyxFmtd506ierNnYHLM9AJeyHqSNuhhRv5gU9lMTyzHPrDBlONq+
	 gRJe8rdl9kKV+PdLduTD41IY668KlKnqjk+MIZQv2RAuRBDjrMfBFgLn0ldTHzKVeo7w0
	 QODGWjY0CGr58eh1p//awTo2J3wUQR5C8GJjIJxvgx0Syh+s2RqALDX7NROnZ8g6x19EJ
	 R9013V9HqPIH4U28MxyzN1F7SFkWZ23ZbWTDxd38qzQ4/ImA70lH6nHG1wnNWCZczeLUs
	 ktVpxTM/xwet/N3tGQ8iRK7XY8tSp/maGO07bPx26yCXdxg7JY5hDs2q1Y+GSe5k2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0BMdeaU7XQgbzDSxNmygrcFc47ekUe0f6/ciLVeAG14=;
	b=o9fv0Ir3LVrmczcAbYgc3NY6WdbYcTo/e63uo3zZdnt5i2B0CBCUZFeo6XaAW1jaRB69
	 A9F+oEUCWuRQNFYSucFNTxDbrNxZiCqyh+TshmApXqgTrdOU8Bcw7/20btjEQCPdyadYA
	 eMrn0ryAhnUp43vEo3+TDOnfVvOnYwwVjnp6nAeTHSSx+xGtMob75vfVRzbwJroaTfpKw
	 +JGFe+mIT8baA/Ctc/L2btfkyseeODr72Y7P0GEH+B6ih91aMCXSSR+X/nuf28lia2rP/
	 ASDlC/k+XaX2l6eGR1oDuYjz5idIoqmdZ8BUBsFtSNs6SSOqRok+Ef6gb91UBfiimOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hari.dev;
	spf=none smtp.mailfrom=hari.dev;
	dkim=pass header.d=hari.dev header.i=@hari.dev header.a=rsa-sha256 header.s=google header.b=dq5MAwdI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB08606A31A
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 21:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hari.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hari.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hari.dev header.i=@hari.dev header.a=rsa-sha256 header.s=google header.b=dq5MAwdI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so1332335e9.2
        for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 13:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hari.dev; s=google; t=1797889988; x=1798494788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BMdeaU7XQgbzDSxNmygrcFc47ekUe0f6/ciLVeAG14=;
        b=dq5MAwdI9rRZxP/wr1eLFa4q+Vzqy7YCdo2PBTgLFZTP2kltcUQkpxlMdUK4HmxMgM
         jsuDUfo5sNfMMK1p7Q114Vkv4me5EYFPuTKsj4GLatcrt9Sw+ksn9FwySdnnqJmNWGre
         8RbhEKGtsYh34rj/62Y6IqB66h/GTUOeFCbMM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889988; x=1798494788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BMdeaU7XQgbzDSxNmygrcFc47ekUe0f6/ciLVeAG14=;
        b=C6FVFOL8S0QNOfZR/OxQihKF48iUyqu88PeDfcwnp+EetIb2pIGyjKUXu+WAXxo5va
         OtJNKhOgYFPheHAqoiXTLR1FOh+LXdpAIkIT4tEussLKag7YFJyyC/QO6vSpDJaeHu60
         pY0qroqnaVzmdZqG31BQDTwq3+hS4QzOEUsR0gNHLwi+2/usaTiipzDHTjMKnUqiRGJm
         lghKG8nwJu2dp38f+UPO0+RjEU8Gig49w9/8fXRjwKsxxwIeUVRpF+UoHuetn6KPOxKR
         mXON0iuz1gZSEytjrgEI3Yv/Df6jZALzvPC8eCl9Gi8sLO/pAIlai3bQqaD4nwjS5vIM
         3eVQ==
X-Forwarded-Encrypted: i=1; AL+hErEvW8AfE+ra1OBJJkTjo6XKTG2LDPP9Ul42zyAmrftFvWRZfL50qBtc0HSd04PJ+WF3dNNzj1Qf@vger.kernel.org
X-Gm-Message-State: AB4q+uGPTZ6p/cdtQLhgDRIwy7zi4qcGvIX9qGnLOWUch/4J19+E2FMy
	0M3Dxo5tF6lX7glP4P7P9tD5IJEAbL965p4qSo16XYr3qQcSlxZL5x57nxJTvN6F9qQ=
X-Gm-Gg: AZFdTZdVGYvCj0IKiTS3baO+0IXxiip432TbX1AbshqnQ/jhIJfxgTEK6Yj00OCwJsB
	1XH4dMSWFSPdi4397VvI1GAlZRaqLZQm8qVTDgrjf+twXWreDL7QQYBNtHIr6TO2FHtjDrp9lIp
	pE2VdIeRUzQzLT8AsZ2fsxhH2hPMMtCFJTSrQglhKmawq8CYPlYUj2WsNTd8JSGxm9VUIg9P+JT
	pF8Ihk6/tIKxqwY2WJZYDF/g+bYqTgsca/YYCSkm5rsE/PdgZ6CE84nPGFma89cE9BMduMNNGFU
	M6TyK+GlZmLkxjbE8SPpmig+zOYg51feVxfDL3egHalESOx9SUMgCCgX4lxRCqglSBv2zm/LaJ0
	uEE/OxpNKYh4EXryKFpUTCC3smlzXNVpMAbeAkXKY1tZOnC0BlghxyAxqQVU/ZtNgmNED1pUF3e
	+CJfSa9y6cJJOWjTW428cNP+xqM2I5U27I6jEWx3n8N5597FV+pPeeCBePx4QnGn96CD8LlNep+
	tGGyqBztS2aDPftaU6pN4PSgEGKcGCwovfugqaQEvaDZDTDqp+9gRddjJji2Sgdx1WnlV0DdtmE
	LQ8y1SmpyCjvWe43c9Ev+QGR2ljqLvxEnJtCCPigSLr0JA2FL9ENiCPE6LqNldYWw61KOlXUwlq
	ila/f0eE3sgHYU5nh1Bqh9UJi2a6IIBJh5mrcuvuOSfwXWiHiDDC7GwjKkw==
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr1748045e9.32.1797889988244;
        Mon, 21 Dec 2026 13:53:08 -0800 (PST)
Received: from dev-server.home.arpa (lewi-26-b2-v4wan-175340-cust134.vm4.cable.virginm.net. [82.15.155.135])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm287737505e9.2.2026.12.21.13.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:53:07 -0800 (PST)
From: Hari Kulendran <me@hari.dev>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cgroup/rstat: Unlink from the updated list in O(1)
Date: Mon, 21 Dec 2026 21:53:06 +0000
Message-ID: <20261221215306.210531-1-me@hari.dev>
X-Mailer: git-send-email 2.43.0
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

Releasing a cgroup can hold cgroup_mutex for tens of milliseconds when
its parent has many children that have run. On a host with 128 possible
CPUs creating and removing around 16 cgroups a second under one parent,
release took 22 ms on average (7 us on 6.1), and cgroup operations
waiting for cgroup_mutex reached a p99 of 320-410 ms.

css_release_work_fn() flushes the cgroup's base stats under
cgroup_mutex, which unlinks it from the parent's per-cpu updated_children
list by walking that list from the head, on every possible CPU. The
memcg periodic flush used to drain these lists every 2 seconds, but
since commit 5da3bfa029d6 ("cgroup: use separate rstat trees for each
subsystem") base stats have their own tree, so a child that has run
stays listed until an ancestor's cpu.stat is read or it is released.

Add a pprev-style back link so the unlink is O(1). On a 64-CPU machine,
releasing 5,000 children that have each run on every CPU goes from
10-34 s to 0.2 s. This costs one pointer per possible CPU for each css
using rstat, 1 KiB per css on the host above. Reading cpu.stat is no
slower.

Fixes: 5da3bfa029d6 ("cgroup: use separate rstat trees for each subsystem")
Signed-off-by: Hari Kulendran <me@hari.dev>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
Assisted-by: Claude:claude-fable-5-2 [Claude Code]
---
v2:
- Replace the block comment on ->updated_pprev with a short trailing
  comment, and trim the other new comments.
- Put the ->updated_pprev assignment in __css_process_update_tree() on
  one line.
- Clear ->updated_pprev wherever ->updated_next is cleared instead of
  explaining why it isn't needed.
- Drop the WARN_ON_ONCE() fallback and css_rstat_find_pprev().

v1: https://lore.kernel.org/r/20261219201615.4031644-1-me@hari.dev

 include/linux/cgroup-defs.h |  5 +++--
 kernel/cgroup/rstat.c       | 31 ++++++++++++++-----------------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..4d7cb0091fd6 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -407,8 +407,8 @@ struct cgroup_base_stat {
  * become very expensive.  By propagating selectively, increasing reading
  * frequency decreases the cost of each read.
  *
- * This struct hosts both the fields which implement the above -
- * updated_children and updated_next.
+ * This struct hosts the fields which implement the above -
+ * updated_children, updated_next and updated_pprev.
  */
 struct css_rstat_cpu {
 	/*
@@ -418,6 +418,7 @@ struct css_rstat_cpu {
 	 */
 	struct cgroup_subsys_state *updated_children;
 	struct cgroup_subsys_state *updated_next;	/* NULL if not on the list */
+	struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
 
 	struct llist_node lnode;		/* lockless list for update */
 	struct cgroup_subsys_state *owner;	/* back pointer */
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index d72fe721cea0..54beddc6898e 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -141,6 +141,7 @@ static void __css_process_update_tree(struct cgroup_subsys_state *css, int cpu)
 	while (true) {
 		struct css_rstat_cpu *rstatc = css_rstat_cpu(css, cpu);
 		struct cgroup_subsys_state *parent = css->parent;
+		struct cgroup_subsys_state *next;
 		struct css_rstat_cpu *prstatc;
 
 		/*
@@ -157,7 +158,11 @@ static void __css_process_update_tree(struct cgroup_subsys_state *css, int cpu)
 		}
 
 		prstatc = css_rstat_cpu(parent, cpu);
-		rstatc->updated_next = prstatc->updated_children;
+		next = prstatc->updated_children;
+		if (next != parent)
+			css_rstat_cpu(next, cpu)->updated_pprev = &rstatc->updated_next;
+		rstatc->updated_next = next;
+		rstatc->updated_pprev = &prstatc->updated_children;
 		prstatc->updated_children = css;
 
 		css = parent;
@@ -259,6 +264,7 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 			}
 			child = crstatc->updated_next;
 			crstatc->updated_next = NULL;
+			crstatc->updated_pprev = NULL;
 		}
 	}
 
@@ -300,28 +306,19 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 	if (!rstatc->updated_next)
 		return NULL;
 
-	/*
-	 * Unlink @root from its parent. As the updated_children list is
-	 * singly linked, we have to walk it to find the removal point.
-	 */
+	/* Unlink @root from its parent */
 	parent = root->parent;
 	if (parent) {
-		struct css_rstat_cpu *prstatc;
-		struct cgroup_subsys_state **nextp;
+		struct cgroup_subsys_state **pprev = rstatc->updated_pprev;
+		struct cgroup_subsys_state *next = rstatc->updated_next;
 
-		prstatc = css_rstat_cpu(parent, cpu);
-		nextp = &prstatc->updated_children;
-		while (*nextp != root) {
-			struct css_rstat_cpu *nrstatc;
-
-			nrstatc = css_rstat_cpu(*nextp, cpu);
-			WARN_ON_ONCE(*nextp == parent);
-			nextp = &nrstatc->updated_next;
-		}
-		*nextp = rstatc->updated_next;
+		*pprev = next;
+		if (next != parent)
+			css_rstat_cpu(next, cpu)->updated_pprev = pprev;
 	}
 
 	rstatc->updated_next = NULL;
+	rstatc->updated_pprev = NULL;
 
 	/* Push @root to the list first before pushing the children */
 	head = root;

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.43.0

