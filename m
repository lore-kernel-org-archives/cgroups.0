Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039733;
	b=C39ts/PY8gC1SBRguWqtYeC86ymOxtvvhr0MfAiEAyx/oAYPMcEnTbjyIWSHvOtXBjDh
	 7JHIMPtIRUns3zeavlgZIWOJV55/rShdeoZWppuTlInAyAurZjlLI9etfs5ZAOYAjZjpS
	 sBQ3hA3oKrAx6LLkTNqkdmocbje8T0JUwcyO32BXOjKpp0o/gI376GUizMiTJUOMhveep
	 Vu7WRbu1XMwiT6Tya+XsucbTdCjMS3De8r8k/jErSR1mWmRsUXBd5/RlFWhQnhHVZT1pd
	 BD067BROz/Qd1Cx1Tl9ILanDPTTKY1G9Y8tOwkAxkN4TYfvM4mVXEpBC7vd2BeZ4+dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039733;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qo95FqGGztxFmdc7NIz+0CEKEUBnebUzKkmWu5ECV5A=;
	b=a2kUN8EaBEkssbIs5sa4U/J0IxeEYR5S+izMY0H3r7TPY2xDJSI0W7cUZYW0clT5HNbx
	 n2Jnf/btB262FoOJvruW+0VJK/ISESThdtNn1zMw3DafCNmLL4oBNXTgnSFNOvXsdy0mw
	 94+IHOfRk4HWrZge+SAn1OuvcB1mou7JOMtDDR/fnZMSypoOPRYxP5TXAT4or4s99A4VI
	 93trKrMbmR0UjySatnTjeVAviTyufw8OBZGd3PxgNx2IomecXe3TLNbLNshPTHvG5JkqG
	 0CquoVurkLo9F5kqWWauh1GJm1q1u4LRtBHBMMrOgl1TgYEfGrdMFoG3w2sKKVpcqcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLgensWP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD88A606A31A;
	Sat, 12 Dec 2026 01:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLgensWP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797039733;
	b=oxCGOSyDMbGh498YJdixc/VxC5agD7XNiLRnQ2cELvoHNi/XctcvBXFdUBGP5iJm/mIF
	 BMkNjbsShADS2Hl4j8zFMgZyAOk7xMzqjy96Hc8TEm9viyPlKrFDuxAOkG0f8JifK61jg
	 E60n9MstFJgD1kJhiw5NLIMsUoK3WC6uphcqS3F2ONcxeySoe72niT/xK8ftNxwIpqhFu
	 sPWdub0Z9jkCkoLC3hTLdyfbt2tgsJu9216Mwf06ivkS/tpuVAj3FDcjvccH9nyOpmZqz
	 q3fIIPYzWGMm1vif0UhVKvvShx/RLQsgq9iTZtNHp67G6haVJZpJXnZfrOoVnHvOEBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039733;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qo95FqGGztxFmdc7NIz+0CEKEUBnebUzKkmWu5ECV5A=;
	b=ta7PmaKbD6q7ej9xoZSwJr+1rpv6vA+fqm3/IWtTswxnp9AW4ELK/9nDiDkCKgaIU6vD
	 qAajArf+0aX2k7w7ublOoMqJBg/401Bwbdtb9r5q2HoY1KUO11Q7Ca05Cnh6kOLTUV5yf
	 tO8EGkCWhaANW8e6j/C3z8tNUKbJw0lSJp3PmeyjPtSO1GuF9NDUXCqZqAm8dGllWNlpr
	 c2qP8oQPhKW9y8nTGHDKEgMjjZB4JviRGQ1xyDmBGJ9cU5hGm3IMC/I7bc5nyu3HJlbcc
	 VLYbqss9Eh2IjCFA8CQWu51T34Y237tuznn3U29zM2SuYmhdKxlfVJSHAdeT/CAOpdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D5931F00936;
	Sat, 12 Dec 2026 01:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039733;
	bh=qo95FqGGztxFmdc7NIz+0CEKEUBnebUzKkmWu5ECV5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZLgensWP68h+AUcDMHWFmxm1DLt4JL1aEzK/W8lNrMXEYDPb+JbALWGn0LcTJzqrj
	 CD+iHaag9asr3yQ4pVkH7FjXe2PV10jiZygqPqCXU8/iSB0vcMVAS1WB55hBRknUHp
	 bJaYKEG9PDiKPXfcvvZNoB6q9DcWImaktR0ngyPls8uFH/qshc6aMfnedO9PTR11OJ
	 lqBumf9rHvCiEZACJLcO1F1VQNB1zTHGDAwBIU0Ne9TTCIDpL+ZHUH2m5d+/DW/txe
	 wSXCxnS9vaRkyMFbqM9M+Q+wDyMerzKk+ociOWewSLO+TJddPWnl29ENYFnkZw0s5n
	 YHG6LEsYuscsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9126D52BD2;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 01:14:38 +0000
