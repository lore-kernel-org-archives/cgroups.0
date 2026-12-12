Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039030;
	b=I1xZyeVj65eDxCV1s7WodGy2+06EOGUCDwGLp5hC68aL9vZySl0md4evASLm71f72ycg
	 d2w+Mn5MMrs5wAbFb+14KYZYcifVRKvWEEnLLnIKI4hqfwjqhzpmYo/ZnvAOedc/HoR+u
	 aIYKPQwpsIQ0LJdnGiaLYGxy2VZ/Bv3tlWMxfUwZRtVoVX4RbvWVGpXHQcMvudAb9A6uB
	 dM6H1TLq/t1YVCpx8XGI+Y+C7J51vJMTf5k2bGRkNs/kK0recS86fyWuMLlkIpJs0TvHM
	 tb4ytRFaIScIna4umaoJD88bDHxXO/XOgFD7iHI2YIJKhsthDEPiWuu0T0xbNIzHmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0MlSY8AitEN0INi7mF9BVXJ7U2cgKTJRradDsBRklY=;
	b=TO6z05S+FiUE5o7a3Obf1Ctj5knyQ7dz1Kw2R++NMoNSumUCygKESjUfWnqxsBaqjGuM
	 7LdAmCoLqpd+Cbw8l/SUH4Q7fuWSy1wia//h5Tclkx9zK3LJMDsFoHqz6vLFwU4+aOn+Y
	 NAZCFGSdmMBTK5Lrb7wFpIXm+Lk4ZBL7UTHker/XP45mvet6XhKf84DgXEWJCJ+aYgbVm
	 wEy7H0W9IlKwmhv73mWGK2G0GkC4L2DALYmz75AJJXSDU62FPSw2gR4C43WjojcL5CVCt
	 1fTuZjDZ60jxcxOY3HvAbfSpV3Fw4DVoM6BMqE4N7J38pLrFDc6/jATA8F0M6teC5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeUAbC8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14400606A325;
	Sat, 12 Dec 2026 01:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeUAbC8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5F41F01562;
	Sat, 12 Dec 2026 01:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039029;
	bh=/0MlSY8AitEN0INi7mF9BVXJ7U2cgKTJRradDsBRklY=;
	h=From:To:Cc:Subject:Date;
	b=JeUAbC8zK4HAc2DVUFo8ubPOnem79tOpsU6UvzPKQeffhnulgDkEbBhmtBP4zBJDB
	 QxwYJeFaHfTdSK92d7SoX1z812xF67Td1GTpF4NKMnbYnzQ4OH6mVvZyLlDaNi+9Xw
	 W5A+WXlZZunDIGOlekBbFB6eoPvGBIwg0l+mpTHhLgfQHudSUrU+yDxCWWGq4gSy+o
	 3wUQAkJfDmhYlI4NqfC5gw5s6CvAcsYJLj0QV/2MJUAuqsgyh+4xWixkE7KeEewJ39
	 0bVtxzWySpdMfqJtn0ck/+VS4lwIjvZPQXZ8fjkL9g2prPaMf+c3Q+LHTjdc0HALx1
	 p1Yp0IfeWBPEg==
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
Subject: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Fri, 11 Dec 2026 15:30:15 -1000
Message-ID: <20261212013028.2105011-1-tj@kernel.org>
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

Based on cgroup/for-7.5 (c7a6a40f0714) and "cgroup: Don't miss migrated
tasks in task walks" [2] with its two follow-up patches.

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

 git://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git cgroup-process-membership

diffstat follows. Thanks.

 Documentation/admin-guide/cgroup-v2.rst                |   9 +
 fs/proc/base.c                                         |   2 +-
 include/linux/cgroup-defs.h                            |  11 +-
 include/linux/cgroup.h                                 | 112 +++++-
 include/linux/sched/signal.h                           |  34 ++
 kernel/bpf/helpers.c                                   |  22 ++
 kernel/bpf/task_iter.c                                 |  58 ++-
 kernel/bpf/verifier.c                                  |  35 +-
 kernel/cgroup/cgroup-internal.h                        |   5 +-
 kernel/cgroup/cgroup.c                                 | 700 +++++++++++++++++++++++--------------
 kernel/cgroup/debug.c                                  |  14 +-
 kernel/fork.c                                          |   4 +-
 mm/memcontrol.c                                        |  32 +-
 tools/testing/selftests/bpf/bpf_experimental.h         |   7 +
 tools/testing/selftests/bpf/progs/iters_css_task.c     |  41 ++-
 tools/testing/selftests/bpf/progs/iters_task_failure.c |  22 +-
 16 files changed, 790 insertions(+), 318 deletions(-)

--
tejun

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/
[2] https://lore.kernel.org/r/20261209221939.1602535-1-tj@kernel.org
