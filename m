Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327930;
	b=cNmdUz4ia3yHDF9Ii1BDGZf8zyMJGiTs5ahX+LOkuWRK1khKmFThqwR7oH2a3OJ98N+R
	 ASzeZrFucibVjfMJptwbuJ1sXSUSMhkCS9tyRpQfTBxZvVK7N/99wgEkMHJHMODAI7SNt
	 LoUwaaam5clDx5UNeFltk8p1whpWHcCRHfsyJcEFWb9I6sDGByzWEwiwEH4+hqbiY6jHS
	 XkDySKCAWhOs1p7VsCtC+9WpQLAC6w/X9puJ3LtxivYxFgkfG0ePhQd/gS3LSM+RXgJyr
	 rtNwj4ZqKVyhJs570T3SIGHhKfuzmimFEdR0p++xM1MjReXkvgMbJA6i6fMIOBoxQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
	b=LgMTJwSFJn++qxZmbfwry/jDf2dZNvA8oMlI05zPDklRgrNuuCOOqiE9i0hjM+9+qQCW
	 h0hFeFVbhYJ9hwio9FQukEZCGH/wnXD54nee7ZdYLZKU5G7Aj//T410K5X5oLehiygzVA
	 3UMuwdj94C1yGFMMRMVtjHiz5Etw/BHQGIQbDfWsDjlETHwk16/yVzjrBOWkNyhwG44Yw
	 ex3bNwfe/KYsQpzJfHVNORGmFQmEfwoM4Jf9p9OK+RJmcokIF4uqy6HNrCveire98PRiN
	 zQQJK9W9hDdMep/Xje41+M452R1GenCha85/IKe4cq7kzGu3CeJ4nGeHWw7CfR8Svww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRIcGby2;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD381606A332
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 19:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD381606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRIcGby2
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso305312c88.1
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 11:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327929; x=1796932729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
        b=yRIcGby2IzqK6k3H8nNUojlEAkaZRxOAFGOFtXMCKn/pYql0H3D8t8aknlq6tp7ROR
         fmkabgqM7jTO+Imx1dm0kjQye+E0o6oR18o38rSWfkuXQP9Qp8RnLUEfGo6UMCAwAPWH
         KfYZTV7YYA5CSHpTxvgQl9dU5znrQ7RHlD3521V1Fnr0pXOesgwazgjv26dBsEXVYkgJ
         lMI5M0TkHzljPm6uNAmQlAVS8uYnX8TjuEbFzVdg7/VedXKyOMh/k5Gp8W9NkHAW7Rox
         wG7rXnD+/eaDbsPAU5f+IsuRRA1yoLuB/GT+TBrjFWvlmo6MyZinLKzQYZpextl00+Mk
         YMAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327929; x=1796932729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
        b=SjnH3gZcv3ITCCtBgppJk0KNA4fhj/psZoWdC1GadLBRyeDBVjG9GHVVPgp433N1l9
         xIuW4vx4Cia2bRGFlLgMhbSz4rAqnqG+SIP9/ahLo96bTHWeyk6jIEl9EpzrI74VimHp
         dsWxGJivmqLmiuYvyAHV96px6EjN1gDV3XnNUW3N5wXub+kUVe5q2bycFF1wpoODHF3Q
         oNzR75JN0mQdYeStAq32bbLcn2f4bBhdJKCKOOR74mRalWpZtBBpRmx6R79NUtX8UMU5
         99DJKLTxmFViHa5BFdPOKcl5VE64dQe+WesUHed3PjzLnywXVZPXp8IhZL/tBSQE0aGD
         qV0g==
X-Forwarded-Encrypted: i=1; AL+hErE4PXeCdq+gSCDZki0PduuCq9GW0c0OyLk3klAhINYUgo0beAr4XZbfwydSlPPq8VginshuhLRn@vger.kernel.org
X-Gm-Message-State: APuU4Z9okLsnaxnnx6pGc3aSLjKN2GdB4G378ScbF2CZhLrtPEfDX26d
	bp3WHrPYD9Ti6mO9SGVbxnYyktmqMf+sJ1K5/Mn0aYdLV7Knb87rab8W
