Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782778;
	b=qOaXfkHOWLaLIKYvR+8Zy4UalnW9v/aL+9t8tjQgYgX3uhNifHoYGMEy9Mbb3AJCEzlX
	 G/k1Ia39DhSVie0b+fEy4frFQy6JOMqzV1+DpB6j6v5nOFCpggrNkOdCfGj0RUGx7mzvR
	 DewiZ4l8NXzM5PRz//OeRZGiflykjx3pWV1Zr+/Hu2U4aWDAvf9UfooYI65v7un+TF46P
	 ws6fzELtMB4UNOW2YSVB/JyHQnpNqxwJCm0xYHkVaCOH8/z2bSH7Z9+wXBUqX+Dqs6YhR
	 9+KPb2eBvxSl/r9Kf4WAnj8ukKHPr55xcUXKPs0FbCHRyLh4QpQNf3dEmdoxLF9DqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=oHxt+/iMdb4TYd4fSGWgYyAFKwKaiC0Av0yn0A8mvR0=;
	b=fpXWVf4cMB5atzau6u07BBTmxXz+r779n0468lV4xEwWnFSzy/B+bMwSJnVo5bQyj7XW
	 I6KWYhokmggRmSt1kKEqlKU6vy1zOFecF/eaL/cJmuc7esqGCXbGrSnQDDfe6RUTUrb63
	 en68i0utr9gkUbrDhknoQHwlVUUt+9xMpPMWplAJE/ZE5ZgB4k8WAoqxPp+eDUSek1oK0
	 wwVcQmDbWMwTRfvCvzIYJeOd+PqmsEE9JRtqJdtzTN71Alt//puZbLR71mnuB/Y25Djsc
	 ZOaS/fUKRha4fHcoMgtnPfWLA2Yn+BdyAaRcprx4HBH1ZhTgjbCQVXJ8Q+EijyfVEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PHMyH+GC;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6589D606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 02:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6589D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PHMyH+GC
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BVtQs93H9/P1Lp3ZGJngEROqFx1mP8dSsz4cMi8dMvc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782775; v=1; x=1797387575;
 b=PHMyH+GCFvUPa4ZHLbN5woJWXoS4IgM+IW9DsdAq05TJ2jXukEEBSvwx6Z6vgKKPiasUjm1q
 oyeq9dmg5AbqfmMcpHuijxRSpm146qqe7SGnka0CY2sco5OChPNicF8ZZXHXywk8JHZRo147Hx7
 DcdMIw04qfUl2xRPrAbpbtfM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94ca10c5ce7f3c9c;
	Wed, 09 Dec 2026 02:19:35 +0000
X-Mizu-Trace-ID: 94ca10c5ce7f3c9c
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
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:20 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <C4CC9B4A-5EB0-486C-B8CA-8B82EFB3112B@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 06:25, Yosry Ahmed <yosry@kernel.org> wrote:
> 
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.
