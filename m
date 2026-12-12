Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039733;
	b=sWtvI8CkRxB/n1X0Tl0cXT3GgySKnusEj0QU3TfVC5RAUaKq/+ngcCUDr6X983Ixx9hV
	 GgpKkjNxUH3e5ox7OK1cy5ttsse5fD0jOPTiKL7mhlNcTflk7YO4P6Km56sXBQXBdIxcl
	 y4vmKzkPx0OOkRcXlAzgpWE5tA2IDNTxJMoqG9M3V1fSx3DVGm7yjQHrJ8R95aiyWHXqN
	 W048LRTaJdlyKd42e2qUmC5BJdz6pdJkTuvzSK5YI1IFgj2R1M9XjIYgXMqHOXEsrSb0K
	 IpEW+1nZEhomiDPlFUrxYLNcDc9o5g48oDLWSftgCEPpBtE0srTNJfjcJJ/aTnAPdIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039733;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5jvQEznAwccVoX6SRt2X2Hi9VnUxPV46bviLpLcKdOw=;
	b=FNwKt2kgdZYiq06Ycjy+BXjoxMndhNcOwX9aLVlaoSlQ0krREEGPZE6kuGfUWa9qYPsJ
	 TTTLQHXT4Zt5XtcdCtxeb7xQTI8T6xiVv4Jcz5lvC+i7h523zErdtex2nqDmY4cZa7wl4
	 dLvEgiKKDRZrK6qFsw/ugrDwuO87LJ3jqw/+SFAL84iSpWd5ILMPKMKzrUlHci6dJ/3Ng
	 1737LrWfuVK0Q/+B0JzpmXeOoBRhOInHcituU2UBFiJtWtHxmTVcXKuELcPwrSXuyjMUD
	 s35LZIOFuMmwe/VVfqRIrj/l4BqBqpFs3Q2O2qNNclQDGb7XunJjC15cRacKe1NTJ1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMQuZi8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EE0606A32F;
	Sat, 12 Dec 2026 01:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMQuZi8p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797039733;
	b=bQAtpofnY0nZVG+Hoi2gbcBC8H00bLtPVr2voIDTvnLwOh9FBcW8Qb79WjHG0ZSQDuGT
	 YEcpSEOz/oVDwxl3NzhEWDxLhl8Gsr111RRhQXvOGKD6Z9QxOhgWtGgiTEh1CAln/mc/k
	 dPqYCO5pI5lefJQ0FaDFONC4y22aEmxuCgq2QAnc1CcOMgq17ClgjcgOUnGd4ClPNrjYw
	 VpviiU+kMCDIfLUOKiN69skvUu0cpCWfZtErifsRaInJHoNW+ClzrKEA9RVD2rERe4uJt
	 QBXIVIZtI1jcv3EqraAU+dLrgyuAOvZBKhLPQYokokFZdi4zbdyUAvgm24VkHY05FnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039733;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5jvQEznAwccVoX6SRt2X2Hi9VnUxPV46bviLpLcKdOw=;
	b=QuKE134ZYL1AziGMnDNGeLXBDnXeN33ONMguHSg5cdVxrZ70ylAjaE8FMQHIgNV4c1xi
	 s4Oe9jGgSYLtCUIqpJ0biTZXDTcmJQgOARjFzYBOq7BDE1Kj1S/nA9Qp7p7yhJ2UnD5Io
	 cr9ToJyIa1UNov+4I9zmK8PWC30DNhY970W1Zj8FOsGnUeVpSRVXQUiiAmqeaTk83tR3Y
	 gcwmPDJjlxmBjDhKOPiRmt+YVLo7gQi2cWTw44wtPO0wF4nI58AbtAbicXRbCrGOAfjbG
	 KwZy29lNcCUwLGXefAAaiU5+HAPdIVjl2kLkvrwxbmuvJhesSkO4MgVbwCXDvIsC0GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D28C11F01565;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039733;
	bh=5jvQEznAwccVoX6SRt2X2Hi9VnUxPV46bviLpLcKdOw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CMQuZi8pqtGJqGrYviWWV2ZLiNqwrcvPK32zi/PUY4B1anfMOIKqvZ2RRpyLfAFml
	 pSGV0w5k/ofTr+V+VM4iWuxTYLyow0VcCQ9UdRQ5mH0m9y614yG4GXfSs92id+ZtBb
	 FEQvgZMO0CSt7FT4D6Nz53GhHKaxljvm7u5J3rl82LPF1pKclaGy4maGRu5IP49fkK
	 UjlG9V8MfZ3B77QfnYc40cWEl4WhmmFZ85JQktuz9KesI9CHdRmDYV8RGdrl5wOupE
	 cXZj5FhGNN0SDi1khAe+7Fsg/F8IIdteENchf2AdDgIqS1ouuwnPCdJIzUz7upIeBP
	 WUmHdjBXaBENg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6064F52B94;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 01:14:37 +0000
