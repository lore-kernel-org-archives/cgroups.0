Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872684;
	b=FqqmR9Eepf8gzb4LHklwYp3D1OmpfyUqq6jfrw/hGJT/PWr3seYJq/8+xvipICVDGISo
	 5BxMJSZl2HIOBsIIDSyQUPNRY2zXSHw38sDgCt0ri/BqrVMkqHfhyLn7YQZc5V4NUtABV
	 kUjw/qY7vJzxyqHWm/pnqLB33txvXn9UlT1A51ggA8uBP626zUuqHfyZxBJLBC9J5QVY8
	 quTaG+aAk/sc3fp41MLX8F9Hc/2RP3VaSvgs6KHJKQ2Y6UlkUfRYyYZoYrAUrfX05F1aN
	 C8qSA+v5uqwwejFW9BMqqYw4HEBcwkCtq8dNql799UBgPQ4ZNINmg9Rq7n5qJsIi85w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872684;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=6qATK60myHHc3vneOTEkJr/3LtzIAXZwNVKoONE3JHw=;
	b=zIz9d3yKO7OAzW/7MudDWNY7ChJqIBYeZWzgQz71/X7Bp2UWzzdeJH/pax75o8SVyM2I
	 C87mPE3oDjV0ZnZY3uptAN0YSR9ZoHcUPtImYvhcSFfhsm98KNY3rWDAr73wdLffpsBcP
	 2kfDMAHu6hILm+3mwoSXxLzsZlM3UN73TApnQkcHQhGQoJFwhwKRH8DTIovMPwNDxQuQ/
	 21PbVeKIlEZf0t8800qp/OYRjGfOosB5G/Z8vqjC0VzLoBzLSf7o76/6wJUL4/QhaxRRU
	 dOpZCqG8VNGrABc5dyVtMbkaGI0BeZW5mzHjIYOzmUAjGg+JFoA03ynQkEJ9dxgFnng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4LyY4d7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3E8606A31A;
	Mon, 21 Dec 2026 17:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4LyY4d7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959381F000D9;
	Mon, 21 Dec 2026 17:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872683;
	bh=6qATK60myHHc3vneOTEkJr/3LtzIAXZwNVKoONE3JHw=;
	h=Date:From:To:Cc:Subject;
	b=M4LyY4d7KUfgz17cjZjVghRiB9+Drqhjnl484fPskq5ZUaLfjI8d1GXKRnqPm6XCb
	 7OYPl1YCqV7AU1niL92aPsHtS5eW4DODwKJymX6iL2bTlFbsdaOLCZWM55n+z1JEpL
	 399rOwhSPFYZhwj2iufDGMpOgpJP4tNQdyssJPSnnNxihtI4IgxBTYFDZ/2EUOPE5m
	 rczHkpLxNgYrzmiikRa6nCaxuoqIoIfIzzekHHjGKfa1/ACriB8h6Y8wOPXP8I+Gbp
	 krq66ZCy07myprpFGslGgqYSVeAnbwO1GhiozhW/DUKgdqKSgiwOe1hjllI/jBHtI+
	 3PyrrcM42OLrA==
Date: Mon, 21 Dec 2026 07:04:42 -1000
Message-ID: <886b967c634dbb771827a55f888b5ef1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>,
 Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] cgroup: Changes for v7.5
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

Hello,

