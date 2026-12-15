Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368023;
	b=0R3iGj3Qcbhl9ghAzvTWb1TBRPsXSRq07LdjDIoGvOsTcihBh99GXIdPMTU/5bd3zOzy
	 cqpHaRlIq7kGEOPjhumnfNnemi9PqXo6H9JDdP50mm3rbkWxY8L+8vyTep2F3MOR4gMEI
	 61W6TEEG/rlVpXRHQfQ8DxW9x1ZkDddFYToyW8VhCwtieMYk+uop0wkaSzy3X4N/GsmSa
	 hGxOnDM12Cvp2OaqKsI8QRiKr6kjhGeM29scvJxdSyOCeKdCfxuED8vUJx0/1FtE71RDi
	 8TrbOjZojzuKYC9bWsslen7cdKl9d3aV9arI78xjmArlJTscveQkXidmXpq75liXtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Th10ev/g0+tZgeEaozSkD98T3sU2jnHy8/A3gDiYQI=;
	b=YKrYQWO02itIPu050jzJ3UuwDo1XDFynD6VtNba1HpJPPzpEmizTP8CXIVoO+gjQrf9r
	 1idodVyXFFPMPofL113smAibrKB091CetKTjfoDc0rLoYwwyNQ1VOOBMLI8aj4lCx7lG+
	 QOKi+74hniOd/moJkDmhIjw29L/1oV3tSYkqFz6CDF44GKHoPgY0hQx47fxHc7JxNjtij
	 q5/YJphalzZu19xoqxb5a7ahapLEumpMdzmFZFtJqJF6smdpOVmpE4PS0J5N5e2Pyjj71
	 1cz2nj3SZkGf2P0N/aRxznyyvtUFEvPMGQbpT/+sUv8bJmGJXvkw8cwSsdRPrO48mcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieHIwqXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E238606A322;
	Tue, 15 Dec 2026 20:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieHIwqXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2781F1F00936;
	Tue, 15 Dec 2026 20:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368023;
	bh=5Th10ev/g0+tZgeEaozSkD98T3sU2jnHy8/A3gDiYQI=;
	h=From:To:Cc:Subject:Date;
	b=ieHIwqXiU/0OFGj9RsqQlCG3L4XuFumlrhNPmH7dqsLg1IJILulOf+iWGzWrxVBPk
	 jPZWbdqBurpscVGnOzouqfvcVmfU5aM7s6nXL4EJvQqIAytfgbuMscZvx0VnBDo/pt
	 5pBvZrS6flhVbxA0+NHC3j3Qu1DQMXyYuTbglZMZfmoy43VIivxJMBzS8vnadlotBE
	 OiTm+A8fAAaEN1kK0/v1JgLUOBZ0ftCT3zqi8prdE1JQH3W5dt5BLg0FY0gcRp/s4F
	 oKDf0ffmU33pnBRhwYOQqjfZXXZZAGbcH2EZwPu9ywd+NzpxwjJbYyBoy6Khr6wf2L
	 Ze9q+qt0oafVQ==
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
Subject: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Tue, 15 Dec 2026 10:53:29 -1000
Message-ID: <20261215205342.1042564-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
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

