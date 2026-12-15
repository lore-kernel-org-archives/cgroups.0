Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368032;
	b=ds7fjb7LtH3+Ujwr51n5F6Wb1f6JDlt5RIWUdpF8AKqOuc4/4WiSoVY5HaBBSPrrqTRi
	 PaUfveYZ4i8VFt2C5da7vUqUOaTZpaAA475DBGm7MlWwjE+1culIPcCbd4BaotWZIM4Xs
	 q8bS+OWFRPhY4cWy9sfYFdjHkT9uk/rG3j5cIShFMNlxAPjhVxUc0qnPYSfSJT2CQzoE1
	 g2QGlgCSNGTtauX+/o8ly/X/5nkmvHUIVIIfD/Ra2HKxDleEx1mMG4HaJXC5AF9WMNbFT
	 zmWKcIVF8wKEeq3bCwfqcdZpnA65ts+V+UGH0IRlvA+K9xfovi1bQxj9qzdT4/0YVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gH6UsmHIL1onBLz7oc3UYw+O5QfXFow6u+ZKe95R6Ww=;
	b=rwoheItrHt+2fG22icsPEiAz37Kz+gB36M9du1yPe6GRbMkUrQlcOT8k6wULPFOBq9YP
	 x7h1nhqZ+jGebVp4KZceFnh3yfFNwBzFi18qlltwvwlqrD+EmXejWn7wZjr2suORHZ7vc
	 88TWAYn/Eo2aVFFVhsW5/IRysWRHtL7UpNi4a5pNA3GJ/cD4wRNj2WkOv4iVLC5G1V4yG
	 R+NlaJS7WGgb4q6ykXV9QW+zybIFvXfJqSv+Tw2PAQAbLeuqaAZtUpvnwEGkF76e6zr5e
	 zA2SFC1qg/iQ9piQyKn5+K2a6fhP8WXvvZGtYzksfDa9mf3axv5KhktSlbYjVLPMwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/zdxuoX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81488606A6B5;
	Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/zdxuoX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F3B1F01574;
	Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368032;
	bh=gH6UsmHIL1onBLz7oc3UYw+O5QfXFow6u+ZKe95R6Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y/zdxuoXQ/B7SbmMgAq4vwGZZZDaC7IRIf2MweJfOt2ERXBSz/BymU3hDdRrWpMzS
	 jxMY06Isu3I0aNTsPS8XKtDAZ2XW2CPIjoH3gwZqhlm+lUKAO6a4zt3mINJvTQl8dm
	 zx7/bypZ7fA5SMyF4wzPnq4bgWy5o/Ij9DaiNtndVlz3YkDXAZ4Tg2wrwIApD+b2n/
	 BtRaKK57srCwBDlhBDVB2AW/rek9g2XvFQRka4iHl6EL2VBD//CBPeTl8g1TR6zrZz
	 7BV429CMElDhXRzQ2xdiZl8l63E2kuHhYuckdSCNCA74FlDzVMF6ilKJtZZ+gQsaic
	 xOheqYOqXTCVQ==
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
Subject: [PATCH 09/13] cgroup: Check cgroup.procs write permission against the process's cgroup
Date: Tue, 15 Dec 2026 10:53:38 -1000
Message-ID: <20261215205342.1042564-10-tj@kernel.org>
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

A cgroup.procs write checks that the writer may migrate out of the source
cgroup, and it takes the source from the leader. For a process whose leader
was left behind exiting by an earlier migration, that is the cgroup the
process left and not the one it is being moved out of. Use the cgroup the
process belongs to. cgroup.threads writes keep checking against the task's
own cgroup.

In a threaded subtree, the process belongs to the thread root, so that is
now the source of a cgroup.procs write there and the writer needs access to
the thread root. Threads can still be moved inside a delegated part of a
threaded subtree through cgroup.threads. Document it.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 Documentation/admin-guide/cgroup-v2.rst | 5 +++++
 kernel/cgroup/cgroup.c                  | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..0c4f50e19aed 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -395,6 +395,11 @@ all the processes are considered to be in the threaded domain cgroup.
 processes in the subtree and is not readable in the subtree proper.
 However, "cgroup.procs" can be written to from anywhere in the subtree
 to migrate all threads of the matching process to the cgroup.
+As the process is in the threaded domain cgroup, that is the source
+cgroup of the migration no matter where its threads are in the subtree,
+and the writer needs write access to "cgroup.procs" of the threaded
+domain cgroup. Threads can be moved inside a delegated part of a
+threaded subtree through "cgroup.threads".
 
 Only threaded controllers can be enabled in a threaded subtree.  When
 a threaded controller is enabled inside a threaded subtree, it only
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 5e9bbde6c093..b17fd0dd13dd 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5953,9 +5953,12 @@ static ssize_t __cgroup_procs_write(struct kernfs_open_file *of, char *buf,
 	if (ret)
 		goto out_unlock;
 
-	/* find the source cgroup */
+	/* find the source cgroup, which is the process's for cgroup.procs */
 	spin_lock_irq(&css_set_lock);
-	src_cgrp = task_cgroup_from_root(task, &cgrp_dfl_root);
+	if (threadgroup)
+		src_cgrp = signal_css_set(task->signal)->dfl_cgrp;
+	else
+		src_cgrp = task_cgroup_from_root(task, &cgrp_dfl_root);
 	spin_unlock_irq(&css_set_lock);
 
 	/*
-- 
2.56.1

