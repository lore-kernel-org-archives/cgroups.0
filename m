Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036615;
	b=3NmltVBNYuIVOtUAKeGqFNqPf/44qt5yhuZpbwsXSQuP7c5LrhdN0UZKcI8KLVtnu0OI
	 2Q3x7sD0zZ4+fOQ5EiXD1ND5i72942cmytY0V0JzepgT8x7zZL4U6xR0UppW3X5to18Q2
	 O4bUPiTUPwSa6bpFm+eCjQqJdalLzoIpaPrz8V6z7zo0CCk9uraJV0SbdTsoEN84luvzq
	 bmH+HUi+yZA/H1stuWIk2j1UbkQ+exTgiDgehshmFhUmHVCRHInN8JIiJRLGwM4jlK9qI
	 Lz4oeIlqHXSTOb1eRZ92P6IhIUnBpnWcKAILiVEaV9l2nJQHMdxoSlKif/A5B3nC5aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036615;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	b=2QEuO3CeDHUPp2YeebSj9BF4UDZvuIIgmZ3iS/kX51TO9FSEHWkmnpoYruJQ380SSNtw
	 cSPnml+CpEDglPOomDiS/bHz8hMa99MRznAbiAsisAvmb0UNewHqSWgXYrbWiQHjHFcnq
	 /kUWzJQXj+6UCmhG7uTe3OUL24nH4opNVJgKxf4ePFGKCtee9gcVLUIaWzft6IqoKs6PD
	 CSmBrNStZ8FhDOzfmsjEImqnQRrCdMaI2wgST7kS04vNwdf2orj7tqaRkATizdem+CQaE
	 wpmmKo2A+YZQMqDUK66mvOXaYYbdB8/X0ua/tR2W5scDkHwrgM1+1nONv05t1GdcoiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UatSgcpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44098606A337;
	Wed, 23 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UatSgcpd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798036615;
	b=icTeihBAFIf/5BOG7KEweydEctYOEHlNIM2miOpFe1hQgmFvs48z7C0QfD7VEFf1CxQO
	 O9Qs9ox6Kz9ui8OyD20L/CSlxRQeDjk5ST0yF5f5c+Uzc4WF2aNh/1InekCFysnXpQYCN
	 eqaqZCO3+wnOK74de1EWQq5N3vLe1D2gVy3uVikIVECX8LW+W4xTU3+3ht+4ana5G0LgS
	 R4qm04BhBq9Qu/ceA0m2T+s9XsR+NHnNuUk7bSX/ff68yHvZ8qLEiBL6nT6ZvBY6vsuhr
	 Pe43C5tKDDhFmwS4sWaC2E34AoVnRo4mhseRf3qmvW/QeaVsWNZjOiq+NZa+pccGqOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036615;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	b=xF6s9m7hyfS9Z0vyICQ/GnrSu3dhIQuYBDhhziulHcSnTAEkK63b1LRQvOrZCk6W65hp
	 miz1978Gnxz7vgZTBKugvb8EgL+d2BDP5Z9bZjdyAoJk7Ai3GLO6ToKuZ6/HokyN8jtmK
	 E+uundg8K0Alky5xP/GrDsALxKLhGPpk+tXdC2Dffb5fUhXPtckSTIFYGqFYXV37meBdS
	 UxnU79xV/TvF16BqvGTUSopHH3w/NZgvse4t5vTsSudpfnAdYqEUP6adOP+nw68zbwETa
	 Xy30ii/RavnYIOYb5kFwc7HocLMwgVBX7CHM148kURhb8dp88LZTUqnc4DDg6npbSPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BE131F000E7;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036615;
	bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UatSgcpdpr2tKNf2QToDfHCDIUaF20wOe7mPH01X+RdOWwv/GRyql0SWScuOneyjN
	 FJzY7h6JVooRMEcFRum9jG7Rx7pqY6BOkPNg3mv6GL87eKzFFTQeGwgmUfgWAyFLI6
	 u1uYMsvDZnJ0k/04QeVTB04Wpp+fjhMyjPhNbbVBf3w4jiOQaSjzu1yJzSTqjTxQjr
	 XtraLAMPnuvit5eO9JdfnvHaOMWOh/1rx9FovPqgYPfIj04KMKa58txZ6efhYm6q7+
	 7+ogMnBbN7sao+Z6R9043lACz6eEEsM3U6qHicWOKSWTfBzEBYgbFOK0z5FrMXvvTM
	 SpLQ7/hjKbTBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE17457006;
	Wed, 23 Dec 2026 14:36:53 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/2] mm: zswap: stop usage from growing far past
 memory.zswap.max
Date: Wed, 23 Dec 2026 23:36:53 +0900
Message-Id: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIAIXcK2sC/x3MSwqAMAwA0atI1gZMKgpeRVzUGjWIH1rQonh3i
 8u3mHkgiFcJ0GQPeDk16L4lUJ6Bm+02CeqQDFxwRcwG73DZA1cb0YubxS1YjyX1RGxM5SB1h5d
 R4/9su/f9ANY8d+djAAAA
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798036613; l=941;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=mPjL1/tgvbwEgj1Por37tmyG+Bf3Gi4zQtjYJf8v0e4=;
 b=mELspb4+ssdaPH3NWReLVSuDH3buLPPvCZiYQFU7gaGzq5uRFriaK1tFvO4ry9hsQBy9eIyl5
 W/xIWVggy7lDcQ+qBWs9bAa605pcWPfsp+Q2Vvu/6AMt7NQaQyw37UD
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

Mostly with large folios, zswap usage can grow far past
memory.zswap.max. Patch 1 fixes that and patch 2 adds a test.

In 220 runs of test_zswap per kernel, with the zswap shrinker off, the
new test failed 219 times without patch 1 and passed 219 times with it.
In the remaining run on each kernel, the program was OOM killed in
test_no_invasive_cgroup_shrink, which puts the program itself under a
memory.max of 2M.

---
Daejun Park (2):
      mm: zswap: check memory.zswap.max again after writeback
      selftests/cgroup: test memory.zswap.max with THP swapout

 mm/zswap.c                                  |   2 +-
 tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++++++++
 2 files changed, 135 insertions(+), 1 deletion(-)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-zswap-max-recheck-7f41b112336c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


