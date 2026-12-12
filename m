Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039031;
	b=Bx3W/haQ6RnIISFxNeIjHzp/4ImmuzN0W3rN1t5H+iFB44l2T+G7QpVeKTh6dOgJpaIG
	 tCUnAmpmeo+TFV42WpPfETmnQPoppJelSR4xRWMDmFguC9Ds+08s83Nj0KKeqxspGMmLb
	 YwqkkyCXZdD0IYwxduPTUlmx7GZdNEGuyawQi1fiH4Pvqwpf/0TT93VFGYWGLIrDbiZ2e
	 GVq66WthwJc6U78Swxvct7kmjtejOexmL85nW/UjvDW/if0phzIdQp3cXkEFzOHIxbJsh
	 g83NLJiT4d4mccbXUz2dKlWpuJMner3DWylHj74va4nUw8doCsfaZPl152R15ZilElg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IbCjEsshtB0hSZgKOqpTkI0OPFtOA7Lvp1FQ7VNsoUQ=;
	b=L4swykMF6vqrPsXgkb2l75wEkz9lGVXeOZoVe+/cyo7NCmwyrswwKJ2UEp7KI7c0ndKQ
	 1VOGknfqhvuhBcAzT4PzZvCJyNBTFTV4TvKM+g5o6aLkP1OqpNrwtkN4YoVx9KdI67rTQ
	 CDNc3jom1Y/LKkOpjWaJ++8CtTscRkwJxe5wYPb3RM+yk8qsTC43yYZU1LnjYHwzl2Vfv
	 c160UKDRJRbY7p47rUrC8HhEcgunMH909u89KY8vI13f6kN4CMGOIbeSEHXqR5LLTL2VF
	 tkyOklaGTHVA7rbisptE/nwv97mDCtfsRhCxc0ujv42r1d76G9W3VYHCABK6iSd+F+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMABtrDx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2581606A685;
	Sat, 12 Dec 2026 01:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMABtrDx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2151F00936;
	Sat, 12 Dec 2026 01:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039030;
	bh=IbCjEsshtB0hSZgKOqpTkI0OPFtOA7Lvp1FQ7VNsoUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMABtrDxFfCD7RD38HWNQ6KR8UzLWdfKfXD2E4Bgk2fF3iH1mDjUBLoMCXRa3Vu2b
	 bDZW7BZsgeckha2oDv2PX9X3DrekMZcY2PjbeN2ci3BztyGSbBROGoqdtN0EjbKv9h
	 wMOrjYQAlPOU/EiJdU6QE4Nq+HMcKkhzxEYUT8Z8XueRkQDc9Ccm/6ecLSgLondQAg
	 e/pCeWzQ3GqcH/EQqYVHyUvI7yJFza23X8UEHUJ8SC9LtSVU1ChCirQkFqIKJdE6sF
	 FpV93QQohLnFhyJJoovUiGqEdILmK1FEtPMyJWETo7m0aCtT6w4DPhwWrLdPSBbknh
	 Mp5ONQxKV85aA==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 01/13] sched/signal: Add helpers for using signal_struct to refer to a process
Date: Fri, 11 Dec 2026 15:30:16 -1000
Message-ID: <20261212013028.2105011-2-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

signal_struct is shared by all threads of a process and lasts as long as the
thread group does, but nothing uses it to refer to a process. Only the tasks
of the thread group hold references on it, put_signal_struct() is static to
fork.c, and there is no way to get from one to the leader.

cgroup is going to track which cgroup a process is in through its
signal_struct and walk the processes of a cgroup through them. Prepare for
it by adding the helpers it needs.

- get_signal_struct() and put_signal_struct(), now available outside fork.c,
  to pin the signal_struct a walk is at.

- signal_get_leader() for the leader with a reference, or NULL if it was
  reaped.

Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/sched/signal.h | 25 +++++++++++++++++++++++++
 kernel/fork.c                |  2 +-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..612be9ebd1b5 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -740,6 +740,31 @@ static inline int get_nr_threads(struct task_struct *task)
 	return task->signal->nr_threads;
 }
 
+/*
+ * A signal_struct can stand for its process. It is shared by all threads of the
+ * process and lasts at least as long as the thread group does.
+ */
+void put_signal_struct(struct signal_struct *sig);
+
+/* the caller must know that @sig has a reference, e.g. from one of its tasks */
+static inline struct signal_struct *get_signal_struct(struct signal_struct *sig)
+{
+	refcount_inc(&sig->sigcnt);
+	return sig;
+}
+
+/* return @sig's leader with a reference, or NULL if it was reaped */
+static inline struct task_struct *signal_get_leader(struct signal_struct *sig)
+{
+	struct task_struct *leader;
+
+	guard(rcu)();
+	leader = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
+	if (leader)
+		get_task_struct(leader);
+	return leader;
+}
+
 static inline bool thread_group_leader(struct task_struct *p)
 {
 	return p->exit_signal >= 0;
diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..674eaa56caf6 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -773,7 +773,7 @@ static inline void free_signal_struct(struct signal_struct *sig)
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+void put_signal_struct(struct signal_struct *sig)
 {
 	if (refcount_dec_and_test(&sig->sigcnt))
 		free_signal_struct(sig);
-- 
2.56.1

