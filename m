Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368024;
	b=tZlFFzqoCCheOxaNZurfgnpLqAsfOAZgIZ0lNI1NfFvSGWbDCQ4CyT5bf4KPEmehE65R
	 /904JKOPV4pHr2Ar1GB/ccAUgrdKTnaIOUHmZbq6pUdSqrMPTqmPWAGuBJypNaMRwgTc2
	 qk5EJGelS35uf2MiczM/Hvfl2d/sHx9bUWOWjD8pyKmmFIIPJJ54vtsgJ5v1isyHaRjwi
	 70hP0QkM92ptNUXgfzTyiy4JTtJlBMDGB3WTNt9Qzr9d/tcishQMZ04Y6TT2IqVJDc2BG
	 q9ttymw6dAWPAGnqdHtddbESksSEfBo9XbtqfuQPV8O14BuGOZNxSSkMYYyeTyotbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FH4UbBuTkbRu+RX9OGIWVPieGJJKRk8zBYbOzIPxkaA=;
	b=fEm9Dga3YSRaZ2+8MiDtg0Ti2EszlFhnICk+pxY6AehiFQZiVy80R41G6JOVKx5TJHnz
	 mpFnffQs6ujlEidkp4xny8znMQI+txrqC7Ag2bVdqyrrJkHsP3c5zYn3Ik3VSGbFePKpe
	 LHqnQl5Ce4VpM1WsuBKa+IM39NeE1pG3AzXQzQ47+dsAZNFNFCi64IlfG32hF12yH7S+M
	 x601pO5EVpLssru/8jpSA3hm4xBl2IXGh9IHWBwzs35DXPkGBvskzFitgGzfiL3OkuIh1
	 N/U9j7Loj35rfIKxZmui4o/+yLuTBDfkInoBniK+pr9giP1abvmwtbVhDA9x7yHKQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPkrGVRP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD27606A332;
	Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPkrGVRP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272471F01569;
	Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368024;
	bh=FH4UbBuTkbRu+RX9OGIWVPieGJJKRk8zBYbOzIPxkaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPkrGVRPJt0Ra3yoFdCZFHpfzaaSW9jcJme8dMoBfyjzD9X/Kopyqi5E1wPIXgelB
	 2BzcejpkDEe6ZFDOQQv0Vr6vjMDUB63JxD12FNEBHiEhli52hHNafUoUtz5p7KLWm1
	 8DDqY06Q5+hZihKPdEPAidN+Z+a8fqdK7rtSAossrObyKSqzTp2RPISAiOLeLkbHqf
	 ToWx4Nxh9Q2eV1/Ezd2Ul7LeM5jVT6KqU2xDUvhHPdDWVjRE0Ekp5iW+IEEZnJDLLX
	 cp4Lb7++8pYUbDP5BK3fLzY1aA6LueykGujR8hNW1YDba10ZMzxP8UWHMND4w6z7x5
	 k8LiE5/UZV7/A==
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
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 01/13] sched/signal: Add helpers for using signal_struct to refer to a process
Date: Tue, 15 Dec 2026 10:53:30 -1000
Message-ID: <20261215205342.1042564-2-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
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

v2: Use get_pid_task() in signal_get_leader() (Oleg).

Signed-off-by: Tejun Heo <tj@kernel.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/sched/signal.h | 19 +++++++++++++++++++
 kernel/fork.c                |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..8804580416ad 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -740,6 +740,25 @@ static inline int get_nr_threads(struct task_struct *task)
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
+	return get_pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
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

