Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408911;
	b=gopE20TKpuE3ofhHf8l8a/jutp0KuxoDlGzqcNxyiBJjQIzaSrnZ+fdo0VinH5vp2tFy
	 cIPJiJNBHcV6ONJfNiuRejX1+wm7cRl/JnC+7zHbijOGIZEQzh/IR3Vo1+3GFGieT0nTe
	 dfIUZWDE1Wk74RxVDFv15VFjdcIHqzfEF1Y/ij/1S0Vk2MbJ0YLUfIM6WLg1QFH+T0vGg
	 C4YC8E1RfTHJq8fho7+SkdFjhMeSIpLfT7vEezjGPyGGuA9eaCG0JoQ3vbJeq2cWBAVVH
	 lQsfnPlNIQ+5W+OxfXWB0rBYvFOE61WS0zxZHragfzv55rvOOR0OnxFJdEWKFgTndbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408911;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/efJbToeZWpstIEMe+glzJozpgPtxmg/YZ7+ueudYlw=;
	b=Ai4OEYGr1ehVhi/i1hKnICrtb3+vtjFwWPhz1rbB+Wc4DsU7/4fCTgkHrhqSCP3Ltd2Q
	 4AasrYuM018cY2+Yt237/29ynaZxT4mufkBqLnbomXEtN34gga21mUMK9xpOzeqjlzZqJ
	 lhntTPwQCNIGNPf+RrjjCncY13WbzzWEB2FS5L3Qh0+elVcWrFJszhEq/efscr17Amzcb
	 s7VFKM68tkqUxttiW1Vr2Dc2BK9OhHqzYa6OoA4ldHq6kHQztkYGvEv5/PoK5VFsklBNM
	 uo6P4znmzW3fdubh9h/vvt5z92sOQHVm7dZSH83lEPqFs0XyBqQwmRhRTbwkMwRZRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuaRFQQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420B460A2625;
	Fri,  4 Dec 2026 18:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuaRFQQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0DA1F00A11;
	Fri,  4 Dec 2026 18:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408910;
	bh=/efJbToeZWpstIEMe+glzJozpgPtxmg/YZ7+ueudYlw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=LuaRFQQs6W9ddb7XVTJRWIKEhGUmlkGSauwA0UR/WItVQfrSzpG4zY2AdStyIqM2F
	 YOLFC7SDyvLns4O8jLcm34AwQBTY7kp13tC6nCA6gab3Gd7aUXSYJlDpAgmrns4qJO
	 shohun+HRMMsvDlKFiAaRIzwR+b4K9llBS9xrU61APTnDUjfQpIbkcEboOjSY8gOBI
	 jY3cV+8wVLV+7a2Lqo/Uh1wcyikcD7ikac13IQjmu80qLsdMWYjqQnz+9SRsSsWLli
	 wi5+J0NrisLTgQaXag8x1ioa18q3gffEMf2c8AX1Nr6qswqODos+TAM9VDANMQKbhf
	 vZCgmwUTLkm3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B4A3808236;
	Fri,  4 Dec 2026 18:28:30 +0000 (UTC)
Subject: Re: [GIT PULL] cgroup: Fixes for v7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <6f737929ece308e4124ff09adc7bb64b@kernel.org>
References: <6f737929ece308e4124ff09adc7bb64b@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <6f737929ece308e4124ff09adc7bb64b@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc5-fixes
X-PR-Tracked-Commit-Id: f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0d1a59c896ef79ae9bc6d68338c00c08bc1bd69d
Message-Id: <179640890949.1800517.4705927359088743059.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:28:29 +0000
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

The pull request you sent on Fri, 04 Dec 2026 07:08:41 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc5-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0d1a59c896ef79ae9bc6d68338c00c08bc1bd69d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
