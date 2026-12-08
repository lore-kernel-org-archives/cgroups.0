Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729386;
	b=qNFxYHr2qnizEy9asdLZeSkomBPT9KpUrGPpgbpU7TEkRf1i4J3ihLA+i0SGPQztVfGy
	 LR0y/Jl9elauCKfRaixQOAoayEDxUVEWF9to1GXymLCpqFQXKkZPZ88kJvwUQ7uzbf0dm
	 ItDh4pjXDefCo6FuUpkPNMVwdBnNxH5Z4lBhzSUu14vm7/hVk8WpvTeAyx/BDC2u6Muze
	 9ADUML2szteIjbH1bHzwN1BjXSA+m35XG44+hExaH5tymVEnWDQCtjSoKxujoBrTQ60NZ
	 zeXAtXyleGYhGZwmnjq1qTuwzBmSvewSmsTq+d9Xg2JsyNlob6amsKtTYS6mNYuvGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729386;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VNbOf8s02+IQI8kvdoVZzzPP/SYr3T2r+iC4ePRtMXY=;
	b=DZZoh+Bkda4sbKnMaAXilGBQlv34ZIuxpm7j53z/rCQIVYuWzMYuuaWr2kr3fYt/DOB2
	 jwS6KrFi989Vu3+nizbpVdle3j6cQjlgNvM4BNVe/V7yjSoV6MgWYajNs7LPyTISHNP/b
	 cysnm5FOEn43JMkEwe7BwfSWcFrQUOxRYzLgmWOimb6QPfXEuCa9ZnB7sUT62lJv679S4
	 4ymaTDZAujoaOIZYGjdZ383frF9OfekxndtIygYR+T1+pAPZVYSD/4HBRSYZGOOIlfu4v
	 Up7+CQmIis2euu1BWhTK5cZaCeq8JMufnYJmrwsajDNExMnuU4tBd6VYH2a414Bep/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SJ9Xc3wy;
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E93606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SJ9Xc3wy
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mx94JXHVsNwTS03t4sxiFTnXMlkEnLl6D225PVfjua4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729382; v=1; x=1797334182;
 b=SJ9Xc3wyVGD9+3sP6twJqtE5yDBVvalmTs3x6npiTT+Ulw/jTggL7DhoeOb1BiHiLpRJhy6S
 M9NDszFY+g9/cjN7uiJwqZ7rgh9EXQpx773gu2fdwUF6zL6O2wNn6TcFnwo/55dUjrW82zHlzzx
 fQJJZy/oPwUZWGaOCxll3t/A=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4ce781bf427ec88b;
	Tue, 08 Dec 2026 11:29:42 +0000
X-Mizu-Trace-ID: 4ce781bf427ec88b
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v8 00/14] cpuset: rework local partition logic
Date: Tue,  8 Dec 2026 19:29:14 +0800
Message-Id: <20261208112928.753766-1-ridong.chen@linux.dev>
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

From: Ridong Chen <chenridong@xiaomi.com>

This is v8 of the cpuset local partition rework [1], which I started
while at Huawei and am now continuing at Xiaomi. Since v4, the fixes and
preparatory changes at the start of the series have been posted
separately, last as [2], and merged into cgroup. This version is based
on cgroup/for-7.5 and only has the part that consolidates the partition
state changes into common helpers, the remaining parts will follow.

The partition state of a cpuset is currently changed in many places, and
local and remote partitions are handled by different code.
update_parent_effective_cpumask() alone handles five partcmd_* commands
for local partitions, while the remote partition helpers open code the
same updates of partition_root_state, prs_err, effective_xcpus,
subpartitions_cpus and isolated_cpus.

The idea is to have one set of common helpers to enable, disable and
update a partition. Local and remote partitions only do their own
validation and then call these helpers, and all partition related
state is set or changed only inside them. After this series:

     update_prstate()        update_cpumask()
     update_cpumasks_hier()  cpuset_hotplug_update_tasks()
                          |
          +---------------+---------------+
          |                               |
          v                               v
  +-------------------+         +--------------------+
  |  local partition  |         |  remote partition  |
  |                   |         |                    |
  | validate_local_   |         | remote_partition_  |
  |     partition()   |         |     enable()       |
  | local_partition_  |         | remote_cpus_       |
  |     enable()      |         |     update()       |
  |     update()      |         |                    |
  +-------------------+         +--------------------+
          |                               |
          +---------------+---------------+
                          |
                          v
  +------------------------------------------------+
  |  partition_enable()                            |
  |  partition_disable()                           |
  |  partition_update()                            |
  +------------------------------------------------+
                          |
                          |  partition state, only changed here
                          v
  +------------------------------------------------+
  |  cpuset:  partition_root_state, prs_err,       |
  |           remote_partition, effective_xcpus,   |
  |           exclusive_cpus                       |
  |  global:  subpartitions_cpus, isolated_cpus    |
  +------------------------------------------------+

  partition_enable()  - make a cpuset a valid partition root, or switch
                        a valid partition between root and isolated
  partition_disable() - make a partition a member or invalid, give its
                        CPUs back to the parent and propagate the change
  partition_update()  - update the exclusive CPUs of a valid partition

