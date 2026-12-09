Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778799;
	b=qJhWOeX1ocDBECOmB7z9gvcAM2CQnYvo2QkTZvB5ZXgJGh1EZioZN4wk2frzbffvUIwd
	 EjZcrbM/kLZUUuN2zgLOVOb6B23FudnF1/egCGUHVNT29ioMXfwdvPCqwmvS3eef657VT
	 ZFYzj+uSxrvNJwyTevIZWnzGPnoP66cV5+P69SiPukrLMC66jit+TNUgge4N26Hk1Y6cx
	 5O+fYbBXkPqp/vln7Qsl40F1fxEnBTRXFFwd93WaPksb6xb8WXuuBHNWncx4aDz4QHtSV
	 M0m80htRGlREodsibuBptEjMewj0b8IJujmTKfMcEYg7GfpV6rQsSUTYMxE9OYOTZ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3aCA/tlHXrFhNhXc9hGbMcRXNsP1NJOzK1Mgugbb6O0=;
	b=hVw00sYKoYP4FhtuNW8tkZNFXUBSvbkgGHaV6dvdMqLmI+BNsO9yT8hxmnsBWPk8Ceim
	 eKkV9mdP43w4qc6gY0z5eoHQveMp48w8ATDFpNWpRiPsYlIOvfwNweZ1D+vLmJurxp2yk
	 /zQtxUOv3TOGPkap2p3vQe1loAX4/2AXQO/lfqCWI2wXtHBdG7KA9EyRDDuqysghR5FcU
	 xuvEPdQs7+ELV8nH3/dygc+tTrj8h/N8q9AP6j5uQw+jQVjEbMEsj6NE0xtCbg4RCelsG
	 ckgN8oieaH+T7cMnrCMMqD8ZLrGXFnZUxl2bk3UKvMxMAVy/Tr7GsfeoKVAJ7qxEsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhqFxqW4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC32606A31D;
	Wed,  9 Dec 2026 01:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhqFxqW4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD8C1F00936;
	Wed,  9 Dec 2026 01:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778799;
	bh=3aCA/tlHXrFhNhXc9hGbMcRXNsP1NJOzK1Mgugbb6O0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NhqFxqW456uZIwwCPdcGOzY81D+4XVUgDXfr57kZEeqB7dC2k3leY7f5iPtJOTOc2
	 GbFqLMAd/TE1Ca/S4dpBifj6vKFspZSOuEIvjyQ9UuS/6GH8sqZvBDYQnUJPQZZaql
	 6YUZTIYe0qNv4McKnuC1eS+IyOhUemVLYZ3IJcb7Dp8XsipwMspFB7pzoL//dcphxr
	 Iyu5XgF2vGQ0AJAUOFdAH4zWZBlvD+IIusWfLP6xB2h6XFZZE5lyiN5fpH/LS1eeoq
	 cd6ncoyB+Ba4xv1SudqnHxrHoa7iv04tbAmPYpSoexw1WXLr8aYPgehzeRkVlT7Evl
	 09A/iUXQ5hbHg==
From: SJ Park <sj@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:13:11 -0800
Message-ID: <20261209011312.101191-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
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

On Tue,  8 Dec 2026 22:25:54 +0000 Yosry Ahmed <yosry@kernel.org> wrote:

> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.

I'm not yet a big fan of guard(), but this change looks safe.  And I agree
having a helper here is a nice idea.

> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
