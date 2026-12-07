Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654644;
	b=HxWhDTv0k54BfhS3VSI8SR5jdRE0oNmHL/jIfLn6ozW1ZgE6cc3e+QLK5btAeuZDLZhS
	 Ugj+eeN2AW7kbWJumDAS1vyzqEW+BEQObEmGDnURnZ+ZxQXXMBXHUJW4nrwnzhUs06TpH
	 jSG/FBqf2JHGmLvUZ7YqosgbmB/ru4oK/Di6fYNsHWQ/ZZWgyDBtp6X6sfdDQT7OEc1gm
	 lziYaYSKvMMe6dM2OY0soyUWvYNhYBRVFlqbK/WefKbkXkScXh34ku2ixKufTmebzvyBh
	 TbxaVewUq5t+bxR7/3oUMvvt2tp7XfZiWkc9X7TwQ8WnSwJyWjoRb5P9nhv0JNYvedA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654644;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bDzpw0fDC0EYKP87h7APNZuGxIuvVHdPTCUfM9wOouU=;
	b=Jgn3bOYTkYNJU0uW4aP6zLCVxhJDGCryo4KIcHhVqeLsVRsqzrTiNJgwidxj04Ay2F8A
	 WmMEWkP4QlBGgZSDVv/YPb2xPScv9Ry20p9Mc583keAddlRu8yQ1r0sm56u16COlOCaYw
	 sVz+akDHYs49LJ7Y9LFolqeDiJllhH3tKc7fUOcPk6Wl4WBn1W85/i67Cc+ArX8lBFX3K
	 8n+/IvQHcOG829pGEctpYz26MzpNaBgsLlWlHWCGHb0s9K8GUSgGk9vyl2uN59IyznPZt
	 6P/84kRAQAOmU6i0HDNGy4TnIdi6VOnW7B3jpEg8gOnoYsLMSfEA+15wyroFQLFsxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PULe4+NN;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47535606A31F;
	Mon,  7 Dec 2026 14:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47535606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PULe4+NN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bDzpw0fDC0EYKP87h7APNZuGxIuvVHdPTCUfM9wOouU=;
  b=PULe4+NNI4traoubKpahK+IY3dIH3iIKd2QniNxZBVHfxM5dO6RIDaL4
   lMrYNBLnOfZtD47LFmBarE03Gww9JJLDLzOSsiNY7Qlau00ostEa20aL1
   MMwUY4ILlPh7FzqfYwu+YIGVYgSMB1vj/9DSBGZR5QEy+aMk5oLaaZoj9
   o=;
X-CSE-ConnectionGUID: cGPp2uO4TNm5f86Tegn+Yw==
X-CSE-MsgGUID: tGofpKYHQaaW7+EumX8LRg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,84,1794870000"; 
   d="scan'208";a="309302843"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:43:54 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: mumumu0722@gmail.com,
	Juri Lelli <juri.lelli@redhat.com>,
	Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: RT/DL tasks in isolated cpuset partitions
Date: Mon,  7 Dec 2026 15:43:47 +0100
Message-Id: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

Hello,

While testing RT and deadline tasks with cgroup v2 cpuset partitions, I
noticed two things about isolated partitions and wanted to check my
understanding of how they work.

First, with deadline admission control enabled, no deadline task can be
created in an isolated partition once there are two isolated partitions
(or an isolated partition and isolcpus=). All the isolated CPUs are
attached to def_root_domain, and __sched_setscheduler() requires the
affinity of a deadline task to cover the whole root domain. Since a task
in an isolated partition can only have the CPUs of its own partition in
its affinity, sched_setattr() fails. For example, with partitions A {1}
and B {3} both isolated, a deadline task can be created in neither A nor B,
while it works in both if B is changed to a "root" partition. A user
reported the same affinity issue with isolcpus= and a smaller cpuset [1].

I am not sure if this is intended. Perhaps, it may be a side effect of all
the isolated CPUs sharing def_root_domain. One possible solution would be two
have a separate root domain for each isolated partition, although I am not
planning to work on this right now.

Second, the cgroup-v2 documentation describes isolated partitions as
"without any load balancing from the scheduler". I saw RT tasks move
between CPUs in an isolated partition. My understanding is that the
documentation is referring to sched-domain load balancing for a
fair-task, and that RT and deadline tasks can move within the partition
via push/pull if their affinity allows it. Is my understanding
correct? 

It might be worth clarifying these points in the documentation? I have
included a draft patch below and would appreciate any feedback.

[1] https://lore.kernel.org/all/ceba9f1b-0694-44ec-bdc9-a443d2127102@gmail.com/

Thank you,
Keisuke

-- >8 --
Subject: [PATCH] docs: Clarify RT/DL behavior with isolated cpuset partitions

The cgroup-v2 document says that the CPUs in an isolated partition are
without any load balancing from the scheduler. However, this is only
true for fair tasks; RT tasks are still moved among the CPUs of the
partition.

The deadline document suggests using a restricted root domain to pin a
deadline task, but does not mention that isolated partitions cannot be
used for it. All the isolated CPUs belong to def_root_domain, so the
affinity of a deadline task needs to include all of them. With two
isolated partitions, no deadline task can be created in them.

Update both documents.

Link: https://lore.kernel.org/all/ceba9f1b-0694-44ec-bdc9-a443d2127102@gmail.com/
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 Documentation/admin-guide/cgroup-v2.rst    | 10 ++++++----
 Documentation/scheduler/sched-deadline.rst |  7 +++++++
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 9e3c67b02ae2..2db3ba996821 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2767,10 +2767,12 @@ Cpuset Interface Files
 	determined by the value of its "cpuset.cpus.exclusive.effective".
 
 	When set to "isolated", the CPUs in that partition will be in
-	an isolated state without any load balancing from the scheduler
-	and excluded from the unbound workqueues.  Tasks placed in such
-	a partition with multiple CPUs should be carefully distributed
-	and bound to each of the individual CPUs for optimal performance.
+	an isolated state without load balancing of fair tasks from the
+	scheduler and excluded from the unbound workqueues.  Real-time
+	tasks are still moved among the CPUs of the partition.  Tasks
+	placed in such a partition with multiple CPUs should be carefully
+	distributed and bound to each of the individual CPUs for optimal
+	performance.
 
 	A partition root ("root" or "isolated") can be in one of the
 	two possible states - valid or invalid.  An invalid partition
diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/scheduler/sched-deadline.rst
index 9019b66f6a5b..493dbf6db5d2 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -722,6 +722,13 @@ Deadline Task Scheduling
    echo $$ > deadline_group/cgroup.procs
    chrt --sched-runtime 100000 --sched-period 200000 --deadline 0 yes > /dev/null
 
+ To pin a deadline task to a CPU, do not use isolated partitions. Since all the
+ isolated CPUs belong to the same default root domain (def_root_domain), the
+ affinity of a deadline task needs to include all the isolated CPUs. In
+ addition, if two isolated partitions are created, no deadline task can be
+ created in them, because the affinity of a task in a partition cannot include
+ the CPUs of the other partition.
+
 6. Future plans
 ===============
 
-- 
2.34.1