Subject: [PATCH 6.18.y 1/3] cgroup/cpuset: Don't allow a child root
 partition under an isolated parent
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-cpuset-618-v1-1-0e68ba381677@certik.com>
References: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
In-Reply-To: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
To: stable@vger.kernel.org
Cc: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, mkoutny@suse.com, 
 cgroups@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797038077; l=9485;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=X4kWLaEFd/vvFYJoTgaXROWn1B9ri2kCviAN2nH3fjs=;
 b=gsHbzP17MHLHo0eMRNJecgQeE2A5gIVcN3qtfK8Feql2KYvdJHPbXLR+fWZtakNOIAp0+oB/y
 GmZyXhTYEEWBlq3tALJSOy1vtf8a20Jte9SpVRNnQLsYdrgujmFCaZV
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Waiman Long <longman@redhat.com>

commit c0189e75d3b8355ed29fea33c184c3eb00dc273d upstream.

Although it is not typical for real users to create a complicated nested
partition hierarchy, it is currently allowed to create nested root and
isolated partitions. In addition, disabling or invalidating a partition
should always be allowed especially when the cpuset is being deleted.

With a nested root and isolated partition hierarchy, it is possible
that all active housekeeping CPUs can be exhausted when disabling or
invalidating a root partition and returning its CPUs to the isolated
parent.

One way to avoid this problem is to disallow the creation of a root
partition under an isolated parent. It is indeed a new limitation imposed
on the existing cpuset partition functionality. However an isolated
partition is usually a left node where scheduling and some other kernel
noises are disabled. It doesn't make much sense to create a child root
partition under an isolated parent and remove some CPUs from the set
of isolated CPUs again. Creation of a child isolated partition under a
root or isolated parent is still allowed.

If a partition with child root partitions is converted to isolated,
the child root partitions will be invalidated.

The cgroup-v2 documentation is also updated to reflect this new
limitation. New test cases are added to test_cpuset_prs.sh to verify
this new behavior. Some existing test cases are also updated accordingly.

Signed-off-by: Waiman Long <longman@redhat.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ adapted to 6.18.y: retain child scan; enable cpuset ancestors ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y still scans the child partitions in update_parent_effective_cpumask(),
and the new selftest rows need cpuset enabled in the ancestor cgroups.

Tested on v6.18.67: the added test_cpuset_prs.sh row fails on base and
passes patched under QEMU/KVM.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 Documentation/admin-guide/cgroup-v2.rst           |  4 +++-
 kernel/cgroup/cpuset-internal.h                   |  1 +
 kernel/cgroup/cpuset.c                            | 24 +++++++++++++++++++++++
 tools/testing/selftests/cgroup/test_cpuset_prs.sh | 22 ++++++++++++---------
 4 files changed, 41 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index a62505e55dd07..929f5d8a9120d 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2630,7 +2630,9 @@ Cpuset Interface Files
 	be retained, but behaves more like a "member".
 
 	All possible state transitions among "member", "root" and
-	"isolated" are allowed.
+	"isolated" are allowed with the exception that a local child
+	"root" partition is not allowed to be created under an "isolated"
+	parent partition.
 
 	On read, the "cpuset.cpus.partition" file can show the following
 	values.
diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 89acf907e7354..aa0180af19dde 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -34,6 +34,7 @@ enum prs_errcode {
 	PERR_HKEEPING,
 	PERR_ACCESS,
 	PERR_REMOTE,
+	PERR_ISOPARENT,
 };
 
 /* bits in struct cpuset flags field */
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 52eed70c2eb43..e9c88e737c96b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -63,6 +63,7 @@ static const char * const perr_strings[] = {
 	[PERR_HKEEPING]  = "partition config conflicts with housekeeping setup",
 	[PERR_ACCESS]    = "Enable partition not permitted",
 	[PERR_REMOTE]    = "Have remote partition underneath",
+	[PERR_ISOPARENT] = "Root partition is not allowed with isolated parent",
 };
 
 /*
@@ -2004,6 +2005,10 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 			part_error = PERR_CPUSEMPTY;
 			goto write_error;
 		}
+		if ((parent_prs == PRS_ISOLATED) && (old_prs == -PRS_ROOT)) {
+			part_error = PERR_ISOPARENT;
+			goto write_error;
+		}
 
 		/* Check newmask whether cpus are available for parent/cs */
 		nocpu = tasks_nocpu_error(parent, cs, newmask);
@@ -2092,6 +2097,13 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 			if (is_partition_valid(cs))
 				adding = cpumask_and(tmp->addmask,
 						xcpus, parent->effective_xcpus);
