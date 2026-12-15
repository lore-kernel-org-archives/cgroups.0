Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372706;
	b=IFWZ1oWv71AApdGNGBKvD8YGuHU8BymN+N+rSi5EA3BJZ2AOk0S2Q1V4ivSVhRUm7X0J
	 5w/p4OcvO9IUKllhwpNdCgDsbY2QgS5J5CmtYHRZCdBItOKHIKvVFsLMgg7M23OpLcyMy
	 geOE8RVuuGM7u26ftEMhLSMBmzQtmSpgdcjrFzqJ9GlsnqUtkNkf4wtjFswIi7N+TzaLU
	 7JKG9QhaWLz3TyUDkWZCnYBk8OmCCQoprhvdJhCbA9XD8wsGZILTDvVOZbRoy+8himfD1
	 bEo9MYwVPEObQZ5NaW8RIKtarfkzWg5iR6tXMdYtsJmB0Ain62KkiwU6V3s7Pm8nNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372706;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	b=5TKMW/oyuks7jpZk3wWPNElMqF1TwfMdy3iMbqEgMjRDPfk7eOBU3ksgf1f/BgErFcPE
	 gFI2rslfd2r895yngAYKKn3C646VWPxvQj3cap5+8qe7D05/zf/EAkfUjUREjRKBAAtpN
	 t7KCQ7pZWqAHK9h0MQL7S3Qv50hxKOV6n2TcxBKirHWfD2x41QnYGLxA8P+sA/dK5ozuS
	 KNLcuodJAj60P32MgV1aFP9NC+dmBwSBFwJ1PqN+iqKjSTBEfTS+7NU8b30MfyB+JubZb
	 GMhAU6U0UO/B6sV8EBujgO2zncgcE5NdNCi/S4kGw0UMx6iCXT1j1c3K9vVbiliAI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcXYHMlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4E3606A31D;
	Tue, 15 Dec 2026 22:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcXYHMlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE8B1F00936;
	Tue, 15 Dec 2026 22:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372705;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jcXYHMlG4NA37ZZxQCPGmG+6rrMvdXm6lwdU2nKj3UdYHRNccJLq9+uRfZ7Bzzufj
	 i0P41nS+Uuc7btBoiC44a15NqQc6OIeg5/W1gzGrBe/M0W0YQIzdyZB2d91YC2YNut
	 a3vkCIaxEidTSrrsNwfIxFX3Oq2SSTlWjhPj7aFaNUj/PrOP+n4p1kqIwVcvnI8m2A
	 oOAT0kXUP3vVXqhhVMxOXvd9BPclNsyKP8QVrmkjoczSYL3A4x2SSTTT3TuMmkRsQQ
	 guxJpkgYcNKYHHwRFhGSZBrFqZD/XLBUIQFEPQsvqGpAOS0a75uQHcCYPn5BnHut+c
	 Yhonzbq5PIKVQ==
Date: Tue, 15 Dec 2026 12:11:44 -1000
Message-ID: <a54825c4ab31bf77e860f807a3142219@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Dmitry Rokosov <ddrokosov@salutedevices.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] samples/cgroup: fix iterating over inotify events
In-Reply-To: <20261209183508.704693-1-studyjinhuang@gmail.com>
References: <20261209183508.704693-1-studyjinhuang@gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Applied to cgroup/for-7.5.

Thanks.

--
tejun
