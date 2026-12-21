Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887802;
	b=Fp1f20zxCWtEt8jgLIPWm9eTAfmaniY9YLMSyU2BTy09/+tinkx9GnjvI/i0a6saX4tI
	 QXZilWrym+6VlKs9SNQxFwLr7zgvc6HiscdH3Lxlj+ER2+0N+9pJCJeSV2iAZI294bmDU
	 xBPirK60UTs6EsG71fCkHuAAWgWIjLDWCV4czJs36dt5aF/DC8iJVr3vYr7k4gUnt1nem
	 3MlTolFfx7wxzo51dt/Mr5WbfyFfLl+smJ0th4yXM8CurvR04gTFZ0JZaX1mKgU9sky3t
	 u2FKetkX3XjUsQ/V69XbcTfi46WQVuj8IgerEumrU1wzrTp0D1NrUhmVtYppq404Cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887802;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=NpWuuuE5jnHOck58GEHHYSE1uxvukKmviIWYXP+hPNg=;
	b=XanhV/N0f+P0QqZNtMWRAlYQPTJbl68UUOltSeDJ9VXpN4vaUr2ga00AiiAGihenvSaI
	 F8czCDv1VL+YRs54UjXdjHndBB8g+7k41tDfo68YK7sYX4T2ZDWQ2npeU0RT+o0l0kMFl
	 D6lmNb1FjHjquqBhiY5dG6Mv+pvZ8MOH9NcD6Cab1TF5FhbtYto4M1rBN90CD3uLFsHAS
	 TwhmiefyN+aNgOLSe7TJt/iRBuaAilAfLtME/B2tYLWxy3fHsY3VneQeKimQG3YMSrpjV
	 bVA44svQ/+3kKJrk5nR1zfsluJxzkWmX+IjYJaHL8HJYnL1H1AkJsOU2gb4U4qLaAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+ug5tgE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08A9606A31A;
	Mon, 21 Dec 2026 21:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+ug5tgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87541F000D9;
	Mon, 21 Dec 2026 21:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887801;
	bh=NpWuuuE5jnHOck58GEHHYSE1uxvukKmviIWYXP+hPNg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=m+ug5tgExROdaXQiA4r9skAeZDJ4btuVEc8+YzFeDwtiOCSKtU2UDChZf9smXGdAq
	 NeyyE3hpWvfYsKnFGU0FMmBUnulGCzZoSjveX6XcfCP4AdK/Kad14e+1FMgyEbgv6Z
	 5ih4Lr61qzrJcqj96e6vRtkFUKTc1+35yP2RsyviDHf3Fjc8kKOZJvsCa36VDcDV4n
	 z2p7QXCl7xSbfNpEpZsHRSDUx5ergZjqLYUNVslsl4LgeWL3wR8xB6aAVyZAeFlHlj
	 niGRmKbU0eoTAVt+RL+G8keO2jYZVC4ufVnKWzEl4Mz6nl9r/ENJoDy0PRcM6QnCX6
	 oAoy6Smo9kNww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACE663808236;
	Mon, 21 Dec 2026 21:16:41 +0000 (UTC)
Subject: Re: [GIT PULL] cgroup: Changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <886b967c634dbb771827a55f888b5ef1@kernel.org>
References: <886b967c634dbb771827a55f888b5ef1@kernel.org>
X-PR-Tracked-List-Id: <cgroups.vger.kernel.org>
X-PR-Tracked-Message-Id: <886b967c634dbb771827a55f888b5ef1@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.5
X-PR-Tracked-Commit-Id: 8f376cb673ffc53e79488a83c83e15f3c505b9e9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ea6e4a35c4908dc120c020acca80493685e6bfbe
Message-Id: <179788780030.408610.7973641085427527548.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 21:16:40 +0000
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

The pull request you sent on Mon, 21 Dec 2026 07:04:42 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ea6e4a35c4908dc120c020acca80493685e6bfbe

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
