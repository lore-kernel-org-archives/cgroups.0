Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870718;
	b=l9KoQXvOxFCZKUc2NPxqgdl49adYFsmY1NP0uFywN71vXTadxcCimbDaWg/s2HUKqyJf
	 1Yj1JAqMQcSiZQcg/86JsT//oXzvsQWOZgPNw3lC974Ey4DnhnXTXYgdzmW+6cEL0af36
	 pnIeScX0ty2RSqgfNKfP60pqneXXrtT5jb2dWtVqrW/BY6fVYYYffOlZ4IaL6llYHZqVP
	 WWeCk9W7krVY0LR9Lp0YDDb+cjZr0v6eb6DVIz/b/uVOwfHaIRtnodJNXzQWBqRglTzPf
	 vmorgzwdhveM9pJzcjFtWH0YigJ8rj6ndSttFoDYF9nmg9OizrjCAULWcAdmVtErZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
	b=jL6Ml67lhjsppnacN1lAu2szT7tOQpKxW4fwyqVhMJlIlf9fcz1kRmJ5wpUQLdxRlGAY
	 fegqXUoTCXIE55UiEVI1tTuh09Rl8axeqVvJw9XEVlXkiw4+JQJ9i/hs8m7ppD1au0xoK
	 yccV+JBSuEVWSq21OVV1koaHl2UcD0lFlxXqBfTFWyrgaWrNB8nogMc9ASaNxwVWbWT8G
	 fKuVjH+RHexjfaFrNlXWa7oGT6VLg/PI/bb1BGk8wDvla+UPJ7AlXRlKKEB00y6tT/+8S
	 cOj9M3qngV73+q9LqhQrh6haT+1qkEl9MGsOGH0Dq0ZdL9MFuTfvz1bLVPdpU9/0jYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nzly20Xl;
	arc=none smtp.remote-ip=95.215.58.81
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F85606A329
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 02:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nzly20Xl
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870716; v=1; x=1797475516;
 b=nzly20Xl55p5zjD2Fx1i2nYJ7tbTkUaY2Sk8l33WNTm6LS/+zIwWxzLOYPn8rab3eQvDuhXw
 csRkESBlndioa6g0yM6G04aXMHoPFDLdSD3AOELlPw1C/j+RBRL3Zz1HJ/HuXF5D5cpoR3H/R5V
 AzNR71G/i+YKBdnGZzVrTqWU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f69b036b15901f32;
	Thu, 10 Dec 2026 02:45:15 +0000
X-Mizu-Trace-ID: f69b036b15901f32
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:44:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A280CF54-1B80-4947-AC56-43A1A63B9BC0@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> tcp_client() stores the result of cg_read_long(cgroup,
> "memory.current") in the local variable allocated without checking
> it. cg_read_long() returns -1 on a failed read, and that value is
> then used as the baseline in "current - allocated", which becomes
> current + 1 and shifts the socket accounting comparison by one byte.
>=20
> Bail out with KSFT_FAIL if the baseline could not be read.
>=20
> Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on =
test_memcg_sock")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.=
