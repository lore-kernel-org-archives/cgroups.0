Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595463;
	b=K4hKK/IuVTmUXvYE4QgbsT5hmD5G5uc3t7NcTJ2Z377l8kxaWJXBbJyoN3ToNxBcVQTI
	 MqX/Ktp7v7PP9ZdGbSMfVjx+xD7v8R5BES9pX4fY99IcjrlfQvOdi/z1eC9bVLmExGpV2
	 VO4BowDArztOh84WNbDGjkertg1YrSmCZ5n+4t/bWJv8Sxte73C5X+3chWqXmHl8NiuZV
	 KnbU7m9vnN0cTbbPt72dbKntvlid0G2acnwqXrh80GVMusNbQWeXopWphY1nl5IzxPl8o
	 7BW0R8Ue6Z3ohJ6nTG3N1O6PyAoRmoXuS/eF0TABPdpMIR/Zoc2FH9Mi+2xhCk+tImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595463;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=swt+SMUJ64ZteaTf8MBtWuKVTmXCzuu0j0zjvyyrIdU=;
	b=jFt6Qgg7EkO1UEVn1ue0HtQtQliyzckwseDczLOtQ/bIKjOWkQn/Oyb+/pzHKClc2VhZ
	 Ezt39KCTF42HL+syhCBwPis/sLm4wCWGYLEU8RZ5boZLsGewQlQbd1WctJDaVAHkj3i3u
	 vIH30imQ7jrQaPa3UI3tfDSdi5dTP2TrWXQNiwnDw1Ns6aJCWb5rnNJxIVBLUt35JIAKH
	 068bmst9RY+2/o/Me3VzhgTuyqQ96DlAGeMF39H5qee3iYd9kjDGc0V6uX9CcBpH3NGfN
	 KFd8VFP7/bkva1JvgRejmvjY7X6ofu+yWQjg86zOvfJ/f12SVPOeSjx8jA76wUgV2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ZZC/hOeC";
	arc=none smtp.remote-ip=91.218.175.175
Received: from mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF87F606A33C
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF87F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZZC/hOeC
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hWbLpbwnTc4rprXsdMjGFQPr5ZILqFHqsD9BL3InGxY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796595459; v=1; x=1797200259;
 b=ZZC/hOeCk12+q8OYYPKdUMdMkV9B0BPWgPZ6HIuFarHE8DyvWBep3QLBoAiXuaSMUtHn9UQE
 wV4MHat9Sv4pdteC7NRCq3OQ3jzfbjmw5Yo1iNNMUf0xTJq2hTD/yL+vTzYmjfp4Qs0AzBNl6Vj
 gNuvyBpwNTA/25oWWP/QV7nI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c57561a2ce3a3303;
	Sun, 06 Dec 2026 22:17:39 +0000
X-Mizu-Trace-ID: c57561a2ce3a3303
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:17:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Message-ID: <axXe61wkAAIS2SB8@linux.dev>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>

On Tue, Dec 01, 2026 at 04:04:17PM +0000, Harry Yoo (Meta) wrote:
> Looks like I have decent amount of interest (both personally, and at
> work) and some grasp of the page allocator and the cgroup memory
> controller.
> 
> Let me add myself as a reviewer to help reduce the burden of reviewing
> them. I'm pretty sure I can't review everything as my capacity could
> easily be saturated but guess I should to keep trying ;-)
> 
> b4 prep --check complains that I didn't write proper commit descriptions
> but frankly I don't have much to add in the changelog, sorry about that.
> 
> Thanks!
> 

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

