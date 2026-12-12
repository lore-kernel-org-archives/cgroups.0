Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105746;
	b=3croJwbqh9vs0uzRhV8hu+B2xygz8VmHv0yYtY9RWUFWmtRP88SP1uUHmu82ovNdGQdE
	 vMMpl+xWE920Swmg/Y7DfxF99dhTqI6fy+HWaXSiy/5GdXgHKR6sqXfleZ6QHSUrkdc9n
	 I3Udt7ibDN6c+WdQ6h1nzzosjeckkh96uw3cQxsGuhv0m2przA+mT6MSiUSHRUPBzzRGq
	 UJ/t+ukEmKtYR7tGWIwhaPnuD2pyE7cpu7YJ9wPu12b0FY8nTTCgNh0qtG78p/twBt2sq
	 or+w6DQ9+9S8ufSo50bvRvwPhqu2VwxwzKRRFt9k6JzZkIuH8NRRaS7abrthxXVyFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d2p3gmzdZpvvt9tlUBWiN58/vJsi3Lq5pZwWPamTnIY=;
	b=b1aQ3Bvk/fUX3TPuRK3kySuxDFokoWKmkHBx6yof5EC2H2lFl6h16mamOldnPXH38vRC
	 isKD7RMgsGuBHXDLWNXXJ6bcBwdtXKEgqow+qYh83+uowP/1uAaiA7R7ZRvT4YSqJ2LGJ
	 ztZxGl/kzzHeUYCJbspyla6VjSL94YkAhl426vEG30SbuTrywFKVNIQh7Pgsaw0chRnhS
	 dh0pm6p0z34OuA21/snv+3uD0GFypjqi30pRs910hCHwY/eZTUEyvo5hyUh81z8gBkEPP
	 N6Hc6VWmEu/cBbX6nanEmUEiu6uXIMjUAAO/MN8qDBKcRAoxAz0d/wsAgPnvkCRTaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHPAnDpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDF2606A688;
	Sat, 12 Dec 2026 20:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHPAnDpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148231F00936;
	Sat, 12 Dec 2026 20:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105746;
	bh=d2p3gmzdZpvvt9tlUBWiN58/vJsi3Lq5pZwWPamTnIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHPAnDpHSHNcp73K5AuCiqujr1eu/YBpKJDguq0wRyNM2OqImhEqEheya6l2REQPB
	 CEYhobCQTy/0l+ULjb0Dudf6yk8aE7QXpg6bRoDyIbuk75UJ3DCbrK8PBOkC508zze
	 pG2Zcodioo0F8nriSCf4eTs5IQbDeajY9Bi3wQO57QJ6vDICLZTGkHc/kInWmq7BI8
	 RooXbl6BybRsmAICbKPM+PRGQSuxGfM+jo10m9ZOvrkeFwL42vka6tkN8zAjfxWPVU
	 ilq6QIPlfS1/XjxnRJk48WndwhqXSTgEqL0A7+o26bylvm/HMsY1WTaaobRG07YY1Z
	 R01NqL6UbvcvA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y 0/3] Three cgroup/cpuset fixes for 6.18.y
Date: Sat, 12 Dec 2026 15:01:58 -0500
Message-ID: <2026-12-12-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
References: <20261212-cpuset-618-v1-0-0e68ba381677@certik.com>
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

> These backport three upstream cpuset fixes (CVE-2026-139194,
> CVE-2026-139192 and CVE-2026-98972).

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
