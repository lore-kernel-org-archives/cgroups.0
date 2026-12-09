Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796258;
	b=Hs8CR8Sh1AuyayOweYn0Kc+D6XL3Ixv9jRd8z3AHPB7/3x/be4UinSaJYXCz/bdeXeen
	 dzR4esEktrd2f3ifz3ZvE0uWEciLbI/mnS6xI5vXFGdF4rwqBwxzSisDWbwRL7ZrnuNRH
	 23Ese31YUZuh5lafHPfXyGzZvXhM1GP07VpODBkfPNOWch0HTXxTLm4byP5uNL2Mfr6hm
	 4P9VyWl5aDosrJL0PJMbpWWzpTOwxq4O3bTKvKBC5HXXf6FY5PNvKPuc8M5D7w3JMMzFT
	 90N8XPSL1s8WBfVx2oBoaPOAJpJVbawYXiTvMx3QixkuyNBrc+ywTSSR++Br9Ad8E/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796258;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SO2e+3ZltiVO6mkazsp7WxJYGyp88DeD6rYZ4mXEHMc=;
	b=WwRIY1apnncgomkdxuOIGY5jx1WcINJusgbuiCybkKJyrILxg9Z/uRwO7ED9PgPcWoar
	 bdZ7gV1fy1VDusp7aHd/Hi9FZ74Fna4OjIwgbvZT8EWIOAbuczD8xdOttuWxx2lAMjwLn
	 mWVXg9B2aR06eQBdlODWlV6AQhLz+lbrGigK2oYsKmXjrO5LgD5Xn+QfzmtcN5s9wTJHl
	 9WplAGJWf9nB4jeKZmXwMkBAr+5o184NoyDI8mp1VrIS1S9hB1JrmcngSse4gHepf9mv5
	 ylGsAAdG4oEKfh1g4+i51bZ4LXsRHd/1q+Nga4QDtjnGzj3cI4Cy1U2SF5p2+BjCDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyaXz9Gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E89606A31D;
	Wed,  9 Dec 2026 06:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyaXz9Gy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB901F00936;
	Wed,  9 Dec 2026 06:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796258;
	bh=SO2e+3ZltiVO6mkazsp7WxJYGyp88DeD6rYZ4mXEHMc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TyaXz9GycNtGLBLH4SXnU4+mg4q4kw3GMBWdjOUcuQjjIpr3fEKw6bOa33R3iHp1P
	 +PXL+skCi0LI7jtFEtDUr0GH871TxIk4voon05Xefg1DYMEPCrI+TZAY4mm5/qRtKT
	 iGUYB4Kk4OazMbNKl/Uzb0+Ci4wLub4dJD2DznTMnR6ZdwN5H3r2me164giO+aLYFK
	 xBScttL96/xdAnYFkgkRppVylfUss8E0PwuMo2zHVryvQgqm/xu2gx9gFdGTWEe/oH
	 WfY18INekrRGL+CXlJ/1uUNDyTBaMn/jqbfxlm1IGZN2LD2iqdvelAXEjPNbRIP+Pu
	 +2B8rol6zhxPw==
Date: Tue, 08 Dec 2026 20:04:17 -1000
Message-ID: <da5360172da991a2944d15e5a677f2f8@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: josef@toxicopanda.com, axboe@kernel.dk, ast@kernel.org, alexei.starovoitov@gmail.com, cgroups@vger.kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, daniel@iogearbox.net, linux-kselftest@vger.kernel.org, cuitao@kylinos.cn, ameryhung@gmail.com
Subject: Re: [PATCH v15 0/4] blk-iocost: BPF struct_ops cost model
In-Reply-To: <20261203150338.2625598-1-cui.tao@linux.dev>
References: <20261203150338.2625598-1-cui.tao@linux.dev>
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

Hello, Tao.

On Thu, Dec 03, 2026 at 11:03:34PM +0800, Tao Cui wrote:
> This series lets a BPF program take over the cost model of one
> device. The BPF model provides calc_cost() for charged IOs plus two
> transfer coefficients for the completion-time sizing, io.cost.model
> selects between the attached model and the builtin one, and enabling
> and disabling the controller stays with io.cost.qos.

I think this is a useful feature, but I don't think developing it through
review like this works. This is the fifteenth version and each round of
rework still brings new bugs into the basic attach, detach and switch
paths, which then get caught by the bots or in review, and the next
version repeats the same. I'm out on this series.

Thanks.

--
tejun
