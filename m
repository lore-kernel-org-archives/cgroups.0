Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829468;
	b=iPYN1ZjRj3Kjup2Ry09KU79O7i8Ll0R21BxbEhYhewqGvRxGQidpEjubTrATx/UvjC68
	 c4GSMvNbtsq46qMGAJZzFJifnustta64mk8402sEDdA9qeB5lVTAemkEbFtEyeCFYZ6Mh
	 bj09NStjZqJTUt7cDSsk/NrD6127Fr4j9U8PfMy5QhAufC1VKStJIqDBFemutGnP7dYnz
	 HPbTR8eioc4gFeZHPBw4CkkKMJfm3E4WfqfmvVzY/VaCOa+8+BYGTB/kUlNxKhO/th9Uv
	 Zf/aBh4NDHsVU2Vz1tpomZvRMzc7zDxYS4PfefHP5W1tY/AOf7p8lNbH2ktQtXOe2Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829468;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=euNhXb42RMTTMPXpUukB7NHDF41OUnR5tf0Z+nQGWSo=;
	b=eCdDUSrtIMVtfTRkk21oCj7E6E2HSZIxye5foSnjlEeQ7mO8O7D973Aw18e82vFehEoi
	 UTuJBf6+wJg+joVY3BDqNiGjdO9YYWhKzGi/tl6c24kAnSxkRAxHuNIkGx5/kUjLwVsV8
	 e6Ix/jG8JmqehM7sYn07e/nzE6F1uKWFtfBrZS2UvEOaprMNxdu4NWnQtHreD+bfF0vOD
	 3SafD0N8OsVV7cdq6RW6aUH1amsWII7rmXyTDA2Ohip3QtyvxIx7u82RBMQy/kP9lPVE9
	 cfEKYqBtrjeWDQirjj6bGhgsmVgx1NZebMI5Epz/dV28pz926OHNMJDu+6LmGYhd6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HoyCfksU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EB4606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 15:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HoyCfksU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=euNhXb42RMTTMPXpUukB7NHDF41OUnR5tf0Z+nQGWSo=;
	b=HoyCfksUE0ZDcMrZZRwzelvSGN/nLVCpCAhkoMPkq1v2b3/8bP7jbbUknBeMoQqVmQFOfv
	h9mfi23r15dPAF6dilMiweBi3eur3eyGb9+rc5550EhNS6sakNzqeCpduheMkkER0JZc0L
	sZbYLeLYYa9RFQhLo/RMi110087jhCI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-601-LGvkc_xIN2qR4zmkBm-K6Q-1; Wed,
 9 Dec 2026 15:17:42 +0000
X-MC-Unique: LGvkc_xIN2qR4zmkBm-K6Q-1
X-Mimecast-MFC-AGG-ID: LGvkc_xIN2qR4zmkBm-K6Q_1796829461
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 22EA31830188;
	Wed,  9 Dec 2026 15:17:41 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0C6A91803A95;
	Wed,  9 Dec 2026 15:17:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 16:17:40 +0100 (CET)
Date: Wed, 9 Dec 2026 16:17:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Paul E. McKenney" <paulmck@kernel.org>, Tejun Heo <tj@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: [PATCH 2/3] change next_thread() to use
 list_next_entry_circular_rcu()
Message-ID: <axlxEDtIlsvFOxc9@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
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
In-Reply-To: <axlw_LXTGRZynZLK@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

next_thread(p) assumes that p->group_leader is always the first entry
on signal->thread_head. However, unless same_thread_group(current, p),
this is not true during mt-exec. Thus, even with sighand->siglock held,
while_each_thread()/for_other_threads() can loop forever: see commit
bcf94025ade6 ("signal: fix lockup in complete_signal() racing with mt exec").

The only problem is that list_next_entry_circular_rcu() expects
->thread_head to be non-empty, and as Nickolai Zeldovich pointed out,
this is not necessarily true in the cgroup code if "leader" is already
reaped. Change cgroup.c to use for_each_thread().

TODO: update the comments above while_each_thread/for_other_threads.
The former now has a single user, and should probably be killed.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/sched/signal.h | 10 +++++-----
 kernel/cgroup/cgroup.c       | 24 ++++++++++++------------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..2ba6d7668291 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -662,6 +662,11 @@ extern void flush_itimer_signals(void);
 
 extern bool current_is_single_threaded(void);
 
+static inline struct task_struct *next_thread(struct task_struct *p)
+{
+	return list_next_entry_circular_rcu(p, &p->signal->thread_head, thread_node);
+}
+
 /*
  * Without tasklist/siglock it is only rcu-safe if g can't exit/exec,
  * otherwise next_thread(t) will never reach g after list_del_rcu(g).
@@ -762,11 +767,6 @@ static inline struct task_struct *__next_thread(struct task_struct *p)
 					thread_node);
 }
 
-static inline struct task_struct *next_thread(struct task_struct *p)
-{
-	return __next_thread(p) ?: p->group_leader;
-}
-
 static inline int thread_group_empty(struct task_struct *p)
 {
 	return thread_group_leader(p) &&
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e9625c92c3b9..9f1e270849ef 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -3077,12 +3077,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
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
@@ -3105,12 +3105,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
 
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


