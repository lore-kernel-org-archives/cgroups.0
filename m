Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859983;
	b=4XQ6FKWQUUTv8xHpJrcOmy8ukv7Labsa44ULdfWEmC6y8DAHT/5rMBC9gkKnKuuGGG4R
	 ydg1Fn8Ag9W/oFjUZWskfxu/ZTn3BqPhBwTMTLylsI01Kvne77laHOqiG14n+URAdDAHT
	 vqIAYLuMRBZi79TwIvdP5AblzYIcB/9ZZG6JBhOKqfF3Uo/X1/M41suSSvLwlKBGRRpnk
	 YBAu1jirjw3sT6USeQ+jlOnKjJYbuRDZtBGMhRi5mbacGhQ1JbCIAr5A36lHVJagKxCCT
	 xQf2IRVmJ/gjox9R3Y4Cvj3VFcLoQ5S9a8xZ/+ukOQVbzgWaAGxX6sgZkH0p7AsNE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859983;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=p48Kb13cMpf69Ec5F/lhaN8lXTYQEytuU6ZaksW3/S0=;
	b=jioXBH79oQcxMmyPk/LJhmHtY33MDGR7pxFibNVsPNipxJL0swFijYG44GPsb1KJIloK
	 +oE7jSPxFXKvUv+31xyYhCNoq5D3h0q2iklbP2ohkJR/oLlfgsPtmXpIBmjcq3gQ7nkF5
	 2iAS+maMEbdgezpd8fUOX5C1RsazR9NwxcxRyXzEWwngU6g9jgdP7QDq0d8tueQur2h9u
	 OuNRAOX2tHY7ZLrKkNwK8JKvXBkKORa/P4widP6Mzc2CVXdgKeX1pYTbDRLZQuByUQdMt
	 r3FuF+1diFwO1/iLNi36b2RbvAQFoRCPpKhtezxpYAInfz9JDdN5KVKPAwnKk9yDp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZceiiA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AA8606A31A;
	Wed,  9 Dec 2026 23:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZceiiA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3DC1F00A04;
	Wed,  9 Dec 2026 23:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859982;
	bh=p48Kb13cMpf69Ec5F/lhaN8lXTYQEytuU6ZaksW3/S0=;
	h=Date:From:To:Cc:Subject;
	b=WZceiiA7g92757d8/VSQ06x9j0M9wwlnzQQxnRlfBG26taVlPc/ijbwS6+lvolzVJ
	 kUeD3dbGp1akj/m7twsrgkADt4pgsw7rL4JpJaA2FY6QAs6LA16iq3dgrp5AqxleeI
	 l0qPBZLz6FQ/ley9OPKv/6w00bYhpCVOzSdYHMDZ+ZoKDDbJjs2y8yEGhUUd4KjjPN
	 SheSo+BjjTdKYdXCMWQTFsCd8CEuAQMuK/RcR/KjQgSGBuYaLkF5N2gF9qvwWa8pDW
	 N/My5Ouejnfz6a0f/+mnSe9UH1sXv84WGLkjHO1W8poVafpLKQY2Q2D94luAetc0qS
	 bVOxIX2uQh+bA==
Date: Wed, 09 Dec 2026 13:46:22 -1000
Message-ID: <f409217393b82b92cb64ae46ea10a36c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] cgroup: Fixes for v7.4-rc6
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

Hello,

The following changes since commit f7d2a428108d90a4e3fdd2c4d7e4660e780855ff:

  cgroup: Preserve sign for fractional input (2026-12-03 09:26:08 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git tags/cgroup-for-7.4-rc6-fixes

for you to fetch changes up to 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe:

  cgroup/freezer: test the freeze trap bit under siglock (2026-12-08 07:02:23 -1000)

----------------------------------------------------------------
cgroup: Fixes for v7.4-rc6

- A cgroup.procs read could miss a process that never left the cgroup when
  an attempt to migrate it failed in the middle of the read.

- Freezer: a cgroup with both tasks of its own and child cgroups could
  report frozen while part of its subtree was still running. Separately, a
  task leaving the frozen state could race with a freeze request and return
  to user space while counted as frozen.

----------------------------------------------------------------
Shakeel Butt (3):
      cgroup: don't lose a task in css_task_iter when a migration fails
      cgroup/freezer: check own tasks and descendants for the frozen state
      cgroup/freezer: test the freeze trap bit under siglock

 kernel/cgroup/cgroup.c  | 31 +++++++++++++++++++-
 kernel/cgroup/freezer.c | 76 ++++++++++++++++++++++---------------------------
 2 files changed, 64 insertions(+), 43 deletions(-)

-- 
tejun
