Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769948;
	b=h8jzxCRU35cyiH0gkaiFdagkpAdQZ+fqzs+sy6PfXOWbNV+1ZFR/Kv5X0BpkKEo1OFDS
	 A2OykXn3wMstJXDddjkTXnz4JFcI/TAhY58g+hjlatBumLFma+gPPtV0//vq8QsschaWI
	 JxuxFMCBTddvkiaGric7DiLzo3JrTFKupc4kpskVS7DSQju8PJRD3vwnFgQ42jab7AVdi
	 yN0kC3WDc5tnvF8hmZ0GX13ktELxR7Kk2qh+jTsW4bXjWa73JCf6/pl7Sua7LNiSqy6yq
	 vgvTD3Yd9NAP8zIa8ZpWqPK326oDMHEqfA7hur8YTW8ZkjYEwPSLgVE9JkDwrwtdSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769948;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+0YtbVSXpkvJyne5N4Q3rBHyilqHbncdmvlzUunaJps=;
	b=uVlrFajfTlBc51snwf61GWCmiBh2XIlDTNzGbuMll/gllWatiG3rF4hanc/Go+CjkVpY
	 yvM3RVW5p3wcQeDB8X0GKFyTwX96HFhZ2vanQzi7b1ly0XVCGzHvVjqePSdycJBxoIU7b
	 M8OtxglcuMQadY4ljLKU3Ykck2waQHUnyYLSEytFHLmRxd2U5xlyCyVVohPTpmQ3IjAiX
	 1oVUc+6Ty5Y8myMLOqwHPah5ZD8vUvQzlIruIavLJxQ3d8tCK8uGTn8TEYSTfpQqnD/EW
	 uEg+uU3Hfi0siNEpUVYywtZ/ZcBorcBctVaEQwHzr+lWfWSAw88Iw0/uaiXxmwG1d+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r4JZQFN2;
	arc=none smtp.remote-ip=95.215.58.233
Received: from mta1.migadu.com (out-233.mta1.migadu.com [95.215.58.233])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3CC606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 22:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r4JZQFN2
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0G07KXf5ceQpkWPXsIQMwiCExgyLkPjSx+oIk769b6g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769946; v=1; x=1797374746;
 b=r4JZQFN2OPnn7DCLk/oAF7NmsXlGUq3himJnDNbPximRihmf02C4Bn2hYcXC4eKOUHQwM1SJ
 0zDhMjgUAMNyHXbtHva9G7ZACUw8lgRoYT9KjYZNhk8CrLSxEFUpIN7SYUc93GkXAGhr+gJ+oP7
 TwmxgtPNBKhl6Or0wS+UFlYI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 41812a6392434009;
	Tue, 08 Dec 2026 22:45:46 +0000
X-Mizu-Trace-ID: 41812a6392434009
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:45:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Message-ID: <axiIZse_nookcayL@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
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
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>

On Tue, Dec 08, 2026 at 10:25:54PM +0000, Yosry Ahmed wrote:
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

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

