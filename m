Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280766;
	b=VXWI2BkHYPD6Q4NUiwnv8QWTtRg1iWE7BFmPFIDSyq1P+oZtO8IqU9TjKosqH6SYSVqp
	 f7GjhFTl594awbwDefDeV2iYfbKV5Xvb10R3rmy8HVFJdSZVI4gOgIq7J++BN/swhL3Ln
	 T36krg6xl3SyE15XOz2ds8uvcurCavI4rsUeR4EFGWelxd1KL/2Zr0UN2BG8C7uR68f72
	 oZU9nv2BU28GqteKoypSChfpovTg2ismX7+KsGv98s7N2jOHM/Y6O0sb5jnnmhNpYTuNt
	 aCUlUNAwxoMqdF8cFVfNb98PxuEcpPhWye3EKgGxUxnviY0UlhHWjkDXa/a0a0LxuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280766;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lizox4UlsfYazLTC1dSZYCYjka9eyn2G2Nnx82F0Jcw=;
	b=XT7rpsWd8FhnNK1nCs6D0apIYqXS70wFFJdaDaW1GwqFvVGFDs+04xb9U+1l7wR3WHiH
	 D+8FtUyCvffkhJ8q83uB37jy6SFDJ04mE1moV1b9YRQxaH/rA/zn8Vf35hxoYTsqwmfxY
	 4toILdgFJ5AQHQf2p6xTJpWwlkG7fAzUmlNdOqXYte2OYK2DWw8KdeIlYpPa7OkbbfOlM
	 f057rJ3sAgST/+BsNIoEb03lPcE1UBHVE6+SyGHFwyFJxna9DUuJGQRN7HlwrGTl6jyJ/
	 dyK3OmTgoStEsm+hvc+BMQNvw1RZ3/YTrEI9ZyQEhGx/g8FzRlf7hn07ZlCvRZVJWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LVq1kLj7;
	arc=none smtp.remote-ip=95.215.58.235
Received: from out-235.mta1.migadu.com (out-235.mta1.migadu.com [95.215.58.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E669606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E669606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LVq1kLj7
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9Sc6FZhh/UzJqtS1oJLZNiimKmCt0jXKwcAgZncm7FE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280762; v=1; x=1798885562;
 b=LVq1kLj7zXsosqFEXJs6WsH3Xd7Y4dXqWUxFD3MMPwGsGaiTS41OB97FQlOJ6kTc9X6tOEDa
 7SfpWQHXqjWaMX4+mYx9EOfZLqgfqR6srPoUH//sOUK/EB74y6MKJ20Ax8oTeK8m9XvGC2nSyw+
 RhWDwxlSkFgb7FRygQAqadxA=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b2cd2f6ad85f66df;
	Sat, 26 Dec 2026 10:26:00 +0000
X-Mizu-Trace-ID: b2cd2f6ad85f66df
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	cgroups@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH 0/6] cgroup/cpuset: use static scratch masks for runtime cpumask operations
Date: Sat, 26 Dec 2026 18:25:38 +0800
Message-Id: <20261226102544.2971509-1-ridong.chen@linux.dev>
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

Several cpuset operation paths still allocate temporary cpumasks at
runtime and have error paths for allocation failure. The partition
scratch masks are now allocated once at init time, so switch the
remaining paths over to them and drop the runtime allocations.

Sashiko review of patch 11 of the v10 cpuset local partition rework
series:

https://lore.kernel.org/all/20261212102341.44275-11-ridong.chen@linux.dev/

found several issues whose fixes depend on this cleanup, so send this
cleanup series first.

This series applies on top of Gregory Herrero's "fix CPU retention
during partition teardown" series:

https://lore.kernel.org/all/20261218194531.43814-1-gregory.herrero@oracle.com/

Patch summary:
- Patch 1 factors clearing the shared partition masks and the lockdep
  assertion into get_partition_tmpmasks().
- Patches 2-4 convert update_cpumask(), update_exclusive_cpumask() and
  the hotplug path to the shared partition masks and remove the
  now-unused free_tmpmasks().
- Patch 5 reuses cpuset_scratch_mask in the housekeeping conflict check.
- Patch 6 routes the remaining cpuset_scratch_mask users through
  get_cpuset_scratch_mask().


Ridong Chen (6):
  cgroup/cpuset: add get_partition_tmpmasks() helper
  cgroup/cpuset: use static scratch masks in update_cpumask()
  cgroup/cpuset: use static scratch masks in update_exclusive_cpumask()
  cgroup/cpuset: use static scratch masks in hotplug path
  cgroup/cpuset: reuse cpuset_scratch_mask in housekeeping check
  cgroup/cpuset: use get_cpuset_scratch_mask() in remaining users

 kernel/cgroup/cpuset.c | 83 +++++++++++++++++++-----------------------
 1 file changed, 37 insertions(+), 46 deletions(-)

-- 
2.34.1

