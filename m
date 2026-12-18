Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558514;
	b=byzaq7XHjgFQgquV0XmXcMbd9JJzfcZupbFwG6qOJ64TJ+8ywA+LN/Azfh3GXWMVbTuC
	 mt2KtRiUlPY/twIIDbD2sAAE558mDVioP1uYlIk+tz1wgqkY21Xk25htpklhJb2bxTfuN
	 wE5WJ2BQkZVoJ9G8ACtsHz77QtP31Lk9Z8JZlIeP3VSAQJ4YgIrio+3p4CXzS4DV6uRMq
	 85Un+Z8J0P1qv0veCOhNTycHFgFt67h7K2ZA84MW3lAbcoSVMNwwkcR+99cRbKkV3A1ek
	 jyC7KmJIhuZ3DXOIBMcNPvg9Uir3xgt4s7+ue1G59qQEDkF4ZvKB2HQIL/5luAWoUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1W0I78XQ0foxbCaCOCBUbQaklIOa3NrwggaK8aF3qPw=;
	b=eURJOsm8E5Ymoz9WJ0Scx0eOhOB9GpR4PqBBEkyfZ1wqLcqPxnkwnUjz64tmLbEmflvz
	 Vo5iGLuCoiClMkwBlO9j8obzo5vI+ucpneFg+eELren7TJ8ywMYAWQ/peKWGyxmpL3qpT
	 8kw36LJrB0k7SOWCi0KQZVg/sXUziVjDb0swi+zggCusLOdOXbXVmHqOEEfAVU5zf5J8H
	 bAQQ9RYZIO68SZV2ixbhjJLaPqjV9f3YRACepUauh5kKdbYVhwcTfvFl9mkhoEXfLeY91
	 iX1/BOvjfFxmm71hFhRuf+YFcumrbei2cbgH6mkV7DPp7r3mEIJG9TVLVhMBmpxOGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVCpOrpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41291606A31D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 01:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVCpOrpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A6C1F000D9;
	Fri, 18 Dec 2026 01:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558513;
	bh=1W0I78XQ0foxbCaCOCBUbQaklIOa3NrwggaK8aF3qPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hVCpOrpUlXLsTU9hhcbFVdXGRpss6Pb+164j5hZhy6PWE3ssbbpXE5yUsCClu6lfx
	 B+P0dB5Aje2wVLMuJePyhR/aV115eSR0Ih9H7LynM7bW7KmmXcPGGn9D866HKpXICO
	 AWwODMhZLHSu8bX9rO59W0FPT0QBrGO9H88BqsOeBjZWAa194IQyIIJ7jyBjGNIxjn
	 nCBCVktR7/8hoMQOS9hi1AziBjkI4PiFs/oQlZtMFGcmLXRtANubTUYLeujvzhbtPv
	 /WaC2wIoRxQUPQYeyOO+ajpoxxkzsdJhcxkzoikZz4kK0svj/sdqwEevhdQiu+qQEA
	 uu3ug5px8mFcw==
From: SJ Park <sj@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	Hui Zhu <zhuhui@kylinos.cn>,
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Date: Thu, 17 Dec 2026 17:48:26 -0800
Message-ID: <20261218014826.182210-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>
References: 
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

On Thu, 17 Dec 2026 15:15:15 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:

> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
> 
> No functional change.

Looks correct and clean to me.

> 
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