A partition is disabled with partition_disable() directly, for both
local and remote partitions, as giving the CPUs back to the parent needs
no partition specific handling.

With this, every caller follows the same pattern (validate, then
enable/disable/update), and it is much easier to see where and why a
partition state changes.

Patches 1-3 introduce the common helpers and patches 4-6 use them for
remote partitions. Patches 7-12 add validate_local_partition(),
local_partition_enable() and local_partition_update() and convert the
local partition paths, including the hotplug path, to them. Patch 13
removes update_parent_effective_cpumask() and the partition_cmd enum.
Patch 14 revives an invalid local partition with the same rule as a
new one.

Patches 1-13 are meant to be functionally equivalent, except that a
local partition is handled with the same rules on all paths:

 - A valid local partition updated by its parent or by hotplug is
   validated with the same checks as on the other paths.
 - A local partition invalidated by hotplug clears its effective_xcpus
   like any other invalid partition, and the effective_xcpus of its
   children follow it.
 - The failure reason of an invalid partition is kept more accurately.
   For example, PERR_CPUSEMPTY of a partition with empty cpuset.cpus
   and cpuset.cpus.exclusive is no longer overwritten by PERR_INVCPUS
   when its parent changes.

Patch 14 changes the revival rule: an invalid local partition without
cpuset.cpus.exclusive no longer needs its cpuset.cpus not to overlap
with any sibling, and is revived with the CPUs not used exclusively by
its siblings, the same as a new partition.

The remaining parts of the rework, e.g. validate_remote_partition(),
removing the partition field updates left outside the helpers and
simplifying update_prstate(), will be posted as a follow-up series.

test_cpuset_prs.sh passes with this series applied, with no boot option,
with isolcpus=10-11 and with nohz_full=8-11.

Changes in v8:
  - Address the review comments from Sashiko and Waiman.
  - Add patch 14 to drop the exclusivity check left only on the
    partition revival path.
  - Link to v7: https://lore.kernel.org/all/20261207030509.3673785-1-ridong.chen@linux.dev/

Changes in v7:
  - Rebase onto the latest cgroup/for-7.5.
  - Split v6 patch 11 into adding and using local_partition_update().
  - Address the review comments from Sashiko, Waiman and Guopeng.
  - Link to v6: https://lore.kernel.org/all/20261129024431.2485721-1-ridong.chen@linux.dev/

Changes in v6:
  - Rebase onto cgroup/for-7.5.
  - Address the review comments from Sashiko and Guopeng.
  - Link to v5: https://lore.kernel.org/all/20261114083124.1340140-1-ridong.chen@linux.dev/

Changes in v5:
  - Drop the RFC tag and rebase onto cgroup/for-7.4-fixes, which has
    patches 1-3 of v4 merged [2]. Only post patches 4-14 of v4.
  - Call partition_disable() directly, instead of local_ and
    remote_partition_disable().
  - Add validate_local_partition() in a separate patch.
  - Keep PERR_CPUSEMPTY for empty cpumasks (Sashiko).
  - Add __maybe_unused to unused helpers (Guopeng).
  - Link to v4: https://lore.kernel.org/all/20261101114206.2434398-1-ridong.chen@linux.dev/

[1] https://lore.kernel.org/all/20261101114206.2434398-1-ridong.chen@linux.dev/
[2] https://lore.kernel.org/all/20261112031931.2815548-1-ridong.chen@linux.dev/

Ridong Chen (14):
  cpuset: introduce partition_enable()
  cpuset: introduce partition_disable()
  cpuset: introduce partition_update()
  cpuset: use partition_enable() for remote partition enablement
  cpuset: use partition_disable() for remote partition disablement
  cpuset: use partition_update() for remote partition update
  cpuset: introduce validate_local_partition()
  cpuset: introduce local_partition_enable()
  cpuset: use partition_disable() for local partition disablement
  cpuset: use partition_disable() to invalidate local partition
  cpuset: introduce local_partition_update()
  cpuset: use local_partition_update() to update local partition
  cpuset: remove update_parent_effective_cpumask
  cpuset: revive invalid local partitions like new ones

 kernel/cgroup/cpuset.c | 823 ++++++++++++++++++-----------------------
 1 file changed, 353 insertions(+), 470 deletions(-)


base-commit: d2184674694f407e88b378f1f99b88d20e01d9da
-- 
2.34.1

