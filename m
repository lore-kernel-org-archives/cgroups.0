Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039734;
	b=jiVQSY4cV41GTFUT1fEPBk+Gn5fpmh9aWNYZEwGJiIvYgw0/XroQiFgfBCJM8afzGkef
	 YKTQCSeUkpEi7OMwtxCtFzyBb8Hm/9sVQPGQWF9cTtIZyE6hrRmKJm2MWyfgpsq2H9T+S
	 YXNE3F/EWKPn2I0CNeMWx+a/X2P4xGGT1bZjQY8ygzpYUFU8mwpWGnh8RQnhHKg4D6dqP
	 9fFJRnwheaFDojFVx9EzuYgG3TRDjviKhjIrZRYzO4qlPRLxBrg/5wk1Z4022DFGusk3t
	 e2/yvsPGCDNq10EZVv7bOtls0g4ffNkWAj40/LrpWFstQjsV2/7mPfgxg8jbj0MBjoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039734;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=24Rc2u4ZfSx40V0L5KGW4xQBGc2K8GBJ6ZFzaIf2lVU=;
	b=NFN/Lo5u2MFkEH2uYnjgo16B5KRNDi91FdwyQR/HgRT+bbGdNJB/txvNHqo72yg4hmEW
	 51pDSg56tBhF1NwmgxGdOxexYgkzE+47Q8w+7+tIRin8EzvUke8Ru6MotwRtQsDp/wi6M
	 pOjs/+/Y2Gxiac0sH8gCNJA/41DsvDiveZnYaobOc8YuoXWY8jyNFkr7wl93GBQRSbdTD
	 NAUqZdftB1SY7iZ7k88nVM4xtmUcNL5jGbWN675OnSC9T7VPEYG0J3YQWS6ghUPeH5uAa
	 tFm3UMCpwiATx1RZuOO/jR0h+isMQxhILQqC4+RgT1Jh42TiRyLkjTek5zvZEPdeQow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djyW+MeR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E62606A329;
	Sat, 12 Dec 2026 01:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djyW+MeR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797039734;
	b=Ht69StB377PEhnPu+EWMNnN80Qzlk7foAtd2Oh2CPRcYB0+cUsPjDQQbUsQIXBCIEjmZ
	 ioYKadA1kx9WB0X32xMrB92kB9kzGse4o0fPOtRIJK6xQ6fTYS06xb5jXJDJ7jOCxvMI6
	 B29fnTLYbO6mijsUdX4ZsbXZGVZtrUHxLsZQNDtcP8VZMO2oyBZtR6q0u0hqh1SiV8aCz
	 qZ4+DPQbZg+aB3/LyxyVSJy4Gp4GLMVyZptWHszVb/4HLiqgNt+IDQUcZZKeodzbfSdAj
	 ge9Vzii4Ffy7HijXjpolO2M1vJfPO4LIByleeTLoLGf1IzB9EODWpJPDDUZdPk2HKyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=24Rc2u4ZfSx40V0L5KGW4xQBGc2K8GBJ6ZFzaIf2lVU=;
	b=0xqddpScQY4EuGHl3sAwCWnd3LXyjowzcW9ugE7R5gv2e7QzjFN4CN0jBNRiRqegVSI9
	 qjwAYOeEITYdd81d/KVt/gDA07uiXD6/G/YDyxjQUby15j5iTP92RbsNEinmiNDfzpnWh
	 h2F0UuyHXmeAXZAQIRKIujm3Ymf0ZZZi3ySkScymRduDrCa8+iBka6jDvo7nQ6mzcI3Ad
	 +dYfcZsQISFkh17Ty1kaMl1pHlV4U0lZSkYcXAtxpg8D/8A7KwUo4/xt16Ee+ax2yS7Es
	 D0gw4jYl/StikBMo3QWIzT6BYESj0fW0RtxpWJOf0oVq/fnEWqC2863Lt6jgP2gBVhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42C641F01564;
	Sat, 12 Dec 2026 01:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039734;
	bh=24Rc2u4ZfSx40V0L5KGW4xQBGc2K8GBJ6ZFzaIf2lVU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=djyW+MeRoZVQQ1cGYJLgkjslIH8aFGLGjmPgnRQ13x8JuLrgRD9Nm5gnZdqenSMny
	 dW9QhAZrTkPil90N9izds3Jf+PwdEO9IIxgorpr0X0DT5UUS00pN5DD5+mpGUI2HLk
	 nX2fELuEfY2iCyFyggjxbhAfvehorj2+91hP14H96NISwJt6s6plJANnpv3v7UWyg5
	 VQlDgqeL4I0UL90yQod/Sztty4n52DKWpzMapmGOPzuY/EeeLb8SzWKPWs7qm5utdj
	 WXHsyJ0yCTcuGQ+v79ouQZMuDOgtg9perReZ/JXSI8yZqIdA9uRhYgOFfNrjsw3Ln3
	 k1kilfGgXa59A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C403752BD6;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 01:14:39 +0000
