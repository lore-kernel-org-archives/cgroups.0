Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404123;
	b=BZijALE9fqXrPY9G20ZV2gKfxJ7DKjSYrcwoSQdkMh7ZKA0BXJed895MSCKXpCNoZnYs
	 6KIowSiRbzIT/v2QqWE3g3rpBlRYzkTWkC2KSSKSZLlsdx2wFEvt31lc3Iw1ohWDIwEGQ
	 GM5wRDoe7g0L9ovmhlsyc7AtW+rU8BNNxabKYdPyRzR6s7DDUtfn53KrE0pLVCku/VsPB
	 QRAuDouvXZh8ANB91TxkUT6PGD29Hjm8Cpjs9YSP4ikhyudZVe57t8TFBIHuu7hkQ/avv
	 5QG5IalspgWAXZ8f86VN5442zMMHPGoZdDTqJKgI7wROgwpo0gtkIbWdcPWeDB8NOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404123;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=Kz+2/u91K93ctNqTADbXm2soST1zJdHz22bUzPblGjs=;
	b=yyW3vT8S/dvtMl2fMPvqNll/xPjXYSODaQD4WUWekmr1Z1isLnDyu8jaYbdfmbIQEHFp
	 xDhjiZowomAUeIQymdT8+ZgDRR1FVdxjVjhPYIQgHPxzZb7FPQGOFEEp4B99OWtn1dlJS
	 yEZ5HHRe0gDpJrfFN/T3esp6Sa+L/HzbnYEJzKKTVGxMul639S9exg/0CASvxYi4HD2T2
	 tpFiucHT3p6ieydzTMlO4n+rjoTHIfnQ/fHrTdxe6ct7rCKSZ7MiE7CrcPicvps/NaqLf
	 85IJQGmBgokKnWZzjZCWexWLuWK/XmYpgdDAPEEUz4Mxpiz7vm7ihR1Sc3y8ojGWyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWrC1ANd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80C0606A32F;
	Fri,  4 Dec 2026 17:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWrC1ANd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696731F00A14;
	Fri,  4 Dec 2026 17:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404122;
	bh=Kz+2/u91K93ctNqTADbXm2soST1zJdHz22bUzPblGjs=;
	h=Date:From:To:Cc:Subject;
	b=oWrC1ANdvY27FfPGJgVFLCjzaSnehfkUwSOxD7Oq+pX49u1+mq1Xaw9VM0d1vft9D
	 yWZfeGRcLcv4/zRBFNA8Kk8/eMGZZCYjVh10esb5CIYt3w3vd9EYT7aDwJfvPzsuk+
	 RS2A1sqlRvAQWXBsED0ESFLn0u3dScII/rSrR/TVJXf1Vh+o+IMm6Y0qDLIIrRsY3A
	 hHHhWnzuYEGZqNQBgn4SRqI7tet4NMnEm+ImOU1ABsZ1cgkOWbpK+6OIdB2MIYqslO
	 nwa5R5pTERwrLugaPcnecJEayU/7JVmeJZwB9rLk0dh2poB9pMY3FgE5rHSOYi4463
	 bo1Cv3Yd/yU0A==
Date: Fri, 04 Dec 2026 07:08:41 -1000
Message-ID: <6f737929ece308e4124ff09adc7bb64b@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] cgroup: Fixes for v7.4-rc5
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

Hello,

The following changes since commit c99f50e4acf86bfbbe313d79f281d83be1763260:

  cgroup/rstat: disable preemption in css_rstat_updated() (2026-11-23 20:07:41 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc5-fixes

for you to fetch changes up to f7d2a428108d90a4e3fdd2c4d7e4660e780855ff:

  cgroup: Preserve sign for fractional input (2026-12-03 09:26:08 -1000)

----------------------------------------------------------------
cgroup: Fixes for v7.4-rc5

- Writing a long fractional value to cpu.uclamp.min or cpu.uclamp.max could
  divide by zero, and negative fractional values lost their sign and were
  accepted.

- A cpuset partition update could free the scheduler domain housekeeping
  cpumask while a reader was still using it. The fix is in the CPU isolation
  code and comes through cgroup with Frederic's review.

----------------------------------------------------------------
Chris Down (2):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()
      selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min

Ridong Chen (1):
      sched/isolation: Publish new HK_TYPE_DOMAIN cpumask under cpuset_mutex

Zhiqi Zhang (1):
      cgroup: Preserve sign for fractional input

 include/linux/sched/isolation.h           |  6 ++-
 kernel/cgroup/cgroup.c                    | 52 +++++++++++++++-----
 kernel/cgroup/cpuset.c                    | 12 +++--
 kernel/sched/isolation.c                  | 23 ++++++---
 tools/testing/selftests/cgroup/config     |  4 ++
 tools/testing/selftests/cgroup/test_cpu.c | 80 +++++++++++++++++++++++++++++++
 6 files changed, 153 insertions(+), 24 deletions(-)

-- 
tejun