v2 (review fixes, prerequisite applied):
- Use get_pid_task() in signal_get_leader() (#1, Oleg).
- Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
- Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
  which isn't the leader (#10).
- Mark the css_task flags precise in the verifier so that state pruning
  can't skip the check (#12).
- "cgroup: Don't miss migrated tasks in task walks" and its follow-up
  patches are applied, so the patchset is based on cgroup/for-7.5 alone.

v1: https://lore.kernel.org/r/20261212013028.2105011-1-tj@kernel.org

cgroup tracks membership per task, and that is what controllers work with
as resources are consumed by threads. What users see is processes:
cgroup.procs lists and moves them, /proc/PID/cgroup reports where one is
and the memcg OOM killer picks one to kill. cgroup has nothing which stands
for a process, so it uses the thread group leader in its place. A process
is in the cgroup which its leader is in, and a walk over the processes of a
cgroup is a walk over the leaders.

This breaks down when the leader exits while other threads live on. An
exiting task is not migrated, so a cgroup.procs write or a
cgroup.subtree_control change moves the live threads and leaves the leader
behind. From then on, the process is reported where its leader was left and
not where it runs. cgroup.procs of the cgroup it runs in doesn't list it,
and a memcg OOM there can't find it while one in the cgroup it left can
pick it. Zhan Xusheng reported this and posted a series which made the
leader walk visit such a process through one of its live threads [1].

This patchset gives the process a membership of its own instead. A
task_struct can't stand for a process, as the leader can exit early and is
replaced on exec from another thread. signal_struct can. All threads of a
process share one and it lasts as long as the thread group does. It is
linked to a css_set, the domain css_set of the process's live tasks, and
follows them when they are migrated. Tasks keep their own css_sets and
nothing changes for controllers. The process membership is a layer in
cgroup core which matches what users see to what controllers work with.

css_proc_iter walks the processes of a css through that membership, and
everything which walked leaders is converted to it:

- cgroup.procs lists a process in the cgroup it belongs to, and a write to
  it checks permission against that cgroup.

- /proc/PID/cgroup shows the cgroups of the process.
  /proc/PID/task/TID/cgroup keeps showing those of the task.

- The memcg OOM killer scans the processes which belong to the memcg.

- BPF programs get the css_proc iterator. The css_task iterator stops
  taking CSS_TASK_ITER_PROCS and a program which passes it is rejected by
  the verifier with a message which points to css_proc.

With the leader walks gone, CSS_TASK_ITER_PROCS and css_set->dying_tasks,
which only existed to keep a dead leader visible to them, are removed.

Nothing changes for a process with a live leader outside of threaded
subtrees. In a threaded subtree, a process belongs to the thread root no
matter where its leader is, and the files above now say so.

Based on cgroup/for-7.5 (ccc2e4547ca5).

This patchset contains the following 13 patches.

 0001 sched/signal: Add helpers for using signal_struct to refer to a process
 0002 cgroup: Use signal_struct to track which css_set a process belongs to
 0003 cgroup: Resolve the position of css_task_iter when it is consumed
 0004 cgroup: Add css_task_iter_clear_cur_cset()
 0005 cgroup: Move the css_set iteration state of css_task_iter into its own struct
 0006 cgroup: Factor css_set iteration out of css_task_iter
 0007 cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
 0008 cgroup: Add css_proc_iter and list cgroup.procs through it
 0009 cgroup: Check cgroup.procs write permission against the process's cgroup
 0010 cgroup: Show the cgroups of the process in /proc/PID/cgroup
 0011 mm/memcontrol: Walk processes with css_proc_iter in OOM scans
 0012 bpf: Add the css_proc iterator and drop CSS_TASK_ITER_PROCS from css_task
 0013 cgroup: Remove CSS_TASK_ITER_PROCS and css_set->dying_tasks

The patches are organized as follows:

- 0001-0002 add the process membership.

- 0003-0007 prepare css_task_iter so that the walk over css_sets can be
  shared with a second iterator.

- 0008 adds css_proc_iter and converts cgroup.procs.

- 0009-0012 convert the other users.

- 0013 removes the leader walk.

The patchset is also available in the following git branch:

 git://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git cgroup-process-membership-v2

diffstat follows. Thanks.

 Documentation/admin-guide/cgroup-v2.rst                |   9 +
 fs/proc/base.c                                         |   2 +-
 include/linux/cgroup-defs.h                            |  11 +-
 include/linux/cgroup.h                                 | 113 +++++-
 include/linux/sched/signal.h                           |  28 ++
 init/init_task.c                                       |   3 -
 kernel/bpf/helpers.c                                   |  22 ++
 kernel/bpf/task_iter.c                                 |  58 ++-
 kernel/bpf/verifier.c                                  |  48 ++-
 kernel/cgroup/cgroup-internal.h                        |   5 +-
 kernel/cgroup/cgroup.c                                 | 703 +++++++++++++++++++++++-------------
 kernel/cgroup/debug.c                                  |  14 +-
 kernel/fork.c                                          |   7 +-
 mm/memcontrol.c                                        |  32 +-
 tools/testing/selftests/bpf/bpf_experimental.h         |   7 +
 tools/testing/selftests/bpf/progs/iters_css_task.c     |  41 ++-
 tools/testing/selftests/bpf/progs/iters_task_failure.c |  22 +-
 17 files changed, 799 insertions(+), 326 deletions(-)

--
tejun

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/
