Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835343;
	b=isrswJ2zwxJjjnhQ0pBnRQlXKVRej05r4tfPkIf+PaXcLw5RvgdBcJDcj19a7/AAQRgZ
	 VYj5QNzfTXHIoO6Lg98m/3HEMtYxb2pA+PS9dQgVSGrDDg+uNsm11KhTHuOomCqWPJxx0
	 2EPOQQ31Spe9XpQowraEf4Cl0Z0Fy1qCDwKlBAX0sExxgWUdjxCyOefJh3xkDvDuHNQ4e
	 kosIF4O8Z5kfEgLTGOd7C1Fv9j8P+wPCF7MXDm5W7w4uE+3Gz/EqdpGNtHxg1Y+vUzBu6
	 Ie9A2/ZR7VMooHoW8itublKndvCYcJ11SUKKo6g9GXb7YMfd4WIWShzJ8xL8fNpIu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835343;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ee/+lx4BYA2Dzl+DBiEFD+T0bA3agSeewm9evNXLGoc=;
	b=otpqmDCUti7qlHc3QlO9XahsXItle14R8ELkvTlEeXUkqIihdJijGCcXldQDgDJ2mgjf
	 ctjLvq1T3FSEzvP/CQfTKkTyZroItQwZHoFtwdq02z5gMBriym2KmCiWEhhjHh2iLLFUl
	 CmQX6PQG011KS2r+wrhhovw/wFeilArBZA0zKGZ6wYIt8KkjMdfIPmRrdowI41vFqoJod
	 TJJauLVxkVzAjQNFQo7fkLxz1UKKpvcrVJDYl5RFONZ/FlzjCvL7+T7ZkUr6+pYdI6jWF
	 jlMC5SG+38LByPbtHrukadCKKoqubJQrkenjR2BK++HWlSVv3vIhg3rZXMAl/AQnxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aDVZMOoJ;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BC2606A32F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BC2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aDVZMOoJ
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D2ssDs2KG/5jhoPabO/0O9ZQL/SXRlypw/bEeCNllvc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835341; v=1; x=1797440141;
 b=aDVZMOoJUQtmb9EWS1rVvNG3MVV6o643rIlY5OXT2uYM8QFvfgM6m5FDOeEbKVJt0zB5t8CZ
 d1e1G+srFYncQY0CkhiVUyqQb9NTm837S11XACEjOL6bgTK8KzNSz9ShZpOlIGUn7G5TP1LE30B
 a23n2GFP2WnRYHoA8GKe2dkM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0abd77a07b402040;
	Wed, 09 Dec 2026 16:55:33 +0000
X-Mizu-Trace-ID: 0abd77a07b402040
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
Subject: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
Date: Wed,  9 Dec 2026 08:55:17 -0800
Message-ID: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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
only for other freeze writes or for other kills walking the same cgroup,
and other cgroup operations don't wait for a kill or freeze walk.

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
   during a walk.
 - A task that moves into or out of the tree while it is being killed
   may or may not be killed, and so may a thread that joins after a
   switch to threaded. Patch 6 documents this.
 - SIGKILL is sent as before: by the writer during the walk, and by the
   parent for a child killed at fork.

cgroup.freeze (patch 7) gets a mutex of its own for writers. New cgroups
inherit the freeze state under css_set_lock. For each cgroup, the walk
sets the freeze state and updates the frozen state in one css_set_lock
section, then sets each of its tasks to the state of the cgroup the task
is in at that moment. A task that moves to a cgroup the walk hasn't
reached keeps that cgroup's old state until the walk gets there.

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
 - a random stress test (freeze, kill, migrations that succeed and fail,
   fork, clone3, pid namespace inits, mkdir and rmdir), followed by
   checks that the tree freezes and empties;
 - the test_freezer, test_kill and test_core selftests;
 - KCSAN in strict mode, with no reports in the changed code.

Without lock debugging, a freeze or thaw write to a cgroup with 1,024
empty children takes a median of 190 us, against 250 us before the
series. Twenty moves of a process with 4,001 threads took 53 ms while
512 kill writers ran on another cgroup, and 28 ms without them. Before
the series the kills held cgroup_mutex, and the same moves took 1,020
ms.

Changes since v3, from the reviews by Tejun Heo and Sashiko, and Espen
Tveit's report:
 - Patches 1, 4 and 6 of v3 are in cgroup/for-7.4-fixes, and patches 7
   and 8 in cgroup/for-7.5. Rebased on cgroup/for-next 84e7509ec952.
 - Patch 1 (Tejun): kill_seq is a seqcount.
 - Patch 2 (Tejun): cgroup.kill works only where cgroup.type is "domain"
   or "domain threaded", tested with cgroup_is_valid_domain(). New
   subject.
 - Patch 3 (Tejun, Sashiko): cgroup_is_dead() asserts that cgroup_mutex
   or css_set_lock is held, and reads with data_race(). Of the two
   callers that held neither, freezer_change_state() now takes
   css_set_lock, and cgroup_get_tree() doesn't need the test.
 - Patch 4 (Sashiko): the threaded test has its own parent cgroup and
   waits for its child, and also checks an empty invalid domain.
 - Patch 6 (Tejun): rewritten. The kill walks again after a move inside
   the tree, instead of killing tasks as they move. This removes the
   list of running kills, the writer pids and forced kill decisions, the
   EBUSY for a switch to threaded and the subtree counters, and with
   them the cost of the list scan that Sashiko found.
 - Patch 7 (Tejun, Espen, Sashiko): one pass instead of two, which
   removes the races between the passes that Espen and Sashiko found.
   The frozen state is updated in the section that changes the freezing
   state, so a task that moves into a cgroup during its thaw doesn't run
   while the cgroup reports frozen (Espen). Removed cgroups are skipped
   without css_set_lock, and the walk reschedules in a big subtree
   without tasks (Sashiko). Andrew Morton's skip of empty branches went
   away with the second pass; the walk still doesn't walk the tasks of
   cgroups without tasks.
 - New patch 8 (Tejun): the freezer state moves into
   cgroup->freezer.flags.

The changes since v2 and v1 are in the v3 cover letter.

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
 include/linux/cgroup-defs.h                |  53 +++-
 include/linux/cgroup.h                     |  13 +-
 kernel/cgroup/cgroup.c                     | 337 +++++++++++++++------
 kernel/cgroup/freezer.c                    | 253 ++++++++++++----
 kernel/cgroup/legacy_freezer.c             |  22 +-
 tools/testing/selftests/cgroup/test_kill.c | 142 +++++++++
 7 files changed, 646 insertions(+), 185 deletions(-)


base-commit: 84e7509ec95215c0b1de8318a69a3800e7f91581
-- 
2.53.1-Meta