Two merge notes, both from 79922ba71c83 ("selftests/cgroup: convert
cg_read_*long*() helpers to s64") renaming the cgroup selftest read helpers.
Mark Brown reported both from linux-next:

  https://lore.kernel.org/r/axGxY7Wv_pyYykjS@sirena.org.uk
  https://lore.kernel.org/r/ayAoMsUpNdgoESEg@sirena.org.uk

- The pull merges cleanly into your tree, but the cgroup selftests stop
  building. 679e72028033 ("selftests/cgroup: test the oom killer with a
  vfork() child"), which you already pulled from vfs, calls a helper by its
  old name. The merge needs the following fixup:

  --- a/tools/testing/selftests/cgroup/test_memcontrol.c
  +++ b/tools/testing/selftests/cgroup/test_memcontrol.c
  @@ -1978,7 +1978,7 @@ static int test_memcg_oom_group_spawn(const char *root)
   		goto cleanup;

   	/* The kill of the child is counted where the child was. */
  -	if (cg_read_key_long(outside, "memory.events", "oom_kill ") != 0)
  +	if (cg_read_key_s64(outside, "memory.events", "oom_kill ") != 0)
   		goto cleanup;

   	ret = KSFT_PASS;

- The same file conflicts with two commits in mm-stable, which isn't pulled
  yet: 0e9c67f65e61 ("selftests: cgroup: fix unsigned comparison in the 50M
  charge checks") and e7d46072537e ("selftests: cgroup: check the initial
  memory.current read in tcp_client()"). The resolution keeps the new
  helper name and takes mm's changes with the cast as s64. In
  alloc_anon_50M_check() and alloc_pagecache_50M_check():

  	current = cg_read_s64(cgroup, "memory.current");
  	if (current < (s64)size)
  		goto cleanup;

  and in tcp_client():

  	allocated = cg_read_s64(cgroup, "memory.current");
  	if (allocated < 0)
  		return KSFT_FAIL;

The following changes since commit 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe:

  cgroup/freezer: test the freeze trap bit under siglock (2026-12-08 07:02:23 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.5

for you to fetch changes up to 8f376cb673ffc53e79488a83c83e15f3c505b9e9:

  samples/cgroup: fix iterating over inotify events (2026-12-15 12:10:42 -1000)

----------------------------------------------------------------
cgroup: Changes for v7.5

The branch merged v7.4-rc1 once and for-7.4-fixes twice for dependencies.
All of that is in v7.4.

- A walk over a cgroup's tasks, such as a read of cgroup.procs, could miss a
  task when a concurrent migration moved it backward in the walk order.
  Migrations now always move tasks forward, with supporting changes to the
  css_set hash table and the freezer.

- cpuset: the boot CPU can no longer be isolated through isolcpus=domain, a
  sched/isolation change, or an isolated partition, as that could panic at
  boot and break suspend.

- cpuset: an isolated partition could stay invalid after a housekeeping CPU
  was freed up. CPU list updates and sched domain rebuilds scale better with
  many siblings and partitions.

- Selftests and samples: the selftest read helpers return 64-bit values, new
  tests for two v7.4 fixes, false failure fixes, and an inotify event loop
  fix in the memcg event listener sample.

----------------------------------------------------------------
Chuyi Zhou (6):
      cgroup/cpuset: Skip the sched domain attribute allocation on v2
      cgroup/cpuset: Check v2 partition overlap in a single pass
      cgroup/cpuset: Drop cpusets_overlap()
      cgroup/cpuset: Skip sibling checks for v2 members without exclusive CPUs
      cgroup/cpuset: Separate v1 and v2 sibling exclusivity checks
      cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask

Fuad Tabba (1):
      selftests/cgroup: Make the object directory an order-only prerequisite

Jin Huang (1):
      samples/cgroup: fix iterating over inotify events

Kanishk Singh (1):
      selftests/cgroup: Decode waitid results correctly in clone_reap

Nikolai Dokutovich (1):
      cgroup: fix the css parameter names in the descendant iterator docs

Ridong Chen (1):
      cgroup/cpuset: Use HK_TYPE_DOMAIN_BOOT in prstate_housekeeping_conflict()

Sasha Levin (3):
      selftests/cgroup: Don't count cgroup.threads in test_cgcore_proc_migration
      selftests/cgroup: read and write size_t with %zu in test_zswap
      selftests: cgroup: fall back to an unlinked file without O_TMPFILE

Shakeel Butt (2):
      selftests/cgroup: test cgroup.procs reads across a failed migration
      selftests/cgroup: test the frozen state of a cgroup with tasks and children

Shaojie Sun (1):
      cgroup/cpuset: Drop redundant no-cpu check in partcmd_update with newmask

Tejun Heo (7):
      cgroup: Merge tag 'v7.4-rc1' into for-7.5
      cgroup: Merge branch 'for-7.4-fixes' into for-7.5
      cgroup: Merge branch 'for-7.4-fixes' into for-7.5
      cgroup: Convert css_set_table to rhashtable
      cgroup: Move tasks only to new css_sets
      cgroup: Keep a task count in the cgroup for the freezer
      cgroup: Drop the task iterator's css_sets at the end of the walk

Waiman Long (2):
      sched/isolation: Forbid the boot CPU from being domain isolated
      cgroup/cpuset: Disallow CPU 0 from being used in isolated partition

Wilson Felipe Pereira (1):
      selftests/cgroup: convert cg_read_*long*() helpers to s64

mahuixin (2):
      selftests/cgroup: Rebuild cgroup_util.o when its header changes
      selftests/cgroup: wait for fresh freezer migration events

 Documentation/admin-guide/cgroup-v2.rst            |   1 +
 Documentation/admin-guide/kernel-parameters.txt    |   7 +-
 include/linux/cgroup-defs.h                        |  21 +-
 include/linux/cgroup.h                             |   6 +-
 kernel/cgroup/cgroup-internal.h                    |   1 -
 kernel/cgroup/cgroup.c                             | 303 ++++++++++++++++----
 kernel/cgroup/cpuset-internal.h                    |  16 +-
 kernel/cgroup/cpuset-v1.c                          |  39 ++-
 kernel/cgroup/cpuset.c                             | 258 ++++++++---------
 kernel/cgroup/freezer.c                            |   3 +-
 kernel/sched/isolation.c                           |  22 +-
 samples/cgroup/memcg_event_listener.c              |   2 +-
 tools/testing/selftests/cgroup/lib/cgroup_util.c   |  36 +--
 .../selftests/cgroup/lib/include/cgroup_util.h     |  32 ++-
 tools/testing/selftests/cgroup/lib/libcgroup.mk    |   5 +-
 tools/testing/selftests/cgroup/test_core.c         | 190 ++++++++++++-
 tools/testing/selftests/cgroup/test_cpu.c          |  48 ++--
 tools/testing/selftests/cgroup/test_cpuset_prs.sh  |  44 ++-
 tools/testing/selftests/cgroup/test_freezer.c      | 306 ++++++++++++++++-----
 .../testing/selftests/cgroup/test_hugetlb_memcg.c  |  26 +-
 tools/testing/selftests/cgroup/test_kmem.c         |  62 +++--
 tools/testing/selftests/cgroup/test_memcontrol.c   | 195 ++++++-------
 tools/testing/selftests/cgroup/test_pids.c         |   6 +-
 tools/testing/selftests/cgroup/test_zswap.c        |  81 +++---
 24 files changed, 1155 insertions(+), 555 deletions(-)

-- 
tejun
