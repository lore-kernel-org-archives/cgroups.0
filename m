Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959056;
	b=KMFP2uEYSxSA8gH5giu39zR32dTy39DtIjeVYxw6KcKWYQTyCjL3937kztF0Fvnrtaob
	 OgN0Gr8wQiKoA5UGmQQLpAJp9+5Nf0BPEL3TWQeNe6otTpuQw3IcaNUgvd9dq1jDpWixX
	 OrHXRLlOKNkZDzmyUxnQ5eVfV8kBcbTAfOoxO/rFhDTDKx+UFu/4QiWNCieQqEqltMGtu
	 Di8203StXLvGrVxLo40EvaYW39c8pksGCnkaqU8T9eGPeSghljgTrP1OhKgVdn7WKgaV4
	 IY5w5n8NNDaZPEGVfRDcv6fm5S+t4lTdji9BGbQsC8VMoYuUZ+Kt9MpXBK/3RhC1nwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959056;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qJZ1eLQZ2VgW7c/5vStMw8HLQHNvRTXKb+sbhs55bZE=;
	b=sohsUxGsRsk6bLE8NqiTdyuRhQCOYZ3D1V14eJRoXNI11lJKhgYTXlL7AT047movAOVT
	 So8NS+q0J3CEbJ250SzUFI9hUOWfHCl5TbAHUVerj2g4yW6zLLa9wQjKU2F+qWUbTV235
	 z1g2yxKDk9UJABAJF2VCufdgGODH6Sg6VTimlREPcb8ky3H3gbuqBjpE6wI3iGdrsCGc0
	 E3rIE2kcKu6uk9MX7y9DBO94PxqVbrD8D5+JiuVe5q3XgRTGaRdFlAU0RfrTVF/pUNyCL
	 TSMjcy5MPXjxkbnTr+J1iyGQY2gRbT6qK+SkOQ6ZMuDMa+gcMWjj3kSuzDz7G2Z72pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JULUa6kU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8E9606A31A;
	Tue, 22 Dec 2026 17:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JULUa6kU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F310E1F000D9;
	Tue, 22 Dec 2026 17:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959056;
	bh=qJZ1eLQZ2VgW7c/5vStMw8HLQHNvRTXKb+sbhs55bZE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JULUa6kUqs4fAx/vFZ/mv05Q9iPTZccrbATEoS/tULZleTK0vXw3K+Z7/L39r5TXD
	 rHxLktU/f7BnRHXCTe6+/zyFx6FIj5XIxzGabbCFc/B9Wz+cg+Af6GyIkh+7TwE/TT
	 fBVldwzpW5N6TzvFGbwORF39FvOxwTptDhBthiF5iPvtKwOYjrn6JJvgioN2+3dmqf
	 ph951INSsITjzsvojpF/eZKITx3k7xI01I8qBSaUQkH4fL4iT6NmbXu8mc8hMPG1va
	 OSUOk74TDHuszoLgfmXoHywsaDlOV1XRAHzETjlM8gOOQ0JHA2h2aXT8Bb0qaNqle3
	 bQnBQEvOpb9yg==
Date: Tue, 22 Dec 2026 07:04:15 -1000
Message-ID: <eb89cacf9176ce222face4a6edf2a04c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>, Jan Kara <jack@suse.cz>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] memcg, writeback: decouple foreign writeback from mem_cgroup_css_free()
In-Reply-To: <20261222111737.1276827-1-maxing.lan@bytedance.com>
References: <20261222111737.1276827-1-maxing.lan@bytedance.com>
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

Hello, Xing.

On Tue, Dec 22, 2026 at 11:17:37AM +0800, Xing Ma wrote:
> mem_cgroup_css_free() runs on cgroup_free_wq (WQ_PERCPU, max_active=1),
> where it waits in wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL)
> solely so in-flight foreign wb_writeback_work items will not dereference
> memcg->cgwb_frn[i].done after mem_cgroup_free().  When the target block
> device is slow, throttled, or stalled, this head-of-line blocks that
> CPU's cgroup_free queue (and across CPUs under multi-cgroup churn,
> stalls multiple per-CPU queues simultaneously), delaying teardown for
> unrelated cgroups.

Why does this matter in the first place?

Thanks.

--
tejun
