Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732173;
	b=yjumfkYB+uJ5BWH9KWV63vw/qHbX12L9jpBo6wESOMryrDjEUcTTddz/Y3DpA1cGaZRf
	 eQeyStxaJSwaUXZKZbPS86xfXZusEO8B3+cvEYNf0x4pUe5bRriAgM8roFLpsUxzR2Bps
	 umXfDCaDIM/BKNSgA/TDmL06vxKLiNohOTIH5l+Aw+uiYYkGvR2D9nYspWAIdTOwwJaNr
	 AWVlB2+QdiclGN0CMbvtyej+Rt1bOEals2N87rIVlBbvd9E0MaeTNaPwO681E80yJnc/f
	 RvKt/E900wauYy+uTLrF//T0pp2kHk4J2ZlEYqAm+wX8T195K8KSLhAI2WeluCAAgQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bK7gBgsoA+NEcuwCDFE/m1HKnv1x7g/rQXVWsL7vti0=;
	b=WgNNB4vaqV6mjzBPIP+OJCucm+ogVj5SChzW3Lsm0NQX1IHj506SKHifLciA+Ep2hReQ
	 wYy0QZa7IeQA33jsp+4AfV0Z9mpOFbkkY6P8UCd6RojHhB0FM1gpzWKUaeRuJs7Rujggr
	 jHKmsl8GtGDeww+/6fcxBpl2RSS+bzpm9lvGiOfpBuyRabPC3wq2bHsaJ+dFJaTUAVOdr
	 ox6PbyaT9mKDTnaWUHEbi7PAShlIxBpllV76qIiWVCsQEkcnF9usbgy94jw+6ldNkvsKi
	 fICKk6RG9j+zetmgHn+JtPJBuIr5Qsf5qW9acBcjoEFX+UYH0Il40dGchel2rW0xj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ja/iTW0Q";
	arc=none smtp.remote-ip=95.215.58.178
Received: from mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAF4606A32F
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ja/iTW0Q
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QU3raBm8KJ+KUq1SB3fv2XjHm5uiM39uYaVPRq/IKkk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732169; v=1; x=1798336969;
 b=ja/iTW0Qy8Zwyck8Gc/QS4w5+f8ma8F8EA3F4KA7yYZOAO1XtrN5MKl7kv3mKEVrGLOg6x4x
 mpkoPu56ycz7tFB0YoymVSmtYfZkbbmqP08OkQxz2lv3aOicA5sTbLqo+4u2MfPdR09qI65rKi3
 Kvyc2kYJj1d6OC2pLQXBaymY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0957e0059e66ab12;
	Sun, 20 Dec 2026 02:02:49 +0000
X-Mizu-Trace-ID: 0957e0059e66ab12
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
Date: Sat, 19 Dec 2026 18:02:32 -0800
Message-ID: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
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

cgroup.kill and cgroup.freeze take cgroup_mutex and hold it while they
walk every task of the subtree. cgroup.kill is how userspace OOM
killers, service managers and container runtimes stop a workload, often
when the system is already under pressure. Waiting for cgroup_mutex
makes the kill as slow as the slowest cgroup operation on the machine.

In the Meta fleet:

 - Over the last ten days we recorded several hung-task reports of
   tasks blocked for more than 120 seconds in cgroup_kill_write(),
   waiting for cgroup_mutex. The writers were systemd, two userspace OOM
   killers (oomd and systemd-oomd), buck2 (a build system) and our
   container agent.

 - In the reports that named the mutex owner, the owner was a
   mkdir or rmdir that was itself waiting for kernfs_rwsem to add or
   remove cgroup files. Two more were a mkdir reclaiming memory while it
   allocated memcg state.

 - Over four weeks, a D-state sampler saw cgroup.kill writers waiting
   for cgroup_mutex for up to 61 minutes.

There is work to shorten the kernfs_rwsem waits, but cgroup.kill doesn't
need cgroup_mutex in the first place. It needs every task that is in the
subtree when the kill starts to get SIGKILL, including tasks that fork
or move inside the subtree while the kill runs. This series keeps that
guarantee without cgroup_mutex, and moves cgroup.freeze off cgroup_mutex
as well. After it, these writes don't wait for other cgroup operations,
only for other kills walking the same cgroup, and other cgroup operations
don't wait for a kill or freeze walk.

Patches 1-3 fix bugs found while auditing these paths and in the reviews
of earlier versions. They are tagged for stable. Three more fixes from
v3 are in cgroup/for-7.4-fixes, and two selftests in cgroup/for-7.5.

 1. A child forked while cgroup.kill walks its parent's cgroup can
    survive the kill.
 2. cgroup.kill of an invalid domain below a threaded cgroup can kill
    processes that live outside of it.
 3. rmdir of a cgroup whose last task is still exiting breaks the
    ancestors' frozen counts, so they can stop reporting frozen=1.

Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
and in invalid domains (bug 2). Patch 5 splits the kernfs active
reference handling out of cgroup_kn_lock_live(). Patch 6 moves
cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
and patch 8 keeps the freezer state in one field under css_set_lock.

