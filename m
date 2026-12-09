Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854780;
	b=gtZzEwxcJT+gw40qoW0fyd6l7rhhUKK3e5ro8GZkUdR7oA3nu8XltvfV+ftks8Eiczi1
	 0idhstQMwxtjX07D5lwvG8B8qcDKSGoThQ3Kt32wD+rsynfxnXdkzoFq5U1RipMpwetgT
	 WzkD9inCo2Nl03gXqCHxj6/PnJqtxGm2rqt+Id7PygRe0zu3IkC+hfoArLk40m2ku1vDS
	 MMBV6CIhgVzqJvKQmCbRTYF1LaiDwEEESz9Lb1Mwg867VFTXtc7BnWaQF9kiS4zzVQCtq
	 DKbCmUy+YrgiUFDzNE0xjLUsbs7b3oVGf05BKd1GnkY3kMGdth0k0piaMtnOMmCo19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jBnw8mIysCFz4uwrMRt63vxnbFC2+dD53txVTTSkBd0=;
	b=bgu7ChxTGJometUawGnjnCT664hxqlORjBqjlsE6+kj5B3V7QOScjRrOS2qd2rOKsORp
	 iN+GHSWtAOBIfzSMX76jJuzvyhBQVlz1urqd0sRCIpZcRfBee9rsq8X6rsWcw37/73/61
	 V7fzsQdS42Uy+huj3/WP8W0TUhB5XwuGYQ7J3lEw+ZvO0gtkK+AddsEu4gyhfLbzosQi1
	 dWiby4cjI6o0vDIBsyw+rl81jsdGUOqv/rsLa89KEmILoNXr7OCs25qEaP0kYE0vEaulg
	 5PFxe/rBEPjptNxG/sZ4Xij85D8t4WKG8zzGlvevVraUxLw9/Dam2kM23gDs01UUixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaNW7b2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86646606A31A;
	Wed,  9 Dec 2026 22:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaNW7b2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2977F1F0092B;
	Wed,  9 Dec 2026 22:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854780;
	bh=jBnw8mIysCFz4uwrMRt63vxnbFC2+dD53txVTTSkBd0=;
	h=From:To:Cc:Subject:Date;
	b=TaNW7b2KZgQuyGPqtn23b/CHCPpJOwLXc9Y00/zZObxCszafF/flaUxfreKKmVj0o
	 SjhmRA8NKOay8/iK97cDV62xQZx9/xBVUUZK+Wl3+0prhzF7StOkVCKL0NFIvpAoqr
	 n2VDcMutFFJTcnPx6wIP89bFFEsdGMUOSpunQEIel5YjqDwpxjJ16FjuKbHQGxV7oO
	 sg0HjoaqZ4poYzsTBEFQgdIyPiKXMpozMh5f7eTwgZxL5RuxB5SRoejSkMCLOmkhyO
	 5tLqERtSsZeAdx5r7DKq7/wKZBDS2V3WwV1LICdEAkih2l6wYMvPN33RIS/Z5tdYG+
	 MGZuDJ7llKnEw==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>
Subject: [PATCHSET cgroup/for-7.5] cgroup: Don't miss migrated tasks in task walks
Date: Wed,  9 Dec 2026 12:19:37 -1000
Message-ID: <20261209221939.1602535-1-tj@kernel.org>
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

A walk of a cgroup's tasks, such as a read of cgroup.procs, goes through the
cgroup's css_sets in list order and drops css_set_lock between steps. It
relies on a task which is migrated meanwhile moving to a css_set further
down the list. That holds for a new css_set, which is added at the tail, but
a migration which finds an existing css_set can move the task to one the
walk has already passed. The walk then ends without a task which was in the
cgroup all along.

The simplest way there is a controller being enabled and then disabled in
the parent's cgroup.subtree_control while an exiting task keeps the old
css_set around: the second write moves the tasks back to it. Moves inside a
thread root's subtree, between cgroups which share a css, and on cgroup1
hierarchies can do the same. Reads of cgroup.procs and cgroup.threads, the
BPF task iterator and controller walks such as cpuset's are affected.

This patchset makes every migration move tasks only to css_sets created for
it, so that a migrated task always moves toward the tail of every list it is
walked through. A cgroup then has a css_set for each migration into it until
its csses change the next time, where it used to have one. Tasks forked into
a cgroup with CLONE_INTO_CGROUP keep sharing one. As css_sets which look the
same now exist side by side, css_set_table is first converted from a fixed
128 bucket hash table to an rhashtable which is keyed by the csses and the
cgroup and keeps the css_sets which share a key on a list of their own.

One hole is left. With cgroup1 hierarchies in use, a walk of a thread root
can still miss a task which is moved on a cgroup1 hierarchy.

Reading cgroup.procs in a loop while tasks are migrated, exit and
controllers are toggled lost tasks within seconds before, in plain, threaded
and cgroup1 setups, and never with the patchset applied. The cgroup
selftests give the same results as before. The walk was also model checked
against migrations and csses changes for small configurations.

Based on cgroup/for-7.5 (c7a6a40f0714).

This patchset contains the following 2 patches.

 0001 cgroup: Convert css_set_table to rhashtable
 0002 cgroup: Move tasks only to new css_sets

The patches are organized as follows:

- 0001 is the preparation.

- 0002 is the fix.

The patchset is also available in the following git branch:

 git://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git fix-task-walk-miss

diffstat follows. Thanks.

 include/linux/cgroup-defs.h |  15 ++-
 kernel/cgroup/cgroup.c      | 269 ++++++++++++++++++++++++++++++++++++--------
 2 files changed, 231 insertions(+), 53 deletions(-)

--
tejun
