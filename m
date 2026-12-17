Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494107;
	b=zpLayWmXlH2GUPWCpRkI/UsfpZorcY/ig2+HNKCaDm+0LKlP43qNCzMDZMkSqEz3T0Wj
	 yYomHHW3WcxqlFf19ja8JN3UzqPfL528kqWnC6qs3HGUQGEjHQS3K6wxaj3ZhgpytdY7P
	 NRE1YXlhHRF/D38T1VCGFff1wURECY0eBch6BiTwAr6E0JD+F8Ks41sfWWOZrXySebAp1
	 GBh7b5DPu/yCbLUNR+yIjr4ZNyEQQPC9l42gGbaNCSSWWlzYmhqgzmoYwpB4dtNqjm7Jo
	 cqZippe+rLFQ9oXKydTujQG8pNKlI7FryE2AgKgRRYD1X2Z/pDaczTN58w1RgABfd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494107;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=OGsCFc1fhdd6r3JK/MrnH6eaORoD5GKfDA4lCMcqdvo=;
	b=OEFGmEKf42WeI7pkJTA8zAsI1vpBK8OJ165oaVim/BVKQ0Kg5x2dzB0oAgnNcslYgAPh
	 0F3iFiRboma6PTvYaFB7O2ywaZi0p6yKPg4uO3+m0K2tRywFKUgxuTss7ZOxMJhM8ZNFP
	 ECe3KmGIb/3awguD+jJGZiehPdU/L5GA2QW0ikQQgJy8/GLzruk4SNNIl9vni5kiEE4mi
	 15FiQ5jTGU/GCu5IzuSano/5HwyaeMYI3iOSHC3vYKO5JUHnQ3VaxFImSRLc/fWxuoutp
	 FDHQhRHDWN5CbVq6cm6ebpHdsK/6UBDKPh43MG5+tU5H3DpV3icvtJGW3sI2PrhbT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eNVx5kqc;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C99606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 07:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C99606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eNVx5kqc
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1FZpfHJHWiTcesoeVxYpAUiZ0XrOS+pZkoGzM1vvTUk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494102; v=1; x=1798098902;
 b=eNVx5kqcMnArw4GAVfKXubwa58Rl0zxiqwtHNf37YS247+Vy084yqYa4cP5jJDSdXc8l5r6s
 0Lbaqg4Zx0+kTHB8o3U7qPNgjrIC1PTqqmAEy23lA3smhoCw0nx15J08Krd20wtNQFxgPoT/xsQ
 tlAD9CWbp2+795rsQEd/gt9I=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6cc042eebc2951ba;
	Thu, 17 Dec 2026 07:55:02 +0000
X-Mizu-Trace-ID: 6cc042eebc2951ba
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
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>
Date: Thu, 17 Dec 2026 15:54:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 Yosry Ahmed <yosry@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E7615F7D-7C93-4E50-9F1A-3E07901499A8@linux.dev>
References: <20261217071515.382495-1-hui.zhu@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 17, 2026, at 15:15, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, =
so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  =
Drop
> the flag from both helpers and their callers.
>=20
> No functional change.
>=20
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: =
https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=3Daef=
O9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>


