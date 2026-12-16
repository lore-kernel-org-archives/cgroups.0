Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397408;
	b=BYwQtpamfmPt0u/c5/OnJND3d3mXpMvH+5bzICmkI0DLQpHWxgxVguJnb9YPbVdbyMEM
	 F8O2hAtt1qvXdiak9SDsEn/ZboW98jteNl4j3BnwGEKbj1o9fNJP6aErfQHf9EoMAbGGa
	 2XwO24MSzvGX0CHfvzOU/7lHWh6wLz51xyuTQd0dM/NzPUTMyKc83Vf7Zqz1XWOU0nlEV
	 eSWjXFGg6d6h2hx33glnGfiOFiaOr8o+JBvOWdLzBFU/yMRy15sFSFubsv6yrLUgkZ0rz
	 xkPgbdfLXAKckwOjM2JRz6BEkvJ/bFJWFXudZlpzTQQKV5zIMDrH0AxUPEy1CcMcCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397408;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qeG8PmiSlKjL6M0EG7g9BSRTfqQnKlW/iKr5qJaEXEU=;
	b=wSY49LXMGfOofU/bvSQv9XXhrxxTXqVSX/PYCWwcGnBGPRkgMKqMLz4/a5HycVweMcuT
	 hQvO9jMiF2exys1u7aGc8SoCPjBSjeQ5DKLHT22JG+02/mLndQZX4EfG+hNV1mFWH5hZt
	 YmWOY3JMk8Zt1xkzJJJQW+Cu+63rI/Y+/IEy7s3M0MJkag5C0awEQ3g67+RAeyrg/dAzD
	 sxXJTJbcb5KMcxYNGB3oNSxKkl1geQ2pL16xy5Pk4M0fOwYngKFr3Wt5GrLDjvuNbeHNN
	 IkgMnplluPccBR+SpmhkXyjppwxzasvFcrhoW2H40DBRuA3hSEoyg5RS9dX68Md9tPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxoVGjxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E03606A31D;
	Wed, 16 Dec 2026 05:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxoVGjxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1DA1F00936;
	Wed, 16 Dec 2026 05:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397407;
	bh=qeG8PmiSlKjL6M0EG7g9BSRTfqQnKlW/iKr5qJaEXEU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CxoVGjxPBXJPbU1PIa87p7p8kH6s6yDqS1kR2dNzEdXj+ZKO//IOMtbnMk0FLNBHS
	 1Y97Q4vOSK/wcGXdHygT4ctCO0wytfVcKEKuKSHAb5QcPcn6FW90pftC9uxr/JFsQn
	 gG86IZWYyImynpWJIpFPq4WWC6szjdiGNefiIyWw5RyWZ6wglhKj3z5WbUhZXB1By0
	 MRILYTQTW0Sur61K6unFSHXIoCAk7NEaCtLWpz4mGsZjiwzJH2waBMayLJoeaKzyoP
	 a4o+rdh76Lg4Sy3n/r0CuOWaVu0y+bkNCR7Gg3tGhv186F6BYB3CnMbjbiPY2Ouw7G
	 Gb2vaS07QMG4Q==
Date: Tue, 15 Dec 2026 19:03:26 -1000
Message-ID: <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
In-Reply-To: <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
References: <20261215205342.1042564-1-tj@kernel.org> <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner> <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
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

Hello, Christian.

On Wed, Dec 16, 2026 at 12:35:04AM +0100, Christian Brauner wrote:
> In general it would be nice to see perf numbers with this type of
> change. I suspect it's fine but it would've been more reassuring. :)

Fork and exit are the only hot paths that the patchset adds work to, so I
measured those. The test is N processes each looping over fork(), _exit()
in the child and waitpid(), in a cgroup with cpu, memory and pids enabled.
It was run on cgroup/for-7.5 with and without the patchset on a 24 CPU and
a 192 CPU machine, with each kernel booted twice and five 10 second runs
per boot. Forks per second, median:

  24 CPUs
     N      base   patched
     1     10104     10140   +0.4%
     6     47307     47228   -0.2%
    12     78110     77486   -0.8%
    24    103842    103122   -0.7%
    48    105477    104782   -0.7%

  192 CPUs
     N      base   patched
     1      3145      3184   +1.3%
    48     55858     55625   -0.4%
    96     44898     44396   -1.1%
   192     38828     38660   -0.4%
   384     34642     35324   +2.0%

Other than the last row, where the patched kernel was a bit faster on both
boots for a reason I didn't look into, the differences are about what two
boots of the same kernel show. The same loop with pthread_create() and
pthread_join() isn't slower with the patchset either.

Thanks.

--
tejun
