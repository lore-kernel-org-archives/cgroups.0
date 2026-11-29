Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937830;
	b=qFeHMQDMYR3oWPLlHfzLbWWbAluHKQycTk4mFksq68e0L5zMngIEjk6NfLEs9gQ4IVnI
	 /DZvHHnmsAzvIwJ4Led0BXnMZzwYPIFzMSW4MgPWr923Z5TtEe3wiRzEmh2LN2q82eCGc
	 VTn1rIbtt4/DyOe7h1bF6paTc8i2eyxc148xGsutUaBXv0wy+ED67rFliHHiS2y+jHgt0
	 S3Ed3UiFfEY3cLhaohCsLAz4bJzq26RaAtpQicHRRU8rZvfGtCppcd4n/h9OGEQyUbDQc
	 kjYNngynsbel+JhfNQPRmvpJB64JnhVrq+iBne2TM7UwEAtFWcLQMy2+RiWC28sI1Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937830;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	b=f/IztTHTy4bWKBB8sszOkBjWI1GkPxwGvbMAEnf59YjV9nO3oWk6MmY9qaVAs7PdJnTL
	 JTA30giYg90AgLCBkAP4p5Am3HjhZC5uuKRWyFQZ+x9LPiO+V/cfhjXcxTSqe2gvrJujp
	 2IWkMnYVttL9fgTlkIXPpq6tZTl0C9/VqD+JhLCI1R4eS/ZQ3tDOoWQMhGBl+hRGmfx5D
	 SAd1XxjMFTALqCwxz8wz4rUIqHO6i1rTyIY10yhQma+3k3fKcKXGukTRbQzPoA8ZQPG6R
	 j5K1QS5haLXvYWAhZFtgLiy5WFgE8RM8MXASvqaazIds56hsSO4GN3TNgFRKQPrG5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmzph2ly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E60606A68D;
	Sun, 29 Nov 2026 07:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmzph2ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D3D1F00923;
	Sun, 29 Nov 2026 07:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937829;
	bh=B8e5HKLQPjiewefcw3UmEbt8O+zGd5jVIMRqzWZmXx4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rmzph2lymdFxJAowzuZuSqqNdPD8CMxcD4EBRb2TRn2N1CzMMhP/pM3M6u7jN+Zkv
	 81cSEwpQZY1fbQNC7xn+PEZIsTXjXjwFrg/D1DRWEtttdCnd4MmcSVWa36I4GNrK42
	 0iBjX7km5NxCu4/gRqS28/S36dKUsZHW+/ZYrEumHWeHQSuKvz0E8aAXGYL8ZRaSaD
	 tHq0qCOntbOCpGvGo5FzOJ+2P6PMW6SiFJO88wHPdmgkpq7ar1ipFNEaNw5k1rMlcq
	 Mdoqyq99JbLZvxD44GeePkJ+AJuCQu3sWphcB/buTX4JFdQGmRQ3J3QiaFqllasMlS
	 v/2SocNvaWRyQ==
Date: Sat, 28 Nov 2026 21:37:08 -1000
Message-ID: <38c909525dee2f92cd70b57574a6d0e2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] cgroup: fix the css parameter names in the descendant iterator docs
In-Reply-To: <20261129014132.57404-1-ndokutovich@gmail.com>
References: <20261129014132.57404-1-ndokutovich@gmail.com>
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