X-Gm-Gg: AZFdTZdnIw/4L6Yr5xTIWoYbNI/hI2z4/zzVzTFj8+l2VVjlwKi2aWClkzyewnOTjF0
	Da4VglkYn4cVt6UozoYV42GdmfaWt+ETlPBpnTiBqKtKdR1oUrMD/TybMnmKuL5akuYL+0xQdSS
	9dhQIkHO7aul1rfXApWO9fEuYoVFfYW9UMTrrF8380a6p3KVkrL7d6y9vvXj5UQlXSMsllRHKGy
	M8xvmqWFbZ4B4eT5911YjVZ6A1azz3B0ivJi79o7f6Dp7mo8Z3B64cWrhbwgcOVwWdmqmguOgYy
	yPw3GHiWzkCzXtU0a0PvYN7bUSCdD7VJOC5sWOPdC8Gv5SKZb9MUqKUMNf4IEpwyKl5kULEr9GO
	nQ5+CG5T9D9fR6fJLgezkNWOPAxqellbLKXpxNEKZDxIYSJtmJ+lx4dFS/Dlzt56zTB6aLqcW1Q
	ipqDjUlRgyORbIjN1MSp+YBA4GXeoWNRt90PVqs5fQMlkda7tWHBADNMpetZQUs4jhLkBbPjil7
	UJzb1fRhACxfEyKcgTR9hvcrg0ifxHh3uGgH2i3im6iR8XjaPa3SrQPpfFsnK0K08IK2erTKPG4
	nVF+7F8JgSItFN1NQfaiM/0T6Ez2T+QxdYiRV0WTXUlI0V7KSNdU9O+GjKxSMKmcSg==
X-Received: by 2002:a05:701b:465f:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5568cfbcdmr44381880c88.16.1796327928482;
        Thu, 03 Dec 2026 11:58:48 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:48 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] cgroup/cpuset: Fix partition switch after a sibling releases CPUs
Date: Thu,  3 Dec 2026 19:58:41 +0000
Message-ID: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit 2a3602030d80 ("cgroup/cpuset: Don't invalidate sibling
partitions on cpuset.cpus conflict"), a partition without
cpuset.cpus.exclusive whose cpuset.cpus overlap the exclusive CPUs of a
sibling gets only the other CPUs. When the sibling releases them, the
partition keeps its CPUs until they are recomputed. A switch between
root and isolated recomputes them and takes the released CPUs without
taking them from the parent, so the CPUs end up in two partitions.
Patch 1 fixes the switch for local and remote partitions. Patch 2 adds
tests.

CPU hotplug recomputes them the same way, so offlining a CPU after the
sibling released its CPUs also leads to overlapping partitions. Chen
Ridong's v6 "cpuset: rework local partition logic" and Waiman Long's v4
"More fix patches" both change that path, so I left it alone. The switch
problem reproduces with either series applied. Another way to fix both
would be to update valid sibling partitions when a cpuset releases
exclusive CPUs. I can do that instead, or rebase on the rework, if you
prefer.

The series is based on cgroup/for-7.4-fixes and also applies to
cgroup/for-next.

Testing:
- Reproduced on v7.0, v7.4-rc5 and next-20261202, not on v6.18 or on
  the parent of 2a3602030d80.
- With the series, test_cpuset_prs.sh passes on cgroup/for-7.4-fixes
  and next-20261202 with 8 CPUs, and on next-20261202 with 12 CPUs and
  isolcpus=10-11. Without patch 1, the new cases fail.

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  cgroup/cpuset: Update the parent when a partition switch adds CPUs
  selftests/cgroup: Test partition switches after a sibling releases
    CPUs

 kernel/cgroup/cpuset.c                        | 41 ++++++++++++++-----
 .../selftests/cgroup/test_cpuset_prs.sh       | 14 +++++++
 2 files changed, 45 insertions(+), 10 deletions(-)


base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.53.0