Subject: [PATCH 6.18.y 3/3] cgroup/cpuset: Don't access
 cpuset_cgrp_subsys.root in is_in_v2_mode()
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
Message-Id: <20261212-cpuset-618-v1-3-0e68ba381677@certik.com>
References: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
In-Reply-To: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
To: stable@vger.kernel.org
Cc: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, mkoutny@suse.com, 
 cgroups@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797038077; l=3053;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=L4sMPnZAxv7P30eNx341uQd1H1rJRzyn58QYT1USb+U=;
 b=LSXBgOUnUVh91Idfj1G8OljLjqhPXCGsqWV/JtAFiYfpnj6dcDgj8MvBYz4m3sMdTmlw9Wngu
 2qkquXHlkqKC2plrMX3okRAlUJvXCNudLw4Oo0e8af29L4/vexzepmV
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Waiman Long <longman@redhat.com>

commit e06b678e3b4e12fdaa0b51a7a5a54abc5dbd6469 upstream.

After seeing the patch [1] to guard is_in_v2_mode() with RCU, it makes
me realize that is_in_v2_mode() may be called in a context where a new
cgroup filesystem is being rebound with stale cpuset_cgrp_subsys.root
pointer. Avoid this potential UaF situation by adding a new cpuset_v2_mode
flag which is set when the cpuset_v2_mode mount option is used. This
flag is written into only when cpuset_bind() is being called with a
stable cpuset_cgrp_subsys.root value. The is_in_v2_mode() helper is
modified to read the new cpuset_v2_mode flag instead of accessing
cpuset_cgrp_subsys.root directly.

[1] https://lore.kernel.org/lkml/20260929084124.626693-2-arighi@nvidia.com

Fixes: b8d1b8ee93df ("cpuset: Allow v2 behavior in v1 cgroup")
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
The cached flag sits next to the other cpuset globals in 6.18.y; the
logic is upstream's.

Tested on v6.18.67: W=1 build of cpuset.o, boot under QEMU/KVM, cpuset
v1 mount with cpuset_v2_mode plus a later cgroup2 mount on base and
patched. The race itself was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/cgroup/cpuset.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 44a5ba0480859..e9b258d41cbb0 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -88,6 +88,12 @@ static cpumask_var_t	isolated_cpus;
 static cpumask_var_t	boot_hk_cpus;
 static bool		have_boot_isolcpus;
 
+/*
+ * Set if "cpuset_v2_mode" mount option is used
+ * Cached at bind time and not lock protected; accessed via {READ,WRITE}_ONCE
+ */
+static bool		cpuset_v2_mode;
+
 /* List of remote partition root children */
 static struct list_head remote_children;
 
@@ -340,8 +346,7 @@ static inline bool cpuset_v2(void)
  */
 static inline bool is_in_v2_mode(void)
 {
-	return cpuset_v2() ||
-	      (cpuset_cgrp_subsys.root->flags & CGRP_ROOT_CPUSET_V2_MODE);
+	return cpuset_v2() || READ_ONCE(cpuset_v2_mode);
 }
 
 static inline bool cpuset_is_populated(struct cpuset *cs)
@@ -3952,6 +3957,8 @@ static void cpuset_bind(struct cgroup_subsys_state *root_css)
 	mutex_lock(&cpuset_mutex);
 	spin_lock_irq(&callback_lock);
 
+	WRITE_ONCE(cpuset_v2_mode,
+		   !!(cpuset_cgrp_subsys.root->flags & CGRP_ROOT_CPUSET_V2_MODE));
 	if (is_in_v2_mode()) {
 		cpumask_copy(top_cpuset.cpus_allowed, cpu_possible_mask);
 		cpumask_copy(top_cpuset.effective_xcpus, cpu_possible_mask);

-- 
2.43.0


