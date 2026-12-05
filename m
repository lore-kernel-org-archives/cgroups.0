Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486383;
	b=dgLJV8Zmk2nw+mJBPSvXnA5Sk5L9EvWi3JR0UeSEV/jEj4jgrEBVIsTyN2Dd6KF0iqgk
	 PlWloFhPZoycylLsOuC8xbK5fu49UHVwIV8KjKaPava4E9315aDv3j6UcAYXFRQ/R8Jig
	 FR/dE3jhzoWzg4qdbd8G+hl7l0MwNhBTvGrpLu09WretfReJgH9yQPNcnJuBVfbXUzxxg
	 69uPFLZtxKhiJZry5+upL9j3PgK/uHqq9GuulzZveNANNg3ry9gSFgrFdN1WGOeleRmvb
	 zJgCYArx0L0sjT4EBretfXRrP3s//Vdl1ht3BB+WE26VAkJQLWqD1fdhAehmFlgRuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486383;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Yb9F2ZfnQS1MtzekUuaW4tEdg8DISywU0ZdWNOJLb/s=;
	b=uaHSG6wXPVqnxe2k3RV3TGdFkZgZXZLcItkYIJUWbW8pBtmPqnr/hbr4J7UrqjuISsLb
	 WUHORsNd8m3bYUpPansUB2X7IfXgoonCAwjbXEv/oeSa/jvqXMRMn6Q+Zn2H2K7VNQwCr
	 lWtdOS3NJzwk3SzbTr22A/YshI/JwV7Foh5htEHlj4Sup+6MT9/1hSgLBR/X/MpE2r8x2
	 UDMPG7p1TwL6qxRh0TsnObZOxRMStlAEWOiEbQoYeXF262a4OHxJZWk4IGsh3wMtSk9qJ
	 V1o8fauqwRSMb7LTbKyUlyLZPCFIEk2A0hndbwE1WGqKqHx/DIbup/kpAqOO8egT3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fWG6xPl/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7386A606A33A
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 15:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7386A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWG6xPl/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796486381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yb9F2ZfnQS1MtzekUuaW4tEdg8DISywU0ZdWNOJLb/s=;
	b=fWG6xPl/FCOGdtfhpK5REsl3dhs0kzbzkzelEOMYz7BFN+TaRX0BnYvZLIYFEUouVLcmvM
	3/XNYgX1jmf+VC/DKHNx/FwaBsxUH3Ham9fWIKtK0GKkUB7uggabu19R0nbwC6plGcMKjK
	wUXoRjIlkJNlIWe2NZ6zWAMYjbcZDqQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-609-vFC8RMKVNj-vqmcCOzutqA-1; Sat,
 5 Dec 2026 15:59:35 +0000
X-MC-Unique: vFC8RMKVNj-vqmcCOzutqA-1
X-Mimecast-MFC-AGG-ID: vFC8RMKVNj-vqmcCOzutqA_1796486371
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D3F4A1955D84;
	Sat,  5 Dec 2026 15:59:30 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8FCFE1954193;
	Sat,  5 Dec 2026 15:59:21 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:59:30 +0100 (CET)
Date: Sat, 5 Dec 2026 16:59:20 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axQ02FJTsnV-P6jA@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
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
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Not for inclusion yet. I need to recheck and write a better changelog.
Plus see TODO below. Just to get a review from sashiko at least ;)

The only problem is that list_next_entry_circular() expects
signal->thread_head to be not empty, and as Nickolai Zeldovich
pointed out this is not necessarily true in cgroup code if "leader"
was already reaped. So change cgroup.c to use for_each_thread().

TODO: we actually need an list_next_entry_circular_rcu() which we
don't have yet.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/sched/signal.h |  2 +-
 kernel/cgroup/cgroup.c       | 24 ++++++++++++------------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..85c71db615e3 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -764,7 +764,7 @@ static inline struct task_struct *__next_thread(struct task_struct *p)
 
 static inline struct task_struct *next_thread(struct task_struct *p)
 {
-	return __next_thread(p) ?: p->group_leader;
+	return list_next_entry_circular(p, &p->signal->thread_head, thread_node);
 }
 
 static inline int thread_group_empty(struct task_struct *p)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e72db99..640af2d4551d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
 	 * spin_lock_irq() implies RCU critical section here.
 	 */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_task(task, mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_task(task, mgctx);
+	} else {
+		cgroup_migrate_add_task(leader, mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	return cgroup_migrate_execute(mgctx);
@@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
 
 	/* look up all src csets */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
+	} else {
+		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	/* prepare dst csets and commit */
-- 
2.55.0