Without cgroup_mutex, cgroup.kill (patch 6) works like this:

 - Forks: a per-cgroup mutex keeps one kill at a time walking a
   cgroup's tasks, so the kill_seq seqcount from patch 1 still works. A
   child is killed if its parent's cgroup was walked while the child was
   being forked.
 - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
   a counter in every cgroup whose subtree holds both its source and its
   destination. The kill walks again if its cgroup's counter changed
   during a walk, until the writer has a fatal signal pending.
 - A task that moves into or out of the tree while it is being killed
   may or may not be killed, and so may a thread that joins after a
   switch to threaded. Patch 6 documents this.
 - SIGKILL is sent as before: by the writer during the walk, and by the
   parent for a child killed at fork.

cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
inherit the freeze state under css_set_lock. For each cgroup, the walk
sets the freeze state from the cgroup's own cgroup.freeze and its
parent's current state, and updates the frozen state, in one css_set_lock
section, then sets each of its tasks to the state of the cgroup the task
is in at that moment, and wakes the task up after dropping css_set_lock.
Walks that run at the same time end in the state that the final
cgroup.freeze values call for. A task that moves to a
cgroup the walk hasn't reached keeps that cgroup's old state until the
walk gets there.

Testing, in an 8 CPU VM with lockdep:

 - reproducers for bugs 1-3: 2 and 3 need no kernel changes, 1 needs a
   sleep added by a debug patch. The selftest in patch 4 fails without
   patch 2;
 - race tests that widen each window with sleeps from the same debug
   patch: tasks that fork, move inside the tree, move out of it, are
   cloned out of it, or fail to move while the tree is being killed, pid
   namespace inits that move or create threads in cgroups the walk has
   passed, cgroups created during a freeze, and tasks that move or are
   cloned into a cgroup while it is being thawed. Each passes, and fails
   with its protection turned off;
 - a cgroup.kill writer that keeps walking because killed tasks stuck in
   D state keep moving inside the tree dies on SIGKILL, and a writer
   inside the tree stops after its first walk;
 - several cgroup.freeze writers at once on overlapping subtrees, with
   tasks moving and forking and cgroups being created and removed, leave
   every cgroup and task in the state that the final values call for;
 - a random stress test (freeze, kill, migrations that succeed and fail,
   fork, clone3, pid namespace inits, mkdir and rmdir), followed by
   checks that the tree freezes and empties;
 - the test_freezer, test_kill and test_core selftests;
 - KCSAN in strict mode. The one report in this code is a read of
   freeze_start_nsec for cgroup.stat.local, which freeze_seq covers;
   ktime_get_ns() in the middle of the read section ends KCSAN's view of
   that section. Mainline reads it the same way.

Without lock debugging, in a VM booted with mitigations=off, a freeze or
thaw write to a cgroup with 1,024 empty children takes a median of 74 us,
against 79 us before the series. Twenty moves of a process with 4,001
threads took 44 to 73 ms while 512 kill writers ran on another cgroup, and
23 to 26 ms without them. Before the series the kills held cgroup_mutex,
and the same moves took 0.5 to 1.9 s. While a cgroup of 10,000 processes
was frozen and thawed in a loop, forks in another cgroup took 0.12 ms at
the 99th percentile, as before the series.

Changes since v4, from the reviews by Tejun Heo, Sashiko and the kernel
test robot:
 - Rebased on cgroup/for-next c7b0cdea4a96.
 - Patch 1: kill_seq_changed renamed to kill_raced.
 - Patch 6: stop walking again once the writer has a fatal signal
   pending. Skip removed cgroups without the lock and reschedule, as the
   freeze walk does. Use guard() and scoped_guard(). Move
   cgroup_subtree_migrated() above the kernel-doc comment of
   cgroup_migrate_execute().
 - Patch 7: drop cgroup_freeze_mutex, test cgroup_has_tasks(), and wake
   tasks after dropping css_set_lock. Waking them under it made forks
   elsewhere ten times slower at p99 while a big cgroup was frozen and
   thawed.
 - Patch 8: mark the lockless read of the freezer flags in
   cgroup.stat.local.
 - One space between sentences in comments.

Earlier changes are in the v4 and v3 cover letters.

v4: https://lore.kernel.org/r/20261209165525.3433580-1-shakeel.butt@linux.dev
v3: https://lore.kernel.org/r/20261204184041.1489976-1-shakeel.butt@linux.dev
v2: https://lore.kernel.org/r/20261130173425.4117363-1-shakeel.butt@linux.dev
v1: https://lore.kernel.org/r/20261129183524.1052436-1-shakeel.butt@linux.dev

Shakeel Butt (8):
  cgroup: kill a child forked while cgroup.kill runs
  cgroup: refuse cgroup.kill in invalid domain cgroups
  cgroup/freezer: don't update the frozen state of removed cgroups
  selftests/cgroup: test cgroup.kill in and below a threaded cgroup
  cgroup: factor out cgroup_kn_break_active() and
    cgroup_kn_unbreak_active()
  cgroup: don't hold cgroup_mutex for cgroup.kill
  cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
  cgroup/freezer: keep the freezer state in cgroup->freezer.flags

 Documentation/admin-guide/cgroup-v2.rst    |  11 +-
 include/linux/cgroup-defs.h                |  51 ++-
 include/linux/cgroup.h                     |  13 +-
 kernel/cgroup/cgroup.c                     | 363 +++++++++++++++------
 kernel/cgroup/freezer.c                    | 295 ++++++++++++-----
 kernel/cgroup/legacy_freezer.c             |  22 +-
 tools/testing/selftests/cgroup/test_kill.c | 142 ++++++++
 7 files changed, 703 insertions(+), 194 deletions(-)


base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.53.1-Meta