Subject: [PATCH 6.18.y 2/3] cgroup/cpuset: Fix incorrect effective_cpus bug
 in update_cpumasks_hier()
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
Message-Id: <20261212-cpuset-618-v1-2-0e68ba381677@certik.com>
References: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
In-Reply-To: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
To: stable@vger.kernel.org
Cc: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, mkoutny@suse.com, 
 cgroups@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797038077; l=3438;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=83fA7b/qnzKNoRoJ6K0UuADvtgJbX527VK2HZl0W5P8=;
 b=urQ9Pd+17g2K/PGRdH46Xul/a6xqANHSOM1mCkDmmO9ObTUnOWP64WspZIQsNnRKnWOTIRv//
 nP0AM9wHvIyDFOrHzZNRBV1WUp9D4Q66RGttmv1WPfiGYYpmrxVRKIl
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Waiman Long <longman@redhat.com>

commit d3873b45bea4cc99d135922cdc89841164f33855 upstream.

With the introduction of cpuset.cpus.exclusive, the computation of
effective_cpus differs depending on if a cpuset is a valid partition
root or not.

In update_cpumasks_hier(), effective_cpus is computed early
to check if the current subtree can be skipped. Later on
update_parent_effective_cpumask() may be called which can change the
partition state from valid to invalid or vice versa. If the partition
state changes, the previously computed effective_cpus may no longer be
valid. Fix that by recomputing effective_cpus again when that happens.

Also add a new test case into test_cpuset_prs.sh to verify this change.

Fixes: e2ffe502ba45 ("cgroup/cpuset: Add cpuset.cpus.exclusive for v2")
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ adapted to 6.18.y: enable cpuset in ancestor matrix cgroups ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only the selftest matrix context differs (cpuset enabled in the
ancestor cgroups); the cpuset.c hunk is upstream's.

Tested on v6.18.67: a partition validity transition that leaves stale
effective_cpus on base is correct with this patch under QEMU/KVM.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/cgroup/cpuset.c                            | 10 ++++++++--
 tools/testing/selftests/cgroup/test_cpuset_prs.sh |  3 +++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index e9c88e737c96b..44a5ba0480859 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2452,10 +2452,16 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
 		if (update_parent) {
 			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
 			/*
-			 * The cpuset partition_root_state may become
-			 * invalid. Capture it.
+			 * Capture current partition_root_state as it may have
+			 * changed. Recompute effective cpumask if changed.
 			 */
 			new_prs = cp->partition_root_state;
+			if (new_prs != old_prs) {
+				if (new_prs > 0)
+					compute_partition_effective_cpumask(cp, tmp->new_cpus);
+				else
+					compute_effective_cpumask(tmp->new_cpus, cp, parent);
+			}
 		}
 
 		spin_lock_irq(&callback_lock);
diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index 73ba95b83a4f1..5d70921aa5ab2 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -295,6 +295,9 @@ TEST_MATRIX=(
 	" C1-4:X2-4:S+ C2-4:X3-4:S+:P1 C3-4:X4:P2 \
 				   .      .      X5      .      .    0 A1:1-4|A2:2-4|A3:3-4 \
 								       A1:P0|A2:P-1|A3:P-2 ."
+	" C1-5:X3-5:S+:P2 C3-5:X4-5:S+:P2 C4-5:X5:P2 \
+				   .    X1-4     .       .      .    0 A1:1-3|A2:4|A3:4 \
+								       A1:P2|A2:P2|A3:P-2 1-4"
 	" C1-4:X2-4:S+ C1-4:X3-4:S+:P1 C3-4:X4:P2 \
 				   .      .      .      X1      .    0 A1:1-2|A2:3-4|A3:3-4 \
 								       A1:P0|A2:P1|A3:P-2 ."

-- 
2.43.0


