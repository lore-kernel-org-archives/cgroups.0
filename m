Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039039;
	b=MOxgH8ZifRA9OSvKMX2XaIYbxCZdZYgL4btkOatS+jNsrN/4VD6SiLQ4iAolLiwjzSfz
	 LSQlH/N6LTwbHOPpEorOM/C0us5fBKFVRatPKKOUk8wuGzyO/2Rk5HlZeWY4drFhONkZr
	 xIjLNzIi/ddl83cYGHEc38VLRQSeJLSTYIQH5qMcIkt7zLI8ds0DqVaakirhW9q23ECIQ
	 IdEBNHQr5C5jgX9HhBoEsr5vQcSyXtzj1wqvf9t6TI16YXIeK67gwlelc+uMS6KGDfM+5
	 RRwsdRWYPXgD4fMUfOArNaaVVCXLfZ7znz6V7IQvoJxtU7t+qwnDihMMRwT1h9u4C7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uTOzzFFYiOD2dJ+8rdsrHxrYZQHqbw3aVB4H/NxZ2pQ=;
	b=yyojxvGBlAZ5WcxYjVPZ7P0p3xrsB/9E5j6AH+OKz8Cy5bdIS6HsMKRm+irr4y/q+K8L
	 3bVXes5WEtYTIGTojddXZYlExwcQAroU+OYMI4GcO5GEGNYMEsbunfF/RXDYSshD1kGUC
	 0tYj32rVof30W+4g0UMIOXfi71s3JPJOZHVzlfL7CsSN/1DmKa+G5pJt1Uae4i1rRrqJY
	 O1fvG5iZOODykNMDpYEVs7nFOxQqB1pKj78LIBzXdwzSdJ6bgYrspqVtPRBB9n3Cjc1Zl
	 txLbLUf9Y1Fimx08B7c8YdIb6BeMmXA9KoBtS7AIwC+EIBOuZV1KCUiLGgIfe2EvGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOXusngN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FC4606A335;
	Sat, 12 Dec 2026 01:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOXusngN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8B71F01566;
	Sat, 12 Dec 2026 01:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039038;
	bh=uTOzzFFYiOD2dJ+8rdsrHxrYZQHqbw3aVB4H/NxZ2pQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kOXusngNcS9slSfg6LW+IBai1sq2ory9WcQdjl4CGC7lGaTsvtdv2NzBqT+IcSXyQ
	 e83sIKP2jarE54vVHLupV9YZZzwyIIlXJH3LU/b7e6xP2NXSXq5Td0+xsWaTRXS3/n
	 aXUO080z9ZHfMo68tQSzyQMUKPRacuH2Jwi2jAq9A3TK9JiKTg4ivXxYfM/PnE6ZwU
	 sfpBvQ7mBerR7+gAihS/6AO9tzia1SRMWcxd6McdUWN9XAU2zo2WC8Wqi3klou93Cd
	 BFlx50HRkZ/0X9ww0AaRvLM+wyXCojH8Srp4fZWcDaOQfRi03TII5IU+IlktiOKdDC
	 jmGiXXLx/S/xA==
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
Subject: [PATCH 09/13] cgroup: Check cgroup.procs write permission against the process's cgroup
Date: Fri, 11 Dec 2026 15:30:24 -1000
Message-ID: <20261212013028.2105011-10-tj@kernel.org>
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

