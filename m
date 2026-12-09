Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778546;
	b=4Jq+DMBM9nlxknihNE87o1PrsGIVetYq949IebvrfHtU1hT+2wLokqJVKKtK4fh564u2
	 HrietNV3SHAonBfYqqD3+cTFoTXBSkOvD97fOxhzV+o6FcAoAo1WHUrkl2YCqK4t4nIVs
	 Ag8NTnLTMGLHBzKXbULjtSDpGBFdkDY8EaCFpehVjeZQElAq2gUCJ2fylIBensSg5Zgoo
	 ELU8PVw0ak7UiqdVvrN/Uwf0W2Q1KjThvk3e+pSGhgueeJfv5eZdULDP4fnzTyEGFRX19
	 TLsWwyNI8O0zVojqChJaOMllKow7KW/b+ncqB+SQn0Va+s2k7KFSEMmByS3+xGvoZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aaTIOisVl+Vo659lzFMAoc+/Ou4pL+Zmai8qkUlTY/E=;
	b=kJpkmU4wJrUiwM345SM9lZCg/8eqFugwiB8aKTQpz82Tw5mVtkwoZgLp3nDukHBDEPxO
	 LjVlpffEHwwhcH/XjmCAjru0GQkksc/7c2nUASFuWek8hJOU3ZoIdT757nAIzKfrYmfoB
	 YlPxyZGHYJFFkHDumL57dPrZ0u7uIX/0PkixJkmg3erQWEPpn/Pveymayo299Fko+gQjG
	 2aKaWG19Cx1ZoEtLwFfFInpXINcS8q94RdET/xvJba44QzZGG6d4rnICtNBl06Ucks3Jv
	 bP2BcawnQOIQA7M3Tmrppd5NEtP7gEIHvw7pT1M4zJpZfSjXRQMULC0g3iU6NUQ+uPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbJjlVUZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC52606A31D;
	Wed,  9 Dec 2026 01:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbJjlVUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5935F1F0092B;
	Wed,  9 Dec 2026 01:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778545;
	bh=aaTIOisVl+Vo659lzFMAoc+/Ou4pL+Zmai8qkUlTY/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbJjlVUZMVOCcUoGF8WgsrYmZyQNFDb52QBJVGkpFLfZn7PQXx6oyqRjjqWEYcHff
	 dImDPYXRXKBLauZ3y+nfDdhm60ZYNEfzzj/897R/uvd31cWTtHpXzR5YH4fn07Jj4A
	 eV21/nxuIoaoX6ii9l9QyAA1lXqkKtMR5q3sKyL9ArurJb+3zyvdR3jrGlE523r3/X
	 BbHvS4NEDsbDrpNRmgDscFl3H/E5UOtTof95CV/KzXnzm91N/p6yK5NXE911a7TJHD
	 zTGuUI9/4L2LNaSk6wAwx1mlpBrdL5HVGERyU2S6mDYR1Lf01BSYzb3YUCd0tMEQow
	 QPcHv6DXZYWPw==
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
Subject: Re: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:08:52 -0800
Message-ID: <20261209010853.101017-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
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

On Tue,  8 Dec 2026 22:25:53 +0000 Yosry Ahmed <yosry@kernel.org> wrote:

> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.

Looks correct and shorter (good) to me.

> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