+		} else if ((parent_prs == PRS_ISOLATED) &&
+			   ((old_prs == PRS_ROOT) || (old_prs == -PRS_ROOT))) {
+			part_error = PERR_ISOPARENT;
+			if (old_prs == PRS_ROOT) {
+				cpumask_copy(tmp->addmask, cs->effective_xcpus);
+				adding = true;
+			}
 		} else if (is_partition_invalid(cs)) {
 			struct cgroup_subsys_state *css;
 			struct cpuset *child;
@@ -3169,6 +3181,7 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
 	struct tmpmasks tmpmask;
+	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
@@ -3218,6 +3231,14 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 			enum partition_cmd cmd = (new_prs == PRS_ROOT)
 					       ? partcmd_enable : partcmd_enablei;
 
+			/*
+			 * It is not allowed to create a root partition under
+			 * an isolated parent partition.
+			 */
+			if ((new_prs == PRS_ROOT) && (parent_prs == PRS_ISOLATED)) {
+				err = PERR_ISOPARENT;
+				goto out;
+			}
 			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
 		} else {
 			err = remote_partition_enable(cs, new_prs, &tmpmask);
@@ -3234,6 +3255,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 						  cs->effective_xcpus, NULL)) {
 			disable_partition = true;
 			err = PERR_HKEEPING;
+		} else if (parent_prs == PRS_ISOLATED) {
+			disable_partition = true;
+			err = PERR_ISOPARENT;
 		} else {
 			struct cgroup_subsys_state *css;
 			struct cpuset *child;
diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index af083a527b24e..73ba95b83a4f1 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -288,18 +288,16 @@ TEST_MATRIX=(
 								       A1:P0|A2:P1|A3:P0|B1:P1"
 	" C0-3:S+ C1-3:S+  C3     C4    X2-3  X2-3:P1   P2     P1    0 A1:0-1|A2:2|A3:3|B1:4 \
 								       A1:P0|A2:P1|A3:P2|B1:P1 2-4|3"
-	" C0-4:S+ C1-4:S+ C2-4     .    X2-4  X2-4:P2  X4:P1    .    0 A1:0-1|A2:2-3|A3:4 \
-								       A1:P0|A2:P2|A3:P1 2-4|2-3"
-	" C0-4:S+ C1-4:S+ C2-4     .    X2-4  X2-4:P2 X3-4:P1   .    0 A1:0-1|A2:2|A3:3-4 \
-								       A1:P0|A2:P2|A3:P1 2"
+	" C1-6:P1:S+ C3-6:P1:S+ C5-6:P1 .      .     P2      .      .    0 A1:1-2|A2:3-6|A3:5-6 \
+								       A1:P1|A2:P2|A3:P-1 3-6"
 	"C1-6:P2:S+ C3-6:P2:S+ C3-4:P2 .      .     C5-6     .      .    0 A1:1-4|A2:5-6|A3:5-6 \
 								       A1:P2|A2:P2|A3:P-2 1-6"
 	" C1-4:X2-4:S+ C2-4:X3-4:S+:P1 C3-4:X4:P2 \
 				   .      .      X5      .      .    0 A1:1-4|A2:2-4|A3:3-4 \
 								       A1:P0|A2:P-1|A3:P-2 ."
-	" C0-4:X2-4:S+ C1-4:X2-4:S+:P2 C2-4:X4:P1 \
-				   .      .      .      X1      .    0 A1:0-1|A2:2-4|A3:2-4 \
-								       A1:P0|A2:P2|A3:P-1 2-4"
+	" C1-4:X2-4:S+ C1-4:X3-4:S+:P1 C3-4:X4:P2 \
+				   .      .      .      X1      .    0 A1:1-2|A2:3-4|A3:3-4 \
+								       A1:P0|A2:P1|A3:P-2 ."
 	" CX1-3:P1 CX1-3  CX1-3    .      .      .      P1      .    0 A1:1-3|A2:1-3|A3:1-3 \
 								       A1:P1|A2:P0|A3:P-1"
 
@@ -334,8 +332,8 @@ TEST_MATRIX=(
 	" C0-3:X1-3:S+:P2 C1-3:X2-3:S+:P2 C2-3:X3:P2 \
 				   .      .    C4:X     .      .     0 A1:1-3|A2:1-3|A3:2-3|XA2:|XA3: A1:P2|A2:P-2|A3:P-2 1-3"
 	# Local partition CPU change tests
-	" C0-5:S+:P2 C4-5:S+:P1 .  .      .    C3-5     .      .     0 A1:0-2|A2:3-5 A1:P2|A2:P1 0-2"
-	" C0-5:S+:P2 C4-5:S+:P1 .  .    C1-5     .      .      .     0 A1:1-3|A2:4-5 A1:P2|A2:P1 1-3"
+	" C0-5:S+:P1 C4-5:S+:P2 .  .      .    C3-5     .      .     0 A1:0-2|A2:3-5 A1:P1|A2:P2 3-5"
+	" C0-5:S+:P1 C4-5:S+:P2 .  .    C1-5     .      .      .     0 A1:1-3|A2:4-5 A1:P1|A2:P2 4-5"
 
 	# cpus_allowed/exclusive_cpus update tests
 	" C0-3:X2-3:S+ C1-3:X2-3:S+ C2-3:X2-3 \
@@ -448,6 +446,12 @@ TEST_MATRIX=(
 	" C1-6:P1:S+ C3-6:P2:S+ C5-6:P2 .  .    P1      .      .     0 A1:1-2|A2:3-4|A3:5-6 \
 								       A1:P1|A2:P1|A3:P2 5-6"
 
+	# Creation of root partition under an isolated partition is not allowed
+	"  C1-3:S+:P2 C2      .      .       .     P1     .      .     0 A1:1-3|A2:2 A1:P2|A2:P-1 1-3"
+	"  C1-3:S+:P2 C2      .      .       .     P2     .      .     0 A1:1,3|A2:2 A1:P2|A2:P2  1-3"
+	"  C1-3:S+:P2 C2:S+:P2 .      .       .     P1     .      .     0 A1:1-3|A2:2 A1:P2|A2:P-1 1-3"
+	"  C1-3:S+:P2 C2:S+:P1 .      .       .    C2-3    .      .     0 A1:1-3|A2:2-3 A1:P2|A2:P-1 1-3"
+
 	#
 	#  old-A1 old-A2 old-A3 old-B1 new-A1 new-A2 new-A3 new-B1 fail ECPUs Pstate ISOLCPUS
 	#  ------ ------ ------ ------ ------ ------ ------ ------ ---- ----- ------ --------

-- 
2.43.0


