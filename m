Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856342;
	b=JBAVO/WaXyfpgNOlCkW6Gy9Hj3qhHvq9j9XfyWoJx0o+tuhBdVj/Unu85yM8ZeCkJ2zq
	 JauekjT9JAFZXG8qpirClTfBp7GfEzDEHt5FqkbPdd2nJ1Ov1I4TsClsR4/6POQalQOll
	 Sf1cRtqhHol6P/gikaPJGFwSMAl+wnSTAjkrzQVDpc74RWdElIBWw8s2J7EWeTQioG2u8
	 3byPCqAWILn9ry0elxzDpNfjG+4dkSWLDRUE6jIIEtljST6jQu+sl3+eIZ5HgOCIm1K+W
	 xhCWw9NZm/I/htkGbXhS+R4GavwxcQ+4KXvA2c3+brgJAtgim6I9VEPqAJOAjLpMeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856342;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9llklIGF+Hv677+qGhIvAItxXSfNxbZ2snjRbPtynBI=;
	b=jtVcFyE/MjjWfOfmiGvArwwmTiRDs9edNoPxnghMCbj/zQFQCyzRrTGlRk9RclrE5iQi
	 1ms5EAFQfAhrqHlBE6m46/LnybgqEXV7crV/hXcv2fjnAbgOs89fvptP3R8zLJQ41XA/O
	 iNX9+0uV3jFr+kKzEfPASabzsdSoT6qLhgnZVENPcPAcQwwTEwH9DWJ8eAdwAtQcL0NRI
	 2AZVCA5OdJ6l9yo8VySSFsKw+HjTvqYdg+ZwtJag7AfVbwcBULUSvm6w0pNd++QdPqzcr
	 Pa7foDS5QRwSkQ/hAV2WqF4JrOMR7Co8pGH7VZRdeRTOMAzNLb8SUjJVbKq0bHcOEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2FAnzVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5937606A31A;
	Wed,  9 Dec 2026 22:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2FAnzVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46BFD1F00A11;
	Wed,  9 Dec 2026 22:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856342;
	bh=9llklIGF+Hv677+qGhIvAItxXSfNxbZ2snjRbPtynBI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=m2FAnzVLa2MtUJZXi/yEjPoCUHhk9M/v1IcsucNydXitqgJcfBeeboBsbpTqjIV7z
	 56rWn8sLE0u1azDGgzzbBdPAT8NxEO6hNOx1if4JnEmmKep8kNLIvvf1+u0m9eY7LW
	 jKS2PTMcvl++se8KcWbKnrlNDHgRpRxWCV+Jt+xHFAiDyfB9nv3uv9l4B2iZILVADS
	 DkiUz/SNYHA86ffhTF+JYTCo+uxNxUncy9jj7zyK8CaBN1I908nFrlPQMU6MvhPN1S
	 kCH5d/Jiu9iOVyiwaJ0LpJAVcKcdjdNLtZyzIItf/2jcbrAYsFkzPBC+KPjT1XSEEz
	 uksMWoWo+3R0g==
Date: Wed, 09 Dec 2026 12:45:41 -1000
Message-ID: <e2cbc1364359ddb51d11666f2edd8297@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Ridong <ridong.chen@linux.dev>
Cc: Waiman Long <longman@redhat.com>, Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, Frederic Weisbecker <frederic@kernel.org>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] cgroup/cpuset: Use HK_TYPE_DOMAIN_BOOT in prstate_housekeeping_conflict()
In-Reply-To: <20261209130717.1637884-1-ridong.chen@linux.dev>
References: <20261209130717.1637884-1-ridong.chen@linux.dev>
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

Applied to cgroup/for-7.5 with the following tags added:

  Cc: stable@vger.kernel.org # v7.0+
  Reviewed-by: Waiman Long <longman@redhat.com>

Thanks.

--
tejun
