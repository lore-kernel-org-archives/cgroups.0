Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178247;
	b=poJeKRn9OTeCJAV1DrqfTGB6Oi9qMPo1pAQAtCj0nZC9ZGm6URh6InCvZb2d1MiIX72I
	 def21HVp6N0H2ozwJ7YEiYHK2vdqudEI9C4oPzR7Kk12PDePp2YL3+xNPhiBGJnEGWdxO
	 AItRRqP4vkpa36rEccXj0bDlqZ6p3cpXe9CGLhQvsFHqCD0Inzhnl+8hIR7Ork2fc00jI
	 7r5rVQ2rY5o7j3PNaecw/5WEzVH8nou5PIQwYhbK/tiRBJGVZchtNZs/njxSyJ7cHNvHW
	 ZGSNufordrc9vd6RZQNRc277OvYR8OyX9Kii8tAsTqALk3P0OP1fudb+q8777V7kSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178247;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=6YYD9QY9WSpzV4ywOp2fLCKuhmE6vNK6OgiUeZWWNpM=;
	b=Ld4c5aCOcLw0Ao3vSxgoXOAlWDJt2MFSOX4RF9BRbwvXiGQttBQxwpb1oj6ahw8er5bG
	 BACYuW/AAlFcW/GzRjRqYpgI53hCw3ea0OnVTAWQ0X/l9pTFB+GSaF/IThgOxzqy4N6X6
	 E41mpbn4qm+xfqtGDRdiJZ9NZ0S3Ce7rxx/l5lEQaJpc8V0/8wnuQzKDdzGxCC7qVTp+g
	 i225uVbB8wNCtnV3P125fJXFXKVMblDtIHu2E+NTkSq1NbjxRGzzOaxJOAJqE4F/XIuaU
	 F/oxeHtc7qsgLo27Un33v4FECabz3bKT9msU3kCCiQ/Bu33TFOywWVMIn0d9N6sLdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iLhGoDo8;
	arc=none smtp.remote-ip=91.218.175.164
Received: from mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEB9606A31A
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 02:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iLhGoDo8
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3JBILEYejyLaiKl3hERjCQxO/H9gzFMESjVtv2jnRYs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796178244; v=1; x=1796783044;
 b=iLhGoDo8TOgYI2avhHMHNLbpMSbAoDDhPiYiJZkybMGb77r+L08K6UCuEfwITejU4PSkf0Bj
 H9z6GE7gT7WO+NEiSjrxmVHZxH0p7Zyxm/R7oJYN87Gi/EY6187zetSfBVaXivuf5zt7WgPoft8
 GNV+ucMz4lEqQxBaN1cgYdv0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 940d4aca8ded19f8;
	Wed, 02 Dec 2026 02:24:04 +0000
X-Mizu-Trace-ID: 940d4aca8ded19f8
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
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
Date: Wed, 2 Dec 2026 10:23:49 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Content-Transfer-Encoding: 7bit
Message-Id: <17B6A319-C5EE-4FE0-B332-D9AD4B4EDE00@linux.dev>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 2, 2026, at 00:04, Harry Yoo (Meta) <harry@kernel.org> wrote:
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

I've seen Harry put in a tremendous amount of review work over the
past period, so:

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.

