Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698793;
	b=BaHg0fIJGcqKtyzjpCexCTK3vVGoFLOcPT8D832DyHUNLwSCjlK74b9R2iLk2gq7s7b8
	 V0SLPAijyd4bIq1oV0crjKa7n8YhZSzZd3wbLAJnaITL9ng7TlHlzlKLynmVjNSBqwA++
	 qRFDw7ixspcFKP9K9HBi0xW4Lirtnv9l9/AxtNDgmmStBWnpzYpGy/Fi2vGK08qyrHdjW
	 4Ktz+yrF/52IYANTwrOHij0n9I3ZSMdTLxbmO4cf7vP8oCd3Q5WnmC6lrVxWekyfTA1EK
	 +bQ/n28VscMGRJ4HtjAZuzUkMlzfHJ6iM+RKM6xj6T/A/JK4nyFA7u7KtvK1WW9bXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3p/nsu5QKaLV9493dgL02zUC+6V4T2jkxJ2rKOJijwc=;
	b=RmllNpvDzTgQfZLYx+Zd8kZk/1c0laSHlq8tNRBvjr6heebjJAVRIeeKD65FZ22GFDY5
	 W1wDEoHcj0H5bbZwOIfUSjeauTwlHs0+yIxxQtfUVLZD/oi2AyKhqPt8E5MjulaKBqf5z
	 98Vd9JcAgqTx54Yu6CJrng0+rnfzLp2pheaFw6FVSznO11JN4tS+d08nCZWzdsj7g28Cb
	 GQU4oK4i/2SvMc2JhC5h2niLyC47JtSqn5tQ5h5Ykf7u6KI6kBTtkBhAYdWwnsmaHskEV
	 glPOiM6Kj66libZYLOwwyeguLWuZl6KZepoAg/EeVFfcLOS8E7roMDnDRa+v9gwx6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=umN1dSEB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A6A606A31D;
	Tue,  8 Dec 2026 02:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=umN1dSEB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E641F00936;
	Tue,  8 Dec 2026 02:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796698792;
	bh=3p/nsu5QKaLV9493dgL02zUC+6V4T2jkxJ2rKOJijwc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=umN1dSEBjKC5CNDy0V3xUu5qoN9s8u7ejT2MQUkg8bpis1XEzZ8q0TvBowm8YZ9jj
	 TsP/pgXm55qkc/+3SY+JK/ZGOH/etP/pZ3Sqmi8vISeGQTcSWmAgxRDMkYo9PksWZu
	 4aTIB+PGATCvHTJN9JdSIKBMDZW54llT8yNDcqWc=
Date: Mon, 7 Dec 2026 18:59:51 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Kairui Song <kasong@tencent.com>, Barry
 Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-Id: <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
	<axctWWujs0DKWQF4@thinkstation>
	<axdh31IhAVHrPvkS@fedora>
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

On Tue, 8 Dec 2026 09:48:15 +0800 Baoquan He <baoquan.he@linux.dev> wrote:

> > Now Sashiko looks happy, good.
> > 
> > I'm bit less happy because I feel like I'm overcomplicating the fix to
> > optimize things prematurely.
> 
> After fighting with Sashiko for a while, I personally feel that we should
> not follow Sashiko's threats and suggestions completely. We need to find a
> balance between maintainability, readability, and closing every gap to make
> the code bulletproof in theory.

Please yes, it's advisory - don't make undesirable changes just to shut
it up.

> Sometimes, when a scenario is very unlikely
> to happen in practice but closing it would greatly increase code complexity,
> we should have the courage to say no to Sashiko. Personal opinion.

Well.  "unlikely to happen in practice" isn't the threshold nowadays. 
Another question is whether LLM-using bad actors who are using
LLM-crafted code with 16 CPUs for an hour can hit it and cause trouble
when they do so.
