Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871059;
	b=4egPQj2eHf3lDB+Thd5RwVwtWlq1JCa96YMJU4ENzhsNxZGKJQAvdDdDMwRLE69Kxqz7
	 05bmp/TaKUc0ixO75OBDrV9aRti+ffzIAeLSwiymsAurFpDSDosRWHIPv/DHkHbQ9d+fD
	 gs/IS3OrWxwl7i5oRjOfq2h1bkRBPyKq8VF2zUTahe38bQh2gdDFySVtAWBNrb1wyl1Ty
	 5vdixWC7gqvbZjRmJ88bB/aACpFNxu3TkHYz2Hiy4/kZkRhzN204Xx7JrL0nemS2vyvcj
	 lX+oBrOAM6MS0ntD11VQLvD5jPsMkO34LdtBWgwMHXIX8osbBreRRx6ZwHVug9nD2GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871059;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Eo+C/bm3KqAbBKsX3sa38vedOuQ/P2cgUvxuwbdzEkg=;
	b=I15D1B1dyVapxPgCwFew9xVdF/MjxnlXPypFzzGpbYp5AfIcIBU+f2LbpMM3dDT7cJyE
	 1NHUdIjF1or9uWBqP09cqL95J59IcoFGCdTClxmkQbzeMLexYhajc5/V33hWo+TcSOivc
	 /nO6p14oA1ytNU3V1wGHMhvXDxR3/iM/YKhikDu9nW7jLtMHo3t9kUC7xbxAuV+0zrWOg
	 TbqtLAkPfW5XLHsm/XzTnOrOSbaGVv6CQmY07x6z2UBETKH4XWkMXXNuaU7RlpjRxK2zp
	 FsFWpgXU2uZm/Ml2E7u3GeAz+MFaYdg/OtceLE8WcCYHTWjYb6xIzvlK8EqJO0u33EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5HGK4Yv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC58606A31F;
	Sat,  2 Jan 2027 06:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5HGK4Yv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871058;
	b=adBGQqPiexFtY0CGlww952Rx11yztCa2mTQ2gt25gRa2kYCvOodPj68aTL5mKlUQw8Op
	 KluIrFppV8bNx5lmFCsMTRiRqYYBwR9M5BKrcxiSXsLEbu0oAfVG+L/xlEt2lCF1DGm6A
	 Fwhsc+WpkVsYG1Kxd89qIsm5ot+zM4VlfuyxiXawxFm6CJd8PvGS/xMLMlYUBW+/TAQX3
	 dpxEzyh8eHq/LTrJ5HbOwchuiPwaFUKMLsP5cqGF9F1g32qC2dzGtmNbxjgj/CaDbAmTd
	 fOJet0wLz0K9GreLSEimJDJeEyoAU5XasYyEjLhMwPZFrk2lKO22b3JQ0GMOIRxh/gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871058;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Eo+C/bm3KqAbBKsX3sa38vedOuQ/P2cgUvxuwbdzEkg=;
	b=Wiom6Uf0G9rj2qQ0ftCl7bSe05qPTrNCKwMmJb2/dJJQTi2yrc5NLq0Owd1Sbb7eQgym
	 EIi7m8P/Tts8Frxcxt1Z1tGY+778cInj6jT9dP1K1OVZJbS/510BSLcotZS5vND/pOAK0
	 Afz7p2puhsi4/TbmN2p4ioL6NgyoJRlJ1Kp8qweUXXPczn6zlFoy5HW16fYRsvHgsaiaZ
	 8a84jaDrTmpviCAMZs6+nkgWiQHGk5unv+MLbtm683fIwAO68H0bJznMClvx25odGzXtW
	 J3JAujFdHA32KvmiKsEyEKVLp6Te+xE/kVIMIMHonLEMW3m7S4uCbiohBp7fPtQPkig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2EF61F000CA;
	Sat,  2 Jan 2027 06:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871058;
	bh=Eo+C/bm3KqAbBKsX3sa38vedOuQ/P2cgUvxuwbdzEkg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c5HGK4YvhdCeWDxFsyElwiHWxfcWI1EApjliyc+7P2XRDJOWPu2JMNIz9zfDBDg3C
	 NNSObMkeC8fsNUukPgn9wDj3//ho71CPOWqdVQw6Kc0M8YtmM4izcrgSKMWl4uzk+Y
	 2+U0frG96hOaUI78YoeE5TiBloR1mVjjA9eQ4c9T+Po/jXkuxaNtlwl7WJINBuzmEV
	 PuUBX4YKOXMUY4TWyF9zQ/P9o5wbsrBhDDpaFcTJeljfI8KZaTuvtC+kv40LSAICNH
	 wVdoURioDj61Pl4qVGDegWtA3RkjK++Fm8nTvxxzZsBHfziYef6jrnQbWr10cAodRW
	 ym/CgOwzHox0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7287D5949F;
	Sat,  2 Jan 2027 06:24:17 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Subject: [PATCH 0/2] cgroup/cpuset, sched/fair: cache nr_effective_cpus and
 fast-path calc_concur_shares()
