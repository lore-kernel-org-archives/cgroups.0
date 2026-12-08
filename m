Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749710;
	b=N4BI/tBJR6lS7Z7rXGGvCF+Jm99xF5EYVEdrMrQrKrbO5/hM4Ny3Xw28olvAhWZLQ6Zl
	 Ms5nrHGDepxUwbVEV29jnn0H4owuXboaAttobWKDO1ysfIRhINaTV1rNYsiOaVm6TyJVO
	 BS+Wd4Iqg/kUvAfehCG6vU8toKEI7xG/AkRvMftkrif5LmkPF5juznARO/UMii+oebc9Q
	 4YAgRmNbvcHFQwHwHbhdyh/rdMBVnSc8TB+78k8H2Cm1t++Buul9lm0d+NhauoeDW7tKB
	 OrM2qw8sTklvCQYhD9XTq2g5KGMHOmbrLvIxs0bOmUHKFlS72j+vNepdLTmJjHVqjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749710;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SWVy+Ra+nnIYo38Q5ea8HEbScVgxRCvTEyARwykqXWo=;
	b=he36uKUAgSFWmQhFF89CaOdzkpYoGFciPFFMQFBSfJ4iGLQxPGaK2spkvLlYXfEMdMkI
	 9JcLu0xh+yqmKHEy+ISiuTRAdIMOaQp7ZB7B3WKkDQAfSmX2i9giLclSrXIV6eCiFABqa
	 hQgYpaJYaPEavq0ThT2JimcnH6lWQXDvitUebViozk3VfJTTznH3BEcPmMOJ/gqJnM3ZA
	 P+u2BZYS/xFqkhNFfUVbTaLCQvzGS/UKbHYzB6m4862uvM9XRGQjNIhghC2XpeMxzq3X0
	 NhhSWmng3n2gx4GG2yNpbnFERhfLiVS3RjOEtV/YpY8QGiWktcvlxTYBbtRkd9x5nMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDzw6mxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EEB606A32D;
	Tue,  8 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDzw6mxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577181F00936;
	Tue,  8 Dec 2026 17:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749710;
	bh=SWVy+Ra+nnIYo38Q5ea8HEbScVgxRCvTEyARwykqXWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oDzw6mxjivxzGfafvFK7k+U7mC5pc7D2+o+MtVPn17JR+hYUVb2yjTrVhJyKtwi/k
	 UBxxShbzso/hMEiK5Ls3qtTwYIS9QHEMEVxU2akyUl6Azth16nnerNT5WhPAARq19u
	 007LzRrhxu0pNmOMD2Tyya4KlBVV/Te48nH8SYsSlvZmjfLj8gCLW/x/6XyObDgCbq
	 GaOa1o8XS0fv0e0+b+r4DJq7x1zrkNtrQNqNurHvgmHJff476EI24xlUdTlr3uImMc
	 9YX1nyzmeopI74n5WxOCMEv53ZsB7YEGDNJFeUPa9odenfY9RM1XaYwlk/AeV+fu/o
	 H8JN7whxc+XXQ==
Date: Tue, 08 Dec 2026 07:08:29 -1000
Message-ID: <341bf0b2d39d48b4dfc11c72ba29867e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 06/12] cgroup/freezer: test the freeze trap bit under siglock
In-Reply-To: <20261204184041.1489976-7-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-7-shakeel.butt@linux.dev>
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

Applied 6 to cgroup/for-7.4-fixes.

Thanks.

--
tejun
