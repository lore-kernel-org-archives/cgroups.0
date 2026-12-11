Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953098;
	b=vCzledWVLD03AH54my60m3Lj85fM/uLFHNWQeeD3I+xdFwVVOk8khnOXRddgUX8OtX9i
	 YVWGVhoQjVoOZa55CH5ipeFNkHgATlyZOYLQYLYt5lu5v5k8syBfeubiv8K+RLMye6+S/
	 09CU9I5rlUw7btzPhy8WqV7AYNAlpAl3Dzs9PTRJCYsAwkyAsA4bw0DcvZZ53AJNgLZ1K
	 jOUmOAGq9cPlAnyBtQ2fyW8EKP7knioeMue9zqssHpDoRJXRcMtSaeEhahdbQz3xO3/uS
	 9aG76t1XAVA7Rb01edgjKKKyRdwBwY7TO/PmkRJWg36pWOLvRtMsByuQ7OeBeb26N+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953098;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZZfUNpwQL4Uz/jIbbL0hVNypeQGkdj47fQX19f0PZco=;
	b=FQyEBOasnadwIMFk8I7Bip2BMklh8IuWx/JZ+kMNToPuTJI47jmwO+C74tPGa6Xo93cP
	 tN3KNOA8JVWIlqN5nFYKeuE/EtD+5dNdQ9HtO3uYKITJajysGObFtxdeeF+NuQSx7GD3z
	 pkrsBCegLl7Wx3hR+09wyqw+5iy46CGo5PBL5oNaD0g0ZbaQTjXdET7NcM4wUgLL9KCzl
	 x+Y5UZlVZuhyDsNB4uMyTT0PAn3rCZ9FovglWh90OJdI/91OgDVX/Ed3+5ckP4mTgpTTb
	 RUnPVdzyuDWsZDb3lcLdK+1z8M0P0YuWkOYP5qhfatqiZKT+uu18NxDYZ/1H3SRpgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2SM4fBPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D3E606A329;
	Fri, 11 Dec 2026 01:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2SM4fBPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F9A1F0093B;
	Fri, 11 Dec 2026 01:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953097;
	bh=ZZfUNpwQL4Uz/jIbbL0hVNypeQGkdj47fQX19f0PZco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=2SM4fBPVnUBHFWuxShaAToFXOC07LtoWzgIAA3/vYrHEm8GU3/epyHWas2A+nVUWu
	 S3PrQDSTn1eIqHGMWlm32k5v34hUv9IUC7O/tiIecNo9qG0VbynFDwVctsLUKu7xey
	 841I9RBnDd72aFg53QL9p/YQNibxwGYtozYKRvyg=
Date: Thu, 10 Dec 2026 17:38:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hongfu Li <hongfu.li@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Tejun Heo
 <tj@kernel.org>, Michal =?ISO-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>, Shuah
 Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, Haifeng
 Xu <haifeng.xu@shopee.com>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Hongfu Li
 <lihongfu@kylinos.cn>
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Message-Id: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:

> This series fixes error-handling bugs in test_memcontrol.c. When a
> read or a syscall fails, the error is lost and the test reports a
> pass, hangs instead of failing, or fails for the wrong reason. 

I see no problem here ;)

Thanks, nice easy little fixups.  Added.

> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Does this guy ever sleep?
