Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862726;
	b=d91cM5Snzf7VEriUDal1q08LVL48yuT+NTUdc3GCi1uj4uKGFtIPNCfh3oY1DA2umNc2
	 l3sQFca3lt4QDYh/vPxD98ryRjFfiD0Q0XuL65wn9F+/7IXcW97Mc3Q4AWSobXs9jPEL+
	 VGVYprIq4yXuSfRZBH6O4EtQL4yx0gT/wYag/2tr2If7yTp5SNY8SBz4RD2OCBdSQm8CK
	 ZbaUQcDdzO3P/a2E2l+3J/L2da4qFZ5PAAF3bxLsT2t47g2Xr6dRyEjpAQqza5Yn/ddp8
	 /UWvgnApDQXOo6WnvjWv3xl1OqVsco/kFRjJnCvW6piHf6pnQa49opQKq17alLb/z5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862726;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=e27JC8Ii+3MezVS+1ZKIWEu77rggqoTZD0IKtgH64I8=;
	b=xyEaa8xyWnlwAak8SKTazZcZ7e7O7jjEhyplW08H535T0/KBeq0e5CnvIT/WK81StLR3
	 QIa3Z4ar1zXggT3M7X1y+eTkCrCZdR+G2X+NZpFoRGF8roZ9KheKvnEZrabjso3a9b7dG
	 sLoo4XMj36miYUyHanRaoPNSfZtmg1NtD/XBAzmF0FUtLga4/51kzxh3Q+3S1iHAUM/5V
	 C3FY634zDi1JmbF7djyReqnLafQqayW6tK5FA1I0gCmls4lD9Ydgp/7luGvdp6ugQi3ou
	 HYkT8+JHukOpWwSXTX9ou7mysX45ChKMRAcoQtpL1R3Q/y0dAvwLLr5wnrJPB+ZyyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zirp6arc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD4E606A31A;
	Thu, 10 Dec 2026 00:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zirp6arc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC711F0092B;
	Thu, 10 Dec 2026 00:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862725;
	bh=e27JC8Ii+3MezVS+1ZKIWEu77rggqoTZD0IKtgH64I8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Zirp6arcgb/nWjjWPtBrvR5+HChiWEZhDTBofevEojsYF5IE7VvvD4lVE+16wj0VS
	 8fmbh/oeBZ7AKjWk6D9fTIUnAWGaCertDrkdmLfseqiFtA4/8C3CICyVDIBMZRBnfH
	 Oe/ZxxZ2CcfrfLLPj20KoB+iTaNzYU7owBbS9D/niktuiNJTnrVBrD+aXIjqRMyzxs
	 bwry4YFCEqp+wXge0l9vB03qq3K3NXWg14jHwmf74gtOafJU45sVu7IlV+ifhgyFnl
	 D/c/es2hVkE4d4jkftZ9eutrjNd+845sWDrtG0FRzh1/TjjU9IU4erswshtCuz6IqZ
	 FUgXRcjvARdWA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B68380AA52;
	Thu, 10 Dec 2026 00:32:05 +0000 (UTC)
Subject: Re: [GIT PULL] cgroup: Fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <f409217393b82b92cb64ae46ea10a36c@kernel.org>
References: <f409217393b82b92cb64ae46ea10a36c@kernel.org>
X-PR-Tracked-List-Id: <cgroups.vger.kernel.org>
X-PR-Tracked-Message-Id: <f409217393b82b92cb64ae46ea10a36c@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc6-fixes
X-PR-Tracked-Commit-Id: 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 469d8be630a2ade5da000b06bd1e12412400af36
Message-Id: <179686272444.2720135.1354334342536246020.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 00:32:04 +0000
To: Tejun Heo <tj@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 09 Dec 2026 13:46:22 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc6-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/469d8be630a2ade5da000b06bd1e12412400af36

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
