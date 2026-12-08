Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769892;
	b=z0sERrjWjNd75dCNWQ1BQGh/7J6rmg6+rpUymqFZ/7LwCZ12wydPJOyRdEz4Q7Ro3sXn
	 QkT2v+tMZmcoXlQpSTuYNh5t6IQZPQimUk+mk5NcwaPbDOu3BEiUYHehWa6QLi+2JXQyJ
	 y28vFtqwo185vgI3LwwHJp8nv6nk011Gah0Vv+U32xwqqK3mAofLaBgc+uwHOJQ6MTF3F
	 wx+dCqitG0KPKcCc+e4k9RkiHjSeD5KU0Z7XTKaB/83Lp/HnHqbBcpx9eT8EYr3TeFJFH
	 SJmbkZB1IAmPi9YjiGQG5Gtqm0YYbxB9xPXHM7goCdCCBwoTNZsvuyQlXi/4s3hQ0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v7sxDmEhWay53TED344YAEcl2zKk83xuDB3HXd+Hdc8=;
	b=B8PeNlEyhTu9UF/gA86VMzuHXTARTiuheF4L4fm7AQXgxk2Zi7lPSuA1UwnP6ZaWDtnO
	 yOHDj86wjPYl1yWqZrsltOlBPXD+0xYumXOewaV8yExv5Yj+tmpxXSKDciov84PGzmqwT
	 x66osgAhZZ//XMDqcmdVvpULfel1fRIqae1WTLEIV5ZMp/DPH54gtrKIMvARLgOvJNtYQ
	 LVWhuTLnnL9Z0nc9do9b8jWrhnLEfx8eLb11wF26j92Ljy59XUpKWua2+es7lqo4ALgEG
	 bJor01brjgJk7uk98OPZRLIJTYAjTeg4e9YiWMmKuEDoKIF2qiCv7K6UDSD45jrpQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KYx2iCVC;
	arc=none smtp.remote-ip=91.218.175.183
Received: from mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4007A606A330
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 22:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4007A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KYx2iCVC
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NvbiJl8D22SISJy6xk1b0jiAxnAu5/mV2Pxql197AoQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769890; v=1; x=1797374690;
 b=KYx2iCVCeHDtYkLUeUDuSOw6uiRp+FuaCJBvZmba9BMRU1ZdLSJwF6e9mU3jDN3WebbSEhZi
 syPe8Ds0xp0lVIaBDy95wYhkkR455pYcDuxzD/1GM4jh/6gnysPUDi6LW6xXV6fGhsbIgxAZMWg
 iP0RQrmaGxKC15sofo/F+0Mo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd2f39acb5cab805;
	Tue, 08 Dec 2026 22:44:50 +0000
X-Mizu-Trace-ID: cd2f39acb5cab805
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:44:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
Message-ID: <axiIPMhmeQQjKixW@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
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
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>

On Tue, Dec 08, 2026 at 10:25:53PM +0000, Yosry Ahmed wrote:
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