Date: Sat, 02 Jan 2027 00:24:16 -0600
Message-Id: <20270102-sched-cpuset-concur-shares-v1-0-efd55f4441c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIABCYOGsC/x3MQQqDMBAF0KvIrDuQRKWlVyldhPFrZhNlphZBv
 HtDl2/zTnKYwunZnWT4qutaG+KtIym5LmCdmimFdA8xJHYpmFi23fFhWavsxl6ywXkY8pgR+/4
 xJmrBZpj1+Oev93X9ABiOV7dsAAAA
To: tj@kernel.org, peterz@infradead.org, longman@redhat.com, 
 mingo@redhat.com
Cc: hannes@cmpxchg.org, mkoutny@suse.com, vincent.guittot@linaro.org, 
 juri.lelli@redhat.com, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, 
 cgroups@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871056; l=1537;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=4dQTn9mzDKL68U6u3V807Lagwj5bpeffOJw9v7XyMXI=;
 b=vXkDQ9F09RkYwJEz328CDsRmC0ZXPtdWfRwb3Zi8/Ha3FgYbtnCfwG23fxabUSdME7Z0Wkbq2
 Bq8brk022e3CjmZMNJl2swoUijQOHiRx3r0CW60G4lQm/7pCY4OYb8t
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com

calc_concur_shares() (the default calc_group_shares implementation)
calls tg_cpus(tg) -> cpuset_num_cpus() under rq->lock on every
enqueue, dequeue, and tick at every cgroup hierarchy level, even when
tg_tasks(tg) <= 1. cpuset_num_cpus() currently dereferences
cs->effective_cpus (an offstack allocation when
CONFIG_CPUMASK_OFFSTACK=y) and runs an O(NR_CPUS) lockless
cpumask_weight() scan that also races with cpumask_copy() under
callback_lock.

Patch 1 caches nr_effective_cpus in struct cpuset (updated via
WRITE_ONCE under callback_lock / __init at all 11 mutation sites in
cpuset.c and cpuset-v1.c) and reads it locklessly in O(1) via READ_ONCE.
Patch 2 skips tg_cpus(tg) in calc_concur_shares() when tg_tasks(tg) <= 1.

Compiled with W=1 (0 warnings) and boot-tested on Linux 7.4.0 x86_64 KVM
with CONFIG_CPUSETS=y, CONFIG_CPUSETS_V1=y, and CONFIG_PROVE_LOCKING=y.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
Fedor Truntsev (2):
      cgroup/cpuset: cache nr_effective_cpus in struct cpuset
      sched/fair: fast-path calc_concur_shares() for single-task groups

 kernel/cgroup/cpuset-internal.h |  6 ++++++
 kernel/cgroup/cpuset-v1.c       |  2 ++
 kernel/cgroup/cpuset.c          | 18 +++++++++++++-----
 kernel/sched/fair.c             | 13 +++++++++++--
 4 files changed, 32 insertions(+), 7 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-sched-cpuset-concur-shares-44a5ae133852

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


