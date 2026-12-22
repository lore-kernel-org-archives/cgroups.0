Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957488;
	b=y0zEgzcaMsXMZfy4UoiTiJnbNSpeKSapLy9u+Xw5zMol/if2XlacVfpOjrfR9jzzDWLu
	 jehRpfUbPQPXub9+vNCfZwKrrAQULW1cAnlwJDZQCv/mY5r9JtZbLYFLd5N3oZu43niOJ
	 fhxqxHLpavHLOpAJUhzHVzESvD9vdHcS0SkW+huJS5NHbiJzNUKGMWn6sNUWLTSjbPyJu
	 7Vk3wmxP3BPNwuAtchwEeQysD/+SetuY7wIzJnuqTKGNZp3rN+d/OFbp+EykUKr2aueDU
	 tearUGYQvB9CJDqORIDbgo6tP6QMqwIw4InQY6atqUxrCz8SAYHXCkqikQwQKgzZD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957488;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bBKBWCAkIXLMpUo498Zuy/ikW86rZZBwReivp1ufAW4=;
	b=OaueH0cVd9nrmIVJ7dzJvi5YDor3vTSdI2+WADK9u7MtGekTfFa6L/CJpBGxihnxx8Wf
	 4dDJT55Ihv3/RpqC74SGh2WthgJGkmOXVP7CJNEl2glwxZHCsN7OuBOyaem7nQpWge7VC
	 C1soO9sR0S6iN3VNzl8J4ZTSwFn6aH2HkQADnREUT+qBeQF5mBPvRogzFnZctYulaA8dG
	 TDa7kZjAEahnp84oHKYLka3Rfeplr9xNR6OH7BxwDdX8IYu0WNaYhIQ8fCUk9Gw4SJplf
	 ttNth1gg/0fE3lNNqxWS0oKL5EHzcim31RmJpeAGii/L07wlc4Z0WZfYR1PHkCe40lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H28P9CVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F35606A31A;
	Tue, 22 Dec 2026 16:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H28P9CVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9B81F000D9;
	Tue, 22 Dec 2026 16:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957488;
	bh=bBKBWCAkIXLMpUo498Zuy/ikW86rZZBwReivp1ufAW4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=H28P9CVd/MyLVQyuWB8/ZxcCJiK0jXPclJ3xRtOF5k031vhefvdJvKgQN+zApg+zo
	 mcVk75xskcYVMRP5fcYc4t86SJywylcQflbzLkAtqCKDb2JgTGKiBHTIRD+sTkJ1jA
	 a+pIFrEgUvNb0kXNjt1eny0EL8gYgeuGYkA6MbDqeH9FtrUAFa/1SV1Jyrw3j4rlt6
	 kNzXRJdUQsNK0/FXN3gEgkGXq57QlYAJC4GB7QWVzqXbZU9PWwj/rjdGBLtZY1wk/Q
	 LFYldBzWbpx/Pr9lWME3iMvDQCUmfOLtKhAmZbjC+Z+mFOiVp4DCO29uXkRqjSGsiC
	 7egBrYCgWefoQ==
Date: Tue, 22 Dec 2026 06:38:07 -1000
Message-ID: <44603cb69fe3e3428dd72ff470df8fe6@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Hari Kulendran <me@hari.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, JP Kobryn <jp.kobryn@linux.dev>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cgroup/rstat: Unlink from the updated list in O(1)
In-Reply-To: <20261221215306.210531-1-me@hari.dev>
References: <20261221215306.210531-1-me@hari.dev>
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

Applied to cgroup/for-7.6.

Thanks.

--
tejun
