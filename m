Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039732;
	b=C0MeyQsna0VBh7t5Snbrt9GpyiAcFzDxMaldd0o9E4nhF+qutYu+hR1wIIRFds7ZPnZW
	 8yb10dRBaL9Bff27Ail61XFZlpULpTNQw8lGzzkEArKF3x+dDR3c/WcmnRthfzgHHB9n4
	 EbUlSEG+6gqqmx9Gk4phung087FZtZOqWewtZGf/Q/NjOluB11hGYoLUALEMlc5mrkCV5
	 tZhmhSCDiWP94PajjCkx47uhYBm6HBeaAbLwxiVBxA8wOJGpKtozMMKETduGD+2WpGKWA
	 3IdbWQyBCniF4gUIRFxls5sZ7q0BktTl3MWiCN7A0ZAJ5XLhOQsA6C3bH0hsDd35OdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039732;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aBn1JkaPPNBoBxRyluoyHnkjhS2jpYSh7GvjXI0Rk+g=;
	b=O6kIsx/1VvPNVm7YB7AfQijo3XH7kyBIm/2D/tDRWQGoj66Fs+0rzFiziWrwLaFo1Ann
	 tJPTL07PrFCzxRacJDxbvhl2WHfJYRAZX5phW3LtebWzIPpEtO1M5fwDrHYBs8OjKQH9i
	 hOKaAGIyV/uLcVX/kqDo7hxsNWF8lfX/wjt9zeDovSNaaaDMr6x1Boq43gwUFC/BmxRxv
	 Qyy1mRhuFiaLhQ3rYJ7owcBweccoL8p1wMXoC27y1II1Q0Z1+s5ebdbSA9J6Rwmoo/IAg
	 4PlE1rhs/20uWImcTy5JFyy7qJTCJSopAuAIa3FTz7ZIl55SRYhr4otTjd1LDBUdR2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFn+s9rj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B6F606A31A;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFn+s9rj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797039732;
	b=AT/FqJEVJ9IjZ/gFHMa/mLsruloI5hM1lgyUdWyItbxFkGnJZ9mhu4d3UlIVp4rM4/8s
	 6kKt3ySvKfs6nUNeCRJuaY9BMlQWRXHbvXjKEbvY3sI/VsRCgwNiTBSGx5aQB7fsziqmS
	 VhRpQX+D1iwRoPiC2cOrjCJnPnRPYkRGFC+MqPC7XA/nZYRr60zw7yOkxRGguJO8IQJlX
	 mgizTWbI14qZ9s6kgv/dfwlM/0u+6rR4NHXrfiioWUAHxmpCBrGgJ8QZ0Rwji8Oox+cls
	 lGLaU/YfotiWN3aauXq9cEFp5bdf74PDZKLxeh2GEvmH0F+pT28d3T2FcCtHQKAgdLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039732;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aBn1JkaPPNBoBxRyluoyHnkjhS2jpYSh7GvjXI0Rk+g=;
	b=Fk4LwTPSl1bGs97bWar6Cj2To7TFGEUeWLs100sUjlD5CUAvG8kn0xOazSwhz4UiZvX7
	 4FR9wo8TZjbJkBtI0XkHRm7R2OUzHkf/kXRd1k7+a0pJ6DjLRyhBQAeB0Z/BqBJLKsJI4
	 U7sTNRoiCoKYHOdbSIe1xhz5l1bTxdLgrYY5sNVvT4mhTq2lOmM8pIqF4fz6YaCC+XN/M
	 vdd+1lPzAKC95Qdhgh0T635Fr6hAJ/kDyzKDjnumsb5nhHvx2Zd0YKhep03Fs17sXaGUp
	 gjlr8/0JwRYlfVwrDwYGG5Op3x991pyQt6VT4QLANxMS3kwCQfvszDOCSSjqvrWr56g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BB881F00936;
	Sat, 12 Dec 2026 01:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039732;
	bh=aBn1JkaPPNBoBxRyluoyHnkjhS2jpYSh7GvjXI0Rk+g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IFn+s9rjOAXvrC5JDcR8ETBaM/RrhKg5WknzZuvZvhxlUuc0PX6633LAzzxalBn3o
	 5U0UOFzftZZol/Ygyok/SM/0CA1II7LJXar3A0UradE+5ORlwZV8ApTqf7vPWfPYYT
	 48RvLUu1NdSBFYXZFSie5asNXtkFeqcct0j2pP+VLMPI5adB1DvOj6TmTXw/UTSR6k
	 pPlaJPmjmVAsP+WsznH5Bnno7tM967JdDUDu2lYKRz4zhtvp7eoEqWSKw35aW93hRz
	 rJKvRfGoOk89jMTa7KpTQS5NEndB8fDpUVX8/nLMAoTcpTe4q2ljbhLenGB9aBard9
	 0WlKf5BkQBARA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D6A352BCA;
	Sat, 12 Dec 2026 01:42:11 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.18.y 0/3] Three cgroup/cpuset fixes for 6.18.y
Date: Sat, 12 Dec 2026 01:14:36 +0000
Message-Id: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAPyfHGsC/0WNzQ7CIBCEX6XZs1sFLTZ9FeOBn63FGGhYajRN3
 13Qg8f5MvPNCkzJE8PQrJDo6dnHUILYNWAnHW6E3pUM8iCVkEKinRemjEr0KNy560Z9UvKooQz
 mRKN/fWUXUK3o2zdcf5wXcyebq6k2jWZCk3SwU0VMweUYH1j5/v8A2/YB4G1hFqEAAAA=
X-Change-ID: 20261212-cpuset-618-1d755fa4623a
To: stable@vger.kernel.org
Cc: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, mkoutny@suse.com, 
 cgroups@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797038076; l=1758;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=SLuvM9Exo8Pi97no4hjrUUCW4jIbMQFUHzjuuJLfbF4=;
 b=0McjVimbi3CsgzikTDoFfWj8ONXzJnBnlvHCB3VE/t05UmTIz0RkaW6xi2DRRrzaVLpc2Wjh7
 Z/x9dkjTY6BANh9MobrtUQ+wiN6heqf2ANp1jyyqaS3nW/rX/3sIUAH
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

These backport three upstream cpuset fixes (CVE-2026-139194,
CVE-2026-139192 and CVE-2026-98972). The first two are applied in
upstream order; the third caches the cpuset_v2_mode mount option at
bind time instead of reading cpuset_cgrp_subsys.root later.

Tested on v6.18.67: x86_64 allmodconfig W=1 build of
kernel/cgroup/cpuset.o, base vs patched, no new warnings. Both kernels
boot under QEMU/KVM. The selftest rows added by patches 1 and 2 fail
on the base kernel and pass with the series; test_cpuset_prs.sh
otherwise stops at the same matrix row on base and patched. A cpuset
v1 mount with cpuset_v2_mode and a later cgroup2 mount behave the
same on both kernels.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Waiman Long (3):
      cgroup/cpuset: Don't allow a child root partition under an isolated parent
      cgroup/cpuset: Fix incorrect effective_cpus bug in update_cpumasks_hier()
      cgroup/cpuset: Don't access cpuset_cgrp_subsys.root in is_in_v2_mode()

 Documentation/admin-guide/cgroup-v2.rst           |  4 +-
 kernel/cgroup/cpuset-internal.h                   |  1 +
 kernel/cgroup/cpuset.c                            | 45 +++++++++++++++++++++--
 tools/testing/selftests/cgroup/test_cpuset_prs.sh | 25 ++++++++-----
 4 files changed, 61 insertions(+), 14 deletions(-)
---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261212-cpuset-618-1d755fa4623a

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


